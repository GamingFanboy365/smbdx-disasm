; RAM addresses referenced by the code (auto-generated names)

IF DEF(_JP) || DEF(_JP1)
; RAM as laid out in JP, JP1 (tools/versions/jp.asm)
DEF sSaveFileLevel EQU $a100
DEF sSaveFileQuest EQU $a101
DEF sSaveFileScore EQU $a102
DEF sSaveFileScore2 EQU $a103
DEF sSaveFileScore3 EQU $a104
DEF sSaveFileCoins EQU $a105
DEF sSaveFileLives EQU $a106
DEF sSaveFileCompletion EQU $a107
DEF sSaveFileQuest2Level EQU $a108
DEF sSaveFileFurthestScreen EQU $a109
DEF sSaveFileSpawners EQU $a10a
DEF sSaveFileSpawnerState EQU $a10b
DEF sSaveFileBig EQU $a113
DEF sSaveFileFire EQU $a114
DEF sSaveFileClearedLevels EQU $a115
DEF sSaveFileHighScore EQU $a119
DEF sSaveFileValid EQU $a11c
DEF sSaveFileChecksum EQU $a11d
DEF sSaveFile2 EQU $a140
DEF sSaveFile3 EQU $a180
DEF sSaveFile4 EQU $a1c0
DEF sRankingNames EQU $a200
DEF sRankingNamesPlus1 EQU $a201
DEF sRankingScores EQU $a278
DEF sRankingLevels EQU $a296
DEF sRankingQuests EQU $a2a0
DEF sRankingValid EQU $a2aa
DEF sRankingChecksum EQU $a2ab
DEF sChallengeBestScores EQU $a2ad
DEF sChallengeRedCoins EQU $a30d
DEF sChallengeEggs EQU $a32d
DEF sChallengeScoreGoals EQU $a34d
DEF sChallengeValid EQU $a36d
DEF sChallengeChecksum EQU $a36e
DEF sChallengeOpenLevels EQU $a370
DEF sUnlockedModes EQU $a37b
DEF sAlbumUnlocked EQU $a37c
DEF sCalendarEntries EQU $a384
DEF sGlobalValid EQU $a3be
DEF sCustomOpening EQU $a3bf
DEF sGlobalChecksum EQU $a3c0
DEF sLinkErrorDump EQU $a3c2
DEF sBooRecordGoalX EQU $a3f2
DEF sBooRecordTimes EQU $a402
DEF sBooLevels EQU $a412
DEF sBooRecordsValid EQU $a432
DEF sBooRecordsChecksum EQU $a433
DEF sMessageSlots EQU $a435
DEF sAlbumPageMessages EQU $ade9
DEF sCalendarMessages EQU $b0dd
DEF sMessageSlotsInitialized EQU $b6c5
DEF sCalendarStamps EQU $b6c7
DEF sSignature EQU $b6d5
DEF wShadowOAM EQU $c000
DEF wShadowOAM0X EQU $c001
DEF wShadowOAM0Tile EQU $c002
DEF wShadowOAM0Attr EQU $c003
DEF wShadowOAM1 EQU $c004
DEF wShadowOAM1X EQU $c005
DEF wShadowOAM1Tile EQU $c006
DEF wShadowOAM1Attr EQU $c007
DEF wShadowOAM2 EQU $c008
DEF wShadowOAM2X EQU $c009
DEF wShadowOAM2Tile EQU $c00a
DEF wShadowOAM2Attr EQU $c00b
DEF wShadowOAM3 EQU $c00c
DEF wShadowOAM3X EQU $c00d
DEF wShadowOAM3Tile EQU $c00e
DEF wShadowOAM3Attr EQU $c00f
DEF wShadowOAM4 EQU $c010
DEF wShadowOAM4X EQU $c011
DEF wShadowOAM4Tile EQU $c012
DEF wShadowOAM4Attr EQU $c013
DEF wShadowOAM5 EQU $c014
DEF wShadowOAM5X EQU $c015
DEF wShadowOAM5Tile EQU $c016
DEF wShadowOAM5Attr EQU $c017
DEF wShadowOAM6 EQU $c018
DEF wShadowOAM6X EQU $c019
DEF wShadowOAM6Tile EQU $c01a
DEF wShadowOAM6Attr EQU $c01b
DEF wShadowOAM7 EQU $c01c
DEF wShadowOAM7X EQU $c01d
DEF wShadowOAM7Tile EQU $c01e
DEF wShadowOAM7Attr EQU $c01f
DEF wShadowOAM8 EQU $c020
DEF wShadowOAM8X EQU $c021
DEF wShadowOAM8Tile EQU $c022
DEF wShadowOAM8Attr EQU $c023
DEF wShadowOAM9 EQU $c024
DEF wShadowOAM9X EQU $c025
DEF wShadowOAM9Tile EQU $c026
DEF wShadowOAM9Attr EQU $c027
DEF wShadowOAM10 EQU $c028
DEF wShadowOAM10X EQU $c029
DEF wShadowOAM10Tile EQU $c02a
DEF wShadowOAM10Attr EQU $c02b
DEF wShadowOAM12 EQU $c030
DEF wShadowOAM14 EQU $c038
DEF wShadowOAM16 EQU $c040
DEF wShadowOAM17 EQU $c044
DEF wShadowOAM18 EQU $c048
DEF wShadowOAM19 EQU $c04c
DEF wShadowOAM20 EQU $c050
DEF wShadowOAM21 EQU $c054
DEF wShadowOAM22 EQU $c058
DEF wShadowOAM23 EQU $c05c
DEF wShadowOAM24 EQU $c060
DEF wShadowOAM24X EQU $c061
DEF wShadowOAM24Attr EQU $c063
DEF wShadowOAM25 EQU $c064
DEF wShadowOAM25X EQU $c065
DEF wShadowOAM25Attr EQU $c067
DEF wShadowOAM26 EQU $c068
DEF wShadowOAM27 EQU $c06c
DEF wShadowOAM28 EQU $c070
DEF wNotCGB EQU $c0c0
DEF wVBlankMode EQU $c0c1
DEF wClearedOnReset EQU $c0c2
DEF wVsRoundFlag EQU $c0c3
DEF wHUDSplitScroll EQU $c0c4
DEF wHUDTiles EQU $c100
DEF wHUDScoreTiles EQU $c101
DEF wHUDTile02 EQU $c102
DEF wHUDTile03 EQU $c103
DEF wHUDTile04 EQU $c104
DEF wHUDTile05 EQU $c105
DEF wHUDTile06 EQU $c106
DEF wHUDVsCoinTiles EQU $c107
DEF wHUDTile08 EQU $c108
DEF wHUDRedCoinTiles EQU $c109
DEF wHUDTile0A EQU $c10a
DEF wHUDCoinTiles EQU $c10b
DEF wHUDTile0C EQU $c10c
DEF wHUDTile0D EQU $c10d
DEF wHUDYoshiEggTile EQU $c10e
DEF wHUDTile0F EQU $c10f
DEF wHUDTile10 EQU $c110
DEF wHUDTimeTiles EQU $c111
DEF wHUDTile12 EQU $c112
DEF wHUDTile13 EQU $c113
DEF wMapColumnTiles EQU $c120
DEF wMapColumnTilesPlus16 EQU $c130
DEF wLostLevels EQU $c160
DEF wAreaLastScreen EQU $c161
DEF wArea EQU $c162
DEF wLevel EQU $c163
DEF wStateTimer EQU $c164
DEF wStateTimerHi EQU $c165
DEF wSecondQuest EQU $c166
DEF wDebugPowerUp EQU $c167
DEF wScreenStep EQU $c168
DEF wFileQuestsBeaten EQU $c169
DEF wFileSecondQuestBest EQU $c16a
DEF wSaveFile EQU $c16b
DEF wVsWinCountStep EQU $c16c
DEF wFileHighScore EQU $c16d
DEF wFileHighScoreMid EQU $c16e
DEF wFileHighScoreHi EQU $c16f
DEF wHUDHideTime EQU $c170
DEF wVRAMStripList EQU $c171
DEF wVBlankJob EQU $c172
DEF wObjectsFrozen EQU $c174
DEF wPlayfieldSCX EQU $c175
DEF wPlayfieldSCY EQU $c176
DEF wWindowX EQU $c177
DEF wWindowY EQU $c178
DEF wObjPalettesDirty EQU $c179
DEF wScore EQU $c17a
DEF wScoreMid EQU $c17b
DEF wScoreHi EQU $c17c
DEF wTime EQU $c17d
DEF wTimeHi EQU $c17e
DEF wLives EQU $c17f
DEF wTimerFrames EQU $c180
DEF wTimerRunning EQU $c181
DEF wCarriedSpawners EQU $c182
DEF wLakituArea EQU $c183
DEF wBulletBillSpawnArea EQU $c184
DEF wFlyingCheepSpawnArea EQU $c185
DEF wCheepCheepSpawnArea EQU $c186
DEF wTitleClearFlag EQU $c187
DEF wRedCoinCount EQU $c188
DEF wChallengeRedCoins EQU $c189
DEF wChallengeBestScore EQU $c18a
DEF wChallengeBestScoreMid EQU $c18b
DEF wChallengeBestScoreHi EQU $c18c
DEF wChallengeScoreGoalMet EQU $c18d
DEF wChallengeOpenLevels EQU $c18e
DEF wChallengeOpenLevels2 EQU $c18f
DEF wChallengeOpenLevels3 EQU $c190
DEF wChallengeOpenLevels4 EQU $c191
DEF wUnlockedModes EQU $c192
DEF wYoshiEggFound EQU $c193
DEF wChallengeHasEgg EQU $c194
DEF wDebugOpenAllLevels EQU $c195
DEF wChallengeResultsStep EQU $c196
DEF wNewChallengeGoals EQU $c197
DEF wChallengeRedCoinLevels EQU $c198
DEF wChallengeScoreLevels EQU $c19c
DEF wChallengeEggLevels EQU $c19d
DEF wChallengeScoreTarget EQU $c19e
DEF wChallengeScoreTargetMid EQU $c19f
DEF wChallengeScoreTargetHi EQU $c1a0
DEF wChallengeTotalScore EQU $c1a1
DEF wChallengeTotalScoreMid EQU $c1a2
DEF wChallengeTotalScoreHi EQU $c1a3
DEF wChallengeShownTotal EQU $c1a4
DEF wChallengeShownTotalMid EQU $c1a5
DEF wChallengeShownTotalHi EQU $c1a6
DEF wChallengeTotalCountUp EQU $c1a7
DEF wGameMode EQU $c1a8
DEF wClearedLevels EQU $c1a9
DEF wClearedLevels2 EQU $c1aa
DEF wClearedLevels3 EQU $c1ab
DEF wClearedLevels4 EQU $c1ac
DEF wFadeTimer EQU $c1ad
DEF wFadeColourOffset EQU $c1ae
DEF wPausedPlayerFire EQU $c1af
DEF wEndingType EQU $c1b0
DEF wSoftResetRequest EQU $c1b1
DEF wFortuneExtraLives EQU $c1b2
DEF wHideMetatile3F EQU $c1b3
DEF wTitleDemoIndex EQU $c1b4
DEF wCopyEraseChoice EQU $c1b6
DEF wFileConfirmChoice EQU $c1b7
DEF wWorldMapCastleCleared EQU $c1b8
DEF wWorldMapMarkerArrived EQU $c1b9
DEF wWorldMapMarkerY EQU $c1ba
DEF wWorldMapMarkerX EQU $c1bb
DEF wWorldMapMarkerYSpeed EQU $c1bc
DEF wWorldMapMarkerTargetY EQU $c1be
DEF wWorldMapMarkerTargetX EQU $c1bf
DEF wWorldMapPathIndex EQU $c1c0
DEF wWorldMapMarkerFlip EQU $c1c1
DEF wPlayerState EQU $c1c2
DEF wPlayerAnimFrame EQU $c1c3
DEF wPlayerFacing EQU $c1c4
DEF wPlayerAnimTimer EQU $c1c5
DEF wPlayerBig EQU $c1c6
DEF wPlayerAnimIndex EQU $c1c7
DEF wJumpHoldTimer EQU $c1c8
DEF wPlayerInputPressed EQU $c1c9
DEF wPlayerClearedVar1 EQU $c1ca
DEF wPlayerX EQU $c1cb
DEF wPlayerXHi EQU $c1cc
DEF wPlayerY EQU $c1cd
DEF wPlayerYHi EQU $c1ce
DEF wPlayerFire EQU $c1cf
DEF wPlayerDeathTimer EQU $c1d0
DEF wPlayerClearedVar2 EQU $c1d1
DEF wPlayerStateTimer EQU $c1d2
DEF wPlayerSubState EQU $c1d4
DEF wPowerUpAnimStep EQU $c1d5
DEF wPlayerBlinkTimer EQU $c1d6
DEF wPlayerDX EQU $c1d7
DEF wPlayerDY EQU $c1d8
DEF wPlayerOnGround EQU $c1d9
DEF wPlayerSavedState EQU $c1da
DEF wStarTimer EQU $c1db
DEF wStarTimerHi EQU $c1dc
DEF wStarPaletteStep EQU $c1dd
DEF wPlayerDucking EQU $c1de
DEF wPointsChain EQU $c1df
DEF wPlayerClearedVar3 EQU $c1e1
DEF wPipeTargetPos EQU $c1e2
DEF wPipeTargetPosHi EQU $c1e3
DEF wPlayerBehindBG EQU $c1e4
DEF wPlayerOnVine EQU $c1e5
DEF wVineHopInput EQU $c1e6
DEF wFallExitsArea EQU $c1e7
DEF wCameraShiftMode EQU $c1e8
DEF wCameraShifted EQU $c1e9
DEF wCameraLookBackMode EQU $c1ea
DEF wCameraLookBackFacing EQU $c1eb
DEF wCameraScrollLeftX EQU $c1ec
DEF wCameraSlowScrollTimer EQU $c1ed
DEF wCameraMaxX EQU $c1ee
DEF wCameraMaxXHi EQU $c1ef
DEF wFurthestScreen EQU $c1f0
DEF wJumpStartXSpeed EQU $c1f1
DEF wCoins EQU $c1f3
DEF wPlayerLocked EQU $c1f4
DEF wCameraLookBackTimer EQU $c1f5
DEF wWaterCurrentXSpeed EQU $c1f6
DEF wWaterCurrentYSpeed EQU $c1f7
DEF wThrowPoseTimer EQU $c1f8
DEF wPendingCoins EQU $c1f9
DEF wCoinPayoutTimer EQU $c1fa
DEF wCameraNoScrollUp EQU $c1fb
DEF wPlayerApexTimer EQU $c1fc
DEF wPlayerApexTimerHi EQU $c1fd
DEF wPlayerXSpeedSub EQU $c1fe
DEF wRunHoldTimer EQU $c1ff
DEF wPlayerSpeedAbs EQU $c200
DEF wPlayerYSpeedSub EQU $c201
DEF wJumpStartY EQU $c202
DEF wJumpStartYHi EQU $c203
DEF wPlayerGravity EQU $c204
DEF wPlayerGravityHi EQU $c205
DEF wPlayerFallGravity EQU $c206
DEF wPlayerFallGravityHi EQU $c207
DEF wPlayerSkidding EQU $c208
DEF wSkidSoundTimer EQU $c209
DEF wPowerUpAnimFrame EQU $c20a
DEF wSkidDirection EQU $c20b
DEF wFlagpoleTimer EQU $c20c
DEF wFlagpoleTimerHi EQU $c20d
DEF wAirBubbleTimer EQU $c20e
DEF wBlockContacts EQU $c210
DEF wBumpBlockContacts EQU $c211
DEF wBrickContacts EQU $c212
DEF wCoinContacts EQU $c213
DEF wSidePipeContacts EQU $c214
DEF wCastleEndContacts EQU $c215
DEF wHiddenBlockContacts EQU $c216
DEF wCoinBlockContacts EQU $c217
DEF wPipeTopLeftContacts EQU $c218
DEF wPipeTopRightContacts EQU $c219
DEF wRedCoinContacts EQU $c21a
DEF wTenCoinBlockContacts EQU $c21b
DEF wToggleSwitchContacts EQU $c21c
DEF wHurtContacts EQU $c21d
DEF wBump81Contacts EQU $c21e
DEF wFlipSwitchContacts EQU $c21f
DEF wSpringBlockContacts EQU $c220
DEF wSpringContacts EQU $c221
DEF wTestPointX EQU $c222
DEF wTestPointXHi EQU $c22a
DEF wTestPointY EQU $c232
DEF wTestPointXOffsets EQU $c23a
DEF wTestPointXOffsetsHi EQU $c23b
DEF wTestPointYOffsets EQU $c23c
DEF wTestPointYOffsetsHi EQU $c23d
DEF wTestPointCount EQU $c23e
DEF wTestPointBlocks EQU $c23f
DEF wTestPointBlockAddrs EQU $c247
DEF wTestPointBlockBanks EQU $c257
DEF wPlayerInput EQU $c25f
DEF wCameraLook EQU $c260
DEF wCameraScrollUpLeft EQU $c261
DEF wCameraLookAux1 EQU $c262
DEF wCameraLookAux2 EQU $c263
DEF wCameraLookAux3 EQU $c264
DEF wCastleCameraFree EQU $c265
DEF wCastleEndX EQU $c266
DEF wCastleEndXHi EQU $c267
DEF wCastleEndY EQU $c268
DEF wBowserCastleEndAnim EQU $c269
DEF wCastleEndTimer EQU $c26a
DEF wBridgeTilesRemoved EQU $c26b
DEF wPlayerOnLift EQU $c26c
DEF wMultiCoinTimers EQU $c26d
DEF wMultiCoinTimersHi EQU $c26e
DEF wMultiCoinTimersPlus2 EQU $c26f
DEF wMultiCoinTimersPlus3 EQU $c270
DEF wMultiCoinTimersPlus4 EQU $c271
DEF wMultiCoinTimersPlus5 EQU $c272
DEF wMultiCoinBlockAddrs EQU $c273
DEF wMultiCoinBlockAddrsHi EQU $c274
DEF wMultiCoinBlockAddrsPlus2 EQU $c275
DEF wMultiCoinBlockAddrsPlus3 EQU $c276
DEF wMultiCoinBlockAddrsPlus4 EQU $c277
DEF wMultiCoinBlockAddrsPlus5 EQU $c278
DEF wMultiCoinCounts EQU $c279
DEF wMultiCoinCounts1 EQU $c27a
DEF wMultiCoinCounts2 EQU $c27b
DEF wSavedCameraX EQU $c27c
DEF wSavedCameraXHi EQU $c27d
DEF wSavedCameraY EQU $c27e
DEF wSavedCameraYHi EQU $c27f
DEF wFireworkIndex EQU $c280
DEF wFireworksLeft EQU $c281
DEF wFireworkDelay EQU $c282
DEF wCameraYAltFollow EQU $c283
DEF wChallengeMode EQU $c284
DEF wFileStartDelay EQU $c285
DEF wFailScreenTimer EQU $c286
DEF wFailScreenTimerHi EQU $c287
DEF wPipeIntroShown EQU $c288
DEF wPipeIntroShownPlus1 EQU $c289
DEF wPipeIntroShownPlus2 EQU $c28a
DEF wPipeIntroShownPlus3 EQU $c28b
DEF wSoundResetRequest EQU $c28c
DEF wGameInitUnused EQU $c28d
DEF wCameraPan EQU $c28e
DEF wLostLifeFlag EQU $c28f
DEF wNameEntryCursor EQU $c290
DEF wNameEntryCharPos EQU $c291
DEF wNameEntryName EQU $c292
DEF wNameEntryList EQU $c29e
DEF wNameEntryList1 EQU $c2aa
DEF wPauseMenuCursor EQU $c323
DEF wPauseMenuUnused EQU $c324
DEF wNameEntryColour EQU $c325
DEF wNameEntryListIndex EQU $c326
DEF wMenuScreenTimer EQU $c327
DEF wRankingRowBuffer EQU $c328
DEF wNumberString EQU $c350
DEF wNumberStringPlus2 EQU $c352
DEF wRankingPlace EQU $c357
DEF wRankingDrawPlace EQU $c358
DEF wFileLevelSelect EQU $c359
DEF wFileLevelChoice EQU $c35a
DEF wValidSaveFiles EQU $c35b
DEF wContinueChoice EQU $c35c
DEF wChallengeMenuLevel EQU $c35e
DEF wChallengeMeterShown EQU $c35f
DEF wMenuRepeatDelay EQU $c360
DEF wMenuRepeatTimer EQU $c361
DEF wBooResetDialogStep EQU $c362
DEF wBooResetDialogChoice EQU $c363
DEF wGameBeaten EQU $c364
DEF wPlayerSpriteSet EQU $c365
DEF wBank1TileDMASrc EQU $c366
DEF wBank1TileDMASrcHi EQU $c367
DEF wVsCurrentPlayer EQU $c368
DEF wVsRaceUnused1 EQU $c369
DEF wVsRaceUnused2 EQU $c36a
DEF wPlayerSpriteSlot EQU $c36b
DEF wVsOutcome EQU $c36c
DEF wVsCourse EQU $c36d
DEF wVsPowerUp1 EQU $c36e
DEF wVsPowerUp2 EQU $c36f
DEF wAreaMusic EQU $c371
DEF wRumbleStrength EQU $c372
DEF wRumbleTime EQU $c373
DEF wRumbleTimeHi EQU $c374
DEF wRumblePhase EQU $c375
DEF wRumbleMotorOn EQU $c376
DEF wToggleBlockState EQU $c377
DEF wAnimTiles8800Pending EQU $c378
DEF wAnimTiles8800Src EQU $c379
DEF wAnimTiles8800SrcHi EQU $c37a
DEF wAnimTiles9380Pending EQU $c37b
DEF wAnimTiles9380Src EQU $c37c
DEF wAnimTiles9380SrcHi EQU $c37d
DEF wAnimTiles9380Frame EQU $c37e
DEF wAnimTiles93F0Pending EQU $c37f
DEF wAnimTiles93F0Src EQU $c380
DEF wAnimTiles93F0SrcHi EQU $c381
DEF wAnimTiles93F0Frame EQU $c382
DEF wRumbleOff EQU $c383
DEF wPlayerCharacter EQU $c385
DEF wFlipTimerDelay EQU $c386
DEF wFlipTimerPhase EQU $c387
DEF wFlipTimerTileSrc EQU $c388
DEF wFlipTimerTileSrcHi EQU $c389
DEF wFlipTimerTilePending EQU $c38a
DEF wVsCountUpDelay EQU $c38b
DEF wVsCountUpTarget EQU $c38c
DEF wVsCountUpShown EQU $c38d
DEF wVsCountUpBeepTimer EQU $c38e
DEF wRaceStarted EQU $c38f
DEF wVsCourseSelectUnused EQU $c390
DEF wVsWinsP1 EQU $c391
DEF wVsWinsP2 EQU $c392
DEF wVsDraws EQU $c393
DEF wVsTalliesUnused EQU $c394
DEF wVsCourseFlags EQU $c3a4
DEF wCourseCursorFrame EQU $c3a5
DEF wCourseCursorTimer EQU $c3a6
DEF wAreaCoinCount EQU $c3a7
DEF wVsShakeActive EQU $c3a8
DEF wVsShakeCounter EQU $c3a9
DEF wCyclePalStep EQU $c3aa
DEF wCyclePalDelay EQU $c3ab
DEF wCyclePalPending EQU $c3ac
DEF wBalanceLiftCounter EQU $c3ad
DEF wBooRecordTime EQU $c3ae
DEF wBooRecordTimeHi EQU $c3af
DEF wBooRaceTime EQU $c3b0
DEF wBooRaceTimeHi EQU $c3b1
DEF wBooX EQU $c3b2
DEF wBooXHi EQU $c3b3
DEF wBooExtraSteps EQU $c3b4
DEF wBooExtraStepsHi EQU $c3b5
DEF wBooSpeed EQU $c3b6
DEF wBooSpeedHi EQU $c3b7
DEF wBooRecordGoalX EQU $c3b8
DEF wBooRecordTimes EQU $c3c8
DEF wBooLevels EQU $c3d8
DEF wBooLastStretch EQU $c3f8
DEF wVsLastWinner EQU $c3f9
DEF wVsResultSide EQU $c3fa
DEF wVsP1CameraMaxX EQU $c3fb
DEF wVsP1CameraMaxXHi EQU $c3fc
DEF wDemoInputIndex EQU $c3ff
DEF wDemoRecordIndex EQU $c401
DEF wDemoRecordIndexHi EQU $c402
DEF wDemoLastInput EQU $c403
DEF wDemoLastInput2 EQU $c404
DEF wSuperPlayersLevel EQU $c405
DEF wCongratsScrollY EQU $c406
DEF wCongratsLineIndex EQU $c407
DEF wCongratsRowCountdown EQU $c408
DEF wCongratsDestRow EQU $c409
DEF wCongratsLineSrc EQU $c40a
DEF wCongratsLineSrcHi EQU $c40b
DEF wCongratsLineBank EQU $c40c
DEF wCongratsLineDest EQU $c40d
DEF wCongratsLineDestHi EQU $c40e
DEF wCongratsWait EQU $c40f
DEF wCongratsWaitHi EQU $c410
DEF wScreenAnimTempA EQU $c411
DEF wScreenAnimTempB EQU $c412
DEF wScreenAnimTempC EQU $c413
DEF wTitleUnused EQU $c414
DEF wScreenCounter EQU $c415
DEF wTitleAnimDelay EQU $c416
DEF wTitleIntroDelayRounds EQU $c417
DEF wTitleAnimFrame EQU $c418
DEF wTitlePaletteSet EQU $c41b
DEF wTitlePaletteIndex EQU $c41c
DEF wTitlePaletteSetStep EQU $c41d
DEF wTitlePaletteIndexStep EQU $c41e
DEF wTitleSplitDone EQU $c41f
DEF wTitleFlashAll EQU $c420
DEF wScreenTimer2 EQU $c421
DEF wTitleScrollX EQU $c422
DEF wScreenTimer EQU $c423
DEF wTitleScrollSplit EQU $c424
DEF wScreenFlag EQU $c425
DEF wTitleExitTimer EQU $c426
DEF wMainMenuUnused EQU $c427
DEF wCurrentObject EQU $c428
DEF wCopyBank EQU $c429
DEF wPopupReturnState EQU $c42a
DEF wPopupReturnSubState EQU $c42b
DEF wPopupChoice EQU $c42c
DEF wMessageEntryKeyRow EQU $c42d
DEF wMessageEntryKeyCol EQU $c42e
DEF wMessageEntryTextLine EQU $c42f
DEF wMessageEntryTextCol EQU $c430
DEF wToyBoxCursorRow EQU $c431
DEF wToyBoxCursorCol EQU $c432
DEF wMessageEntryCharset EQU $c433
DEF wMessageEntryKeyChar EQU $c434
DEF wMessageEntryKeyFlags EQU $c435
DEF wMessageEntryTextFull EQU $c436
DEF wBGMapHDMARequest EQU $c437
DEF wHDMARequest EQU $c438
DEF wBGMapHDMASrc EQU $c439
DEF wBGMapHDMASrcHi EQU $c43a
DEF wBGAttrHDMASrc EQU $c43b
DEF wBGAttrHDMASrcHi EQU $c43c
DEF wAlbumUnlocked EQU $c43d
DEF wAlbumUnlocked2 EQU $c43e
DEF wAlbumUnlocked3 EQU $c43f
DEF wAlbumUnlocked4 EQU $c440
DEF wAlbumViewed EQU $c441
DEF wAlbumViewed2 EQU $c442
DEF wAlbumViewed3 EQU $c443
DEF wAlbumViewed4 EQU $c444
DEF wPopupSkipPrintFlag EQU $c445
DEF wPopupContext EQU $c446
DEF wPrintTilemapPtr EQU $c447
DEF wPrintTilemapPtrHi EQU $c448
DEF wPrintTilemapBank EQU $c449
DEF wPrintTilesPtr EQU $c44a
DEF wPrintTilesPtrHi EQU $c44b
DEF wPrintTilesBank EQU $c44c
DEF wCalendarEntries EQU $c44d
DEF wCalendarEntriesYearLo EQU $c44e
DEF wCalendarEntriesMonth EQU $c44f
DEF wCalendarEntriesDay EQU $c450
DEF wMessageText EQU $c485
DEF wMessageTextMarks EQU $c486
DEF wMessageTextLastChar EQU $c4ef
DEF wMysteryRoomDesign EQU $c4f3
DEF wMysteryRoomItemKind EQU $c4f4
DEF wPrintLastPageBands EQU $c4f5
DEF wPrintLastPageBandsHi EQU $c4f6
DEF wBannerCharIndex EQU $c4f7
DEF wBannerColumnOffset EQU $c4f8
DEF wBannerMessageLength EQU $c4f9
DEF wFortuneSpriteY EQU $c4fa
DEF wFortuneUnused EQU $c4fb
DEF wFortuneHoldTimer EQU $c4fc
DEF wMysteryRoomBlinkTimer EQU $c4fd
DEF wMessageEntryRepeatTimer EQU $c4fe
DEF wMessageEntryInput EQU $c4ff
DEF wPopupWindowVariant EQU $c500
DEF wHDMASrc EQU $c501
DEF wHDMASrcHi EQU $c502
DEF wHDMASrcBank EQU $c503
DEF wHDMADest EQU $c504
DEF wHDMADestHi EQU $c505
DEF wHDMALength EQU $c506
DEF wHDMAWRAMBank EQU $c508
DEF wMelodyPlaying EQU $c509
DEF wMelodyCharIndex EQU $c50a
DEF wMelodyNoteLength EQU $c50b
DEF wMelodyNoteTimer EQU $c50c
DEF wToyBoxMysteryRoomOpen EQU $c50d
DEF wToyBoxEggFound EQU $c50e
DEF wCustomOpening EQU $c50f
DEF wAlbumOverlayIndex EQU $c511
DEF wFortuneSelectPreset EQU $c512
DEF wMysteryRoomCursor EQU $c513
DEF wMysteryRoomItem EQU $c514
DEF wVsRecordX EQU $c515
DEF wVsRecordXHi EQU $c516
DEF wVsRecordY EQU $c517
DEF wVsRecordYHi EQU $c518
DEF wVsRecordXSpeed EQU $c519
DEF wVsRecordYSpeed EQU $c51a
DEF wVsRecordXFraction EQU $c51b
DEF wVsRecordYFraction EQU $c51c
DEF wVsRecordState EQU $c51d
DEF wVsRecordAnimFrame EQU $c51e
DEF wVsRecordFacing EQU $c51f
DEF wVsRecordAnimTimer EQU $c520
DEF wVsRecordBig EQU $c521
DEF wVsRecordPrevAnimFrame EQU $c522
DEF wVsRecordJumpHoldTimer EQU $c523
DEF wVsRecordPlayerX EQU $c526
DEF wVsRecordPlayerXHi EQU $c527
DEF wVsRecordPlayerY EQU $c528
DEF wVsRecordFire EQU $c52a
DEF wVsRecordDeathTimer EQU $c52b
DEF wVsRecordSubState EQU $c52f
DEF wVsRecordTransformStep EQU $c530
DEF wVsRecordBlinkTimer EQU $c531
DEF wVsRecordDY EQU $c533
DEF wVsRecordOnGround EQU $c534
DEF wVsRecordSavedState EQU $c535
DEF wVsRecordStarTimer EQU $c536
DEF wVsRecordStarTimerHi EQU $c537
DEF wVsRecordDucking EQU $c539
DEF wVsRecordCameraFlag EQU $c543
DEF wVsRecordCameraMaxX EQU $c549
DEF wVsRecordCameraMaxXHi EQU $c54a
DEF wVsRecordJumpXSpeed EQU $c54c
DEF wVsRecordCoins EQU $c54e
DEF wVsRecordGoalLock EQU $c54f
DEF wVsRecordCurrentPush EQU $c551
DEF wVsRecordCurrentTimer EQU $c552
DEF wVsRecordPendingCoins EQU $c554
DEF wVsRecordCoinDelay EQU $c555
DEF wVsRecordLookFlag EQU $c556
DEF wVsRecordXSubpixel EQU $c559
DEF wVsRecordYSubpixel EQU $c55c
DEF wVsRecordJumpStartY EQU $c55d
DEF wVsRecordJumpStartYHi EQU $c55e
DEF wVsRecordRiseGravity EQU $c55f
DEF wVsRecordRiseGravityHi EQU $c560
DEF wVsRecordFallGravity EQU $c561
DEF wVsRecordFallGravityHi EQU $c562
DEF wVsRecordSavedAnimFrame EQU $c565
DEF wVsRecord2X EQU $c595
DEF wVsRecord2XHi EQU $c596
DEF wVsRecord2Y EQU $c597
DEF wVsRecord2YHi EQU $c598
DEF wVsRecord2XSpeed EQU $c599
DEF wVsRecord2YSpeed EQU $c59a
DEF wVsRecord2State EQU $c59d
DEF wVsRecord2AnimFrame EQU $c59e
DEF wVsRecord2Facing EQU $c59f
DEF wVsRecord2Big EQU $c5a1
DEF wVsRecord2Fire EQU $c5aa
DEF wVsRecord2DeathTimer EQU $c5ab
DEF wVsRecord2CameraMaxX EQU $c5c9
DEF wVsRecord2Coins EQU $c5ce
DEF wVsRecord2GoalLock EQU $c5cf
DEF wVsRecord2CurrentPush EQU $c5d1
DEF wVsRecord2CurrentTimer EQU $c5d2
DEF wPrinterState EQU $cb03
DEF wPrinterUnused EQU $cb04
DEF wPrinterStatus EQU $cb05
DEF wPrinterKeepAlive EQU $cb06
DEF wPrinterExposure EQU $cb07
DEF wPrinterReplyWait EQU $cb08
DEF wPrinterSerialDone EQU $cb09
DEF wPrinterBusy EQU $cb0a
DEF wPrinterMagicSent EQU $cb0b
DEF wPrinterHeaderSent EQU $cb0c
DEF wPrinterPayloadSent EQU $cb0d
DEF wPrinterChecksumIndex EQU $cb0e
DEF wPrinterReplyIndex EQU $cb0f
DEF wPrinterChecksum EQU $cb10
DEF wPrinterChecksumHi EQU $cb11
DEF wPrinterByteIndex EQU $cb12
DEF wPrinterByteIndexHi EQU $cb13
DEF wPrinterAbort EQU $cb14
DEF wPrinterPrinting EQU $cb15
DEF wPrinterMargins EQU $cb16
DEF wPrinterSheets EQU $cb17
DEF wPrinterPalette EQU $cb18
DEF wPrinterPollTimer EQU $cb1a
DEF wPrinterBufferPtr EQU $cb1b
DEF wPrinterBufferPtrHi EQU $cb1c
DEF wPrinterHeaderPtr EQU $cb1d
DEF wPrinterHeaderPtrHi EQU $cb1e
DEF wPrinterPayloadPtr EQU $cb1f
DEF wPrinterPayloadPtrHi EQU $cb20
DEF wPrinterBufferLength EQU $cb21
DEF wPrinterBufferLengthHi EQU $cb22
DEF wPrinterHeaderLength EQU $cb23
DEF wPrinterHeaderLengthHi EQU $cb24
DEF wPrinterPayloadLength EQU $cb25
DEF wPrinterPayloadLengthHi EQU $cb26
DEF wPrinterLastRxByte EQU $cb27
DEF wPrinterHasPayload EQU $cb28
DEF wPrinterPacketId EQU $cb29
DEF wPrinterLastPacketId EQU $cb2a
DEF wPrinterPrevStatus EQU $cb2b
DEF wPrinterBandsLeft EQU $cb2c
DEF wPrinterCompress EQU $cb31
DEF wPrinterBandLengths EQU $cb32
DEF wPrinterBandCompress EQU $cb44
DEF wPrinterDataCompress EQU $cb4d
DEF wPrinterSendEndData EQU $cb4e
DEF wPrinterPacket EQU $cb4f
DEF wPrinterPacketCompress EQU $cb50
DEF wPrinterPacketLength EQU $cb51
DEF wPrinterPacketLengthHi EQU $cb52
DEF wPrinterPacketSheets EQU $cb53
DEF wPrinterPacketMargins EQU $cb54
DEF wPrinterPacketPalette EQU $cb55
DEF wPrinterPacketExposure EQU $cb56
DEF wPrinterPacketChecksum EQU $cb57
DEF wPrinterPacketChecksumHi EQU $cb58
DEF wPrinterPacketReply EQU $cb59
DEF wPrinterPacketReply2 EQU $cb5a
DEF wPrinterErrorCode EQU $cb5d
DEF wPrintNextSubState EQU $cb5e
DEF wPrintWaitTimer EQU $cb5f
DEF wPrinterBandTiles EQU $cb60
DEF wPrintBand EQU $cde0
DEF wPrintPagesLeft EQU $cde1
DEF wPrintTileAttr EQU $cde2
DEF wPrintTileBuffer EQU $cde3
DEF wPrintPageCount EQU $cdf3
DEF wPrintBandCount EQU $cdf4
DEF wPrintCancelled EQU $cdf6
DEF wPrintCommandSent EQU $cdf7
DEF wStackTop EQU $cfff
DEF wObjectState EQU $d000
DEF wBlockMapTopBlock EQU $d004
DEF wScreenTileRow0Col10 EQU $d00a
DEF wObjectType EQU $d00f
DEF wScreenTileRow0Col20 EQU $d014
DEF wObjectXLo EQU $d01e
DEF wScreenTileRow1Col0 EQU $d020
DEF wScreenTileRow1Col1 EQU $d021
DEF wScreenTileRow1Col4 EQU $d024
DEF wScreenTileRow1Col10 EQU $d02a
DEF wObjectXHi EQU $d02d
DEF wObjectYLo EQU $d03c
DEF wScreenTileRow2Col0 EQU $d040
DEF wScreenTileRow2Col1 EQU $d041
DEF wScreenTileRow2Col4 EQU $d044
DEF wScreenTileRow2Col10 EQU $d04a
DEF wObjectYHi EQU $d04b
DEF wScreenTileRow2Col13 EQU $d04d
DEF wObjectXSpeed EQU $d05a
DEF wScreenTileRow3Col2 EQU $d062
DEF wObjectYSpeed EQU $d069
DEF wObjectXSubpixel EQU $d078
DEF wScreenTileRow4Col0 EQU $d080
DEF wScreenTileRow4Col3 EQU $d083
DEF wObjectYSubpixel EQU $d087
DEF wObjectTimer EQU $d096
DEF wScreenTileRow5Col0 EQU $d0a0
DEF wObjectTimer2 EQU $d0a5
DEF wObjectTimer3 EQU $d0b4
DEF wScreenTileRow6Col0 EQU $d0c0
DEF wObjectTimer4 EQU $d0c3
DEF wObjectStep EQU $d0d2
DEF wScreenTileRow7Col0 EQU $d0e0
DEF wObjectVarA EQU $d0e1
DEF wObjectVarB EQU $d0f0
DEF wObjectVarC EQU $d0ff
DEF wScreenTileRow8Col2 EQU $d102
DEF wObjectVarD EQU $d10e
DEF wObjectVarE EQU $d11d
DEF wObjectVarF EQU $d12c
DEF wObjectVarG EQU $d13b
DEF wObjectVarH EQU $d14a
DEF wObjectVarI EQU $d159
DEF wObjectVarJ EQU $d168
DEF wObjectAnimFrame EQU $d177
DEF wObjectSubState EQU $d186
DEF wObjectFacing EQU $d195
DEF wScreenTileRow13Col0 EQU $d1a0
DEF wScreenTileRow13Col1 EQU $d1a1
DEF wScreenTileRow13Col2 EQU $d1a2
DEF wObjectDefeated EQU $d1a4
DEF wObjectHomeX EQU $d1b3
DEF wScreenTileRow14Col0 EQU $d1c0
DEF wObjectHomeXHi EQU $d1c2
DEF wObjectHomeY EQU $d1d1
DEF wObjectHomeYHi EQU $d1e0
DEF wObjectOnGround EQU $d1ef
DEF wObjectBumpLatch EQU $d1fe
DEF wScreenTileRow16Col0 EQU $d200
DEF wScreenTileRow16Col10 EQU $d20a
DEF wScreenTileRow16Col12 EQU $d20c
DEF wObjectHitDelay EQU $d20d
DEF wScreenTileRow16Col15 EQU $d20f
DEF wObjectKickLatch EQU $d21c
DEF wScreenTileRow17Col0 EQU $d220
DEF wScreenTileRow17Col1 EQU $d221
DEF wScreenTileRow17Col10 EQU $d22a
DEF wObjectSkipBumpCheck EQU $d22b
DEF wScreenTileRow17Col18 EQU $d232
DEF wObjectTurnCooldown EQU $d23a
DEF wScreenAttrBuffer EQU $d240
DEF wObjectShellMoving EQU $d249
DEF wScreenAttrRow0Col10 EQU $d24a
DEF wObjectShellWobble EQU $d258
DEF wScreenAttrRow1Col0 EQU $d260
DEF wScreenAttrRow1Col10 EQU $d26a
DEF wObjectFloorProbe EQU $d276
DEF wScreenAttrRow2Col0 EQU $d280
DEF wObjectHitbox EQU $d285
DEF wScreenAttrRow2Col6 EQU $d286
DEF wObjectProps2 EQU $d294
DEF wScreenAttrRow3Col2 EQU $d2a2
DEF wObjectProps3 EQU $d2a3
DEF wObjectScoreClass EQU $d2b2
DEF wScreenAttrRow4Col0 EQU $d2c0
DEF wBlockProbeX EQU $d2c1
DEF wBlockProbeY EQU $d2c9
DEF wEnemySpawnColumn EQU $d2d2
DEF wEnemySpawnColumnHi EQU $d2d3
DEF wHitboxAX EQU $d2d4
DEF wHitboxAXHi EQU $d2d5
DEF wHitboxAY EQU $d2d6
DEF wHitboxAYHi EQU $d2d7
DEF wHitboxAWidth EQU $d2d8
DEF wHitboxAHeight EQU $d2d9
DEF wHitboxBX EQU $d2da
DEF wHitboxBXHi EQU $d2db
DEF wHitboxBY EQU $d2dc
DEF wHitboxBWidth EQU $d2de
DEF wHitboxBHeight EQU $d2df
DEF wObjectTemp0 EQU $d2e0
DEF wObjectTemp1 EQU $d2e1
DEF wObjectTemp2 EQU $d2e2
DEF wObjectTemp3 EQU $d2e3
DEF wObjectTemp4 EQU $d2e4
DEF wObjectTemp5 EQU $d2e5
DEF wObjectTemp6 EQU $d2e6
DEF wObjectTemp7 EQU $d2e7
DEF wBumpBlockPtr EQU $d2e8
DEF wBumpBlockPtrHi EQU $d2e9
DEF wBumpBlockBank EQU $d2ea
DEF wHitboxAProps2 EQU $d2eb
DEF wHitboxBottom EQU $d2ec
DEF wHitboxBottomHi EQU $d2ed
DEF wPlayerEdgeY EQU $d2ee
DEF wPlayerEdgeYHi EQU $d2ef
DEF wHitboxStompY EQU $d2f0
DEF wHitboxStompYHi EQU $d2f1
DEF wEnemySpawnerSlot EQU $d2f2
DEF wLakituStopperSlot EQU $d2f3
DEF wStompBounceCount EQU $d2f4
DEF wVsCheckPlayer EQU $d2f5
DEF wAxeNoBowserFlag EQU $d2f6
DEF wPiranhaVariant EQU $d2f7
DEF wHardEnemies EQU $d2f8
DEF wBlasterSpawnFire EQU $d2f9
DEF wWarpRecords EQU $d2fa
DEF wW2Tiles9300 EQU $d300
DEF wRedCoinsFound EQU $d30a
DEF wRedCoinsShown EQU $d30b
DEF wRedCoinScreens EQU $d30c
DEF wRedCoinColumns EQU $d31c
DEF wRedCoinFlashTimer EQU $d32c
DEF wScreenAttrRow8Col2 EQU $d342
DEF wScreenAttrRow11Col0 EQU $d3a0
DEF wScreenAttrRow13Col0 EQU $d3e0
DEF wScreenAttrRow13Col1 EQU $d3e1
DEF wScreenAttrRow13Col2 EQU $d3e2
DEF wScreenAttrRow14Col0 EQU $d400
DEF wScreenAttrRow15Col0 EQU $d420
DEF wScreenAttrRow16Col0 EQU $d440
DEF wScreenAttrRow16Col10 EQU $d44a
DEF wScreenAttrRow17Col0 EQU $d460
DEF wScreenAttrRow17Col10 EQU $d46a
DEF wScreenBuffer2 EQU $d480
DEF wScreen2TileRow1Col1 EQU $d4a1
DEF wScreen2TileRow2Col1 EQU $d4c1
DEF wScreen2TileRow8Col0 EQU $d580
DEF wScreen2TileRow16Col4 EQU $d684
DEF wMazeBlockMapPatch EQU $d6b0
DEF wScreen2AttrBuffer EQU $d6c0
DEF wScreen2AttrRow8Col0 EQU $d7c0
DEF wRankingNames EQU $d800
DEF wRankingScores EQU $d878
DEF wRankingScore0Hi EQU $d87a
DEF wRankingCourses EQU $d896
DEF wRankingSecondQuest EQU $d8a0
DEF wIRChecksum EQU $d8aa
DEF wIRChecksumHi EQU $d8ab
DEF wIRPacketHeader EQU $d8ac
DEF wIRPacketHeader2 EQU $d8ad
DEF wIRRecvLength EQU $d8ae
DEF wIRTurn EQU $d8af
DEF wIRStatus EQU $d8b0
DEF wIRBit1OnTime EQU $d8b1
DEF wIRBit1OffTime EQU $d8b2
DEF wIRBit0OnTime EQU $d8b3
DEF wIRBit0OffTime EQU $d8b4
DEF wIRBitThreshold EQU $d8b5
DEF wIRBitCount EQU $d8b6
DEF wIRRole EQU $d8b7
DEF wIRRecvBuffer EQU $d8b8
DEF wAlbumPage EQU $d900
DEF wFortuneShuffleTimer EQU $d901
DEF wAlbumDMAPicture EQU $d902
DEF wAlbumSlideFrame EQU $d903
DEF wAlbumSlideDir EQU $d904
DEF wCalendarYear EQU $d905
DEF wCalendarYearHi EQU $d906
DEF wCalendarMonth EQU $d907
DEF wCalendarDay EQU $d908
DEF wCalendarLeapYear EQU $d909
DEF wSubMenuTimer EQU $d90c
DEF wSubMenuCursorX EQU $d90d
DEF wSubMenuCursorY EQU $d90e
DEF wAlbumPicture EQU $d90f
DEF wRouletteWorld EQU $d910
DEF wRouletteLevel EQU $d911
DEF wRouletteSteps EQU $d912
DEF wPrintMapPtr EQU $d913
DEF wPrintMapPtrHi EQU $d914
DEF wPrintTileBank EQU $d915
DEF wRankingEntryName EQU $d916
DEF wRankingEntryScore EQU $d922
DEF wRankingEntryCourse EQU $d925
DEF wRankingEntrySecondQuest EQU $d926
DEF wAlbumPictureState EQU $d927
DEF wCalendarEntry EQU $d928
DEF wCalendarClearedByte EQU $d929
DEF wSubMenuBlinkState EQU $d92a
DEF wSubMenuBlinkTimer EQU $d92b
DEF wCalendarFirstWeekday EQU $d92c
DEF wCalendarSavedYearHi EQU $d92d
DEF wCalendarSavedYear EQU $d92e
DEF wCalendarSavedMonth EQU $d92f
DEF wCalendarSavedDay EQU $d930
DEF wRankingReceivedRows EQU $d931
DEF wRankingReceivedRowsHi EQU $d932
DEF wCalendarDayGrid EQU $d933
DEF wCalendarCursorWeekday EQU $d95d
DEF wCalendarCursorWeek EQU $d95e
DEF wCalendarEntryValid EQU $d95f
DEF wCalendarStamps EQU $d960
DEF wIRSendBuffer EQU $d962
DEF wCalendarStamp EQU $d96e
DEF wCalendarSignTimer EQU $d96f
DEF wCalendarSignY EQU $da90
DEF wHDMATileSrc EQU $da91
DEF wHDMATileSrcHi EQU $da92
DEF wHDMAAttrSrc EQU $da93
DEF wHDMAAttrSrcHi EQU $da94
DEF wCalendarAnimTimer EQU $da95
DEF wCalendarCursorFrame EQU $da96
DEF wLinkSendBuffer EQU $da99
DEF wLinkSendFrame EQU $da9a
DEF wLinkSendJoypad EQU $da9b
DEF wLinkSendBufferEnd EQU $dac8
DEF wLinkRecvBuffer EQU $dac9
DEF wLinkRecvFrame EQU $daca
DEF wLinkRecvJoypad EQU $dacb
DEF wLinkRecvBufferEnd EQU $daf8
DEF wLinkLocalFrameDelayed EQU $dafa
DEF wLinkLocalJoypadDelayed EQU $dafb
DEF wIRSendScore0Hi EQU $d9dc
DEF wLinkLocalFrame EQU $db2a
DEF wLinkLocalJoypad EQU $db2b
DEF wRankingTradeTimer EQU $da0c
DEF wLinkLocalBufferEnd EQU $db58
DEF wLinkPartnerFrame EQU $db5a
DEF wLinkPartnerJoypad EQU $db5b
DEF wLinkPartnerData EQU $db5c
DEF wLinkPacketSize EQU $db89
DEF wLinkPacketIndex EQU $db8a
DEF wLinkSessionActive EQU $db8b
DEF wLinkMaster EQU $db8c
DEF wLinkTransferDone EQU $db8d
DEF wLinkHandshakeTimer EQU $db8e
DEF wLinkPacketMode EQU $db8f
DEF wLinkPollEnabled EQU $db90
DEF wLinkClearedFlag EQU $db91
DEF wLinkErrorCode EQU $db92
DEF wLinkErrorState EQU $db93
DEF wLinkErrorPartnerInput EQU $db94
DEF wLinkConnectRequest EQU $db95
DEF wVsJoypadHeld1 EQU $db96
DEF wVsJoypadHeld2 EQU $db97
DEF wVsJoypadPressed1 EQU $db98
DEF wVsJoypadPressed2 EQU $db99
DEF wLinkSlaveStart EQU $db9a
DEF wLinkFrameCounter EQU $db9b
DEF wLinkFrameTotal EQU $db9c
DEF wLinkFrameTotal2 EQU $db9d
DEF wLinkFrameTotal3 EQU $db9e
DEF wLinkFrameTotalHi EQU $db9f
DEF wChallengeGridTiles EQU $dc00
DEF wChallengeGridCells EQU $dc16
DEF wChallengeGridCellAttrs EQU $dd6a
DEF wMusicTranspose EQU $de00
DEF wMusicNoteLengths EQU $de01
DEF wMusicNoteLengthsHi EQU $de02
DEF wMusicNoteCut EQU $de07
DEF wMusicCh1Sections EQU $de10
DEF wMusicCh1NoteTimer EQU $de12
DEF wMusicCh1DataPtr EQU $de14
DEF wMusicCh1Envelope EQU $de16
DEF wMusicCh1EnvelopeHi EQU $de17
DEF wMusicCh1Voice EQU $de18
DEF wMusicCh1Freq EQU $de19
DEF wMusicCh1FreqHi EQU $de1a
DEF wMusicCh1RestState EQU $de1b
DEF wMusicCh1LoopAddr EQU $de1c
DEF wMusicCh1EnvStep EQU $de1e
DEF wMusicCh1Flags EQU $de1f
DEF wMusicCh2Sections EQU $de20
DEF wMusicCh2DataPtr EQU $de24
DEF wMusicCh2Envelope EQU $de26
DEF wMusicCh2EnvelopeHi EQU $de27
DEF wMusicCh2Voice EQU $de28
DEF wMusicCh2Freq EQU $de29
DEF wMusicCh2FreqHi EQU $de2a
DEF wMusicCh2RestState EQU $de2b
DEF wMusicCh2LoopAddr EQU $de2c
DEF wMusicCh2EnvStep EQU $de2e
DEF wMusicCh2Flags EQU $de2f
DEF wMusicCh3Sections EQU $de30
DEF wMusicCh3DataPtr EQU $de34
DEF wMusicCh3WavePtr EQU $de36
DEF wMusicCh3WavePtrHi EQU $de37
DEF wMusicCh3Voice EQU $de38
DEF wMusicCh3RestState EQU $de3b
DEF wMusicCh3LoopAddr EQU $de3c
DEF wMusicCh3EnvStep EQU $de3e
DEF wMusicCh3Flags EQU $de3f
DEF wMusicCh4Sections EQU $de40
DEF wMusicCh4DataPtr EQU $de44
DEF wMusicCh4NoiseRegs EQU $de46
DEF wMusicCh4EnvHold EQU $de4b
DEF wMusicCh4LoopAddr EQU $de4c
DEF wMusicCh4Flags EQU $de4f
DEF wSoundChannel EQU $de50
DEF wMusicPitchEffect EQU $de51
DEF wMusicPanning EQU $de55
DEF wSFXQueue1 EQU $de60
DEF wSFXPlaying1 EQU $de61
DEF wMusicRequest EQU $de68
DEF wMusicPlaying EQU $de69
DEF wSFXQueue2 EQU $de70
DEF wSFXPlaying2 EQU $de71
DEF wSFXQueue3 EQU $de78
DEF wSFXPlaying3 EQU $de79
DEF wMusicSquare1RestEnv EQU $de80
DEF wMusicSquare2RestEnv EQU $de81
DEF wSFX1Timer EQU $de90
DEF wSFX1Timer2 EQU $de91
DEF wSFX2Timer EQU $de92
DEF wSFX3Timer EQU $de93
DEF wSFX1Step EQU $de94
DEF wSFX1Step2 EQU $de95
DEF wSFX2Step EQU $de96
DEF wSFX3Step EQU $de98
DEF wMusicWaveEffect EQU $de9e
DEF wMusicWaveEffectStep EQU $de9f
DEF wSFX1Work EQU $dea0
DEF wSFX1Work2 EQU $dea1
DEF wSFX2Work EQU $dea2
DEF wSFX3Work EQU $dea3
DEF wMusicChannelFreqs EQU $dea4
DEF wMusicVibratoCounters EQU $deb0
DEF wMusicPitchBend EQU $deb6
DEF wMusicPitchBendPlus1 EQU $deb7
DEF wMusicPitchBendPlus2 EQU $deb8
DEF wMusicPitchBendPlus3 EQU $deb9
DEF wMusicPitchBendPlus4 EQU $deba
DEF wMusicPitchBendPlus5 EQU $debb
DEF wSFX1SlideWork EQU $debc
DEF wSFXSlideWork1 EQU $debd
DEF wSFXSlideWork2 EQU $debe
DEF wSFX3SlideWork EQU $debf
DEF wSFX1SlideFreq EQU $dec0
DEF wSFX1SlideFreqHi EQU $dec1
DEF wSFXSlideFreqB EQU $dec2
DEF wSFXSlideFreqBHi EQU $dec3
DEF wSFXSlideFreqC EQU $dec4
DEF wSFXSlideFreqCHi EQU $dec5
DEF wSFX1Priority EQU $dec6
DEF wSFX1Priority2 EQU $dec7
DEF wSFX2Priority EQU $dec8
DEF wSFX3Priority EQU $dec9
DEF wMusicID EQU $deca
DEF wPrevMusicID EQU $decb
DEF wSquare2SFXLocked EQU $decd
DEF wMusicActive EQU $dece
DEF wMusicHurry EQU $ded0
DEF wPausedMusic EQU $ded1
DEF wMusicSquareNoteOn EQU $ded2
DEF wSFXCycleCounter EQU $ded3
DEF wMusicAfterJingle EQU $ded5
DEF wSoundResetByte1 EQU $ded6
DEF wSoundResetByte2 EQU $ded7
DEF wSoundResetByte3 EQU $ded8
DEF wMusicWaveEffect2 EQU $ded9
DEF wMusicWaveEffect2Step EQU $deda
DEF wSoundResetByte4 EQU $dedc
DEF wSFX1StartByte EQU $dee2
DEF wSoundResetByte5 EQU $dee3
DEF wSoundResetByte6 EQU $dee4
DEF wSFX3ResetByte EQU $dee5
DEF wWaveReloadPending EQU $dee7
DEF wVRAMBufferSize EQU $df00
DEF wVRAMBuffer EQU $df01
DEF wVRAMBufferPlus1 EQU $df02
DEF wVRAMBufferPlus3 EQU $df04
DEF wVRAMBufferPlus4 EQU $df05
DEF wVRAMBufferPlus5 EQU $df06
DEF wVRAMBufferPlus6 EQU $df07
DEF wVRAMBufferPlus8 EQU $df09
DEF wVRAMBufferPlus9 EQU $df0a
DEF wVRAMBufferPlus10 EQU $df0b
DEF wVRAMBufferPlus11 EQU $df0c
DEF wVRAMBufferPlus12 EQU $df0d
DEF wVRAMBufferPlus15 EQU $df10
DEF wVRAMBufferPlus16 EQU $df11
DEF wVRAMBufferPlus17 EQU $df12
DEF wVRAMBufferPlus18 EQU $df13
DEF wVRAMBufferPlus19 EQU $df14
DEF wVRAMBufferPlus21 EQU $df16
DEF wVRAMBufferPlus22 EQU $df17
DEF wVRAMBufferPlus23 EQU $df18
DEF wVRAMBufferPlus24 EQU $df19
DEF wVRAMBufferPlus25 EQU $df1a
DEF wVRAMBufferPlus26 EQU $df1b
DEF wVRAMBufferPlus27 EQU $df1c
DEF wVRAMBufferPlus28 EQU $df1d
DEF wVRAMBufferPlus29 EQU $df1e
DEF wVRAMBufferPlus30 EQU $df1f
DEF wVRAMBufferPlus31 EQU $df20
DEF wVRAMBufferPlus33 EQU $df22
DEF wVRAMBufferPlus35 EQU $df24
DEF wVRAMBufferPlus42 EQU $df2b
DEF wVRAMBufferPlus46 EQU $df2f
DEF wVRAMBufferPlus47 EQU $df30
DEF wVRAMBufferPlus52 EQU $df35
DEF wVRAMBufferPlus57 EQU $df3a
DEF wVRAMBufferPlus63 EQU $df40
DEF wVRAMBufferPlus79 EQU $df50
DEF wVRAMBufferPlus95 EQU $df60
DEF wVRAMBufferPlus111 EQU $df70
DEF wBGPalettes EQU $df80
DEF wBGPal0Color1 EQU $df82
DEF wBGPal1Color1 EQU $df8a
DEF wBGPal1Color1Hi EQU $df8b
DEF wBGPal2Color1 EQU $df92
DEF wBGPal2Color1Hi EQU $df93
DEF wBGPal2Color2 EQU $df94
DEF wBGPal2Color2Hi EQU $df95
DEF wBGPal2Color3 EQU $df96
DEF wBGPal2Color3Hi EQU $df97
DEF wBGPal4Color2 EQU $dfa4
DEF wBGPal5Color2 EQU $dfac
DEF wBGPal6Color2 EQU $dfb4
DEF wObjPalettes EQU $dfc0
DEF wObjPal0Color1 EQU $dfc2
DEF wObjPal3Color0 EQU $dfd8
DEF wObjPal3Color0Hi EQU $dfd9
DEF wObjPal3Color1 EQU $dfda
DEF wObjPal3Color1Hi EQU $dfdb
DEF wObjPal3Color2 EQU $dfdc
DEF wObjPal3Color2Hi EQU $dfdd
DEF wObjPal3Color3 EQU $dfde
DEF wObjPal3Color3Hi EQU $dfdf
DEF wObjPal4Color1 EQU $dfe2
DEF wObjPal4Color1Hi EQU $dfe3
DEF wObjPal4Color2 EQU $dfe4
DEF wObjPal4Color2Hi EQU $dfe5
DEF wObjPal4Color3 EQU $dfe6
DEF wObjPal4Color3Hi EQU $dfe7
DEF hJoypadHeld EQU $ff8b
DEF hJoypadPressed EQU $ff8c
DEF hVBlankFlag EQU $ff91
DEF hSavedIE EQU $ff92
DEF hIECopy EQU $ff93
DEF hTemp0 EQU $ff97
DEF hTemp1 EQU $ff98
DEF hTemp2 EQU $ff99
DEF hTemp3 EQU $ff9a
DEF hTemp4 EQU $ff9b
DEF hTemp5 EQU $ff9c
DEF hTemp6 EQU $ff9d
DEF hTemp7 EQU $ff9e
DEF hTemp8 EQU $ff9f
DEF hTemp9 EQU $ffa0
DEF hTemp10 EQU $ffa1
DEF hObjectScreen EQU $ffa2
DEF hTemp12 EQU $ffa3
DEF hTemp13 EQU $ffa4
DEF hTemp14 EQU $ffa5
DEF hTemp15 EQU $ffa6
DEF hPlayerX EQU $ffa7
DEF hPlayerXHi EQU $ffa8
DEF hPlayerY EQU $ffa9
DEF hPlayerYHi EQU $ffaa
DEF hPlayerXSpeed EQU $ffab
DEF hPlayerYSpeed EQU $ffac
DEF hPlayerXFraction EQU $ffad
DEF hPlayerYFraction EQU $ffae
DEF hTileDMASource EQU $ffaf
DEF hTileDMASourceHi EQU $ffb0
DEF hSoundInitMarker EQU $ffb4
DEF hGameState EQU $ffb5
DEF hGameSubState EQU $ffb6
DEF hFrameCounter EQU $ffb7
DEF hCameraX EQU $ffb8
DEF hCameraXHi EQU $ffb9
DEF hCameraY EQU $ffba
DEF hCameraYHi EQU $ffbb
DEF hRandom EQU $ffbc
DEF hROMBank EQU $ffbe
DEF hFarCallReturnBank EQU $ffbf
DEF hPalettesDirty EQU $ffc0
DEF hOAMIndex EQU $ffc1
DEF hAreaFlags EQU $ffc2
DEF hClearedOnReset EQU $ffc3
DEF hLastScrollPos EQU $ffc4
DEF hLastScrollPosLo EQU $ffc5
DEF hMapColumnX EQU $ffc7
DEF hMapColumnHalf EQU $ffc8
DEF hAreaStartScreen EQU $ffc9
DEF hAreaStartScreen2 EQU $ffca
DEF hAreaStartMarker EQU $ffcb
DEF hSFX1Request EQU $fff2
DEF hSFX2Request EQU $fff3
DEF hSFX3Request EQU $fff4
; RAM only JP, JP1 has
DEF sSaveFileHideMetatile3F EQU $a10f
DEF sBooCourseTimeLeft EQU $a422
DEF wShadowOAM11 EQU $c02c
DEF wShadowOAM11X EQU $c02d
DEF wShadowOAM11Tile EQU $c02e
DEF wShadowOAM11Attr EQU $c02f
DEF wChallengeRedCoinTotal EQU $c199
DEF wAlbumPictureUnseen EQU $c1b5
DEF wRankingReturnMode EQU $c35d
DEF wBooCourseTimeLeft EQU $c3e8
DEF wPlayerAirborneCached EQU $c3fd
DEF wPlayerOnSpring EQU $c3fe
DEF wVsRecord2YFraction EQU $c59c
DEF wVsRecord2XSubpixel EQU $c5d9
DEF wVsRecord2YSubpixel EQU $c5dc
DEF wIRRecvBufferPlus150 EQU $d94e
DEF wIRRecvBufferPlus160 EQU $d958
DEF wRankingEraseDialogTiles EQU $d970
DEF wIRSendBufferPlus150 EQU $d9f8
DEF wIRSendBufferPlus160 EQU $da02
DEF wCalendarMemoSavedStamp EQU $da97
DEF wCalendarMemoNewEntry EQU $da98
DEF wVRAMBufferPlus14 EQU $df0f
DEF wVRAMBufferPlus49 EQU $df32
DEF wVRAMBufferPlus51 EQU $df34
DEF wBGPal1 EQU $df88
ELSE
SECTION "SRAM", SRAM[$a000]

	ds 256
