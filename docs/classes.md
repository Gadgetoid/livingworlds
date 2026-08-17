# Class reference

Recovered from the Borland RTTI records and vtables in `LVNGWRLD.SCR`.
Sizes are `sizeof` in the 16-bit build. Field offsets in the disassembly
are four higher than the ported ones because of the `cObject` header.

## cObject

- size `4`, vtable `0x82C1`, descriptor `seg2:22DD`
- base: `(root)`
- destructor: `seg17:0E32`

| slot | address | origin |
|---|---|---|
| vf0 | `seg17:0E1A` | declared here |
| vf1 | `seg17:0E26` | declared here |
| vf2 | `seg17:0E32` | declared here |

## cArt

- size `26`, vtable `0x81BD`, descriptor `seg2:215F`
- base: `cObject`
- destructor: `seg23:0FBF`

| slot | address | origin |
|---|---|---|
| vf0 | `seg23:0E9A` | declared here |
| vf1 | `seg23:0F1D` | declared here |
| vf2 | `seg23:0FBF` | declared here |
| vf3 | `seg23:10B9` | declared here |
| vf4 | `seg23:110B` | declared here |
| vf5 | `seg23:1196` | declared here |
| vf6 | `seg23:11D4` | declared here |
| vf7 | `seg23:11E0` | declared here |
| vf8 | `seg23:1341` | declared here |
| vf9 | `seg23:13AF` | declared here |

## cFerrari

- size `32`, vtable `0x81ED`, descriptor `seg2:1F75`
- base: `cArt`
- destructor: `seg10:0055`

| slot | address | origin |
|---|---|---|
| vf0 | `seg10:0000` | declared here |
| vf1 | `seg10:0035` | declared here |
| vf2 | `seg10:0055` | declared here |
| vf3 | `seg10:00D1` | declared here |
| vf4 | `seg10:0274` | declared here |
| vf5 | `seg10:0957` | declared here |
| vf6 | `seg10:0994` | declared here |
| vf7 | `seg10:09C3` | declared here |
| vf8 | `seg10:09CF` | declared here |
| vf9 | `seg10:0A06` | declared here |

## cStaticArt

- size `34`, vtable `0x8175`, descriptor `seg2:1EE5`
- base: `cArt`
- destructor: `seg20:152B`

| slot | address | origin |
|---|---|---|
| vf0 | `seg20:13A2` | declared here |
| vf1 | `seg20:141F` | declared here |
| vf2 | `seg20:152B` | declared here |
| vf3 | `seg23:10B9` | inherited |
| vf4 | `seg20:15D6` | declared here |
| vf5 | `seg23:1196` | inherited |
| vf6 | `seg20:16D2` | declared here |
| vf7 | `seg20:1785` | declared here |
| vf8 | `seg20:17AA` | declared here |
| vf9 | `seg20:17E0` | declared here |

## cArtFile

- size `76`, vtable `0x8295`, descriptor `seg2:1FF9`
- base: `cObject`
- destructor: `seg24:016D`

| slot | address | origin |
|---|---|---|
| vf0 | `seg24:0000` | declared here |
| vf1 | `seg24:009B` | declared here |
| vf2 | `seg24:016D` | declared here |
| vf3 | `seg24:056F` | declared here |

## cColorCycleInfo

- size `22`, vtable `0x8A6E`, descriptor `seg22:10D6`
- base: `cObject`
- destructor: `seg22:0E71`

| slot | address | origin |
|---|---|---|
| vf0 | `seg22:0D52` | declared here |
| vf1 | `seg22:0DCF` | declared here |
| vf2 | `seg22:0E71` | declared here |

## cColorCycleList

- size `22`, vtable `0x89AA`, descriptor `seg15:22FA`
- base: `cObject`
- destructor: `seg22:122D`

| slot | address | origin |
|---|---|---|
| vf0 | `seg22:1120` | declared here |
| vf1 | `seg22:118B` | declared here |
| vf2 | `seg22:122D` | declared here |

## cColorInfo

- size `14`, vtable `0x8A32`, descriptor `seg18:19A7`
- base: `cObject`
- destructor: `seg18:19ED`

