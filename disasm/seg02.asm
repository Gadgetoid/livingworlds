; ================ SEGMENT 2 (CODE) len=0x23CD file=0x2C00 ================

;--- ClipCursorToDesktop (seg2:0000) ------------------------------
  0000  mov ax, ss                              
  0002  nop                                     
  0003  push ds                                 
  0004  mov ds, ax                              
  0006  push si                                 
  0007  push di                                 
  0008  push ds                                 
  0009  push 0x8ed2                             
  000C  lcall 0, 0xffff                         ; USER.ClipCursor
  0011  pop di                                  
  0012  pop si                                  
  0013  pop ds                                  
  0014  retf                                    

;--- ParkCursorOffScreen (seg2:0015) ------------------------------
  0015  mov ax, ss                              
  0017  nop                                     
  0018  push ds                                 
  0019  mov ds, ax                              
  001B  push si                                 
  001C  push di                                 
  001D  push cs                                 
  001E  call 0                                  
  0021  mov ax, word ptr [0x8eb4]               
  0024  add ax, 0x1e                            
  0027  push ax                                 
  0028  push 0x50                               ; "nd C++ - Copyright 1994 Borland Intl."
  002A  lcall 0, 0xffff                         ; USER.SetCursorPos
  002F  mov word ptr [0x7e38], 0                
  0035  pop di                                  
  0036  pop si                                  
  0037  pop ds                                  
  0038  retf                                    

;--- ParkCursorForMenu (seg2:0039) ------------------------------
  0039  mov ax, ss                              
  003B  nop                                     
  003C  push ds                                 
  003D  mov ds, ax                              
  003F  push si                                 
  0040  push di                                 
  0041  push cs                                 
  0042  call 0                                  
  0045  mov ax, word ptr [0x8eb4]               
  0048  cdq                                     
  0049  sub ax, dx                              
  004B  sar ax, 1                               
  004D  add ax, 0x1e                            
  0050  push ax                                 
  0051  push 0x118                              
  0054  lcall 0, 0xffff                         ; USER.SetCursorPos
  0059  mov word ptr [0x7e38], 1                
  005F  pop di                                  
  0060  pop si                                  
  0061  pop ds                                  
  0062  retf                                    

;--- GetWindowsMajorVersion (seg2:0063) ------------------------------
  0063  mov ax, ss                              
  0065  nop                                     
  0066  inc bp                                  
  0067  push bp                                 
  0068  mov bp, sp                              
  006A  push ds                                 
  006B  mov ds, ax                              
  006D  sub sp, 4                               
  0070  push si                                 
  0071  push di                                 
  0072  lcall 0, 0xffff                         ; KERNEL.GetVersion
  0077  mov word ptr [bp - 4], dx               
  007A  mov word ptr [bp - 6], ax               
  007D  mov dx, word ptr [bp - 4]               
  0080  shr dx, 8                               
  0083  mov dh, 0                               
  0085  mov ax, dx                              
  0087  pop di                                  
  0088  pop si                                  
  0089  pop cx                                  
  008A  pop cx                                  
  008B  pop ds                                  
  008C  pop bp                                  
  008D  dec bp                                  
  008E  retf                                    

;--- AdvanceMonthCycle (seg2:008F) ------------------------------
  008F  mov ax, ss                              
  0091  nop                                     
  0092  push ds                                 
  0093  mov ds, ax                              
  0095  push si                                 
  0096  push di                                 
  0097  xor dx, dx                              
  0099  jmp 0xc3                                
L_009B:
  009B  inc word ptr [0x7e3a]                   
  009F  cmp word ptr [0x7e3a], 0xd              
  00A4  jne 0xac                                
  00A6  mov word ptr [0x7e3a], 1                
L_00AC:
  00AC  mov bx, 0x8eb8                          
  00AF  dec bx                                  
  00B0  add bx, word ptr [0x7e3a]               
  00B4  mov al, byte ptr [bx]                   
  00B6  cwde                                    
  00B7  cmp ax, 0x59                            ; "Copyright 1994 Borland Intl."
  00BA  jne 0xc3                                
  00BC  mov cx, word ptr [0x7e3a]               
  00C0  mov dx, 1                               
L_00C3:
  00C3  or dx, dx                               
  00C5  je 0x9b                                 
  00C7  mov word ptr [0x8eae], cx               
  00CB  push cx                                 
  00CC  lcall 0, 0xffff                         ; PrefsSetMonth
  00D1  pop cx                                  
  00D2  pop di                                  
  00D3  pop si                                  
  00D4  pop ds                                  
  00D5  retf                                    

;--- AdvanceDemoHour (seg2:00D6) ------------------------------
  00D6  mov ax, ss                              
  00D8  nop                                     
  00D9  push ds                                 
  00DA  mov ds, ax                              
  00DC  push si                                 
  00DD  push di                                 
  00DE  cmp word ptr [0x7a], 0x14               
  00E3  jne 0xef                                
  00E5  mov word ptr [0x7a], 4                  
  00EB  push cs                                 
  00EC  call 0x8f                               
L_00EF:
  00EF  inc word ptr [0x7a]                     
  00F3  push word ptr [0x7a]                    
  00F7  push word ptr [0x8eae]                  
  00FB  lcall 0, 0xffff                         ; PrefsSetMonthAndHour
  0100  add sp, 4                               
  0103  pop di                                  
  0104  pop si                                  
  0105  pop ds                                  
  0106  retf                                    

;--- Ebony_WndProc (seg2:0107) ------------------------------
  0107  mov ax, ss                              
  0109  nop                                     
  010A  inc bp                                  
  010B  push bp                                 
  010C  mov bp, sp                              
  010E  push ds                                 
  010F  mov ds, ax                              
  0111  push si                                 
  0112  push di                                 
  0113  mov ax, word ptr [bp + 0xc]             
  0116  cmp ax, 0x200                           
  0119  je 0x140                                
  011B  cmp ax, 0x201                           
  011E  jne 0x147                               
L_0120:
  0120  push word ptr [0x8fa0]                  
  0124  push 0x10                               
  0126  push 0                                  
  0128  push 0                                  
  012A  push 0                                  
  012C  lcall 0, 0xffff                         ; USER.SendMessage
  0131  push word ptr [0x8ed0]                  
  0135  lcall 0, 0xffff                         ; USER.SetActiveWindow
  013A  push cs                                 
  013B  call 0x39                               
  013E  jmp 0x147                               
L_0140:
  0140  cmp word ptr [0x84], 1                  
  0145  je 0x120                                
L_0147:
  0147  push word ptr [bp + 0xe]                
  014A  push word ptr [bp + 0xc]                
  014D  push word ptr [bp + 0xa]                
  0150  push word ptr [bp + 8]                  
  0153  push word ptr [bp + 6]                  
  0156  lcall 0, 0xffff                         ; USER.DefWindowProc
  015B  pop di                                  
  015C  pop si                                  
  015D  pop ds                                  
  015E  pop bp                                  
  015F  dec bp                                  
  0160  retf 0xa                                

;--- BuildIniPath (seg2:0163) ------------------------------
  0163  mov ax, ss                              
  0165  nop                                     
  0166  inc bp                                  
  0167  push bp                                 
  0168  mov bp, sp                              
  016A  push ds                                 
  016B  mov ds, ax                              
  016D  sub sp, 4                               
  0170  push si                                 
  0171  push di                                 
  0172  push word ptr [bp + 6]                  
  0175  push word ptr [bp + 0xa]                
  0178  push word ptr [bp + 8]                  
  017B  push word ptr [bp + 0xc]                
  017E  lcall 0, 0xffff                         ; KERNEL.GetModuleFileName
  0183  mov cx, ax                              
  0185  mov dx, word ptr [bp + 0xa]             
  0188  mov ax, word ptr [bp + 8]               
  018B  add ax, cx                              
  018D  mov word ptr [bp - 4], dx               
  0190  mov word ptr [bp - 6], ax               
  0193  jmp 0x1ba                               
L_0195:
  0195  les bx, ptr [bp - 6]                    
  0198  mov al, byte ptr es:[bx]                
  019B  cwde                                    
  019C  cmp ax, 0x5c                            ; "yright 1994 Borland Intl."
  019F  je 0x1aa                                
  01A1  mov al, byte ptr es:[bx]                
  01A4  cwde                                    
  01A5  cmp ax, 0x3a                            
  01A8  jne 0x1b6                               
L_01AA:
  01AA  inc word ptr [bp - 6]                   
  01AD  les bx, ptr [bp - 6]                    
  01B0  mov byte ptr es:[bx], 0                 
  01B4  jmp 0x1c2                               
L_01B6:
  01B6  dec cx                                  
  01B7  dec word ptr [bp - 6]                   
L_01BA:
  01BA  mov ax, word ptr [bp - 6]               
  01BD  cmp ax, word ptr [bp + 8]               
  01C0  ja 0x195                                
L_01C2:
  01C2  mov ax, cx                              
  01C4  add ax, 0xd                             
  01C7  cmp ax, word ptr [bp + 0xc]             
  01CA  jge 0x1df                               
  01CC  push word ptr [bp + 0xa]                
  01CF  push word ptr [bp + 8]                  
  01D2  push word ptr [bp + 0x10]               
  01D5  push word ptr [bp + 0xe]                
L_01D8:
  01D8  lcall 0, 0xffff                         ; KERNEL.lstrcat
  01DD  jmp 0x1eb                               
L_01DF:
  01DF  push word ptr [bp + 0xa]                
  01E2  push word ptr [bp + 8]                  
  01E5  push ds                                 
  01E6  push 0x7f22                             
  01E9  jmp 0x1d8                               
L_01EB:
  01EB  pop di                                  
  01EC  pop si                                  
  01ED  pop cx                                  
  01EE  pop cx                                  
  01EF  pop ds                                  
  01F0  pop bp                                  
  01F1  dec bp                                  
  01F2  retf                                    

;--- EnableSysMenuArtItems (seg2:01F3) ------------------------------
  01F3  mov ax, ss                              
  01F5  nop                                     
  01F6  inc bp                                  
  01F7  push bp                                 
  01F8  mov bp, sp                              
  01FA  push ds                                 
  01FB  mov ds, ax                              
  01FD  sub sp, 4                               
  0200  push si                                 
  0201  push di                                 
  0202  push word ptr [0x8fa0]                  
  0206  push 0                                  
  0208  lcall 0, 0xffff                         ; USER.GetSystemMenu
  020D  mov word ptr [bp - 6], ax               
  0210  cmp word ptr [bp + 6], 1                
  0214  jne 0x21d                               
  0216  mov word ptr [bp + 6], 0x400            
  021B  jmp 0x222                               
L_021D:
  021D  mov word ptr [bp + 6], 0x401            
L_0222:
  0222  mov word ptr [bp - 4], 0xa              
  0227  jmp 0x23a                               
L_0229:
  0229  push word ptr [bp - 6]                  
  022C  push word ptr [bp - 4]                  
  022F  push word ptr [bp + 6]                  
  0232  lcall 0, 0xffff                         ; USER.EnableMenuItem
  0237  inc word ptr [bp - 4]                   
L_023A:
  023A  cmp word ptr [bp - 4], 0xd              
  023E  jle 0x229                               
  0240  push word ptr [bp - 6]                  
  0243  lcall 0, 0xffff                         ; USER.DrawMenuBar
  0248  pop di                                  
  0249  pop si                                  
  024A  pop cx                                  
  024B  pop cx                                  
  024C  pop ds                                  
  024D  pop bp                                  
  024E  dec bp                                  
  024F  retf                                    

;--- HandleResetRequest (seg2:0250) ------------------------------
  0250  mov ax, ss                              
  0252  nop                                     
  0253  push ds                                 
  0254  mov ds, ax                              
  0256  push si                                 
  0257  push di                                 
  0258  mov word ptr [0x78], 0                  
  025E  cmp word ptr [0x76], 0                  
  0263  jne 0x281                               
  0265  cmp word ptr [0x8e], 0                  
  026A  jne 0x27c                               
  026C  les bx, ptr [0x8f98]                    
  0270  mov word ptr es:[bx + 6], 0             
  0276  mov word ptr es:[bx + 4], 0             
L_027C:
  027C  nop                                     
  027D  push cs                                 
  027E  call 0xd79                              
L_0281:
  0281  cmp word ptr [0x76], 1                  
  0286  jne 0x297                               
  0288  mov word ptr [0x7a], 4                  
  028E  push cs                                 
  028F  call 0x8f                               
  0292  nop                                     
  0293  push cs                                 
  0294  call 0xd79                              
L_0297:
  0297  pop di                                  
  0298  pop si                                  
  0299  pop ds                                  
  029A  retf                                    

;--- WinMain (seg2:029B) ------------------------------
  029B  mov ax, ss                              
  029D  nop                                     
  029E  inc bp                                  
  029F  push bp                                 
  02A0  mov bp, sp                              
  02A2  push ds                                 
  02A3  mov ds, ax                              
  02A5  sub sp, 0x190                           
  02A9  push si                                 
  02AA  push di                                 
  02AB  mov ax, word ptr [bp + 0xe]             
  02AE  mov word ptr [0x8f68], ax               
  02B1  lcall 0, 0xffff                         ; USER.GetActiveWindow
  02B6  mov word ptr [0x8ed0], ax               
  02B9  push cs                                 
  02BA  call 0x63                               ; "1994 Borland Intl."
  02BD  mov word ptr [0x8eb0], ax               
  02C0  mov word ptr [0x8eb0], ax               
  02C3  push ss                                 
  02C4  lea ax, [bp - 0x7e]                     
  02C7  push ax                                 
  02C8  lcall 0, 0xffff                         ; PushErrorFrame
  02CD  add sp, 4                               
  02D0  push ss                                 
  02D1  lea ax, [bp - 0x7c]                     
  02D4  push ax                                 
  02D5  lcall 0, 0xffff                         ; rtl_setjmp
  02DA  or ax, ax                               
  02DC  je 0x2e1                                
  02DE  jmp 0x8ad                               
L_02E1:
  02E1  cmp word ptr [bp + 0xc], 0              
  02E5  je 0x304                                
  02E7  push ds                                 
  02E8  push 0x7d9c                             ; "ArtMain"
  02EB  push 0                                  
  02ED  push 0                                  
  02EF  lcall 0, 0xffff                         ; USER.FindWindow
  02F4  mov word ptr [bp - 0xa], ax             
  02F7  push ax                                 
  02F8  push 9                                  
  02FA  lcall 0, 0xffff                         ; USER.ShowWindow
  02FF  xor ax, ax                              
  0301  jmp 0x8e8                               