sSaveFileLevel:: ; a100
	ds 1
sSaveFileQuest:: ; a101
	ds 1
sSaveFileScore:: ; a102
	ds 1
sSaveFileScore2:: ; a103
	ds 1
sSaveFileScore3:: ; a104
	ds 1
sSaveFileCoins:: ; a105
	ds 1
sSaveFileLives:: ; a106
	ds 1
sSaveFileCompletion:: ; a107
	ds 1
sSaveFileQuest2Level:: ; a108
	ds 1
sSaveFileFurthestScreen:: ; a109
	ds 1
sSaveFileSpawners:: ; a10a
	ds 1
sSaveFileSpawnerState:: ; a10b
	ds 4
sSaveFileBig:: ; a10f
	ds 1
sSaveFileFire:: ; a110
	ds 1
sSaveFileClearedLevels:: ; a111
	ds 4
sSaveFileHighScore:: ; a115
	ds 3
sSaveFileValid:: ; a118
	ds 1
sSaveFileChecksum:: ; a119
	ds 39
sSaveFile2:: ; a140
	ds 64
sSaveFile3:: ; a180
	ds 64
sSaveFile4:: ; a1c0
	ds 64
sRankingNames:: ; a200
	ds 1
sRankingNamesPlus1:: ; a201
	ds 119