| slot | address | origin |
|---|---|---|
| vf0 | `seg18:14EE` | declared here |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg18:19ED` | declared here |

## cColorTable

- size `8`, vtable `0x89BE`, descriptor `seg15:2344`
- base: `cObject`
- destructor: `seg24:1917`

| slot | address | origin |
|---|---|---|
| vf0 | `seg24:18BA` | declared here |
| vf1 | `seg24:18E9` | declared here |
| vf2 | `seg24:1917` | declared here |

## cCycleEvent

- size `10`, vtable `0x8A5A`, descriptor `seg22:0C3C`
- base: `cObject`
- destructor: `seg22:0C82`

| slot | address | origin |
|---|---|---|
| vf0 | `seg17:0E1A` | inherited |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg22:0C82` | declared here |

## cDissolve

- size `46`, vtable `0x8A46`, descriptor `seg21:1AF7`
- base: `cObject`
- destructor: `seg22:1F46`

| slot | address | origin |
|---|---|---|
| vf0 | `seg22:1F06` | declared here |
| vf1 | `seg22:1F26` | declared here |
| vf2 | `seg22:1F46` | declared here |

## cEventTime

- size `18`, vtable `0x86A2`, descriptor `seg8:1DF7`
- base: `cObject`
- destructor: `seg8:1E3D`

| slot | address | origin |
|---|---|---|
| vf0 | `seg17:0E1A` | inherited |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg8:1E3D` | declared here |

## cFader

- size `36`, vtable `0x8996`, descriptor `seg15:22B8`
- base: `cObject`
- destructor: `seg15:24B4`

| slot | address | origin |
|---|---|---|
| vf0 | `seg17:0E1A` | inherited |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg15:24B4` | declared here |

## cGraphic

- size `20`, vtable `0x8532`, descriptor `seg6:152A`
- base: `cObject`
- destructor: `seg10:1549`