L_0304:
  0304  mov word ptr [bp - 0x34], 0x2020        
  0309  mov word ptr [bp - 0x30], 0xffff        ; SEG ClipCursorToDesktop
  030E  mov word ptr [bp - 0x32], 0xffff        ; ArtMain_WndProc
  0313  mov word ptr [bp - 0x2e], 0             
  0318  mov word ptr [bp - 0x2c], 0             
  031D  mov ax, word ptr [bp + 0xe]             
  0320  mov word ptr [bp - 0x2a], ax            
  0323  push ax                                 
  0324  push 0                                  
  0326  push 1                                  
  0328  lcall 0, 0xffff                         ; USER.LoadIcon
  032D  mov word ptr [bp - 0x28], ax            
  0330  push 0                                  
  0332  push 0                                  
  0334  push 0x7f00                             
  0337  lcall 0, 0xffff                         ; USER.LoadCursor
  033C  mov word ptr [bp - 0x26], ax            
  033F  push 4                                  
  0341  lcall 0, 0xffff                         ; GDI.GetStockObject
  0346  mov word ptr [bp - 0x24], ax            
  0349  mov word ptr [bp - 0x20], 0             
  034E  mov word ptr [bp - 0x22], 0             
  0353  mov word ptr [bp - 0x1c], ds            
  0356  mov word ptr [bp - 0x1e], 0x7d9c        ; "ArtMain"
  035B  push ss                                 
  035C  lea ax, [bp - 0x34]                     
  035F  push ax                                 
  0360  lcall 0, 0xffff                         ; USER.RegisterClass
  0365  mov word ptr [bp - 0x4e], 0x2020        ; "land C++ - Copyright 1994 Borland Intl."
  036A  mov word ptr [bp - 0x4a], 0xffff        ; SEG ClipCursorToDesktop
  036F  mov word ptr [bp - 0x4c], 0xffff        ; Ebony_WndProc
  0374  mov word ptr [bp - 0x48], 0             
  0379  mov word ptr [bp - 0x46], 0             
  037E  mov ax, word ptr [bp + 0xe]             
  0381  mov word ptr [bp - 0x44], ax            
  0384  push ax                                 
  0385  push 0                                  
  0387  push 1                                  
  0389  lcall 0, 0xffff                         ; USER.LoadIcon
  038E  mov word ptr [bp - 0x42], ax            
  0391  push 0                                  
  0393  push 0                                  
  0395  push 0x7f00                             
  0398  lcall 0, 0xffff                         ; USER.LoadCursor
  039D  mov word ptr [bp - 0x40], ax            
  03A0  push 4                                  
  03A2  lcall 0, 0xffff                         ; GDI.GetStockObject
  03A7  mov word ptr [bp - 0x3e], ax            
  03AA  mov word ptr [bp - 0x3a], 0             
  03AF  mov word ptr [bp - 0x3c], 0             
  03B4  mov word ptr [bp - 0x36], ds            
  03B7  mov word ptr [bp - 0x38], 0x7da4        ; "Ebony"
  03BC  push ss                                 
  03BD  lea ax, [bp - 0x4e]                     ; "land C++ - Copyright 1994 Borland Intl."
  03C0  push ax                                 
  03C1  lcall 0, 0xffff                         ; USER.RegisterClass
  03C6  push 0x20                               
  03C8  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  03CD  add ax, ax                              
  03CF  add ax, word ptr [0x7e32]               
  03D3  mov word ptr [0x8f5c], ax               
  03D6  push 0x21                               
  03D8  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  03DD  add ax, ax                              
  03DF  add ax, word ptr [0x7e34]               
  03E3  push ax                                 
  03E4  push 4                                  
  03E6  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  03EB  pop dx                                  
  03EC  add dx, ax                              
  03EE  push dx                                 
  03EF  push 6                                  
  03F1  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  03F6  pop dx                                  
  03F7  sub dx, ax                              
  03F9  mov word ptr [0x8f5e], dx               
  03FD  push 0                                  
  03FF  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  0404  mov word ptr [0x8eb4], ax               
  0407  push 1                                  
  0409  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  040E  mov word ptr [0x8eb6], ax               
  0411  mov word ptr [0x8ed2], 0                
  0417  mov ax, word ptr [0x8eb4]               
  041A  add ax, 0x28                            
  041D  mov word ptr [0x8ed6], ax               
  0420  mov word ptr [0x8ed4], 0                
  0426  mov ax, word ptr [0x8eb6]               
  0429  mov word ptr [0x8ed8], ax               
  042C  mov dx, word ptr [bp + 0xa]             
  042F  mov ax, word ptr [bp + 8]               
  0432  mov word ptr [bp + 0xa], dx             
  0435  mov word ptr [bp + 8], ax               
  0438  push word ptr [0x92]                    
  043C  push word ptr [0x90]                    
  0440  push 0x80                               
  0443  push ds                                 
  0444  push 0x7db2                             ; "Lvngwrld.ini"
  0447  push word ptr [bp + 0xe]                
  044A  push cs                                 
  044B  call 0x163                              
  044E  add sp, 0xc                             
  0451  push ds                                 
  0452  push 0x7f24                             ; "Artside"
  0455  push ds                                 
  0456  push 0x7f2c                             ; "ArtFile"
  0459  push ds                                 
  045A  push 0x7f34                             ; "lvngwrld.art"
  045D  push ds                                 
  045E  push 0x8eda                             
  0461  push 0xff                               
  0464  push ds                                 
  0465  push 0x7db2                             ; "Lvngwrld.ini"
  0468  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileString
  046D  push ds                                 
  046E  push 0x7f24                             ; "Artside"
  0471  push ds                                 
  0472  push 0x7f41                             ; "xPos"
  0475  push -3                                 
  0477  push ds                                 
  0478  push 0x7db2                             ; "Lvngwrld.ini"
  047B  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  0480  mov word ptr [0x8f60], ax               
  0483  push ds                                 
  0484  push 0x7f24                             ; "Artside"
  0487  push ds                                 
  0488  push 0x7f46                             ; "yPos"
  048B  push -1                                 
  048D  push ds                                 
  048E  push 0x7db2                             ; "Lvngwrld.ini"
  0491  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  0496  mov word ptr [0x8f62], ax               
  0499  push ds                                 
  049A  push 0x7f24                             ; "Artside"
  049D  push ds                                 
  049E  push 0x7f4b                             ; "xSize"
  04A1  push word ptr [0x8f5c]                  
  04A5  push ds                                 
  04A6  push 0x7db2                             ; "Lvngwrld.ini"
  04A9  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  04AE  mov word ptr [0x8f64], ax               
  04B1  push ds                                 
  04B2  push 0x7f24                             ; "Artside"
  04B5  push ds                                 
  04B6  push 0x7f51                             ; "ySize"
  04B9  push word ptr [0x8f5e]                  
  04BD  push ds                                 
  04BE  push 0x7db2                             ; "Lvngwrld.ini"
  04C1  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  04C6  mov word ptr [0x8f66], ax               
  04C9  push ds                                 
  04CA  push 0x7f24                             ; "Artside"
  04CD  push ds                                 
  04CE  push 0x7f57                             ; "StatIndDiff"
  04D1  push 0                                  
  04D3  push ds                                 
  04D4  push 0x7db2                             ; "Lvngwrld.ini"
  04D7  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  04DC  mov word ptr [0x8f6e], ax               
  04DF  mov ax, word ptr [0x8eb4]               
  04E2  cdq                                     
  04E3  sub ax, dx                              
  04E5  sar ax, 1                               
  04E7  push ax                                 
  04E8  mov ax, word ptr [0x8f64]               
  04EB  cdq                                     
  04EC  sub ax, dx                              
  04EE  sar ax, 1                               
  04F0  pop dx                                  
  04F1  sub dx, ax                              
  04F3  mov word ptr [0x8f60], dx               
  04F7  mov ax, word ptr [0x8eb6]               
  04FA  cdq                                     
  04FB  sub ax, dx                              
  04FD  sar ax, 1                               
  04FF  push ax                                 
  0500  mov ax, word ptr [0x8f66]               
  0503  cdq                                     
  0504  sub ax, dx                              
  0506  sar ax, 1                               
  0508  pop dx                                  
  0509  sub dx, ax                              
  050B  mov word ptr [0x8f62], dx               
  050F  push ds                                 
  0510  push 0x7f63                             ; "Gallery"
  0513  push ds                                 
  0514  push 0x7f6b                             ; "ScreenDelay"
  0517  push 0x1e                               
  0519  push ds                                 
  051A  push 0x7db2                             ; "Lvngwrld.ini"
  051D  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  0522  mov word ptr [0x8eb2], ax               
  0525  push ds                                 
  0526  push 0x7f63                             ; "Gallery"
  0529  push ds                                 
  052A  push 0x7f77                             ; "DemoMode"
  052D  push 0                                  
  052F  push ds                                 
  0530  push 0x7db2                             ; "Lvngwrld.ini"
  0533  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  0538  mov word ptr [0x76], ax                 
  053B  push ds                                 
  053C  push 0x7f63                             ; "Gallery"
  053F  push ds                                 
  0540  push 0x7f80                             ; "MonthCycle"
  0543  push ds                                 
  0544  push 0x7f8b                             ; "YYYYYYYYYYYY"
  0547  push ds                                 
  0548  push 0x8eb8                             
  054B  push 0xff                               
  054E  push ds                                 
  054F  push 0x7db2                             ; "Lvngwrld.ini"
  0552  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileString
  0557  push 0                                  
  0559  push 0x18                               
  055B  push ds                                 
  055C  push 0x7da4                             ; "Ebony"
  055F  push ds                                 
  0560  push 0x7daa                             ; "Gallery"
  0563  push 0x8008                             ; "on Failed"
  0566  push 0                                  
  0568  push 0                                  
  056A  push 0                                  
  056C  push word ptr [0x8eb4]                  
  0570  push word ptr [0x8eb6]                  
  0574  push 0                                  
  0576  push 0                                  
  0578  push word ptr [bp + 0xe]                
  057B  push 0                                  
  057D  push 0                                  
  057F  lcall 0, 0xffff                         ; USER.CreateWindowEx
  0584  mov word ptr [bp - 6], ax               
  0587  mov word ptr [0x8fa2], ax               
  058A  push 0                                  
  058C  push 0x18                               
  058E  push ds                                 
  058F  push 0x7d9c                             ; "ArtMain"
  0592  push ds                                 
  0593  push 0x7daa                             ; "Gallery"
  0596  push 0x8008                             ; "on Failed"
  0599  push 0                                  
  059B  push word ptr [0x8f60]                  
  059F  push word ptr [0x8f62]                  
  05A3  push word ptr [0x8f64]                  
  05A7  push word ptr [0x8f66]                  
  05AB  push 0                                  
  05AD  push 0                                  
  05AF  push word ptr [bp + 0xe]                
  05B2  push 0                                  
  05B4  push 0                                  
  05B6  lcall 0, 0xffff                         ; USER.CreateWindowEx
  05BB  mov word ptr [bp - 4], ax               
  05BE  mov word ptr [0x8fa0], ax               
  05C1  push ss                                 
  05C2  lea ax, [bp - 0x10e]                    
  05C6  push ax                                 
  05C7  push 0x90                               
  05CA  lcall 0, 0xffff                         ; KERNEL.GetWindowsDirectory
  05CF  push ss                                 
  05D0  lea ax, [bp - 0x10e]                    
  05D4  push ax                                 
  05D5  push ds                                 
  05D6  push 0x7f98                             ; "\GALLERY.HP"
  05D9  lcall 0, 0xffff                         ; KERNEL.lstrcat
  05DE  mov byte ptr [0x9c], 0                  
  05E3  push 0x8180                             
  05E6  push ss                                 
  05E7  lea ax, [bp - 0x10e]                    
  05EB  push ax                                 
  05EC  lcall 0, 0xffff                         ; BC450RTL.#152
  05F1  add sp, 6                               
  05F4  mov word ptr [bp - 0xa], ax             
  05F7  push ax                                 
  05F8  lcall 0, 0xffff                         ; BC450RTL.#94
  05FD  pop cx                                  
  05FE  mov word ptr [bp - 0xc], dx             
  0601  mov word ptr [bp - 0xe], ax             
  0604  push 0                                  
  0606  push 0                                  
  0608  push 0                                  
  060A  push word ptr [bp - 0xa]                
  060D  lcall 0, 0xffff                         ; rtl_lseek
  0612  add sp, 8                               
  0615  push word ptr [bp - 0xe]                
  0618  push ds                                 
  0619  push 0x9c                               
  061C  push word ptr [bp - 0xa]                
  061F  lcall 0, 0xffff                         ; BC450RTL.#165
  0624  add sp, 8                               
  0627  mov bx, word ptr [bp - 0xe]             
  062A  mov byte ptr [bx + 0x9d], 0             
  062F  push word ptr [bp - 0xa]                
  0632  lcall 0, 0xffff                         ; BC450RTL.#39
  0637  pop cx                                  
  0638  mov dx, word ptr [bp + 0xa]             
  063B  mov si, word ptr [bp + 8]               
  063E  push ds                                 
  063F  pop es                                  
  0640  mov di, 0x7fa5                          
  0643  cld                                     
  0644  xor ax, ax                              
  0646  mov cx, 0xffff                          
  0649  repne scasb al, byte ptr es:[di]        
  064B  not cx                                  
  064D  sub di, cx                              
  064F  push ds                                 
  0650  mov ds, dx                              
  0652  xor ax, ax                              
  0654  repe cmpsb byte ptr [si], byte ptr es:[di]
  0656  pop ds                                  
  0657  je 0x65e                                
  0659  sbb ax, ax                              
  065B  sbb ax, 0xffff                          
L_065E:
  065E  or ax, ax                               
  0660  je 0x68c                                
  0662  mov dx, word ptr [bp + 0xa]             
  0665  mov si, word ptr [bp + 8]               
  0668  push ds                                 
  0669  pop es                                  
  066A  mov di, 0x7fa8                          
  066D  cld                                     
  066E  xor ax, ax                              
  0670  mov cx, 0xffff                          
  0673  repne scasb al, byte ptr es:[di]        
  0675  not cx                                  
  0677  sub di, cx                              
  0679  push ds                                 
  067A  mov ds, dx                              
  067C  xor ax, ax                              
  067E  repe cmpsb byte ptr [si], byte ptr es:[di]
  0680  pop ds                                  
  0681  je 0x688                                
  0683  sbb ax, ax                              
  0685  sbb ax, 0xffff                          
L_0688:
  0688  or ax, ax                               
  068A  jne 0x692                               
L_068C:
  068C  mov word ptr [0x8e], 1                  
L_0692:
  0692  cmp word ptr [0x8e], 1                  
  0697  jne 0x6e2                               
  0699  push word ptr [bp - 4]                  
  069C  push word ptr [bp + 0xe]                
  069F  lcall 0, 0xffff                         ; ShowPreferencesDialog
  06A4  add sp, 4                               
  06A7  mov word ptr [0x8ed2], 0                
  06AD  mov ax, word ptr [0x8eb4]               
  06B0  mov word ptr [0x8ed6], ax               
  06B3  mov word ptr [0x8ed4], 0                
  06B9  mov ax, word ptr [0x8eb6]               
  06BC  mov word ptr [0x8ed8], ax               
  06BF  push ds                                 
  06C0  push 0x8ed2                             
  06C3  lcall 0, 0xffff                         ; USER.ClipCursor
  06C8  push word ptr [0x8ed0]                  
  06CC  lcall 0, 0xffff                         ; USER.SetActiveWindow
  06D1  push cs                                 
  06D2  call 0x39                               
  06D5  nop                                     
  06D6  push cs                                 
  06D7  call 0xd79                              
  06DA  push 0                                  
  06DC  lcall 0, 0xffff                         ; rtl_exit
  06E1  pop cx                                  
L_06E2:
  06E2  push word ptr [bp - 4]                  
  06E5  push 0                                  
  06E7  lcall 0, 0xffff                         ; USER.GetSystemMenu
  06EC  mov word ptr [bp - 0x12], ax            
  06EF  lea ax, [bp - 0x18]                     
  06F2  push ss                                 
  06F3  push ax                                 
  06F4  push ds                                 
  06F5  push 0x7e3c                             
  06F8  mov cx, 6                               
  06FB  lcall 0, 0xffff                         ; rtl_memcpy
  0700  push word ptr [bp - 0x12]               
  0703  push 0x800                              
  0706  push 0                                  
  0708  push 0                                  
  070A  push 0                                  
  070C  lcall 0, 0xffff                         ; USER.AppendMenu
  0711  mov word ptr [bp - 0x1a], 0             
  0716  lea ax, [bp - 0x18]                     
  0719  mov word ptr [bp - 8], ax               
  071C  jmp 0x754                               
L_071E:
  071E  push word ptr [0x8f8a]                  
  0722  mov bx, word ptr [bp - 8]               
  0725  push word ptr ss:[bx]                   
  0728  push ss                                 
  0729  lea ax, [bp - 0x192]                    
  072D  push ax                                 
  072E  push 0x64                               ; "994 Borland Intl."
  0730  push 0                                  
  0732  lcall 0, 0xffff                         ; USER.GetMenuString
  0737  push word ptr [bp - 0x12]               
  073A  push 0                                  
  073C  mov bx, word ptr [bp - 8]               
  073F  push word ptr ss:[bx]                   
  0742  push ss                                 
  0743  lea ax, [bp - 0x192]                    
  0747  push ax                                 
  0748  lcall 0, 0xffff                         ; USER.AppendMenu
  074D  add word ptr [bp - 8], 2                
  0751  inc word ptr [bp - 0x1a]                
L_0754:
  0754  mov bx, word ptr [bp - 8]               
  0757  cmp word ptr ss:[bx], 0                 
  075B  jge 0x71e                               
  075D  push word ptr [0x8f88]                  
  0761  push 3                                  
  0763  lcall 0, 0xffff                         ; USER.GetSubMenu
  0768  mov word ptr [bp - 0x10], ax            
  076B  push word ptr [0x8f88]                  
  076F  push 3                                  
  0771  push ss                                 
  0772  lea ax, [bp - 0x192]                    
  0776  push ax                                 
  0777  push 0x64                               ; "994 Borland Intl."
  0779  push 0x400                              
  077C  lcall 0, 0xffff                         ; USER.GetMenuString
  0781  push word ptr [bp - 0x12]               
  0784  push 0x10                               
  0786  push word ptr [bp - 0x10]               
  0789  push ss                                 
  078A  lea ax, [bp - 0x192]                    
  078E  push ax                                 
  078F  lcall 0, 0xffff                         ; USER.AppendMenu
  0794  push word ptr [bp - 6]                  
  0797  push word ptr [bp + 6]                  
  079A  lcall 0, 0xffff                         ; USER.ShowWindow
  079F  push word ptr [bp - 6]                  
  07A2  lcall 0, 0xffff                         ; USER.UpdateWindow
  07A7  push word ptr [bp - 4]                  
  07AA  push word ptr [bp + 6]                  
  07AD  lcall 0, 0xffff                         ; USER.ShowWindow
  07B2  push word ptr [bp - 4]                  
  07B5  lcall 0, 0xffff                         ; USER.UpdateWindow
  07BA  push word ptr [bp - 4]                  
  07BD  lcall 0, 0xffff                         ; USER.SetCapture
  07C2  push cs                                 
  07C3  call 0x15                               
  07C6  push ss                                 
  07C7  lea ax, [bp - 0x12c]                    
  07CB  push ax                                 
  07CC  lcall 0, 0xffff                         ; PushErrorFrame
  07D1  add sp, 4                               
  07D4  push ss                                 
  07D5  lea ax, [bp - 0x12a]                    
  07D9  push ax                                 
  07DA  lcall 0, 0xffff                         ; rtl_setjmp
  07DF  or ax, ax                               
  07E1  jne 0x7fb                               
  07E3  push 0                                  
  07E5  push ds                                 
  07E6  push 0x8eda                             
  07E9  push word ptr [bp - 4]                  
  07EC  nop                                     
  07ED  push cs                                 
  07EE  call 0x162e                             
  07F1  add sp, 8                               
  07F4  lcall 0, 0xffff                         ; PopErrorFrame
  07F9  jmp 0x83b                               
L_07FB:
  07FB  mov byte ptr [bp - 0x12b], 0            
  0800  push word ptr [0x985c]                  
  0804  push word ptr [bp - 4]                  
  0807  nop                                     
  0808  push cs                                 
  0809  call 0x1ce7                             
  080C  add sp, 4                               
  080F  or ax, ax                               
  0811  je 0x81b                                
  0813  push word ptr [bp - 4]                  
  0816  lcall 0, 0xffff                         ; USER.PostQuitMessage
L_081B:
  081B  cmp byte ptr [bp - 0x12b], 0            
  0820  je 0x83b                                
  0822  lcall 0, 0xffff                         ; PopErrorFrame
  0827  push word ptr [0x9860]                  
  082B  push word ptr [0x985e]                  
  082F  push word ptr [0x985c]                  
  0833  lcall 0, 0xffff                         ; rtl_throw_helper
  0838  add sp, 6                               
L_083B:
  083B  push ss                                 
  083C  lea ax, [bp - 0x60]                     ; "ht 1994 Borland Intl."
  083F  push ax                                 
  0840  push 0                                  
  0842  push 0                                  
  0844  push 0                                  
  0846  push 1                                  
  0848  lcall 0, 0xffff                         ; USER.PeekMessage
  084D  or ax, ax                               
  084F  je 0x889                                
  0851  cmp word ptr [0x7e38], 0                
  0856  je 0x86d                                
  0858  push ss                                 
  0859  lea ax, [bp - 0x60]                     ; "ht 1994 Borland Intl."
  085C  push ax                                 
  085D  push word ptr [0x7e38]                  
  0861  lcall 0, 0xffff                         ; DlgPreProcessMessage
  0866  add sp, 6                               
  0869  or ax, ax                               
  086B  jne 0x83b                               
L_086D:
  086D  cmp word ptr [bp - 0x5e], 0x12          ; "ight 1994 Borland Intl."
  0871  je 0x894                                
  0873  push ss                                 
  0874  lea ax, [bp - 0x60]                     ; "ht 1994 Borland Intl."
  0877  push ax                                 
  0878  lcall 0, 0xffff                         ; USER.TranslateMessage
  087D  push ss                                 
  087E  lea ax, [bp - 0x60]                     ; "ht 1994 Borland Intl."
  0881  push ax                                 
  0882  lcall 0, 0xffff                         ; USER.DispatchMessage
  0887  jmp 0x83b                               
L_0889:
  0889  push word ptr [bp - 4]                  
  088C  nop                                     
  088D  push cs                                 
  088E  call 0x12d3                             
  0891  pop cx                                  
  0892  jmp 0x83b                               
L_0894:
  0894  push word ptr [0x8f8a]                  
  0898  lcall 0, 0xffff                         ; USER.DestroyMenu
  089D  push 0                                  
  089F  push 0                                  
  08A1  lcall 0, 0xffff                         ; USER.ClipCursor
  08A6  lcall 0, 0xffff                         ; PopErrorFrame
  08AB  jmp 0x8e5                               
L_08AD:
  08AD  mov byte ptr [bp - 0x7d], 0             
  08B1  push -1                                 
  08B3  lcall 0, 0xffff                         ; USER.MessageBeep
  08B8  push word ptr [0x985c]                  
  08BC  push 0                                  
  08BE  nop                                     
  08BF  push cs                                 
  08C0  call 0x1ce7                             
  08C3  add sp, 4                               
  08C6  cmp byte ptr [bp - 0x7d], 0             
  08CA  je 0x8e5                                
  08CC  lcall 0, 0xffff                         ; PopErrorFrame
  08D1  push word ptr [0x9860]                  
  08D5  push word ptr [0x985e]                  
  08D9  push word ptr [0x985c]                  
  08DD  lcall 0, 0xffff                         ; rtl_throw_helper
  08E2  add sp, 6                               
L_08E5:
  08E5  mov ax, word ptr [bp - 0x5c]            ; "yright 1994 Borland Intl."
L_08E8:
  08E8  pop di                                  
  08E9  pop si                                  
  08EA  lea sp, [bp - 2]                        
  08ED  pop ds                                  
  08EE  pop bp                                  
  08EF  dec bp                                  
  08F0  retf 0xa                                