sRankingScores:: ; a278
	ds 30
sRankingLevels:: ; a296
	ds 10
sRankingQuests:: ; a2a0
	ds 10
sRankingValid:: ; a2aa
	ds 1
sRankingChecksum:: ; a2ab
	ds 2
sChallengeBestScores:: ; a2ad
	ds 96
sChallengeRedCoins:: ; a30d
	ds 32
sChallengeEggs:: ; a32d
	ds 32
sChallengeScoreGoals:: ; a34d
	ds 32
sChallengeValid:: ; a36d
	ds 1
sChallengeChecksum:: ; a36e
	ds 2
sChallengeOpenLevels:: ; a370
	ds 11
sUnlockedModes:: ; a37b
	ds 1
sAlbumUnlocked:: ; a37c
	ds 8
sCalendarEntries:: ; a384
	ds 58
sGlobalValid:: ; a3be
	ds 1
sCustomOpening:: ; a3bf
	ds 1
sGlobalChecksum:: ; a3c0
	ds 2
sLinkErrorDump:: ; a3c2
	ds 48
sBooRecordGoalX:: ; a3f2
	ds 16
sBooRecordTimes:: ; a402
	ds 16
sBooLevels:: ; a412
	ds 16
sBooRecordsValid:: ; a422
	ds 1