| slot | address | origin |
|---|---|---|
| vf0 | `seg10:151A` | declared here |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg10:1549` | declared here |

## cCloud

- size `50`, vtable `0x85FA`, descriptor `seg7:0A46`
- base: `cGraphic`
- destructor: `seg7:0345`

| slot | address | origin |
|---|---|---|
| vf0 | `seg7:0000` | declared here |
| vf1 | `seg7:00FB` | declared here |
| vf2 | `seg7:0345` | declared here |

## cCycOver

- size `46`, vtable `0x860E`, descriptor `seg7:14AE`
- base: `cGraphic`
- destructor: `seg7:0F0B`

| slot | address | origin |
|---|---|---|
| vf0 | `seg7:0D76` | declared here |
| vf1 | `seg7:0DFF` | declared here |
| vf2 | `seg7:0F0B` | declared here |
| vf3 | `seg7:1003` | declared here |
| vf4 | `seg7:105F` | declared here |
| vf5 | `seg7:12AF` | declared here |
| vf6 | `seg7:136B` | declared here |
| vf7 | `seg7:13A8` | declared here |
| vf8 | `seg7:148D` | declared here |

## cCycNM

- size `46`, vtable `0x8A06`, descriptor `seg18:145B`
- base: `cCycOver`
- destructor: `seg18:149D`

| slot | address | origin |
|---|---|---|
| vf0 | `seg7:0D76` | inherited |
| vf1 | `seg7:0DFF` | inherited |
| vf2 | `seg18:149D` | declared here |
| vf3 | `seg7:1003` | inherited |
| vf4 | `seg7:0AAC` | declared here |
| vf5 | `seg7:12AF` | inherited |
| vf6 | `seg7:136B` | inherited |
| vf7 | `seg7:0D14` | declared here |
| vf8 | `seg7:148D` | inherited |

## cFirewrk

- size `48`, vtable `0x88EA`, descriptor `seg12:1142`
- base: `cCycOver`
- destructor: `seg12:1186`

| slot | address | origin |
|---|---|---|
| vf0 | `seg7:0D76` | inherited |
| vf1 | `seg7:0DFF` | inherited |
| vf2 | `seg12:1186` | declared here |
| vf3 | `seg10:134A` | declared here |
| vf4 | `seg7:105F` | inherited |
| vf5 | `seg10:1454` | declared here |
| vf6 | `seg7:136B` | inherited |
| vf7 | `seg7:13A8` | inherited |
| vf8 | `seg7:148D` | inherited |

## cSStar

- size `64`, vtable `0x86B6`, descriptor `seg9:1A2D`
- base: `cCycOver`
- destructor: `seg9:1A6F`

| slot | address | origin |
|---|---|---|
| vf0 | `seg20:023A` | declared here |
| vf1 | `seg7:0DFF` | inherited |
| vf2 | `seg9:1A6F` | declared here |
| vf3 | `seg7:1003` | inherited |
| vf4 | `seg20:02FB` | declared here |
| vf5 | `seg20:05B0` | declared here |
| vf6 | `seg20:069E` | declared here |
| vf7 | `seg7:13A8` | inherited |
| vf8 | `seg7:148D` | inherited |

## cMoon

- size `62`, vtable `0x863A`, descriptor `seg8:1B80`
- base: `cGraphic`
- destructor: `seg16:03EB`

| slot | address | origin |
|---|---|---|
| vf0 | `seg16:0000` | declared here |
| vf1 | `seg16:0125` | declared here |
| vf2 | `seg16:03EB` | declared here |

## cMovImag

- size `72`, vtable `0x84B6`, descriptor `seg6:1454`
- base: `cGraphic`
- destructor: `seg16:0F87`

| slot | address | origin |
|---|---|---|
| vf0 | `seg16:0C2A` | declared here |
| vf1 | `seg16:0D3D` | declared here |
| vf2 | `seg16:0F87` | declared here |
| vf3 | `seg16:1166` | declared here |
| vf4 | `seg16:1315` | declared here |

## cFairy

- size `80`, vtable `0x84D2`, descriptor `seg6:130A`
- base: `cMovImag`
- destructor: `seg6:1498`

| slot | address | origin |
|---|---|---|
| vf0 | `seg16:0C2A` | inherited |
| vf1 | `seg16:0D3D` | inherited |
| vf2 | `seg6:1498` | declared here |
| vf3 | `seg9:0028` | declared here |
| vf4 | `seg9:03E0` | declared here |

## cSprite

- size `30`, vtable `0x850A`, descriptor `seg6:14E8`
- base: `cGraphic`
- destructor: `seg20:018F`

| slot | address | origin |
|---|---|---|
| vf0 | `seg20:0000` | declared here |
| vf1 | `seg20:0083` | declared here |
| vf2 | `seg20:018F` | declared here |

## cFireFly

- size `48`, vtable `0x851E`, descriptor `seg6:138E`
- base: `cSprite`
- destructor: `seg10:0D71`

| slot | address | origin |
|---|---|---|
| vf0 | `seg10:0D36` | declared here |
| vf1 | `seg20:0083` | inherited |
| vf2 | `seg10:0D71` | declared here |

## cTDiss

- size `56`, vtable `0x8546`, descriptor `seg6:13D2`
- base: `cGraphic`
- destructor: `seg21:0E59`

| slot | address | origin |
|---|---|---|
| vf0 | `seg21:0B08` | declared here |
| vf1 | `seg21:0C0F` | declared here |
| vf2 | `seg21:0E59` | declared here |
| vf3 | `seg21:11E8` | declared here |
| vf4 | `seg21:1662` | declared here |
| vf5 | `seg21:18B8` | declared here |

## cStars

- size `56`, vtable `0x864E`, descriptor `seg8:1BC0`
- base: `cTDiss`
- destructor: `seg8:1C02`

| slot | address | origin |
|---|---|---|
| vf0 | `seg21:0B08` | inherited |
| vf1 | `seg21:0C0F` | inherited |
| vf2 | `seg8:1C02` | declared here |
| vf3 | `seg20:0776` | declared here |
| vf4 | `seg20:0D38` | declared here |
| vf5 | `seg20:0E22` | declared here |

## cTOver

- size `28`, vtable `0x84EE`, descriptor `seg6:134C`
- base: `cGraphic`
- destructor: `seg22:0189`

| slot | address | origin |
|---|---|---|
| vf0 | `seg22:0000` | declared here |
| vf1 | `seg22:007D` | declared here |
| vf2 | `seg22:0189` | declared here |
| vf3 | `seg22:0294` | declared here |
| vf4 | `seg22:05D2` | declared here |

## cTMOver

- size `32`, vtable `0x8916`, descriptor `seg13:1294`
- base: `cTOver`
- destructor: `seg21:1B6B`

| slot | address | origin |
|---|---|---|
| vf0 | `seg21:1B3C` | declared here |
| vf1 | `seg22:007D` | inherited |
| vf2 | `seg21:1B6B` | declared here |
| vf3 | `seg21:1BE7` | declared here |
| vf4 | `seg21:1C2B` | declared here |

## cImage

- size `21`, vtable `0x82EC`, descriptor `seg3:142E`
- base: `cObject`
- destructor: `seg3:03DC`

| slot | address | origin |
|---|---|---|
| vf0 | `seg3:02D6` | declared here |
| vf1 | `seg3:0344` | declared here |
| vf2 | `seg3:03DC` | declared here |

## cList

- size `12`, vtable `0x859A`, descriptor `seg6:1414`
- base: `cObject`
- destructor: `seg12:197B`

| slot | address | origin |
|---|---|---|
| vf0 | `seg12:1868` | declared here |
| vf1 | `seg12:18C7` | declared here |
| vf2 | `seg12:197B` | declared here |
| vf3 | `seg12:1A91` | declared here |

## cColorList

- size `12`, vtable `0x89D2`, descriptor `seg15:238A`
- base: `cList`
- destructor: `seg15:2504`

| slot | address | origin |
|---|---|---|
| vf0 | `seg12:1868` | inherited |
| vf1 | `seg12:18C7` | inherited |
| vf2 | `seg15:2504` | declared here |
| vf3 | `seg12:1A91` | inherited |

## cCycleEventList

- size `12`, vtable `0x8946`, descriptor `seg15:2224`
- base: `cList`
- destructor: `seg15:23D0`

| slot | address | origin |
|---|---|---|
| vf0 | `seg12:1868` | inherited |
| vf1 | `seg12:18C7` | inherited |
| vf2 | `seg15:23D0` | declared here |
| vf3 | `seg12:1A91` | inherited |

## cMonth

- size `116`, vtable `0x8882`, descriptor `seg6:15AE`
- base: `cObject`
- destructor: `seg15:09A8`

| slot | address | origin |
|---|---|---|
| vf0 | `seg15:0000` | declared here |
| vf1 | `seg15:02E1` | declared here |
| vf2 | `seg15:09A8` | declared here |
| vf3 | `seg15:0C17` | declared here |
| vf4 | `seg15:0D38` | declared here |
| vf5 | `seg15:0FD9` | declared here |
| vf6 | `seg15:1026` | declared here |
| vf7 | `seg15:18DA` | declared here |
| vf8 | `seg15:1C24` | declared here |
| vf9 | `seg15:1F25` | declared here |
| vf10 | `seg15:2003` | declared here |

## cApr

- size `132`, vtable `0x8566`, descriptor `seg6:156E`
- base: `cMonth`
- destructor: `seg6:08DA`

| slot | address | origin |
|---|---|---|
| vf0 | `seg6:072E` | declared here |
| vf1 | `seg6:07C5` | declared here |
| vf2 | `seg6:08DA` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg6:0F77` | declared here |
| vf7 | `seg6:09E3` | declared here |
| vf8 | `seg6:0AE1` | declared here |
| vf9 | `seg6:104F` | declared here |
| vf10 | `seg6:10F3` | declared here |