;--- sub_2_08F3 (seg2:08F3) ------------------------------
  08F3  db 0xff                                 
  08F4  inc word ptr [bx + si]                  
  08F6  add byte ptr [bx - 0x5e0], al           
  08FA  inc word ptr [bx + si]                  
  08FC  add byte ptr [bx + si], al              
  08FE  add byte ptr [bx + si], al              
  0900  add bh, bh                              ; seg2:1DDD
  0902  inc word ptr [bx + si]                  
  0904  add byte ptr [bx - 0x9e0], al           
  0908  inc word ptr [bx + si]                  
  090A  add byte ptr [bx + si], al              
  090C  add byte ptr [bx + si], al              
  090E  add byte ptr [bx + si], al              
  0910  add byte ptr [bx + si], al              
  0912  add al, bl                              
  0914  inc word ptr [bx + si]                  
  0916  add byte ptr [di], al                   
  0918  add byte ptr [bx + si], al              
  091A  add bh, bh                              
  091C  inc word ptr [0x500]                    
  0920  add byte ptr [bx + si], al              
  0922  add bh, bh                              ; seg2:08F3
  0924  inc word ptr [bx + si]                  
  0926  add byte ptr [di], al                   
  0928  add byte ptr [bx + si], al              
  092A  add bh, bh                              
  092C  call word ptr [0x500]                   
  0930  add byte ptr [bx + si], al              
  0932  add bh, bh                              ; seg2:0901
  0934  dec word ptr [si - 0x6f30]              
  0938  inc bp                                  
  0939  push bp                                 
  093A  mov bp, sp                              
  093C  push ds                                 
  093D  mov ds, ax                              
  093F  sub sp, 0x48                            
  0942  push si                                 
  0943  push di                                 
  0944  mov ax, 0xffff                          ; SEG ClipCursorToDesktop
  0947  mov bx, 0xffff                          ; seg2:090F
  094A  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  094F  les bx, ptr [bp + 8]                    
  0952  mov ax, word ptr es:[bx + 4]            
  0956  mov word ptr [bp - 0x2c], ax            
  0959  push ax                                 
  095A  push 0                                  
  095C  push 1                                  
  095E  lcall 0, 0xffff                         ; USER.LoadMenu
  0963  mov word ptr [0x8f8a], ax               
  0966  push ax                                 
  0967  push 0                                  
  0969  lcall 0, 0xffff                         ; USER.GetSubMenu
  096E  mov word ptr [0x8f88], ax               
  0971  push 0                                  ; + SEG AboutArtDlgProc
  0974  push 0xffff                             ; AboutArtDlgProc
  0977  push word ptr [bp - 0x2c]               
  097A  lcall 0, 0xffff                         ; KERNEL.MakeProcInstance
  097F  mov word ptr [0x8f72], dx               
  0983  mov word ptr [0x8f70], ax               
  0986  push 0                                  ; + SEG AboutImgDlgProc
  0989  push 0xffff                             ; AboutImgDlgProc
  098C  push word ptr [bp - 0x2c]               
  098F  lcall 0, 0xffff                         ; KERNEL.MakeProcInstance
  0994  mov word ptr [0x8f76], dx               
  0998  mov word ptr [0x8f74], ax               
  099B  push 0                                  ; + SEG AboutHelpDlgProc
  099E  push 0xffff                             ; AboutHelpDlgProc
  09A1  push word ptr [bp - 0x2c]               
  09A4  lcall 0, 0xffff                         ; KERNEL.MakeProcInstance
  09A9  mov word ptr [0x8f7a], dx               
  09AD  mov word ptr [0x8f78], ax               
  09B0  push 0                                  ; + SEG TimeDlgProc
  09B3  push 0xffff                             ; TimeDlgProc
  09B6  push word ptr [bp - 0x2c]               
  09B9  lcall 0, 0xffff                         ; KERNEL.MakeProcInstance
  09BE  mov word ptr [0x8f7e], dx               
  09C2  mov word ptr [0x8f7c], ax               
  09C5  push 0                                  ; + SEG ArtSelDlgProc
  09C8  push 0xffff                             ; ArtSelDlgProc
  09CB  push word ptr [bp - 0x2c]               
  09CE  lcall 0, 0xffff                         ; KERNEL.MakeProcInstance
  09D3  mov word ptr [0x8f86], dx               
  09D7  mov word ptr [0x8f84], ax               
  09DA  push word ptr [0x7e34]                  
  09DE  push word ptr [0x7e32]                  
  09E2  push word ptr [bp + 6]                  
  09E5  push word ptr [bp - 0x2c]               
  09E8  lcall 0, 0xffff                         ; DisplayInit
  09ED  add sp, 8                               
  09F0  or ax, ax                               
  09F2  jne 0xa0c                               
  09F4  push word ptr [bp + 6]                  
  09F7  push ds                                 
  09F8  push 0x7fab                             ; "There is not enough memory or system resources to run the Gallery"
  09FB  push ds                                 
  09FC  push 0x7fed                             ; "Sorry..."
  09FF  push 0x2010                             
  0A02  lcall 0, 0xffff                         ; USER.MessageBox
  0A07  xor ax, ax                              
  0A09  jmp 0xb52                               
L_0A0C:
  0A0C  push ss                                 
  0A0D  lea ax, [bp - 0x4a]                     
  0A10  push ax                                 
  0A11  lcall 0, 0xffff                         ; PushErrorFrame
  0A16  add sp, 4                               
  0A19  push ss                                 
  0A1A  lea ax, [bp - 0x48]                     
  0A1D  push ax                                 
  0A1E  lcall 0, 0xffff                         ; rtl_setjmp
  0A23  or ax, ax                               
  0A25  je 0xa2a                                
  0A27  jmp 0xb15                               
L_0A2A:
  0A2A  push 6                                  
  0A2C  lcall 0, 0xffff                         ; operator_new
  0A31  pop cx                                  
  0A32  mov word ptr [bp - 4], dx               
  0A35  mov word ptr [bp - 6], ax               
  0A38  or ax, dx                               
  0A3A  je 0xa79                                
  0A3C  mov word ptr [bp - 0x1c], 0xe           
  0A41  les bx, ptr [bp - 6]                    
  0A44  mov word ptr es:[bx + 2], 0x82c9        
  0A4A  add word ptr ss:[0x10], 1               
  0A50  adc word ptr ss:[0x12], 0               
  0A56  mov word ptr es:[bx + 2], 0x82dd        
  0A5C  add word ptr ss:[0x10], 1               
  0A62  adc word ptr ss:[0x12], 0               
  0A68  sub word ptr ss:[0x10], 2               
  0A6E  sbb word ptr ss:[0x12], 0               
  0A74  mov word ptr [bp - 0x1c], 6             
L_0A79:
  0A79  mov dx, word ptr [bp - 4]               
  0A7C  mov ax, word ptr [bp - 6]               
  0A7F  push dx                                 
  0A80  push ax                                 
  0A81  lcall 0, 0xffff                         ; ConstructObject
  0A86  add sp, 4                               
  0A89  mov word ptr [0x8f8e], dx               
  0A8D  mov word ptr [0x8f8c], ax               
  0A90  push 8                                  
  0A92  lcall 0, 0xffff                         ; operator_new
  0A97  pop cx                                  
  0A98  mov word ptr [bp - 8], dx               
  0A9B  mov word ptr [bp - 0xa], ax             
  0A9E  or ax, dx                               
  0AA0  je 0xadf                                
  0AA2  mov word ptr [bp - 0x1c], 0x1e          
  0AA7  les bx, ptr [bp - 0xa]                  
  0AAA  mov word ptr es:[bx + 2], 0x82c9        
  0AB0  add word ptr ss:[0x10], 1               
  0AB6  adc word ptr ss:[0x12], 0               
  0ABC  mov word ptr es:[bx + 2], 0x82b5        
  0AC2  add word ptr ss:[0x10], 1               
  0AC8  adc word ptr ss:[0x12], 0               
  0ACE  sub word ptr ss:[0x10], 2               
  0AD4  sbb word ptr ss:[0x12], 0               
  0ADA  mov word ptr [bp - 0x1c], 0x16          
L_0ADF:
  0ADF  mov dx, word ptr [bp - 8]               
  0AE2  mov ax, word ptr [bp - 0xa]             
  0AE5  push dx                                 
  0AE6  push ax                                 
  0AE7  lcall 0, 0xffff                         ; ConstructObject
  0AEC  add sp, 4                               
  0AEF  mov word ptr [0x8f9a], dx               
  0AF3  mov word ptr [0x8f98], ax               
  0AF6  push word ptr [bp + 6]                  
  0AF9  push word ptr [0x8f8e]                  
  0AFD  push word ptr [0x8f8c]                  
  0B01  lcall 0, 0xffff                         ; cWindow::SetHandle
  0B06  add sp, 6                               
  0B09  mov word ptr [bp - 0x2a], 1             
  0B0E  lcall 0, 0xffff                         ; PopErrorFrame
  0B13  jmp 0xb4f                               
L_0B15:
  0B15  mov byte ptr [bp - 0x49], 0             
  0B19  push word ptr [bp + 6]                  
  0B1C  push ds                                 
  0B1D  push 0x7ff6                             ; "Main Window Creation Failed"
  0B20  push ds                                 
  0B21  push 0x7f63                             ; "Gallery"
  0B24  push 0x10                               
  0B26  lcall 0, 0xffff                         ; USER.MessageBox
  0B2B  mov word ptr [bp - 0x2a], 0             
  0B30  cmp byte ptr [bp - 0x49], 0             
  0B34  je 0xb4f                                
  0B36  lcall 0, 0xffff                         ; PopErrorFrame
  0B3B  push word ptr [0x9860]                  
  0B3F  push word ptr [0x985e]                  
  0B43  push word ptr [0x985c]                  
  0B47  lcall 0, 0xffff                         ; rtl_throw_helper
  0B4C  add sp, 6                               
L_0B4F:
  0B4F  mov ax, word ptr [bp - 0x2a]            
L_0B52:
  0B52  mov dx, word ptr [bp - 0x28]            
  0B55  mov word ptr ss:[0x14], dx              
  0B5A  pop di                                  
  0B5B  pop si                                  
  0B5C  lea sp, [bp - 2]                        
  0B5F  pop ds                                  
  0B60  pop bp                                  
  0B61  dec bp                                  
  0B62  retf                                    

;--- ArtMainOnDestroy (seg2:0B63) ------------------------------
  0B63  mov ax, ss                              
  0B65  nop                                     
  0B66  inc bp                                  
  0B67  push bp                                 
  0B68  mov bp, sp                              
  0B6A  push ds                                 
  0B6B  mov ds, ax                              
  0B6D  sub sp, 6                               
  0B70  push si                                 
  0B71  push di                                 
  0B72  push ds                                 
  0B73  push 0x7f24                             ; "Artside"
  0B76  push ds                                 
  0B77  push 0x7f2c                             ; "ArtFile"
  0B7A  push ds                                 
  0B7B  push 0x8eda                             
  0B7E  push ds                                 
  0B7F  push 0x7db2                             ; "Lvngwrld.ini"
  0B82  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0B87  push ds                                 
  0B88  push 0x7f24                             ; "Artside"
  0B8B  push ds                                 
  0B8C  push 0x7f41                             ; "xPos"
  0B8F  push 0xa                                
  0B91  push ss                                 
  0B92  lea ax, [bp - 8]                        
  0B95  push ax                                 
  0B96  push word ptr [0x8f60]                  
  0B9A  lcall 0, 0xffff                         ; BC450RTL.#130
  0B9F  add sp, 8                               
  0BA2  push dx                                 
  0BA3  push ax                                 
  0BA4  push ds                                 
  0BA5  push 0x7db2                             ; "Lvngwrld.ini"
  0BA8  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0BAD  push ds                                 
  0BAE  push 0x7f24                             ; "Artside"
  0BB1  push ds                                 
  0BB2  push 0x7f46                             ; "yPos"
  0BB5  push 0xa                                
  0BB7  push ss                                 
  0BB8  lea ax, [bp - 8]                        
  0BBB  push ax                                 
  0BBC  push word ptr [0x8f62]                  
  0BC0  lcall 0, 0xffff                         ; BC450RTL.#130
  0BC5  add sp, 8                               
  0BC8  push dx                                 
  0BC9  push ax                                 
  0BCA  push ds                                 
  0BCB  push 0x7db2                             ; "Lvngwrld.ini"
  0BCE  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0BD3  push ds                                 
  0BD4  push 0x7f24                             ; "Artside"
  0BD7  push ds                                 
  0BD8  push 0x7f4b                             ; "xSize"
  0BDB  push 0xa                                
  0BDD  push ss                                 
  0BDE  lea ax, [bp - 8]                        
  0BE1  push ax                                 
  0BE2  push word ptr [0x8f64]                  
  0BE6  lcall 0, 0xffff                         ; BC450RTL.#130
  0BEB  add sp, 8                               
  0BEE  push dx                                 
  0BEF  push ax                                 
  0BF0  push ds                                 
  0BF1  push 0x7db2                             ; "Lvngwrld.ini"
  0BF4  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0BF9  push ds                                 
  0BFA  push 0x7f24                             ; "Artside"
  0BFD  push ds                                 
  0BFE  push 0x7f51                             ; "ySize"
  0C01  push 0xa                                
  0C03  push ss                                 
  0C04  lea ax, [bp - 8]                        
  0C07  push ax                                 
  0C08  push word ptr [0x8f66]                  
  0C0C  lcall 0, 0xffff                         ; BC450RTL.#130
  0C11  add sp, 8                               
  0C14  push dx                                 
  0C15  push ax                                 
  0C16  push ds                                 
  0C17  push 0x7db2                             ; "Lvngwrld.ini"
  0C1A  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0C1F  mov ax, word ptr [0x8f94]               
  0C22  or ax, word ptr [0x8f96]                
  0C26  je 0xc52                                
  0C28  push ds                                 
  0C29  push 0x7f24                             ; "Artside"
  0C2C  push ds                                 
  0C2D  push 0x7f57                             ; "StatIndDiff"
  0C30  push 0xa                                
  0C32  push ss                                 
  0C33  lea ax, [bp - 8]                        
  0C36  push ax                                 
  0C37  les bx, ptr [0x8f94]                    
  0C3B  push word ptr es:[bx + 0x18]            
  0C3F  lcall 0, 0xffff                         ; BC450RTL.#130
  0C44  add sp, 8                               
  0C47  push dx                                 
  0C48  push ax                                 
  0C49  push ds                                 
  0C4A  push 0x7db2                             ; "Lvngwrld.ini"
  0C4D  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
L_0C52:
  0C52  push ds                                 
  0C53  push 0x7f63                             ; "Gallery"
  0C56  push ds                                 
  0C57  push 0x7f6b                             ; "ScreenDelay"
  0C5A  push 0xa                                
  0C5C  push ss                                 
  0C5D  lea ax, [bp - 8]                        
  0C60  push ax                                 
  0C61  push word ptr [0x8eb2]                  
  0C65  lcall 0, 0xffff                         ; BC450RTL.#130
  0C6A  add sp, 8                               
  0C6D  push dx                                 
  0C6E  push ax                                 
  0C6F  push ds                                 
  0C70  push 0x7db2                             ; "Lvngwrld.ini"
  0C73  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0C78  push ds                                 
  0C79  push 0x7f63                             ; "Gallery"
  0C7C  push ds                                 
  0C7D  push 0x7f80                             ; "MonthCycle"
  0C80  push ds                                 
  0C81  push 0x8eb8                             
  0C84  push ds                                 
  0C85  push 0x7db2                             ; "Lvngwrld.ini"
  0C88  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0C8D  mov ax, word ptr [0x8f8c]               
  0C90  or ax, word ptr [0x8f8e]                
  0C94  je 0xcb2                                
  0C96  push word ptr [0x8f8e]                  
  0C9A  push word ptr [0x8f8c]                  
  0C9E  lcall 0, 0xffff                         ; operator_delete_far
  0CA3  add sp, 4                               
  0CA6  mov word ptr [0x8f8e], 0                
  0CAC  mov word ptr [0x8f8c], 0                
L_0CB2:
  0CB2  mov ax, word ptr [0x8f98]               
  0CB5  or ax, word ptr [0x8f9a]                
  0CB9  je 0xcd7                                
  0CBB  push word ptr [0x8f9a]                  
  0CBF  push word ptr [0x8f98]                  
  0CC3  lcall 0, 0xffff                         ; operator_delete_far
  0CC8  add sp, 4                               
  0CCB  mov word ptr [0x8f9a], 0                
  0CD1  mov word ptr [0x8f98], 0                
L_0CD7:
  0CD7  mov ax, word ptr [0x8f94]               
  0CDA  or ax, word ptr [0x8f96]                
  0CDE  je 0xcfc                                
  0CE0  push word ptr [0x8f96]                  
  0CE4  push word ptr [0x8f94]                  
  0CE8  lcall 0, 0xffff                         ; operator_delete_far
  0CED  add sp, 4                               
  0CF0  mov word ptr [0x8f96], 0                
  0CF6  mov word ptr [0x8f94], 0                
L_0CFC:
  0CFC  mov ax, word ptr [0x8f90]               
  0CFF  or ax, word ptr [0x8f92]                
  0D03  je 0xd21                                
  0D05  push word ptr [0x8f92]                  
  0D09  push word ptr [0x8f90]                  
  0D0D  lcall 0, 0xffff                         ; operator_delete_far
  0D12  add sp, 4                               
  0D15  mov word ptr [0x8f92], 0                
  0D1B  mov word ptr [0x8f90], 0                
L_0D21:
  0D21  mov ax, word ptr [0x8f9c]               
  0D24  or ax, word ptr [0x8f9e]                
  0D28  je 0xd5f                                
  0D2A  push word ptr [0x8f9e]                  
  0D2E  push word ptr [0x8f9c]                  
  0D32  lcall 0, 0xffff                         ; cWinColorTable::ClearDC
  0D37  add sp, 4                               
  0D3A  mov ax, word ptr [0x8f9c]               
  0D3D  or ax, word ptr [0x8f9e]                
  0D41  je 0xd5f                                
  0D43  push word ptr [0x8f9e]                  
  0D47  push word ptr [0x8f9c]                  
  0D4B  lcall 0, 0xffff                         ; operator_delete_far
  0D50  add sp, 4                               
  0D53  mov word ptr [0x8f9e], 0                
  0D59  mov word ptr [0x8f9c], 0                
L_0D5F:
  0D5F  push word ptr [0x8f68]                  
  0D63  lcall 0, 0xffff                         ; DisplayShutdown
  0D68  pop cx                                  
  0D69  push 0                                  
  0D6B  lcall 0, 0xffff                         ; USER.PostQuitMessage
  0D70  pop di                                  
  0D71  pop si                                  
  0D72  lea sp, [bp - 2]                        
  0D75  pop ds                                  
  0D76  pop bp                                  
  0D77  dec bp                                  
  0D78  retf                                    

;--- SavePreferences (seg2:0D79) ------------------------------
  0D79  mov ax, ss                              
  0D7B  nop                                     
  0D7C  inc bp                                  
  0D7D  push bp                                 
  0D7E  mov bp, sp                              
  0D80  push ds                                 
  0D81  mov ds, ax                              
  0D83  sub sp, 6                               
  0D86  push si                                 
  0D87  push di                                 
  0D88  push ds                                 
  0D89  push 0x7f24                             ; "Artside"
  0D8C  push ds                                 
  0D8D  push 0x7f2c                             ; "ArtFile"
  0D90  push ds                                 
  0D91  push 0x8eda                             
  0D94  push ds                                 
  0D95  push 0x7db2                             ; "Lvngwrld.ini"
  0D98  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0D9D  push ds                                 
  0D9E  push 0x7f24                             ; "Artside"
  0DA1  push ds                                 
  0DA2  push 0x7f41                             ; "xPos"
  0DA5  push 0xa                                
  0DA7  push ss                                 
  0DA8  lea ax, [bp - 8]                        
  0DAB  push ax                                 
  0DAC  push word ptr [0x8f60]                  
  0DB0  lcall 0, 0xffff                         ; BC450RTL.#130
  0DB5  add sp, 8                               
  0DB8  push dx                                 
  0DB9  push ax                                 
  0DBA  push ds                                 
  0DBB  push 0x7db2                             ; "Lvngwrld.ini"
  0DBE  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0DC3  push ds                                 
  0DC4  push 0x7f24                             ; "Artside"
  0DC7  push ds                                 
  0DC8  push 0x7f46                             ; "yPos"
  0DCB  push 0xa                                
  0DCD  push ss                                 
  0DCE  lea ax, [bp - 8]                        
  0DD1  push ax                                 
  0DD2  push word ptr [0x8f62]                  
  0DD6  lcall 0, 0xffff                         ; BC450RTL.#130
  0DDB  add sp, 8                               
  0DDE  push dx                                 
  0DDF  push ax                                 
  0DE0  push ds                                 
  0DE1  push 0x7db2                             ; "Lvngwrld.ini"
  0DE4  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0DE9  push ds                                 
  0DEA  push 0x7f24                             ; "Artside"
  0DED  push ds                                 
  0DEE  push 0x7f4b                             ; "xSize"
  0DF1  push 0xa                                
  0DF3  push ss                                 
  0DF4  lea ax, [bp - 8]                        
  0DF7  push ax                                 
  0DF8  push word ptr [0x8f64]                  
  0DFC  lcall 0, 0xffff                         ; BC450RTL.#130
  0E01  add sp, 8                               
  0E04  push dx                                 
  0E05  push ax                                 
  0E06  push ds                                 
  0E07  push 0x7db2                             ; "Lvngwrld.ini"
  0E0A  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0E0F  push ds                                 
  0E10  push 0x7f24                             ; "Artside"
  0E13  push ds                                 
  0E14  push 0x7f51                             ; "ySize"
  0E17  push 0xa                                
  0E19  push ss                                 
  0E1A  lea ax, [bp - 8]                        
  0E1D  push ax                                 
  0E1E  push word ptr [0x8f66]                  
  0E22  lcall 0, 0xffff                         ; BC450RTL.#130
  0E27  add sp, 8                               
  0E2A  push dx                                 
  0E2B  push ax                                 
  0E2C  push ds                                 
  0E2D  push 0x7db2                             ; "Lvngwrld.ini"
  0E30  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0E35  mov ax, word ptr [0x8f94]               
  0E38  or ax, word ptr [0x8f96]                
  0E3C  je 0xe68                                
  0E3E  push ds                                 
  0E3F  push 0x7f24                             ; "Artside"
  0E42  push ds                                 
  0E43  push 0x7f57                             ; "StatIndDiff"
  0E46  push 0xa                                
  0E48  push ss                                 
  0E49  lea ax, [bp - 8]                        
  0E4C  push ax                                 
  0E4D  les bx, ptr [0x8f94]                    
  0E51  push word ptr es:[bx + 0x18]            
  0E55  lcall 0, 0xffff                         ; BC450RTL.#130
  0E5A  add sp, 8                               
  0E5D  push dx                                 
  0E5E  push ax                                 
  0E5F  push ds                                 
  0E60  push 0x7db2                             ; "Lvngwrld.ini"
  0E63  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