sBooRecordsChecksum:: ; a423
	ds 2
sMessageSlots:: ; a425
	ds 2484
sAlbumPageMessages:: ; add9
	ds 756
sCalendarMessages:: ; b0cd
	ds 1512
sMessageSlotsInitialized:: ; b6b5
	ds 2
sCalendarStamps:: ; b6b7
	ds 14
sSignature:: ; b6c5

SECTION "WRAM0", WRAM0[$c000]

wShadowOAM:: ; c000
	ds 1
wShadowOAM0X:: ; c001
	ds 1
wShadowOAM0Tile:: ; c002
	ds 1
wShadowOAM0Attr:: ; c003
	ds 1
wShadowOAM1:: ; c004
	ds 1
wShadowOAM1X:: ; c005
	ds 1
wShadowOAM1Tile:: ; c006
	ds 1
wShadowOAM1Attr:: ; c007
	ds 1
wShadowOAM2:: ; c008
	ds 1
wShadowOAM2X:: ; c009
	ds 1
wShadowOAM2Tile:: ; c00a
	ds 1
wShadowOAM2Attr:: ; c00b
	ds 1
wShadowOAM3:: ; c00c
	ds 1
wShadowOAM3X:: ; c00d
	ds 1
wShadowOAM3Tile:: ; c00e
	ds 1
