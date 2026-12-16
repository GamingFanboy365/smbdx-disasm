; RAM addresses referenced by the code (auto-generated names)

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