L_0E68:
  0E68  push ds                                 
  0E69  push 0x7f63                             ; "Gallery"
  0E6C  push ds                                 
  0E6D  push 0x7f6b                             ; "ScreenDelay"
  0E70  push 0xa                                
  0E72  push ss                                 
  0E73  lea ax, [bp - 8]                        
  0E76  push ax                                 
  0E77  push word ptr [0x8eb2]                  
  0E7B  lcall 0, 0xffff                         ; BC450RTL.#130
  0E80  add sp, 8                               
  0E83  push dx                                 
  0E84  push ax                                 
  0E85  push ds                                 
  0E86  push 0x7db2                             ; "Lvngwrld.ini"
  0E89  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0E8E  push ds                                 
  0E8F  push 0x7f63                             ; "Gallery"
  0E92  push ds                                 
  0E93  push 0x7f80                             ; "MonthCycle"
  0E96  push ds                                 
  0E97  push 0x8eb8                             
  0E9A  push ds                                 
  0E9B  push 0x7db2                             ; "Lvngwrld.ini"
  0E9E  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0EA3  push ds                                 
  0EA4  push 0x7f24                             ; "Artside"
  0EA7  push ds                                 
  0EA8  push 0x8012                             ; "Cycling"
  0EAB  push 0xa                                
  0EAD  push ss                                 
  0EAE  lea ax, [bp - 8]                        
  0EB1  push ax                                 
  0EB2  push word ptr [0x8fbc]                  
  0EB6  lcall 0, 0xffff                         ; BC450RTL.#130
  0EBB  add sp, 8                               
  0EBE  push dx                                 
  0EBF  push ax                                 
  0EC0  push ds                                 
  0EC1  push 0x7db2                             ; "Lvngwrld.ini"
  0EC4  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0EC9  push ds                                 
  0ECA  push 0x7f63                             ; "Gallery"
  0ECD  push ds                                 
  0ECE  push 0x7f77                             ; "DemoMode"
  0ED1  push 0xa                                
  0ED3  push ss                                 
  0ED4  lea ax, [bp - 8]                        
  0ED7  push ax                                 
  0ED8  push word ptr [0x76]                    
  0EDC  lcall 0, 0xffff                         ; BC450RTL.#130
  0EE1  add sp, 8                               
  0EE4  push dx                                 
  0EE5  push ax                                 
  0EE6  push ds                                 
  0EE7  push 0x7db2                             ; "Lvngwrld.ini"
  0EEA  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0EEF  push ds                                 
  0EF0  push 0x7f24                             ; "Artside"
  0EF3  push ds                                 
  0EF4  push 0x801a                             ; "Brightness"
  0EF7  push 0xa                                
  0EF9  push ss                                 
  0EFA  lea ax, [bp - 8]                        
  0EFD  push ax                                 
  0EFE  wait                                    ; + OSFIX(5,0)
  0EFF  fld dword ptr [0x841a]                  
  0F03  lcall 0, 0xffff                         ; rtl_ftol
  0F08  push ax                                 
  0F09  lcall 0, 0xffff                         ; BC450RTL.#130
  0F0E  add sp, 8                               
  0F11  push dx                                 
  0F12  push ax                                 
  0F13  push ds                                 
  0F14  push 0x7db2                             ; "Lvngwrld.ini"
  0F17  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0F1C  pop di                                  
  0F1D  pop si                                  
  0F1E  lea sp, [bp - 2]                        
  0F21  pop ds                                  
  0F22  pop bp                                  
  0F23  dec bp                                  
  0F24  retf                                    

;--- ArtMainOnCommand (seg2:0F25) ------------------------------
  0F25  mov ax, ss                              
  0F27  nop                                     
  0F28  inc bp                                  
  0F29  push bp                                 
  0F2A  mov bp, sp                              
  0F2C  push ds                                 
  0F2D  mov ds, ax                              
  0F2F  push si                                 
  0F30  push di                                 
  0F31  push word ptr [bp + 6]                  
  0F34  push -6                                 
  0F36  lcall 0, 0xffff                         ; USER.GetWindowWord
  0F3B  mov dx, ax                              
  0F3D  mov ax, word ptr [bp + 8]               
  0F40  cmp ax, 0x66                            ; "4 Borland Intl."
  0F43  jne 0xf48                               
  0F45  jmp 0xfd0                               
L_0F48:
  0F48  cmp ax, 0xc6                            
  0F4B  je 0xfb1                                
  0F4D  cmp ax, 0xcb                            
  0F50  je 0xf55                                
  0F52  jmp 0xfe1                               
L_0F55:
  0F55  mov ax, word ptr [0x8f90]               
  0F58  or ax, word ptr [0x8f92]                
  0F5C  je 0xf80                                
  0F5E  les bx, ptr [0x8f90]                    
  0F62  cmp word ptr es:[bx + 0x40], 0          
  0F67  je 0xf80                                
  0F69  push dx                                 
  0F6A  push 0                                  
  0F6C  push 1                                  
  0F6E  push word ptr [bp + 6]                  
  0F71  push word ptr [0x8f7e]                  
  0F75  push word ptr [0x8f7c]                  
  0F79  lcall 0, 0xffff                         ; BWCC.#4
  0F7E  jmp 0xf9d                               
L_0F80:
  0F80  push dx                                 
  0F81  push 0                                  
  0F83  push 2                                  
  0F85  push word ptr [bp + 6]                  
  0F88  push word ptr [0x8f86]                  
  0F8C  push word ptr [0x8f84]                  
  0F90  push word ptr [0x8f96]                  
  0F94  push word ptr [0x8f94]                  
  0F98  lcall 0, 0xffff                         ; BWCC.#5
L_0F9D:
  0F9D  mov word ptr [0x7e38], ax               
  0FA0  push ax                                 
  0FA1  push 5                                  
  0FA3  lcall 0, 0xffff                         ; USER.ShowWindow
  0FA8  push 0                                  
  0FAA  push cs                                 
  0FAB  call 0x1f3                              
  0FAE  pop cx                                  
  0FAF  jmp 0xfdc                               
L_0FB1:
  0FB1  push dx                                 
  0FB2  push 0                                  
  0FB4  push 4                                  
  0FB6  push word ptr [bp + 6]                  
  0FB9  push word ptr [0x8f72]                  
  0FBD  push word ptr [0x8f70]                  
  0FC1  push word ptr [0x8f96]                  
  0FC5  push word ptr [0x8f94]                  
  0FC9  lcall 0, 0xffff                         ; BWCC.#3
  0FCE  jmp 0xfdc                               
L_0FD0:
  0FD0  push word ptr [bp + 6]                  
  0FD3  push dx                                 
  0FD4  lcall 0, 0xffff                         ; ShowPreferencesDialog
  0FD9  add sp, 4                               
L_0FDC:
  0FDC  mov ax, 1                               
  0FDF  jmp 0xfe3                               
L_0FE1:
  0FE1  xor ax, ax                              
L_0FE3:
  0FE3  pop di                                  
  0FE4  pop si                                  
  0FE5  pop ds                                  
  0FE6  pop bp                                  
  0FE7  dec bp                                  
  0FE8  retf                                    

;--- ArtMainOnRightButtonNop (seg2:0FE9) ------------------------------
  0FE9  mov ax, ss                              
  0FEB  nop                                     
  0FEC  push ds                                 
  0FED  mov ds, ax                              
  0FEF  push si                                 
  0FF0  push di                                 
  0FF1  pop di                                  
  0FF2  pop si                                  
  0FF3  pop ds                                  
  0FF4  retf                                    

;--- sub_2_0FF5 (seg2:0FF5) ------------------------------
  0FF5  mov ax, ss                              
  0FF7  nop                                     
  0FF8  push ds                                 
  0FF9  mov ds, ax                              
  0FFB  push si                                 
  0FFC  push di                                 
  0FFD  pop di                                  
  0FFE  pop si                                  
  0FFF  pop ds                                  
  1000  retf                                    

;--- ArtMainOnPaint (seg2:1001) ------------------------------
  1001  mov ax, ss                              
  1003  nop                                     
  1004  inc bp                                  
  1005  push bp                                 
  1006  mov bp, sp                              
  1008  push ds                                 
  1009  mov ds, ax                              
  100B  sub sp, 0x22                            
  100E  push si                                 
  100F  push di                                 
  1010  push word ptr [bp + 6]                  
  1013  push ss                                 
  1014  lea ax, [bp - 0x24]                     
  1017  push ax                                 
  1018  lcall 0, 0xffff                         ; USER.BeginPaint
  101D  push word ptr [bp - 0x20]               
  1020  push word ptr [bp - 0x1e]               
  1023  push word ptr [bp - 0x1c]               
  1026  push word ptr [bp - 0x1a]               
  1029  lcall 0, 0xffff                         ; GDI.CreateRectRgn
  102E  mov word ptr [bp - 4], ax               
  1031  push 1                                  
  1033  push ax                                 
  1034  push word ptr [bp - 0x24]               
  1037  push word ptr [bp + 6]                  
  103A  lcall 0, 0xffff                         ; DisplayPresent
  103F  add sp, 8                               
  1042  push word ptr [bp - 4]                  
  1045  lcall 0, 0xffff                         ; GDI.DeleteObject
  104A  push word ptr [bp + 6]                  
  104D  push ss                                 
  104E  lea ax, [bp - 0x24]                     
  1051  push ax                                 
  1052  lcall 0, 0xffff                         ; USER.EndPaint
  1057  pop di                                  
  1058  pop si                                  
  1059  lea sp, [bp - 2]                        
  105C  pop ds                                  
  105D  pop bp                                  
  105E  dec bp                                  
  105F  retf                                    

;--- ArtMainOnMove (seg2:1060) ------------------------------
  1060  mov ax, ss                              
  1062  nop                                     
  1063  inc bp                                  
  1064  push bp                                 
  1065  mov bp, sp                              
  1067  push ds                                 
  1068  mov ds, ax                              
  106A  sub sp, 8                               
  106D  push si                                 
  106E  push di                                 
  106F  push word ptr [bp + 6]                  
  1072  lcall 0, 0xffff                         ; USER.IsIconic
  1077  or ax, ax                               
  1079  jne 0x1094                              
  107B  push word ptr [bp + 6]                  
  107E  push ss                                 
  107F  lea ax, [bp - 0xa]                      
  1082  push ax                                 
  1083  lcall 0, 0xffff                         ; USER.GetWindowRect
  1088  mov ax, word ptr [bp - 0xa]             
  108B  mov word ptr [0x8f60], ax               
  108E  mov ax, word ptr [bp - 8]               
  1091  mov word ptr [0x8f62], ax               
L_1094:
  1094  pop di                                  
  1095  pop si                                  
  1096  lea sp, [bp - 2]                        
  1099  pop ds                                  
  109A  pop bp                                  
  109B  dec bp                                  
  109C  retf                                    

;--- ArtMainOnActivate (seg2:109D) ------------------------------
  109D  mov ax, ss                              
  109F  nop                                     
  10A0  inc bp                                  
  10A1  push bp                                 
  10A2  mov bp, sp                              
  10A4  push ds                                 
  10A5  mov ds, ax                              
  10A7  push si                                 
  10A8  push di                                 
  10A9  mov dx, word ptr [bp + 0xc]             
  10AC  or dx, dx                               
  10AE  je 0x10b4                               
  10B0  xor ax, ax                              
  10B2  jmp 0x10b7                              
L_10B4:
  10B4  mov ax, 1                               
L_10B7:
  10B7  mov word ptr [0x7e36], ax               
  10BA  cmp word ptr [bp + 8], 0                
  10BE  je 0x10d4                               
  10C0  or dx, dx                               
  10C2  jne 0x10d4                              
  10C4  cmp word ptr [0x8f6c], 0                
  10C9  je 0x10d4                               
  10CB  push word ptr [bp + 6]                  
  10CE  nop                                     
  10CF  push cs                                 
  10D0  call 0x10fa                             
  10D3  pop cx                                  
L_10D4:
  10D4  pop di                                  
  10D5  pop si                                  
  10D6  pop ds                                  
  10D7  pop bp                                  
  10D8  dec bp                                  
  10D9  retf                                    

;--- ArtMainOnMouseActivate (seg2:10DA) ------------------------------
  10DA  mov ax, ss                              
  10DC  nop                                     
  10DD  inc bp                                  
  10DE  push bp                                 
  10DF  mov bp, sp                              
  10E1  push ds                                 
  10E2  mov ds, ax                              
  10E4  push si                                 
  10E5  push di                                 
  10E6  cmp word ptr [bp + 0xa], 1              
  10EA  jne 0x10f1                              
  10EC  mov ax, 2                               
  10EF  jmp 0x10f4                              
L_10F1:
  10F1  mov ax, 1                               
L_10F4:
  10F4  pop di                                  
  10F5  pop si                                  
  10F6  pop ds                                  
  10F7  pop bp                                  
  10F8  dec bp                                  
  10F9  retf                                    

;--- ArtMainOnQueryNewPalette (seg2:10FA) ------------------------------
  10FA  mov ax, ss                              
  10FC  nop                                     
  10FD  inc bp                                  
  10FE  push bp                                 
  10FF  mov bp, sp                              
  1101  push ds                                 
  1102  mov ds, ax                              
  1104  sub sp, 0x1e                            
  1107  push si                                 
  1108  push di                                 
  1109  push word ptr [bp + 6]                  
  110C  lcall 0, 0xffff                         ; USER.IsIconic
  1111  or ax, ax                               
  1113  je 0x1120                               
  1115  mov word ptr [0x8f6c], 1                
  111B  xor ax, ax                              
  111D  jmp 0x11df                              
L_1120:
  1120  push ss                                 
  1121  lea ax, [bp - 0x20]                     
  1124  push ax                                 
  1125  lcall 0, 0xffff                         ; PushErrorFrame
  112A  add sp, 4                               
  112D  push ss                                 
  112E  lea ax, [bp - 0x1e]                     
  1131  push ax                                 
  1132  lcall 0, 0xffff                         ; rtl_setjmp
  1137  or ax, ax                               
  1139  jne 0x1179                              
  113B  mov ax, word ptr [0x8f9c]               
  113E  or ax, word ptr [0x8f9e]                
  1142  je 0x1172                               
  1144  push word ptr [0x8f9e]                  
  1148  push word ptr [0x8f9c]                  
  114C  lcall 0, 0xffff                         ; seg5:1681
  1151  add sp, 4                               
  1154  push word ptr [0x8f9e]                  
  1158  push word ptr [0x8f9c]                  
  115C  lcall 0, 0xffff                         ; cWinColorTable::Realize
  1161  add sp, 4                               
  1164  push word ptr [bp + 6]                  
  1167  push 0                                  
  1169  push 0                                  
  116B  push 0                                  
  116D  lcall 0, 0xffff                         ; USER.InvalidateRect
L_1172:
  1172  lcall 0, 0xffff                         ; PopErrorFrame
  1177  jmp 0x11dc                              
L_1179:
  1179  mov byte ptr [bp - 0x1f], 0             
  117D  mov ax, word ptr [0x8f9c]               
  1180  or ax, word ptr [0x8f9e]                
  1184  je 0x11a2                               
  1186  push word ptr [0x8f9e]                  
  118A  push word ptr [0x8f9c]                  
  118E  lcall 0, 0xffff                         ; operator_delete_far
  1193  add sp, 4                               
  1196  mov word ptr [0x8f9e], 0                
  119C  mov word ptr [0x8f9c], 0                
L_11A2:
  11A2  push word ptr [0x985c]                  
  11A6  push word ptr [bp + 6]                  
  11A9  nop                                     
  11AA  push cs                                 
  11AB  call 0x1ce7                             
  11AE  add sp, 4                               
  11B1  or ax, ax                               
  11B3  je 0x11bd                               
  11B5  push word ptr [bp + 6]                  
  11B8  push cs                                 
  11B9  call 0xb63                              
  11BC  pop cx                                  
L_11BD:
  11BD  cmp byte ptr [bp - 0x1f], 0             
  11C1  je 0x11dc                               
  11C3  lcall 0, 0xffff                         ; PopErrorFrame
  11C8  push word ptr [0x9860]                  
  11CC  push word ptr [0x985e]                  
  11D0  push word ptr [0x985c]                  
  11D4  lcall 0, 0xffff                         ; rtl_throw_helper
  11D9  add sp, 6                               
L_11DC:
  11DC  mov ax, 1                               
L_11DF:
  11DF  pop di                                  
  11E0  pop si                                  
  11E1  lea sp, [bp - 2]                        
  11E4  pop ds                                  
  11E5  pop bp                                  
  11E6  dec bp                                  
  11E7  retf                                    

;--- ArtMainOnPaletteChanged (seg2:11E8) ------------------------------
  11E8  mov ax, ss                              
  11EA  nop                                     
  11EB  inc bp                                  
  11EC  push bp                                 
  11ED  mov bp, sp                              
  11EF  push ds                                 
  11F0  mov ds, ax                              
  11F2  push si                                 
  11F3  push di                                 
  11F4  mov dx, word ptr [bp + 6]               
  11F7  cmp word ptr [bp + 8], dx               
  11FA  je 0x1212                               
  11FC  push dx                                 
  11FD  lcall 0, 0xffff                         ; USER.GetDC
  1202  push ax                                 
  1203  push 0xf                                
  1205  lcall 0, 0xffff                         ; GDI.GetStockObject
  120A  push ax                                 
  120B  push 1                                  
  120D  lcall 0, 0xffff                         ; USER.SelectPalette
L_1212:
  1212  pop di                                  
  1213  pop si                                  
  1214  pop ds                                  
  1215  pop bp                                  
  1216  dec bp                                  
  1217  retf                                    

;--- ArtMainOnDropFiles (seg2:1218) ------------------------------
  1218  mov ax, ss                              
  121A  nop                                     
  121B  inc bp                                  
  121C  push bp                                 
  121D  mov bp, sp                              
  121F  push ds                                 
  1220  mov ds, ax                              
  1222  sub sp, 0x9e                            
  1226  push si                                 
  1227  push di                                 
  1228  push word ptr [bp + 8]                  
  122B  push 0                                  
  122D  push ss                                 
  122E  lea ax, [bp - 0x82]                     
  1232  push ax                                 
  1233  push 0x80                               
  1236  lcall 0, 0xffff                         ; SHELL.DragQueryFile
  123B  push ss                                 
  123C  lea ax, [bp - 0xa0]                     
  1240  push ax                                 
  1241  lcall 0, 0xffff                         ; PushErrorFrame
  1246  add sp, 4                               
  1249  push ss                                 
  124A  lea ax, [bp - 0x9e]                     
  124E  push ax                                 
  124F  lcall 0, 0xffff                         ; rtl_setjmp
  1254  or ax, ax                               
  1256  jne 0x1282                              
  1258  push 0                                  
  125A  push ss                                 
  125B  lea ax, [bp - 0x82]                     
  125F  push ax                                 
  1260  push word ptr [bp + 6]                  
  1263  nop                                     
  1264  push cs                                 
  1265  call 0x162e                             
  1268  add sp, 8                               
  126B  push word ptr [bp + 6]                  
  126E  lcall 0, 0xffff                         ; USER.SetFocus
  1273  push word ptr [bp + 8]                  
  1276  lcall 0, 0xffff                         ; SHELL.DragFinish
  127B  lcall 0, 0xffff                         ; PopErrorFrame
  1280  jmp 0x12ca                              