wShadowOAM3Attr:: ; c00f
	ds 1
wShadowOAM4:: ; c010
	ds 1
wShadowOAM4X:: ; c011
	ds 1
wShadowOAM4Tile:: ; c012
	ds 1
wShadowOAM4Attr:: ; c013
	ds 1
wShadowOAM5:: ; c014
	ds 1
wShadowOAM5X:: ; c015
	ds 1
wShadowOAM5Tile:: ; c016
	ds 1
wShadowOAM5Attr:: ; c017
	ds 1
wShadowOAM6:: ; c018
	ds 1
wShadowOAM6X:: ; c019
	ds 1
wShadowOAM6Tile:: ; c01a
	ds 1
wShadowOAM6Attr:: ; c01b
	ds 1
wShadowOAM7:: ; c01c
	ds 1
wShadowOAM7X:: ; c01d
	ds 1
wShadowOAM7Tile:: ; c01e
	ds 1
wShadowOAM7Attr:: ; c01f
	ds 1
wShadowOAM8:: ; c020
	ds 1
wShadowOAM8X:: ; c021
	ds 1
wShadowOAM8Tile:: ; c022
	ds 1
wShadowOAM8Attr:: ; c023
	ds 1
wShadowOAM9:: ; c024
	ds 1
wShadowOAM9X:: ; c025
	ds 1
wShadowOAM9Tile:: ; c026
	ds 1
wShadowOAM9Attr:: ; c027
	ds 1
wShadowOAM10:: ; c028
	ds 1
wShadowOAM10X:: ; c029
	ds 1
wShadowOAM10Tile:: ; c02a
	ds 1
wShadowOAM10Attr:: ; c02b
	ds 5
wShadowOAM12:: ; c030
	ds 8
wShadowOAM14:: ; c038
	ds 8
wShadowOAM16:: ; c040
	ds 4
wShadowOAM17:: ; c044
	ds 4
wShadowOAM18:: ; c048
	ds 4
wShadowOAM19:: ; c04c
	ds 4
wShadowOAM20:: ; c050
	ds 4
wShadowOAM21:: ; c054
	ds 4
wShadowOAM22:: ; c058
	ds 4
wShadowOAM23:: ; c05c
	ds 4
wShadowOAM24:: ; c060
	ds 1
wShadowOAM24X:: ; c061
	ds 2
wShadowOAM24Attr:: ; c063
	ds 1
wShadowOAM25:: ; c064
	ds 1
wShadowOAM25X:: ; c065
	ds 2
wShadowOAM25Attr:: ; c067
	ds 1
wShadowOAM26:: ; c068
	ds 4
wShadowOAM27:: ; c06c
	ds 4
wShadowOAM28:: ; c070
	ds 80
wNotCGB:: ; c0c0
	ds 1
wVBlankMode:: ; c0c1
	ds 1
wClearedOnReset:: ; c0c2
	ds 1
wVsRoundFlag:: ; c0c3
	ds 1
wHUDSplitScroll:: ; c0c4
	ds 60
wHUDTiles:: ; c100
	ds 1
wHUDScoreTiles:: ; c101
	ds 1
wHUDTile02:: ; c102
	ds 1
wHUDTile03:: ; c103
	ds 1
wHUDTile04:: ; c104
	ds 1
wHUDTile05:: ; c105
	ds 1
wHUDTile06:: ; c106
	ds 1
wHUDVsCoinTiles:: ; c107
	ds 1
wHUDTile08:: ; c108
	ds 1
wHUDRedCoinTiles:: ; c109
	ds 1
wHUDTile0A:: ; c10a
	ds 1
wHUDCoinTiles:: ; c10b
	ds 1
wHUDTile0C:: ; c10c
	ds 1
wHUDTile0D:: ; c10d
	ds 1
wHUDYoshiEggTile:: ; c10e
	ds 1
wHUDTile0F:: ; c10f
	ds 1
wHUDTile10:: ; c110
	ds 1
wHUDTimeTiles:: ; c111
	ds 1
wHUDTile12:: ; c112
	ds 1
wHUDTile13:: ; c113
	ds 13
wMapColumnTiles:: ; c120
	ds 16
wMapColumnTilesPlus16:: ; c130
	ds 48
wLostLevels:: ; c160
	ds 1
wAreaLastScreen:: ; c161
	ds 1
wArea:: ; c162
	ds 1
wLevel:: ; c163
	ds 1
wStateTimer:: ; c164
	ds 1
wStateTimerHi:: ; c165
	ds 1
wSecondQuest:: ; c166
	ds 1
wDebugPowerUp:: ; c167
	ds 1
wScreenStep:: ; c168
	ds 1
wFileQuestsBeaten:: ; c169
	ds 1
wFileSecondQuestBest:: ; c16a
	ds 1
wSaveFile:: ; c16b
	ds 1
wVsWinCountStep:: ; c16c
	ds 1
wFileHighScore:: ; c16d
	ds 1
wFileHighScoreMid:: ; c16e
	ds 1
wFileHighScoreHi:: ; c16f
	ds 1
wHUDHideTime:: ; c170
	ds 1
wVRAMStripList:: ; c171
	ds 1
wVBlankJob:: ; c172
	ds 2
wObjectsFrozen:: ; c174
	ds 1
wPlayfieldSCX:: ; c175
	ds 1
wPlayfieldSCY:: ; c176
	ds 1
wWindowX:: ; c177
	ds 1
wWindowY:: ; c178
	ds 1
wObjPalettesDirty:: ; c179
	ds 1
wScore:: ; c17a
	ds 1
wScoreMid:: ; c17b
	ds 1
wScoreHi:: ; c17c
	ds 1
wTime:: ; c17d
	ds 1
wTimeHi:: ; c17e
	ds 1
wLives:: ; c17f
	ds 1
wTimerFrames:: ; c180
	ds 1
wTimerRunning:: ; c181
	ds 1
wCarriedSpawners:: ; c182
	ds 1
wLakituArea:: ; c183
	ds 1
wBulletBillSpawnArea:: ; c184
	ds 1
wFlyingCheepSpawnArea:: ; c185
	ds 1
wCheepCheepSpawnArea:: ; c186
	ds 1
wTitleClearFlag:: ; c187
	ds 1
wRedCoinCount:: ; c188
	ds 1
wChallengeRedCoins:: ; c189
	ds 1
wChallengeBestScore:: ; c18a
	ds 1
wChallengeBestScoreMid:: ; c18b
	ds 1
wChallengeBestScoreHi:: ; c18c
	ds 1
wChallengeScoreGoalMet:: ; c18d
	ds 1
wChallengeOpenLevels:: ; c18e
	ds 1
wChallengeOpenLevels2:: ; c18f
	ds 1
wChallengeOpenLevels3:: ; c190
	ds 1
wChallengeOpenLevels4:: ; c191
	ds 1
wUnlockedModes:: ; c192
	ds 1
wYoshiEggFound:: ; c193
	ds 1
wChallengeHasEgg:: ; c194
	ds 1
wDebugOpenAllLevels:: ; c195
	ds 1
wChallengeResultsStep:: ; c196
	ds 1
wNewChallengeGoals:: ; c197
	ds 1
wChallengeRedCoinLevels:: ; c198
	ds 4
wChallengeScoreLevels:: ; c19c
	ds 1
wChallengeEggLevels:: ; c19d
	ds 1
wChallengeScoreTarget:: ; c19e
	ds 1
wChallengeScoreTargetMid:: ; c19f
	ds 1
wChallengeScoreTargetHi:: ; c1a0
	ds 1
wChallengeTotalScore:: ; c1a1
	ds 1
wChallengeTotalScoreMid:: ; c1a2
	ds 1
wChallengeTotalScoreHi:: ; c1a3
	ds 1
wChallengeShownTotal:: ; c1a4
	ds 1
wChallengeShownTotalMid:: ; c1a5
	ds 1
wChallengeShownTotalHi:: ; c1a6
	ds 1
wChallengeTotalCountUp:: ; c1a7
	ds 1
wGameMode:: ; c1a8
	ds 1
wClearedLevels:: ; c1a9
	ds 1
wClearedLevels2:: ; c1aa
	ds 1
wClearedLevels3:: ; c1ab
	ds 1
wClearedLevels4:: ; c1ac
	ds 1
wFadeTimer:: ; c1ad
	ds 1
wFadeColourOffset:: ; c1ae
	ds 1
wPausedPlayerFire:: ; c1af
	ds 1
wEndingType:: ; c1b0
	ds 1
wSoftResetRequest:: ; c1b1
	ds 1
wFortuneExtraLives:: ; c1b2
	ds 1
wHideMetatile3F:: ; c1b3
	ds 1
wTitleDemoIndex:: ; c1b4
	ds 1
wCopyEraseChoice:: ; c1b5
	ds 1
wFileConfirmChoice:: ; c1b6
	ds 1
wWorldMapCastleCleared:: ; c1b7
	ds 1
wWorldMapMarkerArrived:: ; c1b8
	ds 1
wWorldMapMarkerY:: ; c1b9
	ds 1
wWorldMapMarkerX:: ; c1ba
	ds 1
wWorldMapMarkerYSpeed:: ; c1bb
	ds 2
wWorldMapMarkerTargetY:: ; c1bd
	ds 1
wWorldMapMarkerTargetX:: ; c1be
	ds 1
wWorldMapPathIndex:: ; c1bf
	ds 1
wWorldMapMarkerFlip:: ; c1c0
	ds 1
wPlayerState:: ; c1c1
	ds 1
wPlayerAnimFrame:: ; c1c2
	ds 1
wPlayerFacing:: ; c1c3
	ds 1
wPlayerAnimTimer:: ; c1c4
	ds 1
wPlayerBig:: ; c1c5
	ds 1
wPlayerAnimIndex:: ; c1c6
	ds 1
wJumpHoldTimer:: ; c1c7
	ds 1
wPlayerInputPressed:: ; c1c8
	ds 1
wPlayerClearedVar1:: ; c1c9
	ds 1
wPlayerX:: ; c1ca
	ds 1
wPlayerXHi:: ; c1cb
	ds 1
wPlayerY:: ; c1cc
	ds 1
wPlayerYHi:: ; c1cd
	ds 1
wPlayerFire:: ; c1ce
	ds 1
wPlayerDeathTimer:: ; c1cf
	ds 1
wPlayerClearedVar2:: ; c1d0
	ds 1
wPlayerStateTimer:: ; c1d1
	ds 2
wPlayerSubState:: ; c1d3
	ds 1
wPowerUpAnimStep:: ; c1d4
	ds 1
wPlayerBlinkTimer:: ; c1d5
	ds 1
wPlayerDX:: ; c1d6
	ds 1
wPlayerDY:: ; c1d7
	ds 1
wPlayerOnGround:: ; c1d8
	ds 1
wPlayerSavedState:: ; c1d9
	ds 1
wStarTimer:: ; c1da
	ds 1
wStarTimerHi:: ; c1db
	ds 1
wStarPaletteStep:: ; c1dc
	ds 1
wPlayerDucking:: ; c1dd
	ds 1
wPointsChain:: ; c1de
	ds 2
wPlayerClearedVar3:: ; c1e0
	ds 1
wPipeTargetPos:: ; c1e1
	ds 1
wPipeTargetPosHi:: ; c1e2
	ds 1
wPlayerBehindBG:: ; c1e3
	ds 1
wPlayerOnVine:: ; c1e4
	ds 1
wVineHopInput:: ; c1e5
	ds 1
wFallExitsArea:: ; c1e6
	ds 1
wCameraShiftMode:: ; c1e7
	ds 1
wCameraShifted:: ; c1e8
	ds 1
wCameraLookBackMode:: ; c1e9
	ds 1
wCameraLookBackFacing:: ; c1ea
	ds 1
wCameraScrollLeftX:: ; c1eb
	ds 1
wCameraSlowScrollTimer:: ; c1ec
	ds 1
wCameraMaxX:: ; c1ed
	ds 1
wCameraMaxXHi:: ; c1ee
	ds 1
wFurthestScreen:: ; c1ef
	ds 1
wJumpStartXSpeed:: ; c1f0
	ds 2
wCoins:: ; c1f2
	ds 1
wPlayerLocked:: ; c1f3
	ds 1
wCameraLookBackTimer:: ; c1f4
	ds 1
wWaterCurrentXSpeed:: ; c1f5
	ds 1
wWaterCurrentYSpeed:: ; c1f6
	ds 1
wThrowPoseTimer:: ; c1f7
	ds 1
wPendingCoins:: ; c1f8
	ds 1
wCoinPayoutTimer:: ; c1f9
	ds 1
wCameraNoScrollUp:: ; c1fa
	ds 1
wPlayerApexTimer:: ; c1fb
	ds 1
wPlayerApexTimerHi:: ; c1fc
	ds 1
wPlayerXSpeedSub:: ; c1fd
	ds 1
wRunHoldTimer:: ; c1fe
	ds 1
wPlayerSpeedAbs:: ; c1ff
	ds 1
wPlayerYSpeedSub:: ; c200
	ds 1
wJumpStartY:: ; c201
	ds 1
wJumpStartYHi:: ; c202
	ds 1
wPlayerGravity:: ; c203
	ds 1
wPlayerGravityHi:: ; c204
	ds 1
wPlayerFallGravity:: ; c205
	ds 1
wPlayerFallGravityHi:: ; c206
	ds 1
wPlayerSkidding:: ; c207
	ds 1
wSkidSoundTimer:: ; c208
	ds 1
wPowerUpAnimFrame:: ; c209
	ds 1
wSkidDirection:: ; c20a
	ds 1
wFlagpoleTimer:: ; c20b
	ds 1
wFlagpoleTimerHi:: ; c20c
	ds 1
wAirBubbleTimer:: ; c20d
	ds 2
wBlockContacts:: ; c20f
	ds 1
wBumpBlockContacts:: ; c210
	ds 1
wBrickContacts:: ; c211
	ds 1
wCoinContacts:: ; c212
	ds 1
wSidePipeContacts:: ; c213
	ds 1
wCastleEndContacts:: ; c214
	ds 1
wHiddenBlockContacts:: ; c215
	ds 1
wCoinBlockContacts:: ; c216
	ds 1
wPipeTopLeftContacts:: ; c217
	ds 1
wPipeTopRightContacts:: ; c218
	ds 1
wRedCoinContacts:: ; c219
	ds 1
wTenCoinBlockContacts:: ; c21a
	ds 1
wToggleSwitchContacts:: ; c21b
	ds 1
wHurtContacts:: ; c21c
	ds 1
wBump81Contacts:: ; c21d
	ds 1
wFlipSwitchContacts:: ; c21e
	ds 1
wSpringBlockContacts:: ; c21f
	ds 1
wSpringContacts:: ; c220
	ds 1
wTestPointX:: ; c221
	ds 8
wTestPointXHi:: ; c229
	ds 8
wTestPointY:: ; c231
	ds 8
wTestPointXOffsets:: ; c239
	ds 1
wTestPointXOffsetsHi:: ; c23a
	ds 1
wTestPointYOffsets:: ; c23b
	ds 1
wTestPointYOffsetsHi:: ; c23c
	ds 1
wTestPointCount:: ; c23d
	ds 1
wTestPointBlocks:: ; c23e
	ds 8
wTestPointBlockAddrs:: ; c246
	ds 16
wTestPointBlockBanks:: ; c256
	ds 8
wPlayerInput:: ; c25e
	ds 1
wCameraLook:: ; c25f
	ds 1
wCameraScrollUpLeft:: ; c260
	ds 1
wCameraLookAux1:: ; c261
	ds 1
wCameraLookAux2:: ; c262
	ds 1
wCameraLookAux3:: ; c263
	ds 1
wCastleCameraFree:: ; c264
	ds 1
wCastleEndX:: ; c265
	ds 1
wCastleEndXHi:: ; c266
	ds 1
wCastleEndY:: ; c267
	ds 1
wBowserCastleEndAnim:: ; c268
	ds 1
wCastleEndTimer:: ; c269
	ds 1
wBridgeTilesRemoved:: ; c26a
	ds 1
wPlayerOnLift:: ; c26b
	ds 1
wMultiCoinTimers:: ; c26c
	ds 1
wMultiCoinTimersHi:: ; c26d
	ds 1
wMultiCoinTimersPlus2:: ; c26e
	ds 1
wMultiCoinTimersPlus3:: ; c26f
	ds 1
wMultiCoinTimersPlus4:: ; c270
	ds 1
wMultiCoinTimersPlus5:: ; c271
	ds 1
wMultiCoinBlockAddrs:: ; c272
	ds 1
wMultiCoinBlockAddrsHi:: ; c273
	ds 1
wMultiCoinBlockAddrsPlus2:: ; c274
	ds 1
wMultiCoinBlockAddrsPlus3:: ; c275
	ds 1
wMultiCoinBlockAddrsPlus4:: ; c276
	ds 1
