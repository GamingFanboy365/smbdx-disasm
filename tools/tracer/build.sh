#!/bin/sh
# Build the coverage tracer against a patched mGBA source tree.
#   tools/tracer/build.sh /path/to/mgba-source
# Produces tools/tracer/tracer.  Run it with:
#   tools/tracer/tracer baserom.gbc trace.cdl [iterations] [frames] [seed]
# then merge the result into tools/trace/smbdx.cdl.gz (see README).
set -e
MGBA=$(cd "$1" && pwd)
HERE=$(cd "$(dirname "$0")" && pwd)
cd "$MGBA"
patch -p1 -N < "$HERE/sm83-trace-hook.patch" || true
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
echo "built $HERE/tracer"