L_1282:
  1282  mov byte ptr [bp - 0x9f], 0             
  1287  push word ptr [0x985c]                  
  128B  push word ptr [bp + 6]                  
  128E  nop                                     
  128F  push cs                                 
  1290  call 0x1ce7                             
  1293  add sp, 4                               
  1296  or ax, ax                               
  1298  je 0x12a2                               
  129A  push word ptr [bp + 6]                  
  129D  push cs                                 
  129E  call 0xb63                              
  12A1  pop cx                                  
L_12A2:
  12A2  push word ptr [bp + 8]                  
  12A5  lcall 0, 0xffff                         ; SHELL.DragFinish
  12AA  cmp byte ptr [bp - 0x9f], 0             
  12AF  je 0x12ca                               
  12B1  lcall 0, 0xffff                         ; PopErrorFrame
  12B6  push word ptr [0x9860]                  
  12BA  push word ptr [0x985e]                  
  12BE  push word ptr [0x985c]                  
  12C2  lcall 0, 0xffff                         ; rtl_throw_helper
  12C7  add sp, 6                               
L_12CA:
  12CA  pop di                                  
  12CB  pop si                                  
  12CC  lea sp, [bp - 2]                        
  12CF  pop ds                                  
  12D0  pop bp                                  
  12D1  dec bp                                  
  12D2  retf                                    

;--- ArtMainOnIdle (seg2:12D3) ------------------------------
  12D3  mov ax, ss                              
  12D5  nop                                     
  12D6  inc bp                                  
  12D7  push bp                                 
  12D8  mov bp, sp                              
  12DA  push ds                                 
  12DB  mov ds, ax                              
  12DD  sub sp, 0x22                            
  12E0  push si                                 
  12E1  push di                                 
  12E2  push ss                                 
  12E3  lea ax, [bp - 0x24]                     
  12E6  push ax                                 
  12E7  lcall 0, 0xffff                         ; PushErrorFrame
  12EC  add sp, 4                               
  12EF  push ss                                 
  12F0  lea ax, [bp - 0x22]                     
  12F3  push ax                                 
  12F4  lcall 0, 0xffff                         ; rtl_setjmp
  12F9  or ax, ax                               
  12FB  je 0x1300                               
  12FD  jmp 0x13c6                              
L_1300:
  1300  cmp word ptr [0x7c], 1                  
  1305  jne 0x1327                              
  1307  mov word ptr [0x7c], 0                  
  130D  cmp word ptr [0x76], 1                  
  1312  jne 0x131c                              
  1314  push cs                                 
  1315  call 0x8f                               
  1318  push cs                                 
  1319  call 0xd6                               
L_131C:
  131C  cmp word ptr [0x76], 0                  
  1321  jne 0x1327                              
  1323  push cs                                 
  1324  call 0x8f                               
L_1327:
  1327  cmp word ptr [0x7e38], 0                
  132C  jne 0x139f                              
  132E  push ss                                 
  132F  lea ax, [bp - 6]                        
  1332  push ax                                 
  1333  lcall 0, 0xffff                         ; rtl_dos_gettime
  1338  add sp, 4                               
  133B  cmp word ptr [0x78], 1                  
  1340  jne 0x1346                              
  1342  push cs                                 
  1343  call 0x250                              
L_1346:
  1346  mov al, byte ptr [bp - 3]               
  1349  mov ah, 0                               
  134B  cmp ax, word ptr [0x86]                 
  134F  je 0x139f                               
  1351  mov al, byte ptr [bp - 3]               
  1354  mov ah, 0                               
  1356  mov word ptr [0x86], ax                 
  1359  inc word ptr [0x88]                     
  135D  cmp word ptr [0x76], 0                  
  1362  jne 0x137e                              
  1364  mov ax, word ptr [0x88]                 
  1367  cmp ax, word ptr [0x8eb2]               
  136B  jle 0x137e                              
  136D  mov word ptr [0x88], 0                  
  1373  cmp word ptr [0x7e38], 0                
  1378  jne 0x137e                              
  137A  push cs                                 
  137B  call 0x8f                               
L_137E:
  137E  cmp word ptr [0x76], 1                  
  1383  jne 0x139f                              
  1385  mov ax, word ptr [0x88]                 
  1388  cmp ax, word ptr [0x7e]                 
  138C  jle 0x139f                              
  138E  cmp word ptr [0x7e38], 0                
  1393  jne 0x1399                              
  1395  push cs                                 
  1396  call 0xd6                               
L_1399:
  1399  mov word ptr [0x88], 0                  
L_139F:
  139F  mov ax, word ptr [0x8f94]               
  13A2  or ax, word ptr [0x8f96]                
  13A6  je 0x13bf                               
  13A8  cmp word ptr [0x7e36], 0                
  13AD  je 0x13bf                               
  13AF  push word ptr [0x8f96]                  
  13B3  push word ptr [0x8f94]                  
  13B7  lcall 0, 0xffff                         ; cArt::Idle
  13BC  add sp, 4                               
L_13BF:
  13BF  lcall 0, 0xffff                         ; PopErrorFrame
  13C4  jmp 0x1404                              
L_13C6:
  13C6  mov byte ptr [bp - 0x23], 0             
  13CA  push word ptr [0x985c]                  
  13CE  push word ptr [bp + 6]                  
  13D1  nop                                     
  13D2  push cs                                 
  13D3  call 0x1ce7                             
  13D6  add sp, 4                               
  13D9  or ax, ax                               
  13DB  je 0x13e5                               
  13DD  push word ptr [bp + 6]                  
  13E0  push cs                                 
  13E1  call 0xb63                              
  13E4  pop cx                                  
L_13E5:
  13E5  cmp byte ptr [bp - 0x23], 0             
  13E9  je 0x1404                               
  13EB  lcall 0, 0xffff                         ; PopErrorFrame
  13F0  push word ptr [0x9860]                  
  13F4  push word ptr [0x985e]                  
  13F8  push word ptr [0x985c]                  
  13FC  lcall 0, 0xffff                         ; rtl_throw_helper
  1401  add sp, 6                               
L_1404:
  1404  lcall 0, 0xffff                         ; DisplayFlush
  1409  pop di                                  
  140A  pop si                                  
  140B  lea sp, [bp - 2]                        
  140E  pop ds                                  
  140F  pop bp                                  
  1410  dec bp                                  
  1411  retf                                    

;--- ArtMainOpenFileDialog (seg2:1412) ------------------------------
  1412  mov ax, ss                              
  1414  nop                                     
  1415  inc bp                                  
  1416  push bp                                 
  1417  mov bp, sp                              
  1419  push ds                                 
  141A  mov ds, ax                              
  141C  sub sp, 0x66                            ; "4 Borland Intl."
  141F  push si                                 
  1420  push di                                 
  1421  push ss                                 
  1422  pop es                                  
  1423  lea di, [bp - 0x4a]                     
  1426  xor ax, ax                              
  1428  cld                                     
  1429  mov cx, 0x24                            
  142C  rep stosw word ptr es:[di], ax          
  142E  mov word ptr [bp - 0x48], 0             
  1433  mov word ptr [bp - 0x4a], 0x48          
  1438  mov ax, word ptr [bp + 6]               
  143B  mov word ptr [bp - 0x46], ax            
  143E  mov word ptr [bp - 0x40], ds            
  1441  mov word ptr [bp - 0x42], 0x7e42        ; "Art Plug-ins"
  1446  mov word ptr [bp - 0x34], 0             
  144B  mov word ptr [bp - 0x36], 1             
  1450  mov word ptr [bp - 0x30], ds            
  1453  mov word ptr [bp - 0x32], 0x7e56        
  1458  mov word ptr [bp - 0x2c], 0             
  145D  mov word ptr [bp - 0x2e], 0x80          
  1462  mov word ptr [bp - 0x18], 0             
  1467  mov word ptr [bp - 0x1a], 0x1004        
  146C  push ss                                 
  146D  lea ax, [bp - 0x4a]                     
  1470  push ax                                 
  1471  lcall 0, 0xffff                         ; COMMDLG.GetOpenFileName
  1476  or ax, ax                               
  1478  jne 0x147d                              
  147A  jmp 0x1530                              
L_147D:
  147D  push ss                                 
  147E  lea ax, [bp - 0x68]                     ; "Borland Intl."
  1481  push ax                                 
  1482  lcall 0, 0xffff                         ; PushErrorFrame
  1487  add sp, 4                               
  148A  push ss                                 
  148B  lea ax, [bp - 0x66]                     ; "4 Borland Intl."
  148E  push ax                                 
  148F  lcall 0, 0xffff                         ; rtl_setjmp
  1494  or ax, ax                               
  1496  jne 0x14f2                              
  1498  push ds                                 
  1499  push 0x8eda                             
  149C  push ds                                 
  149D  push 0x7e56                             
  14A0  lcall 0, 0xffff                         ; BC450RTL.#192
  14A5  add sp, 8                               
  14A8  or ax, ax                               
  14AA  je 0x14eb                               
  14AC  push 0                                  
  14AE  push ds                                 
  14AF  push 0x7e56                             
  14B2  push word ptr [bp + 6]                  
  14B5  nop                                     
  14B6  push cs                                 
  14B7  call 0x162e                             
  14BA  add sp, 8                               
  14BD  mov ax, ds                              
  14BF  mov si, 0x8eda                          
  14C2  push ds                                 
  14C3  pop es                                  
  14C4  mov di, 0x7e56                          
  14C7  cld                                     
  14C8  push ax                                 
  14C9  xor ax, ax                              
  14CB  mov cx, 0xffff                          
  14CE  repne scasb al, byte ptr es:[di]        
  14D0  not cx                                  
  14D2  sub di, cx                              
  14D4  shr cx, 1                               
  14D6  mov ax, ds                              
  14D8  pop ds                                  
  14D9  push ax                                 
  14DA  xchg di, si                             
  14DC  mov bx, ds                              
  14DE  mov ax, es                              
  14E0  mov ds, ax                              
  14E2  mov es, bx                              
  14E4  rep movsw word ptr es:[di], word ptr [si]
  14E6  adc cx, cx                              
  14E8  rep movsb byte ptr es:[di], byte ptr [si]
  14EA  pop ds                                  
L_14EB:
  14EB  lcall 0, 0xffff                         ; PopErrorFrame
  14F0  jmp 0x1530                              
L_14F2:
  14F2  mov byte ptr [bp - 0x67], 0             ; " Borland Intl."
  14F6  push word ptr [0x985c]                  
  14FA  push word ptr [bp + 6]                  
  14FD  nop                                     
  14FE  push cs                                 
  14FF  call 0x1ce7                             
  1502  add sp, 4                               
  1505  or ax, ax                               
  1507  je 0x1511                               
  1509  push word ptr [bp + 6]                  
  150C  push cs                                 
  150D  call 0xb63                              
  1510  pop cx                                  
L_1511:
  1511  cmp byte ptr [bp - 0x67], 0             ; " Borland Intl."
  1515  je 0x1530                               
  1517  lcall 0, 0xffff                         ; PopErrorFrame
  151C  push word ptr [0x9860]                  
  1520  push word ptr [0x985e]                  
  1524  push word ptr [0x985c]                  
  1528  lcall 0, 0xffff                         ; rtl_throw_helper
  152D  add sp, 6                               
L_1530:
  1530  pop di                                  
  1531  pop si                                  
  1532  lea sp, [bp - 2]                        
  1535  pop ds                                  
  1536  pop bp                                  
  1537  dec bp                                  
  1538  retf                                    

;--- SetPaletteAnimatable (seg2:1539) ------------------------------
  1539  mov ax, ss                              
  153B  nop                                     
  153C  inc bp                                  
  153D  push bp                                 
  153E  mov bp, sp                              
  1540  push ds                                 
  1541  mov ds, ax                              
  1543  push si                                 
  1544  push di                                 
  1545  mov ax, word ptr [bp + 6]               
  1548  mov word ptr [0x8f6a], ax               
  154B  mov ax, word ptr [0x8f90]               
  154E  or ax, word ptr [0x8f92]                
  1552  je 0x156e                               
  1554  les bx, ptr [0x8f90]                    
  1558  cmp word ptr es:[bx + 0x40], 0          
  155D  je 0x156e                               
  155F  les bx, ptr [0x8f94]                    
  1563  les bx, ptr es:[bx + 0x1a]              
  1567  mov ax, word ptr [0x8f6a]               
  156A  mov word ptr es:[bx + 0x56], ax         ; " - Copyright 1994 Borland Intl."
L_156E:
  156E  pop di                                  
  156F  pop si                                  
  1570  pop ds                                  
  1571  pop bp                                  
  1572  dec bp                                  
  1573  retf                                    

;--- sub_2_1574 (seg2:1574) ------------------------------
  1574  db 0xff                                 
  1575  inc word ptr [bx + si]                  
  1577  add byte ptr [bx - 0x5e0], al           
  157B  inc word ptr [bx + si]                  
  157D  add byte ptr [bx + si], al              
  157F  add byte ptr [bx + si], al              
  1581  add bh, bh                              ; seg2:1E27
  1583  inc word ptr [bx + si]                  
  1585  add byte ptr [bx - 0x9e0], al           
  1589  inc word ptr [bx + si]                  
  158B  add byte ptr [bx + si], al              
  158D  add byte ptr [bx + si], al              
  158F  add bh, bh                              ; seg2:1E39
  1591  inc word ptr [bx + si]                  
  1593  add byte ptr [bx - 0xde0], al           
  1597  inc word ptr [bx + si]                  
  1599  add byte ptr [bx + si], al              
  159B  add byte ptr [bx + si], al              
  159D  add bh, bh                              ; seg2:1E4E
  159F  inc word ptr [bx + si]                  
  15A1  add byte ptr [bx - 0x11e0], al          
  15A5  inc word ptr [bx + si]                  
  15A7  add byte ptr [bx + si], al              
  15A9  add byte ptr [bx + si], al              
  15AB  add bh, bh                              ; seg2:1E69
  15AD  inc word ptr [bx + si]                  
  15AF  add byte ptr [bx - 0x15e0], al          
  15B3  inc word ptr [bx + si]                  
  15B5  add byte ptr [bx + si], al              
  15B7  add byte ptr [bx + si], al              
  15B9  add bh, bh                              ; seg2:1E80
  15BB  inc word ptr [bx + si]                  
  15BD  add byte ptr [bx - 0x19e0], al          
  15C1  inc word ptr [bx + si]                  
  15C3  add byte ptr [bx + si], al              
  15C5  add byte ptr [bx + si], al              
  15C7  add byte ptr [bx + si], al              
  15C9  add byte ptr [bx + si], al              
  15CB  add al, cl                              
  15CD  inc word ptr [bx + si]                  
  15CF  add byte ptr [di], al                   
  15D1  add byte ptr [bx + si], al              
  15D3  add bh, bh                              
  15D5  inc word ptr [0x500]                    
  15D9  add byte ptr [bx + si], al              
  15DB  add bh, bh                              ; seg2:1574
  15DD  inc word ptr [bx + si]                  
  15DF  add byte ptr [di], al                   
  15E1  add byte ptr [bx + si], al              
  15E3  add bh, bh                              
  15E5  call word ptr [0x500]                   
  15E9  add byte ptr [bx + si], al              
  15EB  add bh, bh                              ; seg2:1582
  15ED  inc word ptr [bx + si]                  
  15EF  add byte ptr [di], al                   
  15F1  add byte ptr [bx + si], al              
  15F3  add bh, bh                              
  15F5  jmp word ptr [0x500]                    
  15F9  add byte ptr [bx + si], al              
  15FB  add bh, bh                              ; seg2:1590
  15FD  inc word ptr [bx + si]                  
  15FF  add byte ptr [di], al                   
  1601  add byte ptr [bx + si], al              
  1603  add bh, bh                              
  1605  push word ptr [0x500]                   
  1609  add byte ptr [bx + si], al              
  160B  add bh, bh                              ; seg2:159E
  160D  inc word ptr [bx + si]                  
  160F  add byte ptr [di], al                   
  1611  add byte ptr [bx + si], al              
  1613  add bh, bh                              
  1615  inc word ptr [bp]                       
  1618  add ax, 0                               
  161B  add bh, bh                              ; seg2:15AC
  161D  inc word ptr [bx + si]                  
  161F  add byte ptr [di], al                   
  1621  add byte ptr [bx + si], al              
  1623  add bh, bh                              
  1625  call word ptr [bp]                      
  1628  add ax, 0                               
  162B  add bh, bh                              ; seg2:15BA
  162D  dec word ptr [si - 0x6f30]              
  1631  inc bp                                  
  1632  push bp                                 
  1633  mov bp, sp                              
  1635  push ds                                 
  1636  mov ds, ax                              
  1638  sub sp, 0x44                            
  163B  push si                                 
  163C  push di                                 
  163D  mov ax, 0xffff                          ; SEG ClipCursorToDesktop
  1640  mov bx, 0xffff                          ; seg2:15C8
  1643  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1648  mov word ptr [bp - 0x3a], 0             
  164D  mov word ptr [bp - 0x3c], 0             
  1652  mov word ptr [bp - 0x3e], 0             
  1657  mov word ptr [bp - 0x40], 0             
  165C  mov word ptr [bp - 0x42], 0             
  1661  mov word ptr [bp - 0x44], 0             
  1666  push word ptr [0x8f68]                  
  166A  push 0                                  
  166C  push 0x3de                              
  166F  lcall 0, 0xffff                         ; USER.LoadCursor
  1674  push ax                                 
  1675  lcall 0, 0xffff                         ; USER.SetCursor
  167A  mov word ptr [bp - 0x46], ax            
  167D  push 0x4c                               ; "orland C++ - Copyright 1994 Borland Intl."
  167F  lcall 0, 0xffff                         ; operator_new
  1684  pop cx                                  
  1685  mov word ptr [bp - 4], dx               
  1688  mov word ptr [bp - 6], ax               
  168B  or ax, dx                               
  168D  je 0x16cc                               
  168F  mov word ptr [bp - 0x2c], 0xe           
  1694  les bx, ptr [bp - 6]                    
  1697  mov word ptr es:[bx + 2], 0x82c9        
  169D  add word ptr ss:[0x10], 1               
  16A3  adc word ptr ss:[0x12], 0               
  16A9  mov word ptr es:[bx + 2], 0x829d        
  16AF  add word ptr ss:[0x10], 1               
  16B5  adc word ptr ss:[0x12], 0               
  16BB  sub word ptr ss:[0x10], 2               
  16C1  sbb word ptr ss:[0x12], 0               
  16C7  mov word ptr [bp - 0x2c], 6             
L_16CC:
  16CC  mov dx, word ptr [bp - 4]               
  16CF  mov ax, word ptr [bp - 6]               
  16D2  push dx                                 
  16D3  push ax                                 
  16D4  lcall 0, 0xffff                         ; ConstructObject
  16D9  add sp, 4                               
  16DC  mov word ptr [bp - 0x3e], dx            
  16DF  mov word ptr [bp - 0x40], ax            
  16E2  push 0x16                               
  16E4  lcall 0, 0xffff                         ; operator_new
  16E9  pop cx                                  
  16EA  mov word ptr [bp - 8], dx               
  16ED  mov word ptr [bp - 0xa], ax             
  16F0  or ax, dx                               
  16F2  je 0x1743                               
  16F4  mov word ptr [bp - 0x2c], 0x1e          
  16F9  les bx, ptr [bp - 0xa]                  
  16FC  mov word ptr es:[bx + 2], 0x82c9        
  1702  add word ptr ss:[0x10], 1               
  1708  adc word ptr ss:[0x12], 0               
  170E  mov word ptr es:[bx + 2], 0x8225        
  1714  add word ptr ss:[0x10], 1               
  171A  adc word ptr ss:[0x12], 0               
  1720  mov word ptr es:[bx + 2], 0x8261        
  1726  add word ptr ss:[0x10], 1               
  172C  adc word ptr ss:[0x12], 0               
  1732  sub word ptr ss:[0x10], 3               
  1738  sbb word ptr ss:[0x12], 0               
  173E  mov word ptr [bp - 0x2c], 0x16          