wMultiCoinBlockAddrsPlus5:: ; c277
	ds 1
wMultiCoinCounts:: ; c278
	ds 1
wMultiCoinCounts1:: ; c279
	ds 1
wMultiCoinCounts2:: ; c27a
	ds 1
wSavedCameraX:: ; c27b
	ds 1
wSavedCameraXHi:: ; c27c
	ds 1
wSavedCameraY:: ; c27d
	ds 1
wSavedCameraYHi:: ; c27e
	ds 1
wFireworkIndex:: ; c27f
	ds 1
wFireworksLeft:: ; c280
	ds 1
wFireworkDelay:: ; c281
	ds 1
wCameraYAltFollow:: ; c282
	ds 1
wChallengeMode:: ; c283
	ds 1
wFileStartDelay:: ; c284
	ds 1
wFailScreenTimer:: ; c285
	ds 1
wFailScreenTimerHi:: ; c286
	ds 1
wPipeIntroShown:: ; c287
	ds 1
wPipeIntroShownPlus1:: ; c288
	ds 1
wPipeIntroShownPlus2:: ; c289
	ds 1
wPipeIntroShownPlus3:: ; c28a
	ds 1
wSoundResetRequest:: ; c28b
	ds 1
wGameInitUnused:: ; c28c
	ds 1
wCameraPan:: ; c28d
	ds 1
wLostLifeFlag:: ; c28e
	ds 1
wNameEntryCursor:: ; c28f
	ds 1
wNameEntryCharPos:: ; c290
	ds 1
wNameEntryName:: ; c291
	ds 12
wNameEntryList:: ; c29d
	ds 12
wNameEntryList1:: ; c2a9
	ds 121
wPauseMenuCursor:: ; c322
	ds 1
wPauseMenuUnused:: ; c323
	ds 1
wNameEntryColour:: ; c324
	ds 1
wNameEntryListIndex:: ; c325
	ds 1
wMenuScreenTimer:: ; c326
	ds 1
wRankingRowBuffer:: ; c327
	ds 40
wNumberString:: ; c34f
	ds 2
wNumberStringPlus2:: ; c351
	ds 5
wRankingPlace:: ; c356
	ds 1
wRankingDrawPlace:: ; c357
	ds 1
wFileLevelSelect:: ; c358
	ds 1
wFileLevelChoice:: ; c359
	ds 1
wValidSaveFiles:: ; c35a
	ds 1
wContinueChoice:: ; c35b
	ds 1
wChallengeMenuLevel:: ; c35c
	ds 1
wChallengeMeterShown:: ; c35d
	ds 1
wMenuRepeatDelay:: ; c35e
	ds 1
wMenuRepeatTimer:: ; c35f
	ds 1
wBooResetDialogStep:: ; c360
	ds 1
wBooResetDialogChoice:: ; c361
	ds 1
wGameBeaten:: ; c362
	ds 1
wPlayerSpriteSet:: ; c363
	ds 1
wBank1TileDMASrc:: ; c364
	ds 1
wBank1TileDMASrcHi:: ; c365
	ds 1
wVsCurrentPlayer:: ; c366
	ds 1
wVsRaceUnused1:: ; c367
	ds 1
wVsRaceUnused2:: ; c368
	ds 1
wPlayerSpriteSlot:: ; c369
	ds 1
wVsOutcome:: ; c36a
	ds 1
wVsCourse:: ; c36b
	ds 1
wVsPowerUp1:: ; c36c
	ds 1
wVsPowerUp2:: ; c36d
	ds 2
wAreaMusic:: ; c36f
	ds 1
wRumbleStrength:: ; c370
	ds 1
wRumbleTime:: ; c371
	ds 1
wRumbleTimeHi:: ; c372
	ds 1
wRumblePhase:: ; c373
	ds 1
wRumbleMotorOn:: ; c374
	ds 1
wToggleBlockState:: ; c375
	ds 1
wAnimTiles8800Pending:: ; c376
	ds 1
wAnimTiles8800Src:: ; c377
	ds 1
wAnimTiles8800SrcHi:: ; c378
	ds 1
wAnimTiles9380Pending:: ; c379
	ds 1
wAnimTiles9380Src:: ; c37a
	ds 1
wAnimTiles9380SrcHi:: ; c37b
	ds 1
wAnimTiles9380Frame:: ; c37c
	ds 1
wAnimTiles93F0Pending:: ; c37d
	ds 1
wAnimTiles93F0Src:: ; c37e
	ds 1
wAnimTiles93F0SrcHi:: ; c37f
	ds 1
wAnimTiles93F0Frame:: ; c380
	ds 1
wRumbleOff:: ; c381
	ds 2
wPlayerCharacter:: ; c383
	ds 1
wFlipTimerDelay:: ; c384
	ds 1
wFlipTimerPhase:: ; c385
	ds 1
wFlipTimerTileSrc:: ; c386
	ds 1
wFlipTimerTileSrcHi:: ; c387
	ds 1
wFlipTimerTilePending:: ; c388
	ds 1
wVsCountUpDelay:: ; c389
	ds 1
wVsCountUpTarget:: ; c38a
	ds 1
wVsCountUpShown:: ; c38b
	ds 1
wVsCountUpBeepTimer:: ; c38c
	ds 1
wRaceStarted:: ; c38d
	ds 1
wVsCourseSelectUnused:: ; c38e
	ds 1
wVsWinsP1:: ; c38f
	ds 1
wVsWinsP2:: ; c390
	ds 1
wVsDraws:: ; c391
	ds 1
wVsTalliesUnused:: ; c392
	ds 16
wVsCourseFlags:: ; c3a2
	ds 1
wCourseCursorFrame:: ; c3a3
	ds 1
wCourseCursorTimer:: ; c3a4
	ds 1
wAreaCoinCount:: ; c3a5
	ds 1
wVsShakeActive:: ; c3a6
	ds 1
wVsShakeCounter:: ; c3a7
	ds 1
wCyclePalStep:: ; c3a8
	ds 1
wCyclePalDelay:: ; c3a9
	ds 1
wCyclePalPending:: ; c3aa
	ds 1
wBalanceLiftCounter:: ; c3ab
	ds 1
wBooRecordTime:: ; c3ac
	ds 1
wBooRecordTimeHi:: ; c3ad
	ds 1
wBooRaceTime:: ; c3ae
	ds 1
wBooRaceTimeHi:: ; c3af
	ds 1
wBooX:: ; c3b0
	ds 1
wBooXHi:: ; c3b1
	ds 1
wBooExtraSteps:: ; c3b2
	ds 1
wBooExtraStepsHi:: ; c3b3
	ds 1
wBooSpeed:: ; c3b4
	ds 1
wBooSpeedHi:: ; c3b5
	ds 1
wBooRecordGoalX:: ; c3b6
	ds 16
wBooRecordTimes:: ; c3c6
	ds 16
wBooLevels:: ; c3d6
	ds 16
wBooLastStretch:: ; c3e6
	ds 1
wVsLastWinner:: ; c3e7
	ds 1
wVsResultSide:: ; c3e8
	ds 1
wVsP1CameraMaxX:: ; c3e9
	ds 1
wVsP1CameraMaxXHi:: ; c3ea
	ds 1
wDemoInputIndex:: ; c3eb
	ds 2
wDemoRecordIndex:: ; c3ed
	ds 1
wDemoRecordIndexHi:: ; c3ee
	ds 1
wDemoLastInput:: ; c3ef
	ds 1
wDemoLastInput2:: ; c3f0
	ds 1
wSuperPlayersLevel:: ; c3f1
	ds 1
wCongratsScrollY:: ; c3f2
	ds 1
wCongratsLineIndex:: ; c3f3
	ds 1
wCongratsRowCountdown:: ; c3f4
	ds 1
wCongratsDestRow:: ; c3f5
	ds 1
wCongratsLineSrc:: ; c3f6
	ds 1
wCongratsLineSrcHi:: ; c3f7
	ds 1
wCongratsLineBank:: ; c3f8
	ds 1
wCongratsLineDest:: ; c3f9
	ds 1
wCongratsLineDestHi:: ; c3fa
	ds 1
wCongratsWait:: ; c3fb
	ds 1
wCongratsWaitHi:: ; c3fc
	ds 1
wScreenAnimTempA:: ; c3fd
	ds 1
wScreenAnimTempB:: ; c3fe
	ds 1
wScreenAnimTempC:: ; c3ff
	ds 1
wTitleUnused:: ; c400
	ds 1
wScreenCounter:: ; c401
	ds 1
wTitleAnimDelay:: ; c402
	ds 1
wTitleIntroDelayRounds:: ; c403
	ds 1
wTitleAnimFrame:: ; c404
	ds 3
wTitlePaletteSet:: ; c407
	ds 1
wTitlePaletteIndex:: ; c408
	ds 1
wTitlePaletteSetStep:: ; c409
	ds 1
wTitlePaletteIndexStep:: ; c40a
	ds 1
wTitleSplitDone:: ; c40b
	ds 1
wTitleFlashAll:: ; c40c
	ds 1
wScreenTimer2:: ; c40d
	ds 1
wTitleScrollX:: ; c40e
	ds 1
wScreenTimer:: ; c40f
	ds 1
wTitleScrollSplit:: ; c410
	ds 1
wScreenFlag:: ; c411
	ds 1
wTitleExitTimer:: ; c412
	ds 1
wMainMenuUnused:: ; c413
	ds 1
wCurrentObject:: ; c414
	ds 1
wCopyBank:: ; c415
	ds 1
wPopupReturnState:: ; c416
	ds 1
wPopupReturnSubState:: ; c417
	ds 1
wPopupChoice:: ; c418
	ds 1
wMessageEntryKeyRow:: ; c419
	ds 1
wMessageEntryKeyCol:: ; c41a
	ds 1
wMessageEntryTextLine:: ; c41b
	ds 1
wMessageEntryTextCol:: ; c41c
	ds 1
wToyBoxCursorRow:: ; c41d
	ds 1
wToyBoxCursorCol:: ; c41e
	ds 1
wMessageEntryCharset:: ; c41f
	ds 1
wMessageEntryKeyChar:: ; c420
	ds 1
wMessageEntryKeyFlags:: ; c421
	ds 1
wMessageEntryTextFull:: ; c422
	ds 1
wBGMapHDMARequest:: ; c423
	ds 1
wHDMARequest:: ; c424
	ds 1
wBGMapHDMASrc:: ; c425
	ds 1
wBGMapHDMASrcHi:: ; c426
	ds 1
wBGAttrHDMASrc:: ; c427
	ds 1
wBGAttrHDMASrcHi:: ; c428
	ds 1
wAlbumUnlocked:: ; c429
	ds 1
wAlbumUnlocked2:: ; c42a
	ds 1
wAlbumUnlocked3:: ; c42b
	ds 1
wAlbumUnlocked4:: ; c42c
	ds 1
wAlbumViewed:: ; c42d
	ds 1
wAlbumViewed2:: ; c42e
	ds 1
wAlbumViewed3:: ; c42f
	ds 1
wAlbumViewed4:: ; c430
	ds 1
wPopupSkipPrintFlag:: ; c431
	ds 1
wPopupContext:: ; c432
	ds 1
wPrintTilemapPtr:: ; c433
	ds 1
wPrintTilemapPtrHi:: ; c434
	ds 1
wPrintTilemapBank:: ; c435
	ds 1
wPrintTilesPtr:: ; c436
	ds 1
wPrintTilesPtrHi:: ; c437
	ds 1
wPrintTilesBank:: ; c438
	ds 1
wCalendarEntries:: ; c439
	ds 1
wCalendarEntriesYearLo:: ; c43a
	ds 1
wCalendarEntriesMonth:: ; c43b
	ds 1
wCalendarEntriesDay:: ; c43c
	ds 53
wMessageText:: ; c471
	ds 1
wMessageTextMarks:: ; c472
	ds 105
wMessageTextLastChar:: ; c4db
	ds 4
wMysteryRoomDesign:: ; c4df
	ds 1
wMysteryRoomItemKind:: ; c4e0
	ds 1
wPrintLastPageBands:: ; c4e1
	ds 1
wPrintLastPageBandsHi:: ; c4e2
	ds 1
wBannerCharIndex:: ; c4e3
	ds 1
wBannerColumnOffset:: ; c4e4
	ds 1
wBannerMessageLength:: ; c4e5
	ds 1
wFortuneSpriteY:: ; c4e6
	ds 1
wFortuneUnused:: ; c4e7
	ds 1
wFortuneHoldTimer:: ; c4e8
	ds 1
wMysteryRoomBlinkTimer:: ; c4e9
	ds 1
wMessageEntryRepeatTimer:: ; c4ea
	ds 1
wMessageEntryInput:: ; c4eb
	ds 1
wPopupWindowVariant:: ; c4ec
	ds 1
wHDMASrc:: ; c4ed
	ds 1
wHDMASrcHi:: ; c4ee
	ds 1
wHDMASrcBank:: ; c4ef
	ds 1
wHDMADest:: ; c4f0
	ds 1
wHDMADestHi:: ; c4f1
	ds 1
wHDMALength:: ; c4f2
	ds 2
wHDMAWRAMBank:: ; c4f4
	ds 1
wMelodyPlaying:: ; c4f5
	ds 1
wMelodyCharIndex:: ; c4f6
	ds 1
wMelodyNoteLength:: ; c4f7
	ds 1
wMelodyNoteTimer:: ; c4f8
	ds 1
wToyBoxMysteryRoomOpen:: ; c4f9
	ds 1
wToyBoxEggFound:: ; c4fa
	ds 1
wCustomOpening:: ; c4fb
	ds 2
wAlbumOverlayIndex:: ; c4fd
	ds 1
wFortuneSelectPreset:: ; c4fe
	ds 1
wMysteryRoomCursor:: ; c4ff
	ds 1
wMysteryRoomItem:: ; c500
	ds 1
wVsRecordX:: ; c501
	ds 1
wVsRecordXHi:: ; c502
	ds 1
wVsRecordY:: ; c503
	ds 1
wVsRecordYHi:: ; c504
	ds 1
wVsRecordXSpeed:: ; c505
	ds 1
wVsRecordYSpeed:: ; c506
	ds 1
wVsRecordXFraction:: ; c507
	ds 1
wVsRecordYFraction:: ; c508
	ds 1
wVsRecordState:: ; c509
	ds 1
wVsRecordAnimFrame:: ; c50a
	ds 1
wVsRecordFacing:: ; c50b
	ds 1
wVsRecordAnimTimer:: ; c50c
	ds 1
wVsRecordBig:: ; c50d
	ds 1
wVsRecordPrevAnimFrame:: ; c50e
	ds 1
wVsRecordJumpHoldTimer:: ; c50f
	ds 3
wVsRecordPlayerX:: ; c512
	ds 1
wVsRecordPlayerXHi:: ; c513
	ds 1
wVsRecordPlayerY:: ; c514
	ds 2
wVsRecordFire:: ; c516
	ds 1
wVsRecordDeathTimer:: ; c517
	ds 4
wVsRecordSubState:: ; c51b
	ds 1
wVsRecordTransformStep:: ; c51c
	ds 1
wVsRecordBlinkTimer:: ; c51d
	ds 2
wVsRecordDY:: ; c51f
	ds 1
wVsRecordOnGround:: ; c520
	ds 1
wVsRecordSavedState:: ; c521
	ds 1
wVsRecordStarTimer:: ; c522
	ds 1
wVsRecordStarTimerHi:: ; c523
	ds 2
wVsRecordDucking:: ; c525
	ds 10
wVsRecordCameraFlag:: ; c52f
	ds 6
wVsRecordCameraMaxX:: ; c535
	ds 1
wVsRecordCameraMaxXHi:: ; c536
	ds 2
wVsRecordJumpXSpeed:: ; c538
	ds 2
wVsRecordCoins:: ; c53a
	ds 1
wVsRecordGoalLock:: ; c53b
	ds 2
wVsRecordCurrentPush:: ; c53d
	ds 1
wVsRecordCurrentTimer:: ; c53e
	ds 2
wVsRecordPendingCoins:: ; c540
	ds 1
wVsRecordCoinDelay:: ; c541
	ds 1
wVsRecordLookFlag:: ; c542
	ds 3
wVsRecordXSubpixel:: ; c545
	ds 3
wVsRecordYSubpixel:: ; c548
	ds 1
wVsRecordJumpStartY:: ; c549
	ds 1
wVsRecordJumpStartYHi:: ; c54a
	ds 1
wVsRecordRiseGravity:: ; c54b
	ds 1
wVsRecordRiseGravityHi:: ; c54c
	ds 1
wVsRecordFallGravity:: ; c54d
	ds 1
wVsRecordFallGravityHi:: ; c54e
	ds 3
wVsRecordSavedAnimFrame:: ; c551
	ds 48
wVsRecord2X:: ; c581
	ds 1
wVsRecord2XHi:: ; c582
	ds 1
wVsRecord2Y:: ; c583
	ds 1
wVsRecord2YHi:: ; c584
	ds 1
wVsRecord2XSpeed:: ; c585
	ds 1
wVsRecord2YSpeed:: ; c586
	ds 3