## cAug

- size `124`, vtable `0x85B2`, descriptor `seg6:1D87`
- base: `cMonth`
- destructor: `seg6:1820`

| slot | address | origin |
|---|---|---|
| vf0 | `seg6:15F0` | declared here |
| vf1 | `seg6:166D` | declared here |
| vf2 | `seg6:1820` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg6:1B7A` | declared here |
| vf7 | `seg6:1782` | declared here |
| vf8 | `seg6:190D` | declared here |
| vf9 | `seg6:1C2D` | declared here |
| vf10 | `seg6:1C73` | declared here |

## cDec

- size `160`, vtable `0x866E`, descriptor `seg8:1C52`
- base: `cMonth`
- destructor: `seg8:029C`

| slot | address | origin |
|---|---|---|
| vf0 | `seg8:0000` | declared here |
| vf1 | `seg8:0117` | declared here |
| vf2 | `seg8:029C` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg8:122D` | declared here |
| vf7 | `seg8:0503` | declared here |
| vf8 | `seg8:06F1` | declared here |
| vf9 | `seg8:14EF` | declared here |
| vf10 | `seg8:16CC` | declared here |

## cFeb

- size `144`, vtable `0x86E2`, descriptor `seg9:1ABF`
- base: `cMonth`
- destructor: `seg9:09C6`