L_1743:
  1743  mov dx, word ptr [bp - 8]               
  1746  mov ax, word ptr [bp - 0xa]             
  1749  push dx                                 
  174A  push ax                                 
  174B  lcall 0, 0xffff                         ; ConstructObject
  1750  add sp, 4                               
  1753  mov word ptr [bp - 0x3a], dx            
  1756  mov word ptr [bp - 0x3c], ax            
  1759  push word ptr [bp + 0xa]                
  175C  push word ptr [bp + 8]                  
  175F  push dx                                 
  1760  push ax                                 
  1761  nop                                     
  1762  push cs                                 
  1763  call 0x1def                             
  1766  add sp, 8                               
  1769  push word ptr [bp - 0x3a]               
  176C  push word ptr [bp - 0x3c]               
  176F  lcall 0, 0xffff                         ; cFile::Open
  1774  add sp, 4                               
  1777  push word ptr [bp - 0x3a]               
  177A  push word ptr [bp - 0x3c]               
  177D  push word ptr [bp - 0x3e]               
  1780  push word ptr [bp - 0x40]               
  1783  lcall 0, 0xffff                         ; cArtFile::Open
  1788  add sp, 8                               
  178B  les bx, ptr [bp - 0x40]                 
  178E  cmp word ptr es:[bx + 0x40], 0          
  1793  jne 0x1798                              
  1795  jmp 0x1862                              
L_1798:
  1798  push 0x20                               
  179A  lcall 0, 0xffff                         ; operator_new
  179F  pop cx                                  
  17A0  mov word ptr [bp - 0xc], dx             
  17A3  mov word ptr [bp - 0xe], ax             
  17A6  or ax, dx                               
  17A8  je 0x17f9                               
  17AA  mov word ptr [bp - 0x2c], 0x2e          
  17AF  les bx, ptr [bp - 0xe]                  
  17B2  mov word ptr es:[bx + 2], 0x82c9        
  17B8  add word ptr ss:[0x10], 1               
  17BE  adc word ptr ss:[0x12], 0               
  17C4  mov word ptr es:[bx + 2], 0x81c5        
  17CA  add word ptr ss:[0x10], 1               
  17D0  adc word ptr ss:[0x12], 0               
  17D6  mov word ptr es:[bx + 2], 0x81f5        
  17DC  add word ptr ss:[0x10], 1               
  17E2  adc word ptr ss:[0x12], 0               
  17E8  sub word ptr ss:[0x10], 3               
  17EE  sbb word ptr ss:[0x12], 0               
  17F4  mov word ptr [bp - 0x2c], 0x26          
L_17F9:
  17F9  mov dx, word ptr [bp - 0xc]             
  17FC  mov ax, word ptr [bp - 0xe]             
  17FF  push dx                                 
  1800  push ax                                 
  1801  lcall 0, 0xffff                         ; ConstructObject
  1806  add sp, 4                               
  1809  mov word ptr [bp - 0x42], dx            
  180C  mov word ptr [bp - 0x44], ax            
  180F  push 0x408                              
  1812  lcall 0, 0xffff                         ; operator_new
  1817  pop cx                                  
  1818  mov word ptr [bp - 0x10], dx            
  181B  mov word ptr [bp - 0x12], ax            
  181E  or ax, dx                               
  1820  je 0x1859                               
  1822  mov word ptr [bp - 0x2c], 0x3e          
  1827  push dx                                 
  1828  push word ptr [bp - 0x12]               
  182B  lcall 0, 0xffff                         ; cWinColorTable::Construct
  1830  add sp, 4                               
  1833  les bx, ptr [bp - 0x12]                 
  1836  mov word ptr es:[bx + 2], 0x81ad        
  183C  add word ptr ss:[0x10], 1               
  1842  adc word ptr ss:[0x12], 0               
  1848  sub word ptr ss:[0x10], 3               
  184E  sbb word ptr ss:[0x12], 0               
  1854  mov word ptr [bp - 0x2c], 0x36          
L_1859:
  1859  mov dx, word ptr [bp - 0x10]            
  185C  mov ax, word ptr [bp - 0x12]            
  185F  jmp 0x1933                              
L_1862:
  1862  push 0x22                               
  1864  lcall 0, 0xffff                         ; operator_new
  1869  pop cx                                  
  186A  mov word ptr [bp - 0x14], dx            
  186D  mov word ptr [bp - 0x16], ax            
  1870  or ax, dx                               
  1872  je 0x18c3                               
  1874  mov word ptr [bp - 0x2c], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  1879  les bx, ptr [bp - 0x16]                 
  187C  mov word ptr es:[bx + 2], 0x82c9        
  1882  add word ptr ss:[0x10], 1               
  1888  adc word ptr ss:[0x12], 0               
  188E  mov word ptr es:[bx + 2], 0x81c5        
  1894  add word ptr ss:[0x10], 1               
  189A  adc word ptr ss:[0x12], 0               
  18A0  mov word ptr es:[bx + 2], 0x817d        
  18A6  add word ptr ss:[0x10], 1               
  18AC  adc word ptr ss:[0x12], 0               
  18B2  sub word ptr ss:[0x10], 3               
  18B8  sbb word ptr ss:[0x12], 0               
  18BE  mov word ptr [bp - 0x2c], 0x46          
L_18C3:
  18C3  mov dx, word ptr [bp - 0x14]            
  18C6  mov ax, word ptr [bp - 0x16]            
  18C9  push dx                                 
  18CA  push ax                                 
  18CB  lcall 0, 0xffff                         ; ConstructObject
  18D0  add sp, 4                               
  18D3  mov word ptr [bp - 0x42], dx            
  18D6  mov word ptr [bp - 0x44], ax            
  18D9  les bx, ptr [bp - 0x44]                 
  18DC  mov ax, word ptr [bp + 0xc]             
  18DF  mov word ptr es:[bx + 0x18], ax         
  18E3  push 0x408                              
  18E6  lcall 0, 0xffff                         ; operator_new
  18EB  pop cx                                  
  18EC  mov word ptr [bp - 0x18], dx            
  18EF  mov word ptr [bp - 0x1a], ax            
  18F2  or ax, dx                               
  18F4  je 0x192d                               
  18F6  mov word ptr [bp - 0x2c], 0x5e          ; "ight 1994 Borland Intl."
  18FB  push dx                                 
  18FC  push word ptr [bp - 0x1a]               
  18FF  lcall 0, 0xffff                         ; cWinColorTable::Construct
  1904  add sp, 4                               
  1907  les bx, ptr [bp - 0x1a]                 
  190A  mov word ptr es:[bx + 2], 0x8165        
  1910  add word ptr ss:[0x10], 1               
  1916  adc word ptr ss:[0x12], 0               
  191C  sub word ptr ss:[0x10], 3               
  1922  sbb word ptr ss:[0x12], 0               
  1928  mov word ptr [bp - 0x2c], 0x56          ; " - Copyright 1994 Borland Intl."
L_192D:
  192D  mov dx, word ptr [bp - 0x18]            
  1930  mov ax, word ptr [bp - 0x1a]            
L_1933:
  1933  push dx                                 
  1934  push ax                                 
  1935  lcall 0, 0xffff                         ; ConstructObject
  193A  add sp, 4                               
  193D  mov word ptr [0x8f9e], dx               
  1941  mov word ptr [0x8f9c], ax               
  1944  push word ptr [bp + 6]                  
  1947  lcall 0, 0xffff                         ; USER.GetDC
  194C  push ax                                 
  194D  push word ptr [0x8f9e]                  
  1951  push word ptr [0x8f9c]                  
  1955  lcall 0, 0xffff                         ; cWinColorTable::SetDC
  195A  add sp, 6                               
  195D  push word ptr [0x8f9e]                  
  1961  push word ptr [0x8f9c]                  
  1965  lcall 0, 0xffff                         ; seg5:1681
  196A  add sp, 4                               
  196D  push word ptr [0x8f9e]                  
  1971  push word ptr [0x8f9c]                  
  1975  lcall 0, 0xffff                         ; cWinColorTable::Realize
  197A  add sp, 4                               
  197D  mov ax, 0x94                            
  1980  mov dx, ds                              
  1982  mov cx, 8                               
  1985  lcall 0, 0xffff                         ; rtl_push_struct_arg
  198A  push word ptr [bp - 0x42]               
  198D  push word ptr [bp - 0x44]               
  1990  lcall 0, 0xffff                         ; cArt::SetBounds
  1995  add sp, 0xc                             
  1998  push word ptr [0x8f8e]                  
  199C  push word ptr [0x8f8c]                  
  19A0  push word ptr [bp - 0x42]               
  19A3  push word ptr [bp - 0x44]               
  19A6  lcall 0, 0xffff                         ; cArt::SetWindow
  19AB  add sp, 8                               
  19AE  push word ptr [bp - 0x3e]               
  19B1  push word ptr [bp - 0x40]               
  19B4  push word ptr [bp - 0x42]               
  19B7  push word ptr [bp - 0x44]               
  19BA  lcall 0, 0xffff                         ; cArt::SetFile
  19BF  add sp, 8                               
  19C2  push word ptr [0x8f9a]                  
  19C6  push word ptr [0x8f98]                  
  19CA  push word ptr [bp - 0x42]               
  19CD  push word ptr [bp - 0x44]               
  19D0  lcall 0, 0xffff                         ; cArt::SetClock
  19D5  add sp, 8                               
  19D8  mov dx, word ptr [bp - 0x42]            
  19DB  mov ax, word ptr [bp - 0x44]            
  19DE  mov word ptr [0x8f96], dx               
  19E2  mov word ptr [0x8f94], ax               
  19E5  mov dx, word ptr [bp - 0x3e]            
  19E8  mov ax, word ptr [bp - 0x40]            
  19EB  mov word ptr [0x8f92], dx               
  19EF  mov word ptr [0x8f90], ax               
  19F2  push word ptr [0x8f6a]                  
  19F6  push cs                                 
  19F7  call 0x1539                             
  19FA  pop cx                                  
  19FB  push word ptr [bp - 0x46]               
  19FE  lcall 0, 0xffff                         ; USER.SetCursor
  1A03  push cs                                 
  1A04  call 0x15                               
  1A07  mov ax, word ptr [bp - 0x38]            
  1A0A  mov word ptr ss:[0x14], ax              
  1A0E  pop di                                  
  1A0F  pop si                                  
  1A10  lea sp, [bp - 2]                        
  1A13  pop ds                                  
  1A14  pop bp                                  
  1A15  dec bp                                  
  1A16  retf                                    

;--- ArtMain_WndProc (seg2:1A17) ------------------------------
  1A17  mov ax, ss                              
  1A19  nop                                     
  1A1A  inc bp                                  
  1A1B  push bp                                 
  1A1C  mov bp, sp                              
  1A1E  push ds                                 
  1A1F  mov ds, ax                              
  1A21  sub sp, 0xe                             
  1A24  push si                                 
  1A25  push di                                 
  1A26  mov ax, word ptr [bp + 0xc]             
  1A29  mov word ptr [bp - 4], ax               
  1A2C  mov cx, 0x14                            
  1A2F  mov bx, 0x1c97                          
L_1A32:
  1A32  mov ax, word ptr cs:[bx]                
  1A35  cmp ax, word ptr [bp - 4]               
  1A38  je 0x1a42                               
  1A3A  add bx, 2                               
  1A3D  loop 0x1a32                             
  1A3F  jmp 0x1c78                              
L_1A42:
  1A42  jmp word ptr cs:[bx + 0x28]             
  1A46  push word ptr [0x7e38]                  
  1A4A  lcall 0, 0xffff                         ; USER.DestroyWindow
  1A4F  mov word ptr [0x7e38], 0                
  1A55  push 1                                  
  1A57  push cs                                 
  1A58  call 0x1f3                              
  1A5B  pop cx                                  
  1A5C  jmp 0x1b53                              
  1A5F  push word ptr [bp + 8]                  
  1A62  push word ptr [bp + 6]                  
  1A65  push word ptr [bp + 0xe]                
  1A68  push cs                                 
  1A69  call 0x935                              
  1A6C  add sp, 6                               
  1A6F  or ax, ax                               
  1A71  je 0x1a79                               
  1A73  xor dx, dx                              
  1A75  xor ax, ax                              
  1A77  jmp 0x1a7f                              
L_1A79:
  1A79  mov dx, 0xffff                          
  1A7C  mov ax, 0xffff                          
L_1A7F:
  1A7F  jmp 0x1c8c                              
  1A82  push word ptr [bp + 0xe]                
  1A85  push cs                                 
  1A86  call 0xb63                              
  1A89  jmp 0x1bc6                              
  1A8C  push word ptr [bp + 8]                  
  1A8F  push word ptr [bp + 6]                  
  1A92  push word ptr [bp + 0xa]                
  1A95  push word ptr [bp + 0xe]                
  1A98  push cs                                 
  1A99  call 0xf25                              
  1A9C  add sp, 8                               
  1A9F  jmp 0x1b53                              
  1AA2  push word ptr [bp + 8]                  
  1AA5  push word ptr [bp + 6]                  
  1AA8  push word ptr [bp + 0xa]                
  1AAB  push word ptr [bp + 0xe]                
  1AAE  push cs                                 
  1AAF  call 0xf25                              
  1AB2  add sp, 8                               
  1AB5  xor ax, ax                              
  1AB7  xor dx, dx                              
  1AB9  or ax, ax                               
  1ABB  je 0x1ac0                               
  1ABD  jmp 0x1c78                              
L_1AC0:
  1AC0  cmp dx, 1                               
  1AC3  je 0x1ac8                               
  1AC5  jmp 0x1c78                              
L_1AC8:
  1AC8  jmp 0x1c71                              
  1ACB  cmp word ptr [0x84], 1                  
  1AD0  je 0x1ad5                               
  1AD2  jmp 0x1c78                              
L_1AD5:
  1AD5  mov ax, word ptr [bp + 0xa]             
  1AD8  cmp ax, 0x11                            
  1ADB  je 0x1af9                               
  1ADD  push word ptr [bp + 0xe]                
  1AE0  push 0x10                               
  1AE2  push 0                                  
  1AE4  push 0                                  
  1AE6  push 0                                  
  1AE8  lcall 0, 0xffff                         ; USER.SendMessage
  1AED  push word ptr [0x8ed0]                  
  1AF1  lcall 0, 0xffff                         ; USER.SetActiveWindow
  1AF6  jmp 0x1c78                              
L_1AF9:
  1AF9  push cs                                 
  1AFA  call 0x39                               
  1AFD  mov word ptr [bp - 8], 0xfa             
  1B02  mov word ptr [bp - 6], 0xc8             
  1B07  mov word ptr [0x84], 0                  
  1B0D  push word ptr [bp + 0xe]                
  1B10  push ss                                 
  1B11  lea ax, [bp - 8]                        
  1B14  push ax                                 
  1B15  lcall 0, 0xffff                         ; USER.ClientToScreen
  1B1A  push word ptr [0x8f88]                  
  1B1E  push 0                                  
  1B20  push word ptr [bp - 8]                  
  1B23  push word ptr [bp - 6]                  
  1B26  push 0                                  
  1B28  push word ptr [bp + 0xe]                
  1B2B  push 0                                  
  1B2D  push 0                                  
  1B2F  lcall 0, 0xffff                         ; USER.TrackPopupMenu
  1B34  jmp 0x1c78                              
  1B37  cmp word ptr [0x84], 0                  
  1B3C  jne 0x1b5a                              
  1B3E  push word ptr [bp + 0xa]                
  1B41  push word ptr [bp + 8]                  
  1B44  push word ptr [bp + 6]                  
  1B47  push 0                                  
  1B49  push word ptr [bp + 0xe]                
  1B4C  push cs                                 
  1B4D  call 0xfe9                              
  1B50  add sp, 0xa                             
L_1B53:
  1B53  xor dx, dx                              
  1B55  xor ax, ax                              
  1B57  jmp 0x1c8c                              
L_1B5A:
  1B5A  push word ptr [bp + 0xe]                
  1B5D  push 0x10                               
  1B5F  push 0                                  
  1B61  push 0                                  
  1B63  push 0                                  
  1B65  lcall 0, 0xffff                         ; USER.SendMessage
  1B6A  push word ptr [0x8ed0]                  
  1B6E  lcall 0, 0xffff                         ; USER.SetActiveWindow
L_1B73:
  1B73  push cs                                 
  1B74  call 0x39                               
  1B77  lcall 0, 0xffff                         ; USER.ReleaseCapture
  1B7C  jmp 0x1c78                              
  1B7F  cmp word ptr [0x84], 0                  
  1B84  jne 0x1b88                              
  1B86  jmp 0x1b53                              
L_1B88:
  1B88  inc word ptr [0x8c]                     
  1B8C  cmp word ptr [0x8c], 5                  
  1B91  jg 0x1b96                               
  1B93  jmp 0x1c78                              
L_1B96:
  1B96  push word ptr [0x8ed0]                  
  1B9A  lcall 0, 0xffff                         ; USER.SetActiveWindow
  1B9F  push word ptr [bp + 0xe]                
  1BA2  push 0x10                               
  1BA4  push 0                                  
  1BA6  push 0                                  
  1BA8  push 0                                  
  1BAA  lcall 0, 0xffff                         ; USER.SendMessage
  1BAF  jmp 0x1b73                              
  1BB1  mov ax, word ptr [0x8f94]               
  1BB4  or ax, word ptr [0x8f96]                
  1BB8  jne 0x1bbd                              
  1BBA  jmp 0x1c78                              
L_1BBD:
  1BBD  jmp 0x1b53                              
  1BBF  push word ptr [bp + 0xe]                
  1BC2  push cs                                 
  1BC3  call 0x1001                             
L_1BC6:
  1BC6  pop cx                                  
  1BC7  jmp 0x1b53                              
  1BC9  push word ptr [bp + 8]                  
  1BCC  push word ptr [bp + 6]                  
  1BCF  push word ptr [bp + 0xe]                
  1BD2  push cs                                 
  1BD3  call 0x1060                             
  1BD6  add sp, 6                               
  1BD9  jmp 0x1b53                              
  1BDC  cmp word ptr [bp + 0xa], 0              
  1BE0  je 0x1be5                               
  1BE2  jmp 0x1b53                              
L_1BE5:
  1BE5  push word ptr [bp + 0xe]                
  1BE8  push ss                                 
  1BE9  lea ax, [bp - 0x10]                     
  1BEC  push ax                                 
  1BED  lcall 0, 0xffff                         ; USER.GetWindowRect
  1BF2  mov ax, word ptr [bp - 0xc]             
  1BF5  sub ax, word ptr [bp - 0x10]            
  1BF8  mov word ptr [0x8f64], ax               
  1BFB  mov ax, word ptr [bp - 0xa]             
  1BFE  sub ax, word ptr [bp - 0xe]             
  1C01  mov word ptr [0x8f66], ax               
  1C04  push word ptr [bp + 0xe]                
  1C07  push 0                                  
  1C09  push 0                                  
  1C0B  push 0                                  
  1C0D  lcall 0, 0xffff                         ; USER.InvalidateRect
  1C12  jmp 0x1b53                              
  1C15  push word ptr [bp + 8]                  
  1C18  push word ptr [bp + 6]                  
  1C1B  push word ptr [bp + 0xa]                
  1C1E  push word ptr [bp + 0xe]                
  1C21  push cs                                 
  1C22  call 0x109d                             
  1C25  add sp, 8                               
  1C28  jmp 0x1b53                              
  1C2B  push word ptr [bp + 8]                  
  1C2E  push word ptr [bp + 6]                  
  1C31  push word ptr [bp + 0xa]                
  1C34  push word ptr [bp + 0xe]                
  1C37  push cs                                 
  1C38  call 0x10da                             
  1C3B  add sp, 8                               
  1C3E  cdq                                     
  1C3F  jmp 0x1c8c                              
  1C41  push word ptr [bp + 0xe]                
  1C44  push cs                                 
  1C45  call 0x10fa                             
  1C48  pop cx                                  
  1C49  xor dx, dx                              
  1C4B  jmp 0x1c8c                              
  1C4D  push word ptr [bp + 0xa]                
  1C50  push word ptr [bp + 0xe]                
  1C53  push cs                                 
  1C54  call 0x11e8                             
  1C57  add sp, 4                               
  1C5A  jmp 0x1b53                              
  1C5D  cmp word ptr [0x7e38], 0                
  1C62  jne 0x1c78                              
  1C64  push word ptr [bp + 0xa]                
  1C67  push word ptr [bp + 0xe]                
  1C6A  push cs                                 
  1C6B  call 0x1218                             
  1C6E  add sp, 4                               