wVsRecord2State:: ; c589
	ds 1
wVsRecord2AnimFrame:: ; c58a
	ds 1
wVsRecord2Facing:: ; c58b
	ds 2
wVsRecord2Big:: ; c58d
	ds 9
wVsRecord2Fire:: ; c596
	ds 1
wVsRecord2DeathTimer:: ; c597
	ds 30
wVsRecord2CameraMaxX:: ; c5b5
	ds 5
wVsRecord2Coins:: ; c5ba
	ds 1
wVsRecord2GoalLock:: ; c5bb
	ds 2
wVsRecord2CurrentPush:: ; c5bd
	ds 1
wVsRecord2CurrentTimer:: ; c5be
	ds 1349
wPrinterState:: ; cb03
	ds 1
wPrinterUnused:: ; cb04
	ds 1
wPrinterStatus:: ; cb05
	ds 1
wPrinterKeepAlive:: ; cb06
	ds 1
wPrinterExposure:: ; cb07
	ds 1
wPrinterReplyWait:: ; cb08
	ds 1
wPrinterSerialDone:: ; cb09
	ds 1
wPrinterBusy:: ; cb0a
	ds 1
wPrinterMagicSent:: ; cb0b
	ds 1
wPrinterHeaderSent:: ; cb0c
	ds 1
wPrinterPayloadSent:: ; cb0d
	ds 1
wPrinterChecksumIndex:: ; cb0e
	ds 1
wPrinterReplyIndex:: ; cb0f
	ds 1
wPrinterChecksum:: ; cb10
	ds 1
wPrinterChecksumHi:: ; cb11
	ds 1
wPrinterByteIndex:: ; cb12
	ds 1
wPrinterByteIndexHi:: ; cb13
	ds 1
wPrinterAbort:: ; cb14
	ds 1
wPrinterPrinting:: ; cb15
	ds 1
wPrinterMargins:: ; cb16
	ds 1
wPrinterSheets:: ; cb17
	ds 1
wPrinterPalette:: ; cb18
	ds 2
wPrinterPollTimer:: ; cb1a
	ds 1
wPrinterBufferPtr:: ; cb1b
	ds 1
wPrinterBufferPtrHi:: ; cb1c
	ds 1
wPrinterHeaderPtr:: ; cb1d
	ds 1
wPrinterHeaderPtrHi:: ; cb1e
	ds 1
wPrinterPayloadPtr:: ; cb1f
	ds 1
wPrinterPayloadPtrHi:: ; cb20
	ds 1
wPrinterBufferLength:: ; cb21
	ds 1
wPrinterBufferLengthHi:: ; cb22
	ds 1
wPrinterHeaderLength:: ; cb23
	ds 1
wPrinterHeaderLengthHi:: ; cb24
	ds 1
wPrinterPayloadLength:: ; cb25
	ds 1
wPrinterPayloadLengthHi:: ; cb26
	ds 1
wPrinterLastRxByte:: ; cb27
	ds 1
wPrinterHasPayload:: ; cb28
	ds 1
wPrinterPacketId:: ; cb29
	ds 1
wPrinterLastPacketId:: ; cb2a
	ds 1
wPrinterPrevStatus:: ; cb2b
	ds 1
wPrinterBandsLeft:: ; cb2c
	ds 5
wPrinterCompress:: ; cb31
	ds 1
wPrinterBandLengths:: ; cb32
	ds 18
wPrinterBandCompress:: ; cb44
	ds 9
wPrinterDataCompress:: ; cb4d
	ds 1
wPrinterSendEndData:: ; cb4e
	ds 1
wPrinterPacket:: ; cb4f
	ds 1
wPrinterPacketCompress:: ; cb50
	ds 1
wPrinterPacketLength:: ; cb51
	ds 1
wPrinterPacketLengthHi:: ; cb52
	ds 1
wPrinterPacketSheets:: ; cb53
	ds 1
wPrinterPacketMargins:: ; cb54
	ds 1
wPrinterPacketPalette:: ; cb55
	ds 1
wPrinterPacketExposure:: ; cb56
	ds 1
wPrinterPacketChecksum:: ; cb57
	ds 1
wPrinterPacketChecksumHi:: ; cb58
	ds 1
wPrinterPacketReply:: ; cb59
	ds 1
wPrinterPacketReply2:: ; cb5a
	ds 3
wPrinterErrorCode:: ; cb5d
	ds 1
wPrintNextSubState:: ; cb5e
	ds 1
wPrintWaitTimer:: ; cb5f
	ds 1
wPrinterBandTiles:: ; cb60
	ds 640
wPrintBand:: ; cde0
	ds 1
wPrintPagesLeft:: ; cde1
	ds 1
wPrintTileAttr:: ; cde2
	ds 1
wPrintTileBuffer:: ; cde3
	ds 16
wPrintPageCount:: ; cdf3
	ds 1
wPrintBandCount:: ; cdf4
	ds 2
wPrintCancelled:: ; cdf6
	ds 1
wPrintCommandSent:: ; cdf7
	ds 520
wStackTop:: ; cfff

SECTION "WRAMX", WRAMX[$d000], BANK[1]

wObjectState:: ; d000
	ds 4
wBlockMapTopBlock:: ; d004
	ds 6
wScreenTileRow0Col10:: ; d00a
	ds 5
wObjectType:: ; d00f
	ds 5
wScreenTileRow0Col20:: ; d014
	ds 10
wObjectXLo:: ; d01e
	ds 2
wScreenTileRow1Col0:: ; d020
	ds 1
wScreenTileRow1Col1:: ; d021
	ds 3
wScreenTileRow1Col4:: ; d024
	ds 6
wScreenTileRow1Col10:: ; d02a
	ds 3
wObjectXHi:: ; d02d
	ds 15
wObjectYLo:: ; d03c
	ds 4
wScreenTileRow2Col0:: ; d040
	ds 1
wScreenTileRow2Col1:: ; d041
	ds 3
wScreenTileRow2Col4:: ; d044
	ds 6
wScreenTileRow2Col10:: ; d04a
	ds 1
wObjectYHi:: ; d04b
	ds 2
wScreenTileRow2Col13:: ; d04d
	ds 13
wObjectXSpeed:: ; d05a
	ds 8
wScreenTileRow3Col2:: ; d062
	ds 7
wObjectYSpeed:: ; d069
	ds 15
wObjectXSubpixel:: ; d078
	ds 8
wScreenTileRow4Col0:: ; d080
	ds 3
wScreenTileRow4Col3:: ; d083
	ds 4
wObjectYSubpixel:: ; d087
	ds 15
wObjectTimer:: ; d096
	ds 10
wScreenTileRow5Col0:: ; d0a0
	ds 5
wObjectTimer2:: ; d0a5
	ds 15
wObjectTimer3:: ; d0b4
	ds 12
wScreenTileRow6Col0:: ; d0c0
	ds 3
wObjectTimer4:: ; d0c3
	ds 15
wObjectStep:: ; d0d2
	ds 14
wScreenTileRow7Col0:: ; d0e0
	ds 1
wObjectVarA:: ; d0e1
	ds 15
wObjectVarB:: ; d0f0
	ds 15
wObjectVarC:: ; d0ff
	ds 3
wScreenTileRow8Col2:: ; d102
	ds 12
wObjectVarD:: ; d10e
	ds 15
wObjectVarE:: ; d11d
	ds 15
wObjectVarF:: ; d12c
	ds 15
wObjectVarG:: ; d13b
	ds 15
wObjectVarH:: ; d14a
	ds 15
wObjectVarI:: ; d159
	ds 15
wObjectVarJ:: ; d168
	ds 15
wObjectAnimFrame:: ; d177
	ds 15
wObjectSubState:: ; d186
	ds 15
wObjectFacing:: ; d195
	ds 11
wScreenTileRow13Col0:: ; d1a0
	ds 1
wScreenTileRow13Col1:: ; d1a1
	ds 1
wScreenTileRow13Col2:: ; d1a2
	ds 2
wObjectDefeated:: ; d1a4
	ds 15
wObjectHomeX:: ; d1b3
	ds 13
wScreenTileRow14Col0:: ; d1c0
	ds 2
wObjectHomeXHi:: ; d1c2
	ds 15
wObjectHomeY:: ; d1d1
	ds 15
wObjectHomeYHi:: ; d1e0
	ds 15
wObjectOnGround:: ; d1ef
	ds 15
wObjectBumpLatch:: ; d1fe
	ds 2
wScreenTileRow16Col0:: ; d200
	ds 10
wScreenTileRow16Col10:: ; d20a
	ds 2
wScreenTileRow16Col12:: ; d20c
	ds 1
wObjectHitDelay:: ; d20d
	ds 2
wScreenTileRow16Col15:: ; d20f
	ds 13
wObjectKickLatch:: ; d21c
	ds 4
wScreenTileRow17Col0:: ; d220
	ds 1
wScreenTileRow17Col1:: ; d221
	ds 9
wScreenTileRow17Col10:: ; d22a
	ds 1
wObjectSkipBumpCheck:: ; d22b
	ds 7
wScreenTileRow17Col18:: ; d232
	ds 8
wObjectTurnCooldown:: ; d23a
	ds 6
wScreenAttrBuffer:: ; d240
	ds 9
wObjectShellMoving:: ; d249
	ds 1
wScreenAttrRow0Col10:: ; d24a
	ds 14
wObjectShellWobble:: ; d258
	ds 8
wScreenAttrRow1Col0:: ; d260
	ds 10
wScreenAttrRow1Col10:: ; d26a
	ds 12
wObjectFloorProbe:: ; d276
	ds 10
wScreenAttrRow2Col0:: ; d280
	ds 5
wObjectHitbox:: ; d285
	ds 1
wScreenAttrRow2Col6:: ; d286
	ds 14
wObjectProps2:: ; d294
	ds 14
wScreenAttrRow3Col2:: ; d2a2
	ds 1
wObjectProps3:: ; d2a3
	ds 15
wObjectScoreClass:: ; d2b2
	ds 14
wScreenAttrRow4Col0:: ; d2c0
	ds 1
wBlockProbeX:: ; d2c1
	ds 8
wBlockProbeY:: ; d2c9
	ds 9
wEnemySpawnColumn:: ; d2d2
	ds 1
wEnemySpawnColumnHi:: ; d2d3
	ds 1
wHitboxAX:: ; d2d4
	ds 1
wHitboxAXHi:: ; d2d5
	ds 1
wHitboxAY:: ; d2d6
	ds 1
wHitboxAYHi:: ; d2d7
	ds 1
wHitboxAWidth:: ; d2d8
	ds 1
wHitboxAHeight:: ; d2d9
	ds 1
wHitboxBX:: ; d2da
	ds 1
wHitboxBXHi:: ; d2db
	ds 1
wHitboxBY:: ; d2dc
	ds 2
wHitboxBWidth:: ; d2de
	ds 1
wHitboxBHeight:: ; d2df
	ds 1
wObjectTemp0:: ; d2e0
	ds 1
wObjectTemp1:: ; d2e1
	ds 1
wObjectTemp2:: ; d2e2
	ds 1
wObjectTemp3:: ; d2e3
	ds 1
wObjectTemp4:: ; d2e4
	ds 1
wObjectTemp5:: ; d2e5
	ds 1
wObjectTemp6:: ; d2e6
	ds 1
wObjectTemp7:: ; d2e7
	ds 1
wBumpBlockPtr:: ; d2e8
	ds 1
wBumpBlockPtrHi:: ; d2e9
	ds 1
wBumpBlockBank:: ; d2ea
	ds 1
wHitboxAProps2:: ; d2eb
	ds 1
wHitboxBottom:: ; d2ec
	ds 1
wHitboxBottomHi:: ; d2ed
	ds 1
wPlayerEdgeY:: ; d2ee
	ds 1
wPlayerEdgeYHi:: ; d2ef
	ds 1
wHitboxStompY:: ; d2f0
	ds 1
wHitboxStompYHi:: ; d2f1
	ds 1
wEnemySpawnerSlot:: ; d2f2
	ds 1
wLakituStopperSlot:: ; d2f3
	ds 1
wStompBounceCount:: ; d2f4
	ds 1
wVsCheckPlayer:: ; d2f5
	ds 1
wAxeNoBowserFlag:: ; d2f6
	ds 1
wPiranhaVariant:: ; d2f7
	ds 1
wHardEnemies:: ; d2f8
	ds 1
wBlasterSpawnFire:: ; d2f9
	ds 1
wWarpRecords:: ; d2fa
	ds 6
wW2Tiles9300:: ; d300
	ds 10
wRedCoinsFound:: ; d30a
	ds 1
wRedCoinsShown:: ; d30b
	ds 1
wRedCoinScreens:: ; d30c
	ds 16
wRedCoinColumns:: ; d31c
	ds 16
wRedCoinFlashTimer:: ; d32c
	ds 22
wScreenAttrRow8Col2:: ; d342
	ds 94
wScreenAttrRow11Col0:: ; d3a0
	ds 64
wScreenAttrRow13Col0:: ; d3e0
	ds 1
wScreenAttrRow13Col1:: ; d3e1
	ds 1
wScreenAttrRow13Col2:: ; d3e2
	ds 30
wScreenAttrRow14Col0:: ; d400
	ds 32
wScreenAttrRow15Col0:: ; d420
	ds 32
wScreenAttrRow16Col0:: ; d440
	ds 10
wScreenAttrRow16Col10:: ; d44a
	ds 22
wScreenAttrRow17Col0:: ; d460
	ds 10
wScreenAttrRow17Col10:: ; d46a
	ds 22
wScreenBuffer2:: ; d480
	ds 33
wScreen2TileRow1Col1:: ; d4a1
	ds 32
wScreen2TileRow2Col1:: ; d4c1
	ds 191
wScreen2TileRow8Col0:: ; d580
	ds 260
wScreen2TileRow16Col4:: ; d684
	ds 44
wMazeBlockMapPatch:: ; d6b0
	ds 16
wScreen2AttrBuffer:: ; d6c0
	ds 256
wScreen2AttrRow8Col0:: ; d7c0
	ds 64
wRankingNames:: ; d800
	ds 120
wRankingScores:: ; d878
	ds 2
wRankingScore0Hi:: ; d87a
	ds 28
wRankingCourses:: ; d896
	ds 10
wRankingSecondQuest:: ; d8a0
	ds 10
wIRChecksum:: ; d8aa
	ds 1
wIRChecksumHi:: ; d8ab
	ds 1
wIRPacketHeader:: ; d8ac
	ds 1
wIRPacketHeader2:: ; d8ad
	ds 1
wIRRecvLength:: ; d8ae
	ds 1
wIRTurn:: ; d8af
	ds 1
wIRStatus:: ; d8b0
	ds 1
wIRBit1OnTime:: ; d8b1
	ds 1
wIRBit1OffTime:: ; d8b2
	ds 1
wIRBit0OnTime:: ; d8b3
	ds 1
wIRBit0OffTime:: ; d8b4
	ds 1
wIRBitThreshold:: ; d8b5
	ds 1
wIRBitCount:: ; d8b6
	ds 1
wIRRole:: ; d8b7
	ds 1
wIRRecvBuffer:: ; d8b8
	ds 72
wAlbumPage:: ; d900
	ds 1
wFortuneShuffleTimer:: ; d901
	ds 1
wAlbumDMAPicture:: ; d902
	ds 1
wAlbumSlideFrame:: ; d903
	ds 1
wAlbumSlideDir:: ; d904
	ds 1
wCalendarYear:: ; d905
	ds 1
wCalendarYearHi:: ; d906
	ds 1
wCalendarMonth:: ; d907
	ds 1
wCalendarDay:: ; d908
	ds 1
wCalendarLeapYear:: ; d909
	ds 3
wSubMenuTimer:: ; d90c
	ds 1
wSubMenuCursorX:: ; d90d
	ds 1
wSubMenuCursorY:: ; d90e
	ds 1
wAlbumPicture:: ; d90f
	ds 1
wRouletteWorld:: ; d910
	ds 1
wRouletteLevel:: ; d911
	ds 1
wRouletteSteps:: ; d912
	ds 1
wPrintMapPtr:: ; d913
	ds 1
wPrintMapPtrHi:: ; d914
	ds 1
wPrintTileBank:: ; d915
	ds 1
wRankingEntryName:: ; d916
	ds 12
wRankingEntryScore:: ; d922
	ds 3
wRankingEntryCourse:: ; d925
	ds 1
wRankingEntrySecondQuest:: ; d926
	ds 1
wAlbumPictureState:: ; d927
	ds 1
wCalendarEntry:: ; d928
	ds 1
wCalendarClearedByte:: ; d929
	ds 1
wSubMenuBlinkState:: ; d92a
	ds 1
wSubMenuBlinkTimer:: ; d92b
	ds 1
wCalendarFirstWeekday:: ; d92c
	ds 1
wCalendarSavedYearHi:: ; d92d
	ds 1
wCalendarSavedYear:: ; d92e
	ds 1
wCalendarSavedMonth:: ; d92f
	ds 1
wCalendarSavedDay:: ; d930
	ds 1
wRankingReceivedRows:: ; d931
	ds 1