| slot | address | origin |
|---|---|---|
| vf0 | `seg9:07EC` | declared here |
| vf1 | `seg9:08AD` | declared here |
| vf2 | `seg9:09C6` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg9:1456` | declared here |
| vf7 | `seg9:0B65` | declared here |
| vf8 | `seg9:0CDB` | declared here |
| vf9 | `seg9:160E` | declared here |
| vf10 | `seg9:1740` | declared here |

## cJan

- size `156`, vtable `0x88B6`, descriptor `seg10:0CF6`
- base: `cMonth`
- destructor: `seg11:0202`

| slot | address | origin |
|---|---|---|
| vf0 | `seg11:0000` | declared here |
| vf1 | `seg11:00EB` | declared here |
| vf2 | `seg11:0202` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg11:1070` | declared here |
| vf7 | `seg11:0437` | declared here |
| vf8 | `seg11:0607` | declared here |
| vf9 | `seg11:1292` | declared here |
| vf10 | `seg11:145E` | declared here |

## cJul

- size `140`, vtable `0x87B2`, descriptor `seg10:0BF6`
- base: `cMonth`
- destructor: `seg12:0254`

| slot | address | origin |
|---|---|---|
| vf0 | `seg12:0000` | declared here |
| vf1 | `seg12:00D1` | declared here |
| vf2 | `seg12:0254` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg12:0BBD` | declared here |
| vf7 | `seg12:03C1` | declared here |
| vf8 | `seg12:0519` | declared here |
| vf9 | `seg12:0D93` | declared here |
| vf10 | `seg12:0E7A` | declared here |

## cJun

- size `124`, vtable `0x87E6`, descriptor `seg10:0C36`
- base: `cMonth`
- destructor: `seg12:12E0`

| slot | address | origin |
|---|---|---|
| vf0 | `seg12:11D6` | declared here |
| vf1 | `seg12:1235` | declared here |
| vf2 | `seg12:12E0` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg12:1702` | declared here |
| vf7 | `seg12:138B` | declared here |
| vf8 | `seg12:146B` | declared here |
| vf9 | `seg12:1731` | declared here |
| vf10 | `seg12:1790` | declared here |

## cMar

- size `144`, vtable `0x884E`, descriptor `seg10:0CB6`
- base: `cMonth`
- destructor: `seg13:01DA`

| slot | address | origin |
|---|---|---|
| vf0 | `seg13:0000` | declared here |
| vf1 | `seg13:00C1` | declared here |
| vf2 | `seg13:01DA` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg13:0C7F` | declared here |
| vf7 | `seg13:0379` | declared here |
| vf8 | `seg13:04EF` | declared here |
| vf9 | `seg13:0E67` | declared here |
| vf10 | `seg13:0F99` | declared here |

## cMay

- size `148`, vtable `0x881A`, descriptor `seg10:0C76`
- base: `cMonth`
- destructor: `seg14:0270`

| slot | address | origin |
|---|---|---|
| vf0 | `seg14:0000` | declared here |
| vf1 | `seg14:00ED` | declared here |
| vf2 | `seg14:0270` | declared here |
| vf3 | `seg14:04A3` | declared here |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg14:0E4E` | declared here |
| vf7 | `seg14:0441` | declared here |
| vf8 | `seg14:060F` | declared here |
| vf9 | `seg14:1026` | declared here |
| vf10 | `seg14:1171` | declared here |

## cNov

- size `136`, vtable `0x8716`, descriptor `seg10:0B36`
- base: `cMonth`
- destructor: `seg17:0132`