L_1C71:
  1C71  xor dx, dx                              
  1C73  mov ax, 1                               
  1C76  jmp 0x1c8c                              
L_1C78:
  1C78  push word ptr [bp + 0xe]                
  1C7B  push word ptr [bp + 0xc]                
  1C7E  push word ptr [bp + 0xa]                
  1C81  push word ptr [bp + 8]                  
  1C84  push word ptr [bp + 6]                  
  1C87  lcall 0, 0xffff                         ; USER.DefWindowProc
L_1C8C:
  1C8C  pop di                                  
  1C8D  pop si                                  
  1C8E  lea sp, [bp - 2]                        
  1C91  pop ds                                  
  1C92  pop bp                                  
  1C93  dec bp                                  
  1C94  retf 0xa                                
  1C97  add word ptr [bx + si], ax              
  1C99  add al, byte ptr [bx + si]              
  1C9B  add ax, word ptr [bx + si]              
  1C9D  add ax, 0x600                           
  1CA0  add byte ptr [bx], cl                   
  1CA2  add byte ptr [si], dl                   
  1CA4  add byte ptr [bx + di], ah              
  1CA6  add byte ptr [si], ah                   
  1CA8  add byte ptr [bx + si], al              
  1CAA  add word ptr [di], ax                   
  1CAC  add word ptr [bx + di], dx              
  1CAE  add word ptr [bp + si], dx              
  1CB0  add word ptr [bx + si], ax              
  1CB2  add al, byte ptr [bx + di]              
  1CB4  add al, byte ptr [si]                   
  1CB6  add dh, byte ptr [bp + di]              
  1CB8  add cl, byte ptr [bx]                   
  1CBA  add dx, word ptr [bx + di]              
  1CBC  add ax, word ptr [bx + di]              
  1CBE  add al, 0x5f                            ; "ght 1994 Borland Intl."
  1CC0  sbb al, byte ptr [bp + si - 0x36e6]     
  1CC4  sbb bx, sp                              
  1CC6  sbb dx, word ptr [di]                   
  1CC8  sbb al, 0xbf                            
  1CCA  sbb si, word ptr [bx + di + 0x2b1b]     
  1CCE  sbb al, 0x71                            ; "ntl."
  1CD0  sbb al, 0xcb                            
  1CD2  sbb bh, byte ptr [bx + si + 0x1c]       
  1CD5  mov word ptr [bp + si], ds              
  1CD7  mov byte ptr [0x7f1a], al               ; "ld.ini"
  1CDA  sbb bx, word ptr [bp + si + 0x1b]       
  1CDD  aaa                                     
  1CDE  sbb bx, word ptr [di + 0x1c]            
  1CE1  inc cx                                  
  1CE2  sbb al, 0x4d                            ; "rland C++ - Copyright 1994 Borland Intl."
  1CE4  sbb al, 0x46                            
  1CE6  sbb cl, byte ptr [si - 0x6f30]          
  1CEA  inc bp                                  
  1CEB  push bp                                 
  1CEC  mov bp, sp                              
  1CEE  push ds                                 
  1CEF  mov ds, ax                              
  1CF1  push si                                 
  1CF2  push di                                 
  1CF3  mov cx, word ptr [bp + 8]               
  1CF6  cmp cx, 0x10                            
  1CF9  je 0x1d55                               
  1CFB  xor dx, dx                              
L_1CFD:
  1CFD  mov bx, dx                              
  1CFF  imul bx, bx, 6                          
  1D02  cmp word ptr [bx + 0x7ed8], cx          
  1D06  jne 0x1d26                              
  1D08  push word ptr [bp + 6]                  
  1D0B  mov bx, dx                              
  1D0D  imul bx, bx, 6                          
  1D10  push word ptr [bx + 0x7edc]             
  1D14  push word ptr [bx + 0x7eda]             
  1D18  push ds                                 
  1D19  push 0x811a                             ; "Gallery Error:"
  1D1C  push 0x2030                             
  1D1F  lcall 0, 0xffff                         ; USER.MessageBox
  1D24  jmp 0x1d71                              
L_1D26:
  1D26  inc dx                                  
  1D27  cmp dx, 8                               
  1D2A  jl 0x1cfd                               
  1D2C  xor dx, dx                              
L_1D2E:
  1D2E  mov bx, dx                              
  1D30  imul bx, bx, 6                          
  1D33  cmp word ptr [bx + 0x7f08], cx          
  1D37  jne 0x1d59                              
  1D39  push word ptr [bp + 6]                  
  1D3C  mov bx, dx                              
  1D3E  imul bx, bx, 6                          
  1D41  push word ptr [bx + 0x7f0c]             
  1D45  push word ptr [bx + 0x7f0a]             
  1D49  push ds                                 
  1D4A  push 0x811a                             ; "Gallery Error:"
  1D4D  push 0x2040                             
  1D50  lcall 0, 0xffff                         ; USER.MessageBox
L_1D55:
  1D55  xor ax, ax                              
  1D57  jmp 0x1d74                              
L_1D59:
  1D59  inc dx                                  
  1D5A  cmp dx, 2                               
  1D5D  jl 0x1d2e                               
  1D5F  push 0                                  
  1D61  push ds                                 
  1D62  push 0x8129                             ; "An unknown error has occured."
  1D65  push ds                                 
  1D66  push 0x8147                             ; "Gallery Error"
  1D69  push 0x2030                             
  1D6C  lcall 0, 0xffff                         ; USER.MessageBox
L_1D71:
  1D71  mov ax, 1                               
L_1D74:
  1D74  pop di                                  
  1D75  pop si                                  
  1D76  pop ds                                  
  1D77  pop bp                                  
  1D78  dec bp                                  
  1D79  retf                                    

;--- DisplayIsPaletteDevice (seg2:1D7A) ------------------------------
  1D7A  mov ax, ss                              
  1D7C  nop                                     
  1D7D  inc bp                                  
  1D7E  push bp                                 
  1D7F  mov bp, sp                              
  1D81  push ds                                 
  1D82  mov ds, ax                              
  1D84  sub sp, 4                               
  1D87  push si                                 
  1D88  push di                                 
  1D89  push ds                                 
  1D8A  push 0x8155                             ; "DISPLAY"
  1D8D  push 0                                  
  1D8F  push 0                                  
  1D91  push 0                                  
  1D93  push 0                                  
  1D95  push 0                                  
  1D97  push 0                                  
  1D99  lcall 0, 0xffff                         ; GDI.CreateIC
  1D9E  mov word ptr [bp - 4], ax               
  1DA1  push ax                                 
  1DA2  push 0x26                               
  1DA4  lcall 0, 0xffff                         ; GDI.GetDeviceCaps
  1DA9  mov word ptr [bp - 6], ax               
  1DAC  push word ptr [bp - 4]                  
  1DAF  lcall 0, 0xffff                         ; GDI.DeleteDC
  1DB4  test byte ptr [bp - 5], 1               
  1DB8  je 0x1dbf                               
  1DBA  mov ax, 1                               
  1DBD  jmp 0x1dc1                              
L_1DBF:
  1DBF  xor ax, ax                              
L_1DC1:
  1DC1  pop di                                  
  1DC2  pop si                                  
  1DC3  pop cx                                  
  1DC4  pop cx                                  
  1DC5  pop ds                                  
  1DC6  pop bp                                  
  1DC7  dec bp                                  
  1DC8  retf                                    

;--- sub_2_1DC9 (seg2:1DC9) ------------------------------
  1DC9  add al, 0                               
  1DCB  nop                                     
  1DCC  and byte ptr [bp + si], cl              
  1DCE  add bh, bh                              ; seg2:207D
  1DD0  inc word ptr [bx + si]                  
  1DD2  add byte ptr [bp + di + 0x57], ah       ; "- Copyright 1994 Borland Intl."
  1DD5  imul bp, word ptr [bp + 0x64], 0x776f   ; "994 Borland Intl."
  1DDA  and byte ptr [bp + si], ch              
  1DDC  add byte ptr [si], al                   
  1DDE  add byte ptr [bx + si + 0xa20], dl      
  1DE2  add bh, bh                              ; seg2:203D
  1DE4  inc word ptr [bx + si]                  
  1DE6  add byte ptr [bp + di + 0x54], ah       ; "++ - Copyright 1994 Borland Intl."
  1DE9  imul bp, word ptr [di + 0x65], 0x2a20   ; "94 Borland Intl."
  1DEE  add byte ptr [si - 0x6f30], cl          
  1DF2  inc bp                                  
  1DF3  push bp                                 
  1DF4  mov bp, sp                              
  1DF6  push ds                                 
  1DF7  mov ds, ax                              
  1DF9  push si                                 
  1DFA  push di                                 
  1DFB  les bx, ptr [bp + 6]                    
  1DFE  mov dx, word ptr [bp + 0xc]             
  1E01  mov ax, word ptr [bp + 0xa]             
  1E04  mov word ptr es:[bx + 0x14], dx         
  1E08  mov word ptr es:[bx + 0x12], ax         
  1E0C  pop di                                  
  1E0D  pop si                                  
  1E0E  pop ds                                  
  1E0F  pop bp                                  
  1E10  dec bp                                  
  1E11  retf                                    

;--- sub_2_1E12 (seg2:1E12) ------------------------------
  1E12  add al, 0                               
  1E14  nop                                     
  1E15  and byte ptr [bp + si], cl              
  1E17  add bh, bh                              ; seg2:1FF9
  1E19  inc word ptr [bx + si]                  
  1E1B  add byte ptr [bp + di + 0x41], ah       
  1E1E  jb 0x1e94                               
  1E20  inc si                                  
  1E21  imul bp, word ptr [si + 0x65], 0x2a20   ; "94 Borland Intl."
  1E26  add byte ptr [si], al                   
  1E28  add byte ptr [bx + si + 0xa20], dl      
  1E2C  add bh, bh                              ; seg2:1FB9
  1E2E  inc word ptr [bx + si]                  
  1E30  add byte ptr [bp + di + 0x46], ah       
  1E33  imul bp, word ptr [si + 0x65], 0x2a20   ; "94 Borland Intl."
  1E38  add byte ptr [si], al                   
  1E3A  add byte ptr [bx + si + 0xa20], dl      
  1E3E  add bh, bh                              ; seg2:1F75
  1E40  inc word ptr [bx + si]                  
  1E42  add byte ptr [bp + di + 0x46], ah       
  1E45  jb 0x1eba                               
  1E48  popaw                                   
  1E49  jb 0x1eb4                               
  1E4B  and byte ptr [bp + si], ch              
  1E4D  add byte ptr [si], al                   
  1E4F  add byte ptr [bx + si + 0xa20], dl      
  1E53  add bh, bh                              ; seg2:1F2B
  1E55  inc word ptr [bx + si]                  
  1E57  add byte ptr [bp + di + 0x57], ah       ; "- Copyright 1994 Borland Intl."
  1E5A  imul bp, word ptr [bp + 0x41], 0x696e   
  1E5F  insw word ptr es:[di], dx               
  1E60  inc bx                                  
  1E61  outsw dx, word ptr [si]                 
  1E62  insb byte ptr es:[di], dx               
  1E63  outsw dx, word ptr [si]                 
  1E64  jb 0x1ed9                               
  1E66  and byte ptr [bp + si], ch              
  1E68  add byte ptr [si], al                   
  1E6A  add byte ptr [bx + si + 0xa20], dl      
  1E6E  add bh, bh                              ; seg2:1EE5
  1E70  inc word ptr [bx + si]                  
  1E72  add byte ptr [bp + di + 0x53], ah       ; "C++ - Copyright 1994 Borland Intl."
  1E75  je 0x1ed8                               
  1E77  je 0x1ee2                               
  1E79  arpl word ptr [bx + di + 0x72], ax      ; "tl."
  1E7C  je 0x1e9e                               
  1E7E  sub al, byte ptr [bx + si]              

;--- sub_2_1E80 (seg2:1E80) ------------------------------
  1E80  add al, 0                               
  1E82  nop                                     
  1E83  and byte ptr [bp + si], cl              
  1E85  add bh, bh                              ; seg2:1E9B
  1E87  inc word ptr [bx + si]                  
  1E89  add byte ptr [bp + di + 0x57], ah       ; "- Copyright 1994 Borland Intl."
  1E8C  imul bp, word ptr [bp + 0x53], 0x6174   ; "C++ - Copyright 1994 Borland Intl."
  1E91  je 0x1ed6                               
  1E93  outsw dx, word ptr [si]                 
L_1E94:
  1E94  insb byte ptr es:[di], dx               
  1E95  outsw dx, word ptr [si]                 
  1E96  jb 0x1f0b                               
  1E98  and byte ptr [bp + si], ch              
  1E9A  add byte ptr [bx + si], cl              
  1E9C  add al, 3                               
L_1E9E:
  1E9E  add byte ptr [0x200], ah                
  1EA2  add byte ptr [bx], dh                   
  1EA5  add byte ptr ss:[bp + si], al           
  1EA9  add byte ptr [bx + si], al              
  1EAB  add byte ptr [bx + si], al              
  1EAD  add byte ptr [bx + si], al              
  1EAF  add byte ptr [bx + si], al              
  1EB1  add byte ptr [bx + si], al              
  1EB3  add byte ptr [bx + si], al              
  1EB5  add ax, word ptr [bx + si]              
  1EB7  add ax, word ptr [bx + si]              
  1EB9  db 0xff                                 
L_1EBA:
  1EBA  inc word ptr [bx + si]                  
  1EBC  add byte ptr [di], al                   
  1EBE  add byte ptr [bp], al                   
  1EC1  arpl word ptr [bx + 0x69], dx           ; "orland Intl."
  1EC4  outsb dx, byte ptr [si]                 
  1EC5  push bx                                 
  1EC6  je 0x1f29                               
  1EC8  je 0x1f0d                               
  1ECA  outsw dx, word ptr [si]                 
  1ECB  insb byte ptr es:[di], dx               
  1ECC  outsw dx, word ptr [si]                 
  1ECD  jb 0x1f42                               
  1ECF  add byte ptr [bx + si], al              
  1ED1  db 0xff                                 
  1ED2  inc word ptr [bx + si]                  
  1ED4  add byte ptr [bx + si], al              
L_1ED6:
  1ED6  add byte ptr [bp + di], al              
L_1ED8:
  1ED8  add byte ptr [bx + si], al              
  1EDA  add byte ptr [bx + si], al              
  1EDC  add byte ptr [bx + si], al              
  1EDE  add byte ptr [bx + si], al              
  1EE0  add byte ptr [bx + si], al              
L_1EE2:
  1EE2  add byte ptr [bx + si], al              
  1EE4  add byte ptr [bp + si], ah              
  1EE6  add byte ptr [bp + di], al              
  1EE8  add byte ptr [0x200], ah                
  1EEC  add byte ptr [bx], dh                   
  1EEF  xor al, byte ptr [bx + si]              
  1EF1  add byte ptr ds:[bx + si], al           
  1EF4  add byte ptr [bx + si], al              
  1EF6  add byte ptr [bx + si], al              
  1EF8  add byte ptr [bx + si], al              
  1EFA  add byte ptr [bx + si], al              
  1EFC  add byte ptr [bx + si], al              
  1EFE  add byte ptr [bp + di], al              
  1F00  add byte ptr [bp + di], al              
  1F02  add bh, bh                              ; cStaticArt::vf2
  1F04  inc word ptr [bx + si]                  
  1F06  add byte ptr [di], al                   
  1F08  add byte ptr [bp + si], al              
L_1F0B:
  1F0B  arpl word ptr [bp + di + 0x74], dx      
  1F0E  popaw                                   
  1F0F  je 0x1f7a                               
  1F11  arpl word ptr [bx + di + 0x72], ax      ; "tl."
  1F14  je 0x1f16                               
L_1F16:
  1F16  add bh, bh                              ; seg2:215F
  1F18  inc word ptr [bx + si]                  
  1F1A  add byte ptr [bx + si], al              
  1F1C  add byte ptr [bp + di], al              
  1F1E  add byte ptr [bx + si], al              
  1F20  add byte ptr [bx + si], al              
  1F22  add byte ptr [bx + si], al              
  1F24  add byte ptr [bx + si], al              
  1F26  add byte ptr [bx + si], al              
  1F28  add byte ptr [bx + si], al              
  1F2A  add byte ptr [bx + si], cl              
  1F2C  add al, 3                               
  1F2E  add byte ptr [0x200], ah                
  1F32  add byte ptr [bx], dh                   
  1F35  add byte ptr ss:[bp + si], al           
  1F39  add byte ptr [bx + si], al              
  1F3B  add byte ptr [bx + si], al              
  1F3D  add byte ptr [bx + si], al              
  1F3F  add byte ptr [bx + si], al              
  1F41  add byte ptr [bx + si], al              
  1F43  add byte ptr [bx + si], al              
  1F45  add ax, word ptr [bx + si]              
  1F47  add ax, word ptr [bx + si]              
  1F49  db 0xff                                 
  1F4A  inc word ptr [bx + si]                  
  1F4C  add byte ptr [di], al                   
  1F4E  add byte ptr [bp], al                   
  1F51  arpl word ptr [bx + 0x69], dx           ; "orland Intl."
  1F54  outsb dx, byte ptr [si]                 
  1F55  inc cx                                  
  1F56  outsb dx, byte ptr [si]                 
  1F57  imul bp, word ptr [di + 0x43], 0x6c6f   
  1F5C  outsw dx, word ptr [si]                 
  1F5D  jb 0x1fd2                               
  1F5F  add byte ptr [bx + si], al              
  1F61  db 0xff                                 
  1F62  inc word ptr [bx + si]                  
  1F64  add byte ptr [bx + si], al              
  1F66  add byte ptr [bp + di], al              
  1F68  add byte ptr [bx + si], al              
  1F6A  add byte ptr [bx + si], al              
  1F6C  add byte ptr [bx + si], al              
  1F6E  add byte ptr [bx + si], al              
  1F70  add byte ptr [bx + si], al              
  1F72  add byte ptr [bx + si], al              
  1F74  add byte ptr [bx + si], ah              
  1F76  add byte ptr [bp + di], al              
  1F78  add byte ptr [0x200], ah                
  1F7C  add byte ptr [bx], dh                   
  1F7F  xor byte ptr [bx + si], al              
  1F81  cmp al, 0                               
  1F83  add byte ptr [bx + si], al              
  1F85  add byte ptr [bx + si], al              
  1F87  add byte ptr [bx + si], al              
  1F89  add byte ptr [bx + si], al              
  1F8B  add byte ptr [bx + si], al              
  1F8D  add byte ptr [bx + si], al              
  1F8F  add ax, word ptr [bx + si]              
  1F91  add ax, word ptr [bx + si]              
  1F93  db 0xff                                 
  1F94  inc word ptr [bx + si]                  
  1F96  add byte ptr [di], al                   
  1F98  add byte ptr [bx + si], al              
  1F9B  arpl word ptr [bp + 0x65], ax           ; "94 Borland Intl."
  1F9E  jb 0x2012                               
  1FA0  popaw                                   
  1FA1  jb 0x200c                               
  1FA3  add byte ptr [bx + si], al              
  1FA5  db 0xff                                 
  1FA6  inc word ptr [bx + si]                  
  1FA8  add byte ptr [bx + si], al              
  1FAA  add byte ptr [bp + di], al              
  1FAC  add byte ptr [bx + si], al              
  1FAE  add byte ptr [bx + si], al              
  1FB0  add byte ptr [bx + si], al              
  1FB2  add byte ptr [bx + si], al              
  1FB4  add byte ptr [bx + si], al              
  1FB6  add byte ptr [bx + si], al              
  1FB8  add byte ptr [0x300], dl                
  1FBC  add byte ptr [0x200], ah                
  1FC0  add byte ptr [bx], dh                   
  1FC3  sub al, 0                               
  1FC5  cmp byte ptr [bx + si], al              
  1FC7  add byte ptr [bx + si], al              
  1FC9  add byte ptr [bx + si], al              
  1FCB  add byte ptr [bx + si], al              
  1FCD  add byte ptr [bx + si], al              
  1FCF  add byte ptr [bx + si], al              
  1FD1  add byte ptr [bx + si], al              
  1FD3  add ax, word ptr [bx + si]              
  1FD5  add ax, word ptr [bx + si]              
  1FD7  db 0xff                                 
  1FD8  inc word ptr [bx + si]                  
  1FDA  add byte ptr [di], al                   
  1FDC  add byte ptr [si], bh                   
  1FDE  add byte ptr [bp + di + 0x46], ah       
  1FE1  imul bp, word ptr [si + 0x65], 0xff00   ; seg2:219F
  1FE6  inc word ptr [bx + si]                  
  1FE8  add byte ptr [bx + si], al              
  1FEA  add byte ptr [bp + di], al              
  1FEC  add byte ptr [bx + si], al              
  1FEE  add byte ptr [bx + si], al              
  1FF0  add byte ptr [bx + si], al              
  1FF2  add byte ptr [bx + si], al              
  1FF4  add byte ptr [bx + si], al              
  1FF6  add byte ptr [bx + si], al              
  1FF8  add byte ptr [si], cl                   
  1FFB  add ax, word ptr [bx + si]              
  1FFD  add byte ptr es:[bp + si], al           
  2000  add byte ptr [bx], dh                   
  2003  xor byte ptr [bx + si], al              
  2005  cmp al, 0                               
  2007  add byte ptr [bx + si], al              
  2009  add byte ptr [bx + si], al              
  200B  add byte ptr [bx + si], al              
  200D  add byte ptr [bx + si], al              
  200F  add byte ptr [bx + si], al              
  2011  add byte ptr [bx + si], al              
  2013  add al, byte ptr [bx + si]              
  2015  add al, byte ptr [bx + si]              
  2017  db 0xff                                 
  2018  inc word ptr [bx + si]                  
  201A  add byte ptr [di], al                   
  201C  add byte ptr [bx + si], al              
  201F  arpl word ptr [bx + di + 0x72], ax      ; "tl."
  2022  je 0x206a                               
  2024  imul bp, word ptr [si + 0x65], 0        ; "94 Borland Intl."
  2029  db 0xff                                 
  202A  inc word ptr [bx + si]                  
  202C  add byte ptr [bx + si], al              
  202E  add byte ptr [bp + di], al              
  2030  add byte ptr [bx + si], al              
  2032  add byte ptr [bx + si], al              
  2034  add byte ptr [bx + si], al              
  2036  add byte ptr [bx + si], al              
  2038  add byte ptr [bx + si], al              
  203A  add byte ptr [bx + si], al              
  203C  add byte ptr [bx + si], cl              
  203E  add byte ptr [bp + di], al              
  2040  add byte ptr [0x200], ah                
  2044  add byte ptr [bx], dh                   
  2047  sub al, 0                               
  2049  cmp byte ptr [bx + si], al              
  204B  add byte ptr [bx + si], al              
  204D  add byte ptr [bx + si], al              
  204F  add byte ptr [bx + si], al              
  2051  add byte ptr [bx + si], al              
  2053  add byte ptr [bx + si], al              
  2055  add byte ptr [bx + si], al              
  2057  add al, byte ptr [bx + si]              
  2059  add al, byte ptr [bx + si]              
  205B  db 0xff                                 
  205C  inc word ptr [bx + si]                  
  205E  add byte ptr [di], al                   
  2060  add byte ptr [si], bh                   
  2062  add byte ptr [bp + di + 0x54], ah       ; "++ - Copyright 1994 Borland Intl."
  2065  imul bp, word ptr [di + 0x65], 0xff00   ; seg2:22DD
