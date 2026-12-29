FUNC 103B  size=791
103B:  50                   push ax
103C:  1e                   push ds
103D:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
1040:  8ed8                 mov ds, ax
1042:  b80100               mov ax, 1
1045:  a3f1fc               mov word ptr [0xfcf1], ax
1048:  33f6                 xor si, si
104A:  bf0000               mov di, 0
104D:  baf9fb               mov dx, 0xfbf9
1050:  0e                   push cs
1051:  e89354               call L0x64e7
1054:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1057:  8ed8                 mov ds, ax
1059:  be0200               mov si, 2
105C:  bf10a4               mov di, 0xa410
105F:  ba63f8               mov dx, 0xf863
1062:  0e                   push cs
1063:  e88154               call L0x64e7
1066:  c70618fa0000         mov word ptr [0xfa18], 0
106C:  8bfd                 mov di, bp
106E:  893e1afa             mov word ptr [0xfa1a], di
1072:  be0200               mov si, 2
1075:  81c710a4             add di, 0xa410
1079:  ba6cf8               mov dx, 0xf86c
107C:  0e                   push cs
107D:  e86754               call L0x64e7
1080:  c70610fa0000         mov word ptr [0xfa10], 0
1086:  c70653fa0000         mov word ptr [0xfa53], 0
108C:  c7061cfa0000         mov word ptr [0xfa1c], 0
1092:  c7061efa0000         mov word ptr [0xfa1e], 0
1098:  c60620fa00           mov byte ptr [0xfa20], 0
109D:  c7062dfa0000         mov word ptr [0xfa2d], 0
10A3:  c70621fa0000         mov word ptr [0xfa21], 0
10A9:  c70639fa0000         mov word ptr [0xfa39], 0
10AF:  c7065bfa0000         mov word ptr [0xfa5b], 0
10B5:  c6065ffa00           mov byte ptr [0xfa5f], 0
10BA:  c70647fa0000         mov word ptr [0xfa47], 0
10C0:  c70649fa0000         mov word ptr [0xfa49], 0
10C6:  c7064bfa0000         mov word ptr [0xfa4b], 0
10CC:  c60655fa00           mov byte ptr [0xfa55], 0
10D1:  c60656fa00           mov byte ptr [0xfa56], 0
10D6:  c70657fa0000         mov word ptr [0xfa57], 0
10DC:  c7064dfa0000         mov word ptr [0xfa4d], 0
10E2:  c7064ffa0000         mov word ptr [0xfa4f], 0
10E8:  c70651fa0000         mov word ptr [0xfa51], 0
10EE:  c706c1fa0000         mov word ptr [0xfac1], 0
10F4:  c706cbfa0000         mov word ptr [0xfacb], 0
10FA:  c706cdfa0000         mov word ptr [0xfacd], 0
1100:  c706cffa0000         mov word ptr [0xfacf], 0
1106:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
1109:  8ed8                 mov ds, ax
110B:  c70621f50000         mov word ptr [0xf521], 0
1111:  c70623f50000         mov word ptr [0xf523], 0
1117:  c70631f50000         mov word ptr [0xf531], 0
111D:  c70633f50000         mov word ptr [0xf533], 0
1123:  c70639f50000         mov word ptr [0xf539], 0
1129:  c70679f50000         mov word ptr [0xf579], 0
112F:  c7067bf50000         mov word ptr [0xf57b], 0
1135:  c7067df50000         mov word ptr [0xf57d], 0
113B:  c7067ff50000         mov word ptr [0xf57f], 0
1141:  c70683f50000         mov word ptr [0xf583], 0
1147:  c70685f50000         mov word ptr [0xf585], 0
114D:  c7069df50000         mov word ptr [0xf59d], 0
1153:  c7069ff50000         mov word ptr [0xf59f], 0
1159:  c706a1f50000         mov word ptr [0xf5a1], 0
115F:  c706bdf50000         mov word ptr [0xf5bd], 0
1165:  c706bff50000         mov word ptr [0xf5bf], 0
116B:  c706c1f50000         mov word ptr [0xf5c1], 0
1171:  c706ebf50000         mov word ptr [0xf5eb], 0
1177:  c706edf50000         mov word ptr [0xf5ed], 0
117D:  c606f5f500           mov byte ptr [0xf5f5], 0
1182:  c7062af60000         mov word ptr [0xf62a], 0
1188:  c7062cf60000         mov word ptr [0xf62c], 0
118E:  c70630f60000         mov word ptr [0xf630], 0
1194:  c70632f60000         mov word ptr [0xf632], 0
119A:  c70634f60000         mov word ptr [0xf634], 0
11A0:  c70636f60000         mov word ptr [0xf636], 0
11A6:  c70638f60000         mov word ptr [0xf638], 0
11AC:  c7063af60000         mov word ptr [0xf63a], 0
11B2:  c7063cf60000         mov word ptr [0xf63c], 0
11B8:  c70642f60000         mov word ptr [0xf642], 0
11BE:  c70644f60000         mov word ptr [0xf644], 0
11C4:  c70646f67800         mov word ptr [0xf646], 0x78
11CA:  c70648f60100         mov word ptr [0xf648], 1
11D0:  c7064af60000         mov word ptr [0xf64a], 0
11D6:  c7064cf60000         mov word ptr [0xf64c], 0
11DC:  c7064ef60000         mov word ptr [0xf64e], 0
11E2:  c70650f66400         mov word ptr [0xf650], 0x64
11E8:  c70652f68e00         mov word ptr [0xf652], 0x8e
11EE:  c70664f60000         mov word ptr [0xf664], 0
11F4:  c7066af60000         mov word ptr [0xf66a], 0
11FA:  c7066cf60000         mov word ptr [0xf66c], 0
1200:  c70676f60000         mov word ptr [0xf676], 0
1206:  c70682f60000         mov word ptr [0xf682], 0
120C:  c70688f60000         mov word ptr [0xf688], 0
1212:  c7068af60000         mov word ptr [0xf68a], 0
1218:  c7068cf60000         mov word ptr [0xf68c], 0
121E:  c7068ef60000         mov word ptr [0xf68e], 0
1224:  c70690f60300         mov word ptr [0xf690], 3
122A:  c70692f60000         mov word ptr [0xf692], 0
1230:  c70694f60000         mov word ptr [0xf694], 0
1236:  c70696f60000         mov word ptr [0xf696], 0
123C:  c7064af70000         mov word ptr [0xf74a], 0
1242:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
1245:  8ed8                 mov ds, ax
1247:  c7064ead0000         mov word ptr [0xad4e], 0
124D:  c7063ead0000         mov word ptr [0xad3e], 0
1253:  c70640ad0000         mov word ptr [0xad40], 0
1259:  c70642ad0000         mov word ptr [0xad42], 0
125F:  c70644ad0000         mov word ptr [0xad44], 0
1265:  c70646ad0000         mov word ptr [0xad46], 0
126B:  c706a8ad0000         mov word ptr [0xada8], 0
1271:  c706aaad0000         mov word ptr [0xadaa], 0
1277:  c706acad0000         mov word ptr [0xadac], 0
127D:  c706aead0000         mov word ptr [0xadae], 0
1283:  c706b2ad0000         mov word ptr [0xadb2], 0
1289:  c706b4ad0000         mov word ptr [0xadb4], 0
128F:  c706b6ad0000         mov word ptr [0xadb6], 0
1295:  c706baad0000         mov word ptr [0xadba], 0
129B:  c706bcad0000         mov word ptr [0xadbc], 0
12A1:  c706bead0000         mov word ptr [0xadbe], 0
12A7:  c706cead0000         mov word ptr [0xadce], 0
12AD:  c706d0ad0000         mov word ptr [0xadd0], 0
12B3:  c706f0ad0300         mov word ptr [0xadf0], 3
12B9:  c706d8ad0000         mov word ptr [0xadd8], 0
12BF:  c706daad0000         mov word ptr [0xadda], 0
12C5:  c706eaad0000         mov word ptr [0xadea], 0
12CB:  c706ecad0000         mov word ptr [0xadec], 0
12D1:  c706eead0000         mov word ptr [0xadee], 0
12D7:  c70616ae0000         mov word ptr [0xae16], 0
12DD:  c70618ae0000         mov word ptr [0xae18], 0
12E3:  c7061aae0000         mov word ptr [0xae1a], 0
12E9:  c7061cae0000         mov word ptr [0xae1c], 0
12EF:  c7061eae0000         mov word ptr [0xae1e], 0
12F5:  c7062cae0000         mov word ptr [0xae2c], 0
12FB:  c7062eae0000         mov word ptr [0xae2e], 0
1301:  c70620ae4600         mov word ptr [0xae20], 0x46
1307:  c70622ae0400         mov word ptr [0xae22], 4
130D:  c70624ae0400         mov word ptr [0xae24], 4
1313:  c70626ae0200         mov word ptr [0xae26], 2
1319:  c70628ae0400         mov word ptr [0xae28], 4
131F:  c7062aae0c00         mov word ptr [0xae2a], 0xc
1325:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1328:  8ed8                 mov ds, ax
132A:  833e14fa00           cmp word ptr [0xfa14], 0
132F:  741e                 je L0x134f
1331:  803ee0fa01           cmp byte ptr [0xfae0], 1
1336:  7417                 je L0x134f
1338:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
133B:  8ed8                 mov ds, ax
133D:  c70624ae0000         mov word ptr [0xae24], 0
1343:  c70626ae0000         mov word ptr [0xae26], 0
1349:  c70628ae0000         mov word ptr [0xae28], 0
134F:  1f                   pop ds
1350:  58                   pop ax
1351:  cb                   retf 