| slot | address | origin |
|---|---|---|
| vf0 | `seg17:0000` | declared here |
| vf1 | `seg17:0087` | declared here |
| vf2 | `seg17:0132` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg17:0943` | declared here |
| vf7 | `seg17:026D` | declared here |
| vf8 | `seg17:03A7` | declared here |
| vf9 | `seg17:0A74` | declared here |
| vf10 | `seg17:0B63` | declared here |

## cOct

- size `148`, vtable `0x874A`, descriptor `seg10:0B76`
- base: `cMonth`
- destructor: `seg18:01E8`

| slot | address | origin |
|---|---|---|
| vf0 | `seg18:0000` | declared here |
| vf1 | `seg18:00CF` | declared here |
| vf2 | `seg18:01E8` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg18:0DD5` | declared here |
| vf7 | `seg18:03B9` | declared here |
| vf8 | `seg18:054D` | declared here |
| vf9 | `seg18:0FA7` | declared here |
| vf10 | `seg18:110B` | declared here |

## cSep

- size `150`, vtable `0x877E`, descriptor `seg10:0BB6`
- base: `cMonth`
- destructor: `seg19:0D18`

| slot | address | origin |
|---|---|---|
| vf0 | `seg19:0AA6` | declared here |
| vf1 | `seg19:0B93` | declared here |
| vf2 | `seg19:0D18` | declared here |
| vf3 | `seg15:0C17` | inherited |
| vf4 | `seg15:0D38` | inherited |
| vf5 | `seg15:0FD9` | inherited |
| vf6 | `seg19:18FC` | declared here |
| vf7 | `seg19:0EE9` | declared here |
| vf8 | `seg19:107D` | declared here |
| vf9 | `seg19:1AC7` | declared here |
| vf10 | `seg19:1C0E` | declared here |

## cPoint

- size `8`, vtable `0x85E6`, descriptor `seg7:09B4`
- base: `cObject`
- destructor: `seg7:09F6`

| slot | address | origin |
|---|---|---|
| vf0 | `seg17:0E1A` | inherited |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg7:09F6` | declared here |

## cRect

- size `12`, vtable `0x8300`, descriptor `seg3:13DB`
- base: `cObject`
- destructor: `seg3:1470`

| slot | address | origin |
|---|---|---|
| vf0 | `seg18:1B8C` | declared here |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg3:1470` | declared here |

## cRgn

- size `6`, vtable `0x8932`, descriptor `seg15:21E4`
- base: `cObject`
- destructor: `seg25:0311`

| slot | address | origin |
|---|---|---|
| vf0 | `seg25:02C8` | declared here |
| vf1 | `seg25:02F1` | declared here |
| vf2 | `seg25:0311` | declared here |

## cStream

- size `14`, vtable `0x821D`, descriptor `seg2:219F`
- base: `cObject`
- destructor: `seg2:21E1`

| slot | address | origin |
|---|---|---|
| vf0 | `seg21:0000` | declared here |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg2:21E1` | declared here |
| vf3 | `seg21:0041` | declared here |
| vf4 | `seg21:00E5` | declared here |
| vf5 | `seg21:011A` | declared here |
| vf6 | `seg21:0194` | declared here |
| vf7 | `seg21:01B1` | declared here |
| vf8 | `seg21:0267` | declared here |
| vf9 | `seg21:0290` | declared here |
| vf10 | `seg21:02CA` | declared here |
| vf11 | `seg21:02E7` | declared here |
| vf12 | `seg21:0A38` | declared here |

## cFile

- size `22`, vtable `0x8259`, descriptor `seg2:1FB9`
- base: `cStream`
- destructor: `seg2:2231`

| slot | address | origin |
|---|---|---|
| vf0 | `seg6:048C` | declared here |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg2:2231` | declared here |
| vf3 | `seg6:04C7` | declared here |
| vf4 | `seg21:00E5` | inherited |
| vf5 | `seg6:0548` | declared here |
| vf6 | `seg21:0194` | inherited |
| vf7 | `seg6:05F8` | declared here |
| vf8 | `seg6:0654` | declared here |
| vf9 | `seg6:06B7` | declared here |
| vf10 | `seg21:02CA` | inherited |
| vf11 | `seg6:071A` | declared here |
| vf12 | `seg21:0A38` | inherited |