L_206A:
  206A  inc word ptr [bx + si]                  
  206C  add byte ptr [bx + si], al              
  206E  add byte ptr [bp + di], al              
  2070  add byte ptr [bx + si], al              
  2072  add byte ptr [bx + si], al              
  2074  add byte ptr [bx + si], al              
  2076  add byte ptr [bx + si], al              
  2078  add byte ptr [bx + si], al              
  207A  add byte ptr [bx + si], al              
  207C  add byte ptr [0x300], al                
  2080  add byte ptr [0x200], ah                
  2084  add byte ptr [bx], dh                   
  2087  add byte ptr cs:[bp + si], bh           
  208A  add byte ptr [bx + si], al              
  208C  add byte ptr [bx + si], al              
  208E  add byte ptr [bx + si], al              
  2090  add byte ptr [bx + si], al              
  2092  add byte ptr [bx + si], al              
  2094  add byte ptr [bx + si], al              
  2096  add byte ptr [bp + si], al              
  2098  add byte ptr [bp + si], al              
  209A  add bh, bh                              ; cWindow::vf2
  209C  inc word ptr [bx + si]                  
  209E  add byte ptr [di], al                   
  20A0  add byte ptr [0x6300], bh               
  20A4  push di                                 
  20A5  imul bp, word ptr [bp + 0x64], 0x776f   ; "994 Borland Intl."
  20AA  add bh, bh                              ; seg2:22DD
  20AC  inc word ptr [bx + si]                  
  20AE  add byte ptr [bx + si], al              
  20B0  add byte ptr [bp + di], al              
  20B2  add byte ptr [bx + si], al              
  20B4  add byte ptr [bx + si], al              
  20B6  add byte ptr [bx + si], al              
  20B8  add byte ptr [bx + si], al              
  20BA  add byte ptr [bx + si], al              
  20BC  add byte ptr [bx + si], al              
  20BE  add byte ptr [si - 0x6f30], cl          
  20C2  inc bp                                  
  20C3  push bp                                 
  20C4  mov bp, sp                              
  20C6  push ds                                 
  20C7  mov ds, ax                              
  20C9  push si                                 
  20CA  push di                                 
  20CB  mov ax, word ptr [bp + 6]               
  20CE  or ax, word ptr [bp + 8]                
  20D1  je 0x2107                               
  20D3  sub word ptr ss:[0x10], 1               
  20D9  sbb word ptr ss:[0x12], 0               
  20DF  push 0                                  
  20E1  push word ptr [bp + 8]                  
  20E4  push word ptr [bp + 6]                  
  20E7  lcall 0, 0xffff                         ; cWinColorTable::vf2
  20EC  add sp, 6                               
  20EF  test byte ptr [bp + 0xa], 1             
  20F3  je 0x2105                               
  20F5  push word ptr [bp + 8]                  
  20F8  push word ptr [bp + 6]                  
  20FB  lcall 0, 0xffff                         ; operator_delete
  2100  add sp, 4                               
  2103  jmp 0x2109                              
L_2105:
  2105  jmp 0x2109                              
L_2107:
  2107  xor ax, ax                              
L_2109:
  2109  pop di                                  
  210A  pop si                                  
  210B  pop ds                                  
  210C  pop bp                                  
  210D  dec bp                                  
  210E  retf                                    

;--- cWinAnimColors::vf2 (seg2:210F) ------------------------------
  210F  mov ax, ss                              
  2111  nop                                     
  2112  inc bp                                  
  2113  push bp                                 
  2114  mov bp, sp                              
  2116  push ds                                 
  2117  mov ds, ax                              
  2119  push si                                 
  211A  push di                                 
  211B  mov ax, word ptr [bp + 6]               
  211E  or ax, word ptr [bp + 8]                
  2121  je 0x2157                               
  2123  sub word ptr ss:[0x10], 1               
  2129  sbb word ptr ss:[0x12], 0               
  212F  push 0                                  
  2131  push word ptr [bp + 8]                  
  2134  push word ptr [bp + 6]                  
  2137  lcall 0, 0xffff                         ; cWinColorTable::vf2
  213C  add sp, 6                               
  213F  test byte ptr [bp + 0xa], 1             
  2143  je 0x2155                               
  2145  push word ptr [bp + 8]                  
  2148  push word ptr [bp + 6]                  
  214B  lcall 0, 0xffff                         ; operator_delete
  2150  add sp, 4                               
  2153  jmp 0x2159                              
L_2155:
  2155  jmp 0x2159                              
L_2157:
  2157  xor ax, ax                              
L_2159:
  2159  pop di                                  
  215A  pop si                                  
  215B  pop ds                                  
  215C  pop bp                                  
  215D  dec bp                                  
  215E  retf                                    

;--- sub_2_215F (seg2:215F) ------------------------------
  215F  sbb al, byte ptr [bx + si]              
  2161  add ax, word ptr [bx + si]              
  2163  add byte ptr es:[bp + si], al           
  2166  add byte ptr [bx], dh                   
  2169  sub al, 0                               
  216B  cmp byte ptr [bx + si], al              
  216D  add byte ptr [bx + si], al              
  216F  add byte ptr [bx + si], al              
  2171  add byte ptr [bx + si], al              
  2173  add byte ptr [bx + si], al              
  2175  add byte ptr [bx + si], al              
  2177  add byte ptr [bx + si], al              
  2179  add al, byte ptr [bx + si]              
  217B  add al, byte ptr [bx + si]              
  217D  db 0xff                                 
  217E  inc word ptr [bx + si]                  
  2180  add byte ptr [di], al                   
  2182  add byte ptr [si], bh                   
  2184  add byte ptr [bp + di + 0x41], ah       
  2187  jb 0x21fd                               
  2189  add byte ptr [bx + si], al              
  218B  db 0xff                                 
  218C  inc word ptr [bx + si]                  
  218E  add byte ptr [bx + si], al              
  2190  add byte ptr [bp + di], al              
  2192  add byte ptr [bx + si], al              
  2194  add byte ptr [bx + si], al              
  2196  add byte ptr [bx + si], al              
  2198  add byte ptr [bx + si], al              
  219A  add byte ptr [bx + si], al              
  219C  add byte ptr [bx + si], al              
  219E  add byte ptr [0x300], cl                
  21A2  add byte ptr [0x200], ah                
  21A6  add byte ptr [bx], dh                   
  21A9  add byte ptr cs:[bp + si], bh           
  21AC  add byte ptr [bx + si], al              
  21AE  add byte ptr [bx + si], al              
  21B0  add byte ptr [bx + si], al              
  21B2  add byte ptr [bx + si], al              
  21B4  add byte ptr [bx + si], al              
  21B6  add byte ptr [bx + si], al              
  21B8  add byte ptr [bp + si], al              
  21BA  add byte ptr [bp + si], al              
  21BC  add bh, bh                              ; cStream::vf2
  21BE  inc word ptr [bx + si]                  
  21C0  add byte ptr [di], al                   
  21C2  add byte ptr [0x6300], bh               
  21C6  push bx                                 
  21C7  je 0x223b                               
  21C9  popaw                                   
  21CB  insw word ptr es:[di], dx               
  21CC  add bh, bh                              ; seg2:22DD
  21CE  inc word ptr [bx + si]                  
  21D0  add byte ptr [bx + si], al              
  21D2  add byte ptr [bp + di], al              
  21D4  add byte ptr [bx + si], al              
  21D6  add byte ptr [bx + si], al              
  21D8  add byte ptr [bx + si], al              
  21DA  add byte ptr [bx + si], al              
  21DC  add byte ptr [bx + si], al              
  21DE  add byte ptr [bx + si], al              
  21E0  add byte ptr [si - 0x6f30], cl          
  21E4  inc bp                                  
  21E5  push bp                                 
  21E6  mov bp, sp                              
  21E8  push ds                                 
  21E9  mov ds, ax                              
  21EB  push si                                 
  21EC  push di                                 
  21ED  mov ax, word ptr [bp + 6]               
  21F0  or ax, word ptr [bp + 8]                
  21F3  je 0x2229                               
  21F5  sub word ptr ss:[0x10], 1               
  21FB  sbb word ptr ss:[0x12], 0               
  2201  push 0                                  
  2203  push word ptr [bp + 8]                  
  2206  push word ptr [bp + 6]                  
  2209  lcall 0, 0xffff                         ; cObject::~cObject
  220E  add sp, 6                               
  2211  test byte ptr [bp + 0xa], 1             
  2215  je 0x2227                               
  2217  push word ptr [bp + 8]                  
  221A  push word ptr [bp + 6]                  
  221D  lcall 0, 0xffff                         ; operator_delete
  2222  add sp, 4                               
  2225  jmp 0x222b                              
L_2227:
  2227  jmp 0x222b                              
L_2229:
  2229  xor ax, ax                              
L_222B:
  222B  pop di                                  
  222C  pop si                                  
  222D  pop ds                                  
  222E  pop bp                                  
  222F  dec bp                                  
  2230  retf                                    

;--- cFile::vf2 (seg2:2231) ------------------------------
  2231  mov ax, ss                              
  2233  nop                                     
  2234  inc bp                                  
  2235  push bp                                 
  2236  mov bp, sp                              
  2238  push ds                                 
  2239  mov ds, ax                              
L_223B:
  223B  push si                                 
  223C  push di                                 
  223D  mov ax, word ptr [bp + 6]               
  2240  or ax, word ptr [bp + 8]                
  2243  je 0x2285                               
  2245  sub word ptr ss:[0x10], 1               
  224B  sbb word ptr ss:[0x12], 0               
  2251  sub word ptr ss:[0x10], 1               
  2257  sbb word ptr ss:[0x12], 0               
  225D  push 0                                  
  225F  push word ptr [bp + 8]                  
  2262  push word ptr [bp + 6]                  
  2265  lcall 0, 0xffff                         ; cObject::~cObject
  226A  add sp, 6                               
  226D  test byte ptr [bp + 0xa], 1             
  2271  je 0x2283                               
  2273  push word ptr [bp + 8]                  
  2276  push word ptr [bp + 6]                  
  2279  lcall 0, 0xffff                         ; operator_delete
  227E  add sp, 4                               
  2281  jmp 0x2287                              
L_2283:
  2283  jmp 0x2287                              
L_2285:
  2285  xor ax, ax                              
L_2287:
  2287  pop di                                  
  2288  pop si                                  
  2289  pop ds                                  
  228A  pop bp                                  
  228B  dec bp                                  
  228C  retf                                    

;--- cTime::vf2 (seg2:228D) ------------------------------
  228D  mov ax, ss                              
  228F  nop                                     
  2290  inc bp                                  
  2291  push bp                                 
  2292  mov bp, sp                              
  2294  push ds                                 
  2295  mov ds, ax                              
  2297  push si                                 
  2298  push di                                 
  2299  mov ax, word ptr [bp + 6]               
  229C  or ax, word ptr [bp + 8]                
  229F  je 0x22d5                               
  22A1  sub word ptr ss:[0x10], 1               
  22A7  sbb word ptr ss:[0x12], 0               
  22AD  push 0                                  
  22AF  push word ptr [bp + 8]                  
  22B2  push word ptr [bp + 6]                  
  22B5  lcall 0, 0xffff                         ; cObject::~cObject
  22BA  add sp, 6                               
  22BD  test byte ptr [bp + 0xa], 1             
  22C1  je 0x22d3                               
  22C3  push word ptr [bp + 8]                  
  22C6  push word ptr [bp + 6]                  
  22C9  lcall 0, 0xffff                         ; operator_delete
  22CE  add sp, 4                               
  22D1  jmp 0x22d7                              
L_22D3:
  22D3  jmp 0x22d7                              
L_22D5:
  22D5  xor ax, ax                              
L_22D7:
  22D7  pop di                                  
  22D8  pop si                                  
  22D9  pop ds                                  
  22DA  pop bp                                  
  22DB  dec bp                                  
  22DC  retf                                    

;--- sub_2_22DD (seg2:22DD) ------------------------------
  22DD  add al, 0                               
  22DF  add ax, word ptr [bx + si]              
  22E1  add byte ptr es:[bp + si], al           
  22E4  add byte ptr [bx], dh                   
  22E7  add byte ptr cs:[bp + si], bh           
  22EA  add byte ptr [bx + si], al              
  22EC  add byte ptr [bx + si], al              
  22EE  add byte ptr [bx + si], al              
  22F0  add byte ptr [bx + si], al              
  22F2  add byte ptr [bx + si], al              
  22F4  add byte ptr [bx + si], al              
  22F6  add byte ptr [bx + di], al              
  22F8  add byte ptr [bx + di], al              
  22FA  add bh, bh                              ; cObject::~cObject
  22FC  inc word ptr [bx + si]                  
  22FE  add byte ptr [di], al                   
  2300  add byte ptr [0x6300], bh               
  2304  dec di                                  
  2305  bound bp, dword ptr [bp + si + 0x65]    ; "94 Borland Intl."
  2308  arpl word ptr [si], si                  
  230B  db 0xff                                 
  230C  inc word ptr [bx + si]                  
  230E  add byte ptr [bx + si], al              
  2310  add byte ptr [bp + di], al              
  2312  add byte ptr [bx + si], al              
  2314  add byte ptr [bx + si], al              
  2316  add byte ptr [bx + si], al              
  2318  add byte ptr [bx + si], al              
  231A  add byte ptr [bx + si], al              
  231C  add byte ptr [bx + si], al              
  231E  add byte ptr [si - 0x6f30], cl          
  2322  inc bp                                  
  2323  push bp                                 
  2324  mov bp, sp                              
  2326  push ds                                 
  2327  mov ds, ax                              
  2329  push si                                 
  232A  push di                                 
  232B  mov ax, word ptr [bp + 6]               
  232E  or ax, word ptr [bp + 8]                
  2331  je 0x2367                               
  2333  sub word ptr ss:[0x10], 1               
  2339  sbb word ptr ss:[0x12], 0               
  233F  push 0                                  
  2341  push word ptr [bp + 8]                  
  2344  push word ptr [bp + 6]                  
  2347  lcall 0, 0xffff                         ; cObject::~cObject
  234C  add sp, 6                               
  234F  test byte ptr [bp + 0xa], 1             
  2353  je 0x2365                               
  2355  push word ptr [bp + 8]                  
  2358  push word ptr [bp + 6]                  
  235B  lcall 0, 0xffff                         ; operator_delete
  2360  add sp, 4                               
  2363  jmp 0x2369                              
L_2365:
  2365  jmp 0x2369                              
L_2367:
  2367  xor ax, ax                              
L_2369:
  2369  pop di                                  
  236A  pop si                                  
  236B  pop ds                                  
  236C  pop bp                                  
  236D  dec bp                                  
  236E  retf                                    

;--- sub_2_236F (seg2:236F) ------------------------------
  236F  add al, byte ptr [bx + si]              
  2371  add word ptr [bx + si], ax              
  2373  or al, byte ptr [bx + si]               
  2375  db 0xff                                 
  2376  inc word ptr [bx + si]                  
  2378  add byte ptr [bx + di + 0x6e], ch       ; "d Intl."
  237B  imul si, word ptr fs:[bp + si + 0x65], 0x7463; "94 Borland Intl."
  2381  add byte ptr [bx + si], al              

;--- sub_2_2383 (seg2:2383) ------------------------------
  2383  or byte ptr [si], al                    
  2385  add ax, word ptr [bx + si]              
  2387  add byte ptr es:[bp + si], al           
  238A  add byte ptr [bx], dh                   
  238D  add byte ptr ss:[bp + si], al           
  2391  add byte ptr [bx + si], al              
  2393  add byte ptr [bx + si], al              
  2395  add byte ptr [bx + si], al              
  2397  add byte ptr [bx + si], al              
  2399  add byte ptr [bx + si], al              
  239B  add byte ptr [bx + si], al              
  239D  add al, byte ptr [bx + si]              
  239F  add al, byte ptr [bx + si]              
  23A1  db 0xff                                 
  23A2  inc word ptr [bx + si]                  
  23A4  add byte ptr [di], al                   
  23A6  add byte ptr [bp], al                   
  23A9  arpl word ptr [bx + 0x69], dx           ; "orland Intl."
  23AC  outsb dx, byte ptr [si]                 
  23AD  inc bx                                  
  23AE  outsw dx, word ptr [si]                 
  23AF  insb byte ptr es:[di], dx               
  23B0  outsw dx, word ptr [si]                 
  23B1  jb 0x2407                               
  23B3  popaw                                   
  23B4  bound bp, dword ptr [si + 0x65]         ; "94 Borland Intl."
  23B7  add byte ptr [bx + si], al              
  23B9  db 0xff                                 
  23BA  inc word ptr [bx + si]                  
  23BC  add byte ptr [bx + si], al              
  23BE  add byte ptr [bp + di], al              
  23C0  add byte ptr [bx + si], al              
  23C2  add byte ptr [bx + si], al              
  23C4  add byte ptr [bx + si], al              
  23C6  add byte ptr [bx + si], al              
  23C8  add byte ptr [bx + si], al              
  23CA  add byte ptr [bx + si], al              
  23CC  db 0x00                                 
