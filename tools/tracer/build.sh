#!/bin/sh
# Build the coverage tracer against an mGBA source tree (adds a small hook).
#   tools/tracer/build.sh /path/to/mgba-source
# Produces tools/tracer/tracer and tools/tracer/probe.  Run the tracer with:
#   tools/tracer/tracer baserom.gbc trace.cdl [iterations] [frames] [seed]
# then merge the result into tools/trace/smbdx.cdl.gz (see README).
set -e
MGBA=$(cd "$1" && pwd)
HERE=$(cd "$(dirname "$0")" && pwd)
cd "$MGBA"
# Add the tracer's hook to the CPU core (idempotent): a global function
# pointer, called with the PC just before each opcode fetch.
python3 - src/sm83/sm83.c <<'EOF'
import sys
path = sys.argv[1]
s = open(path).read()
if 'SM83TraceHook' not in s:
    decl = 'void (*SM83TraceHook)(struct SM83Core* cpu, uint16_t pc) = 0;\n\n'
    s = s.replace('void SM83Init(', decl + 'void SM83Init(', 1)
    fetch = s.index('case SM83_CORE_FETCH:')
    load = s.index('cpu->bus = cpu->memory.cpuLoad8(cpu, cpu->pc);', fetch)
    s = s[:load] + 'if (SM83TraceHook) SM83TraceHook(cpu, cpu->pc);\n\t\t' + s[load:]
    open(path, 'w').write(s)
EOF
mkdir -p build-tracer && cd build-tracer
OFF=""
for o in USE_EDITLINE USE_FFMPEG USE_ZLIB USE_MINIZIP USE_PNG USE_LIBZIP USE_SQLITE3 \
         USE_ELF USE_LUA USE_JSON_C USE_FREETYPE M_CORE_GBA USE_LZMA USE_DISCORD_RPC \
         BUILD_QT BUILD_SDL BUILD_SHARED BUILD_GL BUILD_GLES2 BUILD_GLES3 USE_EPOXY BUILD_LTO \
         ENABLE_SCRIPTING; do
	OFF="$OFF -D$o=OFF"
done
cmake .. -DCMAKE_BUILD_TYPE=Release -DBUILD_STATIC=ON $OFF >/dev/null
cmake --build . --target mgba -j
# compile with exactly the defines libmgba was built with (struct layouts depend on them)
DEFS=$( (grep -h "^C_DEFINES" CMakeFiles/mgba.dir/flags.make 2>/dev/null; \
	grep -h -m1 -A6 "src/core/core.c.o" build.ninja 2>/dev/null) \
	| grep -o -- "-D[A-Za-z0-9_]*" | sort -u | tr '\n' ' ')
cc -O2 $DEFS -o "$HERE/tracer" "$HERE/tracer.c" -I"$MGBA/include" -I"$MGBA/build-tracer/include" \
	-I"$MGBA/src" libmgba.a -lm -lpthread
cc -O2 $DEFS -o "$HERE/probe" "$HERE/probe.c" -I"$MGBA/include" -I"$MGBA/build-tracer/include" \
	-I"$MGBA/src" libmgba.a -lm -lpthread
echo "built $HERE/tracer and $HERE/probe"