## cHandle

- size `16`, vtable `0x847A`, descriptor `seg6:036C`
- base: `cStream`
- destructor: `seg6:0049`

| slot | address | origin |
|---|---|---|
| vf0 | `seg6:0000` | declared here |
| vf1 | `seg6:0029` | declared here |
| vf2 | `seg6:0049` | declared here |
| vf3 | `seg6:016E` | declared here |
| vf4 | `seg21:00E5` | inherited |
| vf5 | `seg21:011A` | inherited |
| vf6 | `seg21:0194` | inherited |
| vf7 | `seg21:01B1` | inherited |
| vf8 | `seg21:0267` | inherited |
| vf9 | `seg21:0290` | inherited |
| vf10 | `seg21:02CA` | inherited |
| vf11 | `seg6:00B8` | declared here |
| vf12 | `seg21:0A38` | inherited |

## cTime

- size `8`, vtable `0x82AD`, descriptor `seg2:203D`
- base: `cObject`
- destructor: `seg2:228D`

| slot | address | origin |
|---|---|---|
| vf0 | `seg25:0498` | declared here |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg2:228D` | declared here |

## cWinColorTable

- size `1032`, vtable `0x844E`, descriptor `seg2:2383`
- base: `cObject`
- destructor: `seg5:15D2`

| slot | address | origin |
|---|---|---|
| vf0 | `seg17:0E1A` | inherited |
| vf1 | `seg1:1636` | declared here |
| vf2 | `seg5:15D2` | declared here |
| vf3 | `seg1:1636` | declared here |

## cWinAnimColors

- size `1032`, vtable `0x81A5`, descriptor `seg2:1F2B`
- base: `cWinColorTable`
- destructor: `seg2:210F`

| slot | address | origin |
|---|---|---|
| vf0 | `seg17:0E1A` | inherited |
| vf1 | `seg5:1735` | declared here |
| vf2 | `seg2:210F` | declared here |
| vf3 | `seg5:1843` | declared here |

## cWinStatColors

- size `1032`, vtable `0x815D`, descriptor `seg2:1E9B`
- base: `cWinColorTable`
- destructor: `seg2:20BF`

| slot | address | origin |
|---|---|---|
| vf0 | `seg17:0E1A` | inherited |
| vf1 | `seg5:1874` | declared here |
| vf2 | `seg2:20BF` | declared here |
| vf3 | `seg5:1982` | declared here |

## cWindow

- size `6`, vtable `0x82D5`, descriptor `seg2:207D`
- base: `cObject`
- destructor: `seg2:231F`

| slot | address | origin |
|---|---|---|
| vf0 | `seg5:1BBA` | declared here |
| vf1 | `seg17:0E26` | inherited |
| vf2 | `seg2:231F` | declared here |

## cWorkList

- size `14`, vtable `0x895E`, descriptor `seg15:2420`
- base: `cObject`
- destructor: `seg22:0794`

| slot | address | origin |
|---|---|---|
| vf0 | `seg22:066E` | declared here |
| vf1 | `seg22:06E0` | declared here |
| vf2 | `seg22:0794` | declared here |
| vf3 | `seg22:0946` | declared here |
| vf4 | `seg22:095E` | declared here |

## cEventWorkList

- size `14`, vtable `0x897A`, descriptor `seg15:226E`
- base: `cWorkList`
- destructor: `seg15:2464`

| slot | address | origin |
|---|---|---|
| vf0 | `seg22:066E` | inherited |
| vf1 | `seg22:06E0` | inherited |
| vf2 | `seg15:2464` | declared here |
| vf3 | `seg8:1CB6` | declared here |
| vf4 | `seg8:1DCF` | declared here |

## cPointList

- size `14`, vtable `0x89EA`, descriptor `seg16:0B94`
- base: `cWorkList`
- destructor: `seg16:0BDA`

| slot | address | origin |
|---|---|---|
| vf0 | `seg22:066E` | inherited |
| vf1 | `seg22:06E0` | inherited |
| vf2 | `seg16:0BDA` | declared here |
| vf3 | `seg18:1A62` | declared here |
| vf4 | `seg18:1B7B` | declared here |