wRankingReceivedRowsHi:: ; d932
	ds 1
wCalendarDayGrid:: ; d933
	ds 42
wCalendarCursorWeekday:: ; d95d
	ds 1
wCalendarCursorWeek:: ; d95e
	ds 1
wCalendarEntryValid:: ; d95f
	ds 1
wCalendarStamps:: ; d960
	ds 2
wIRSendBuffer:: ; d962
	ds 12
wCalendarStamp:: ; d96e
	ds 1
wCalendarSignTimer:: ; d96f
	ds 1
wCalendarSignY:: ; d970
	ds 1
wHDMATileSrc:: ; d971
	ds 1
wHDMATileSrcHi:: ; d972
	ds 1
wHDMAAttrSrc:: ; d973
	ds 1
wHDMAAttrSrcHi:: ; d974
	ds 1
wCalendarAnimTimer:: ; d975
	ds 1
wCalendarCursorFrame:: ; d976
	ds 1
wLinkSendBuffer:: ; d977
	ds 1
wLinkSendFrame:: ; d978
	ds 1
wLinkSendJoypad:: ; d979
	ds 45
wLinkSendBufferEnd:: ; d9a6
	ds 1
wLinkRecvBuffer:: ; d9a7
	ds 1
wLinkRecvFrame:: ; d9a8
	ds 1
wLinkRecvJoypad:: ; d9a9
	ds 45
wLinkRecvBufferEnd:: ; d9d6
	ds 2
wLinkLocalFrameDelayed:: ; d9d8
	ds 1
wLinkLocalJoypadDelayed:: ; d9d9
	ds 3
wIRSendScore0Hi:: ; d9dc
	ds 44
wLinkLocalFrame:: ; da08
	ds 1
wLinkLocalJoypad:: ; da09
	ds 3
wRankingTradeTimer:: ; da0c
	ds 42
wLinkLocalBufferEnd:: ; da36
	ds 2
wLinkPartnerFrame:: ; da38
	ds 1
wLinkPartnerJoypad:: ; da39
	ds 1
wLinkPartnerData:: ; da3a
	ds 45
wLinkPacketSize:: ; da67
	ds 1
wLinkPacketIndex:: ; da68
	ds 1
wLinkSessionActive:: ; da69
	ds 1
wLinkMaster:: ; da6a
	ds 1
wLinkTransferDone:: ; da6b
	ds 1
wLinkHandshakeTimer:: ; da6c
	ds 1
wLinkPacketMode:: ; da6d
	ds 1
wLinkPollEnabled:: ; da6e
	ds 1
wLinkClearedFlag:: ; da6f
	ds 1
wLinkErrorCode:: ; da70
	ds 1
wLinkErrorState:: ; da71
	ds 1
wLinkErrorPartnerInput:: ; da72
	ds 1
wLinkConnectRequest:: ; da73
	ds 1
wVsJoypadHeld1:: ; da74
	ds 1
wVsJoypadHeld2:: ; da75
	ds 1
wVsJoypadPressed1:: ; da76
	ds 1
wVsJoypadPressed2:: ; da77
	ds 1
wLinkSlaveStart:: ; da78
	ds 1
wLinkFrameCounter:: ; da79
	ds 1
wLinkFrameTotal:: ; da7a
	ds 1
wLinkFrameTotal2:: ; da7b
	ds 1
wLinkFrameTotal3:: ; da7c
	ds 1
wLinkFrameTotalHi:: ; da7d
	ds 387
wChallengeGridTiles:: ; dc00
	ds 22
wChallengeGridCells:: ; dc16
	ds 340
wChallengeGridCellAttrs:: ; dd6a
	ds 150
wMusicTranspose:: ; de00
	ds 1
wMusicNoteLengths:: ; de01
	ds 1
wMusicNoteLengthsHi:: ; de02
	ds 5
wMusicNoteCut:: ; de07
	ds 9
wMusicCh1Sections:: ; de10
	ds 2
wMusicCh1NoteTimer:: ; de12
	ds 2
wMusicCh1DataPtr:: ; de14
	ds 2
wMusicCh1Envelope:: ; de16
	ds 1
wMusicCh1EnvelopeHi:: ; de17
	ds 1
wMusicCh1Voice:: ; de18
	ds 1
wMusicCh1Freq:: ; de19
	ds 1
wMusicCh1FreqHi:: ; de1a
	ds 1
wMusicCh1RestState:: ; de1b
	ds 1
wMusicCh1LoopAddr:: ; de1c
	ds 2
wMusicCh1EnvStep:: ; de1e
	ds 1
wMusicCh1Flags:: ; de1f
	ds 1
wMusicCh2Sections:: ; de20
	ds 4
wMusicCh2DataPtr:: ; de24
	ds 2
wMusicCh2Envelope:: ; de26
	ds 1
wMusicCh2EnvelopeHi:: ; de27
	ds 1
wMusicCh2Voice:: ; de28
	ds 1
wMusicCh2Freq:: ; de29
	ds 1
wMusicCh2FreqHi:: ; de2a
	ds 1
wMusicCh2RestState:: ; de2b
	ds 1
wMusicCh2LoopAddr:: ; de2c
	ds 2
wMusicCh2EnvStep:: ; de2e
	ds 1
wMusicCh2Flags:: ; de2f
	ds 1
wMusicCh3Sections:: ; de30
	ds 4
wMusicCh3DataPtr:: ; de34
	ds 2
wMusicCh3WavePtr:: ; de36
	ds 1
wMusicCh3WavePtrHi:: ; de37
	ds 1
wMusicCh3Voice:: ; de38
	ds 3
wMusicCh3RestState:: ; de3b
	ds 1
wMusicCh3LoopAddr:: ; de3c
	ds 2
wMusicCh3EnvStep:: ; de3e
	ds 1
wMusicCh3Flags:: ; de3f
	ds 1
wMusicCh4Sections:: ; de40
	ds 4
wMusicCh4DataPtr:: ; de44
	ds 2
wMusicCh4NoiseRegs:: ; de46
	ds 5
wMusicCh4EnvHold:: ; de4b
	ds 1
wMusicCh4LoopAddr:: ; de4c
	ds 3
wMusicCh4Flags:: ; de4f
	ds 1
wSoundChannel:: ; de50
	ds 1
wMusicPitchEffect:: ; de51
	ds 4
wMusicPanning:: ; de55
	ds 11
wSFXQueue1:: ; de60
	ds 1
wSFXPlaying1:: ; de61
	ds 7
wMusicRequest:: ; de68
	ds 1
wMusicPlaying:: ; de69
	ds 7
wSFXQueue2:: ; de70
	ds 1
wSFXPlaying2:: ; de71
	ds 7
wSFXQueue3:: ; de78
	ds 1
wSFXPlaying3:: ; de79
	ds 7
wMusicSquare1RestEnv:: ; de80
	ds 1
wMusicSquare2RestEnv:: ; de81
	ds 15
wSFX1Timer:: ; de90
	ds 1
wSFX1Timer2:: ; de91
	ds 1
wSFX2Timer:: ; de92
	ds 1
wSFX3Timer:: ; de93
	ds 1
wSFX1Step:: ; de94
	ds 1
wSFX1Step2:: ; de95
	ds 1
wSFX2Step:: ; de96
	ds 2
wSFX3Step:: ; de98
	ds 6
wMusicWaveEffect:: ; de9e
	ds 1
wMusicWaveEffectStep:: ; de9f
	ds 1
wSFX1Work:: ; dea0
	ds 1
wSFX1Work2:: ; dea1
	ds 1
wSFX2Work:: ; dea2
	ds 1
wSFX3Work:: ; dea3
	ds 1
wMusicChannelFreqs:: ; dea4
	ds 12
wMusicVibratoCounters:: ; deb0
	ds 6
wMusicPitchBend:: ; deb6
	ds 1
wMusicPitchBendPlus1:: ; deb7
	ds 1
wMusicPitchBendPlus2:: ; deb8
	ds 1
wMusicPitchBendPlus3:: ; deb9
	ds 1
wMusicPitchBendPlus4:: ; deba
	ds 1
wMusicPitchBendPlus5:: ; debb
	ds 1
wSFX1SlideWork:: ; debc
	ds 1
wSFXSlideWork1:: ; debd
	ds 1
wSFXSlideWork2:: ; debe
	ds 1
wSFX3SlideWork:: ; debf
	ds 1
wSFX1SlideFreq:: ; dec0
	ds 1
wSFX1SlideFreqHi:: ; dec1
	ds 1
wSFXSlideFreqB:: ; dec2
	ds 1
wSFXSlideFreqBHi:: ; dec3
	ds 1
wSFXSlideFreqC:: ; dec4
	ds 1
wSFXSlideFreqCHi:: ; dec5
	ds 1
wSFX1Priority:: ; dec6
	ds 1
wSFX1Priority2:: ; dec7
	ds 1
wSFX2Priority:: ; dec8
	ds 1
wSFX3Priority:: ; dec9
	ds 1
wMusicID:: ; deca
	ds 1
wPrevMusicID:: ; decb
	ds 2
wSquare2SFXLocked:: ; decd
	ds 1
wMusicActive:: ; dece
	ds 2
wMusicHurry:: ; ded0
	ds 1
wPausedMusic:: ; ded1
	ds 1
wMusicSquareNoteOn:: ; ded2
	ds 1
wSFXCycleCounter:: ; ded3
	ds 2
wMusicAfterJingle:: ; ded5
	ds 1
wSoundResetByte1:: ; ded6
	ds 1
wSoundResetByte2:: ; ded7
	ds 1
wSoundResetByte3:: ; ded8
	ds 1
wMusicWaveEffect2:: ; ded9
	ds 1
wMusicWaveEffect2Step:: ; deda
	ds 2
wSoundResetByte4:: ; dedc
	ds 6
wSFX1StartByte:: ; dee2
	ds 1
wSoundResetByte5:: ; dee3
	ds 1
wSoundResetByte6:: ; dee4
	ds 1
wSFX3ResetByte:: ; dee5
	ds 2
wWaveReloadPending:: ; dee7
	ds 25
wVRAMBufferSize:: ; df00
	ds 1
wVRAMBuffer:: ; df01
	ds 1
wVRAMBufferPlus1:: ; df02
	ds 2
wVRAMBufferPlus3:: ; df04
	ds 1
wVRAMBufferPlus4:: ; df05
	ds 1
wVRAMBufferPlus5:: ; df06
	ds 1
wVRAMBufferPlus6:: ; df07
	ds 2
wVRAMBufferPlus8:: ; df09
	ds 1
wVRAMBufferPlus9:: ; df0a
	ds 1
wVRAMBufferPlus10:: ; df0b
	ds 1
wVRAMBufferPlus11:: ; df0c
	ds 1
wVRAMBufferPlus12:: ; df0d
	ds 3
wVRAMBufferPlus15:: ; df10
	ds 1
wVRAMBufferPlus16:: ; df11
	ds 1
wVRAMBufferPlus17:: ; df12
	ds 1
wVRAMBufferPlus18:: ; df13
	ds 1
wVRAMBufferPlus19:: ; df14
	ds 2
wVRAMBufferPlus21:: ; df16
	ds 1
wVRAMBufferPlus22:: ; df17
	ds 1
wVRAMBufferPlus23:: ; df18
	ds 1
wVRAMBufferPlus24:: ; df19
	ds 1
wVRAMBufferPlus25:: ; df1a
	ds 1
wVRAMBufferPlus26:: ; df1b
	ds 1
wVRAMBufferPlus27:: ; df1c
	ds 1
wVRAMBufferPlus28:: ; df1d
	ds 1
wVRAMBufferPlus29:: ; df1e
	ds 1
wVRAMBufferPlus30:: ; df1f
	ds 1
wVRAMBufferPlus31:: ; df20
	ds 2
wVRAMBufferPlus33:: ; df22
	ds 2
wVRAMBufferPlus35:: ; df24
	ds 7
wVRAMBufferPlus42:: ; df2b
	ds 4
wVRAMBufferPlus46:: ; df2f
	ds 1
wVRAMBufferPlus47:: ; df30
	ds 5
wVRAMBufferPlus52:: ; df35
	ds 5
wVRAMBufferPlus57:: ; df3a
	ds 6
wVRAMBufferPlus63:: ; df40
	ds 16
wVRAMBufferPlus79:: ; df50
	ds 16
wVRAMBufferPlus95:: ; df60
	ds 16
wVRAMBufferPlus111:: ; df70
	ds 16
wBGPalettes:: ; df80
	ds 2
wBGPal0Color1:: ; df82
	ds 8
wBGPal1Color1:: ; df8a
	ds 1
wBGPal1Color1Hi:: ; df8b
	ds 7
wBGPal2Color1:: ; df92
	ds 1
wBGPal2Color1Hi:: ; df93
	ds 1
wBGPal2Color2:: ; df94
	ds 1
wBGPal2Color2Hi:: ; df95
	ds 1
wBGPal2Color3:: ; df96
	ds 1
wBGPal2Color3Hi:: ; df97
	ds 13
wBGPal4Color2:: ; dfa4
	ds 8
wBGPal5Color2:: ; dfac
	ds 8
wBGPal6Color2:: ; dfb4
	ds 12
wObjPalettes:: ; dfc0
	ds 2
wObjPal0Color1:: ; dfc2
	ds 22
wObjPal3Color0:: ; dfd8
	ds 1
wObjPal3Color0Hi:: ; dfd9
	ds 1
wObjPal3Color1:: ; dfda
	ds 1
wObjPal3Color1Hi:: ; dfdb
	ds 1
wObjPal3Color2:: ; dfdc
	ds 1
wObjPal3Color2Hi:: ; dfdd
	ds 1
wObjPal3Color3:: ; dfde
	ds 1
wObjPal3Color3Hi:: ; dfdf
	ds 3
wObjPal4Color1:: ; dfe2
	ds 1
wObjPal4Color1Hi:: ; dfe3
	ds 1
wObjPal4Color2:: ; dfe4
	ds 1
wObjPal4Color2Hi:: ; dfe5
	ds 1
wObjPal4Color3:: ; dfe6
	ds 1
wObjPal4Color3Hi:: ; dfe7

SECTION "HRAM", HRAM[$ff80]

	ds 11
hJoypadHeld:: ; ff8b
	ds 1
hJoypadPressed:: ; ff8c
	ds 5
hVBlankFlag:: ; ff91
	ds 1
hSavedIE:: ; ff92
	ds 1
hIECopy:: ; ff93
	ds 4
hTemp0:: ; ff97
	ds 1
hTemp1:: ; ff98
	ds 1
hTemp2:: ; ff99
	ds 1
hTemp3:: ; ff9a
	ds 1
hTemp4:: ; ff9b
	ds 1
hTemp5:: ; ff9c
	ds 1
hTemp6:: ; ff9d
	ds 1
hTemp7:: ; ff9e
	ds 1
hTemp8:: ; ff9f
	ds 1
hTemp9:: ; ffa0
	ds 1
hTemp10:: ; ffa1
	ds 1
hObjectScreen:: ; ffa2
	ds 1
hTemp12:: ; ffa3
	ds 1
hTemp13:: ; ffa4
	ds 1
hTemp14:: ; ffa5
	ds 1
hTemp15:: ; ffa6
	ds 1
hPlayerX:: ; ffa7
	ds 1
hPlayerXHi:: ; ffa8
	ds 1
hPlayerY:: ; ffa9
	ds 1
hPlayerYHi:: ; ffaa
	ds 1
hPlayerXSpeed:: ; ffab
	ds 1
hPlayerYSpeed:: ; ffac
	ds 1
hPlayerXFraction:: ; ffad
	ds 1
hPlayerYFraction:: ; ffae
	ds 1
hTileDMASource:: ; ffaf
	ds 1
hTileDMASourceHi:: ; ffb0
	ds 4
hSoundInitMarker:: ; ffb4
	ds 1
hGameState:: ; ffb5
	ds 1
hGameSubState:: ; ffb6
	ds 1
hFrameCounter:: ; ffb7
	ds 1
hCameraX:: ; ffb8
	ds 1
hCameraXHi:: ; ffb9
	ds 1
hCameraY:: ; ffba
	ds 1
hCameraYHi:: ; ffbb
	ds 1
hRandom:: ; ffbc
	ds 2
hROMBank:: ; ffbe
	ds 1
hFarCallReturnBank:: ; ffbf
	ds 1
hPalettesDirty:: ; ffc0
	ds 1
hOAMIndex:: ; ffc1
	ds 1
hAreaFlags:: ; ffc2
	ds 1
hClearedOnReset:: ; ffc3
	ds 1
hLastScrollPos:: ; ffc4
	ds 1
hLastScrollPosLo:: ; ffc5
	ds 2
hMapColumnX:: ; ffc7
	ds 1
hMapColumnHalf:: ; ffc8
	ds 1
hAreaStartScreen:: ; ffc9
	ds 1
hAreaStartScreen2:: ; ffca
	ds 1
hAreaStartMarker:: ; ffcb
	ds 39
hSFX1Request:: ; fff2
	ds 1
hSFX2Request:: ; fff3
	ds 1
hSFX3Request:: ; fff4

ENDC
