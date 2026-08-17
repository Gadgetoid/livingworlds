; ================ SEGMENT 9 (CODE) len=0x1AFF file=0x12C00 ================

;--- cFairy::Spawn (seg9:0000) ------------------------------
  0000  mov ax, ss                              
  0002  nop                                     
  0003  inc bp                                  
  0004  push bp                                 
  0005  mov bp, sp                              
  0007  push ds                                 
  0008  mov ds, ax                              
  000A  push si                                 
  000B  push di                                 
  000C  les bx, ptr [bp + 6]                    
  000F  mov ax, word ptr [bp + 0xe]             
  0012  mov word ptr es:[bx + 0x4a], ax         
  0016  mov word ptr es:[bx + 0x44], 1          
  001C  mov word ptr es:[bx + 0x46], 0          
  0022  pop di                                  
  0023  pop si                                  
  0024  pop ds                                  
  0025  pop bp                                  
  0026  dec bp                                  
  0027  retf                                    

;--- cFairy::Load (seg9:0028) ------------------------------
  0028  mov ax, ss                              
  002A  nop                                     
  002B  inc bp                                  
  002C  push bp                                 
  002D  mov bp, sp                              
  002F  push ds                                 
  0030  mov ds, ax                              
  0032  sub sp, 4                               
  0035  push si                                 
  0036  push di                                 
  0037  les bx, ptr [bp + 6]                    
  003A  mov bx, word ptr es:[bx + 0x46]         
  003E  cmp bx, 3                               
  0041  jbe 0x46                                
  0043  jmp 0x3c0                               
L_0046:
  0046  add bx, bx                              
  0048  jmp word ptr cs:[bx + 0x3d8]            
  004D  les bx, ptr [bp + 6]                    
  0050  mov word ptr es:[bx + 0x48], 0          
  0056  les bx, ptr es:[bx + 0xc]               
  005A  cmp word ptr es:[bx + 0xe], 0x12c       
  0060  jne 0x87                                
  0062  les bx, ptr [bp + 6]                    
  0065  les bx, ptr es:[bx + 8]                 
  0069  push word ptr es:[bx + 0x46]            
  006D  push word ptr es:[bx + 0x44]            
  0071  les bx, ptr [bp + 6]                    
  0074  cmp word ptr es:[bx + 0x4a], 5          
  0079  jne 0x81                                
  007B  mov ax, 0x17d4                          
  007E  jmp 0x1bf                               
L_0081:
  0081  mov ax, 0x1004                          
  0084  jmp 0x1bf                               
L_0087:
  0087  les bx, ptr [bp + 6]                    
  008A  les bx, ptr es:[bx + 0xc]               
  008E  cmp word ptr es:[bx + 0xe], 0x12d       
  0094  je 0x9e                                 
  0096  cmp word ptr es:[bx + 0xe], 0x12e       
  009C  jne 0xc3                                
L_009E:
  009E  les bx, ptr [bp + 6]                    
  00A1  les bx, ptr es:[bx + 8]                 
  00A5  push word ptr es:[bx + 0x46]            
  00A9  push word ptr es:[bx + 0x44]            
  00AD  les bx, ptr [bp + 6]                    
  00B0  cmp word ptr es:[bx + 0x4a], 5          
  00B5  jne 0xbd                                
  00B7  mov ax, 0x17d5                          
  00BA  jmp 0x1bf                               
L_00BD:
  00BD  mov ax, 0x1005                          
  00C0  jmp 0x1bf                               
L_00C3:
  00C3  les bx, ptr [bp + 6]                    
  00C6  les bx, ptr es:[bx + 0xc]               
  00CA  cmp word ptr es:[bx + 0xe], 0x12f       
  00D0  jne 0xf7                                
  00D2  les bx, ptr [bp + 6]                    
  00D5  les bx, ptr es:[bx + 8]                 
  00D9  push word ptr es:[bx + 0x46]            
  00DD  push word ptr es:[bx + 0x44]            
  00E1  les bx, ptr [bp + 6]                    
  00E4  cmp word ptr es:[bx + 0x4a], 5          
  00E9  jne 0xf1                                
  00EB  mov ax, 0x17d6                          
  00EE  jmp 0x1bf                               
L_00F1:
  00F1  mov ax, 0x1006                          
  00F4  jmp 0x1bf                               
L_00F7:
  00F7  les bx, ptr [bp + 6]                    
  00FA  les bx, ptr es:[bx + 0xc]               
  00FE  cmp word ptr es:[bx + 0xe], 0x130       
  0104  jne 0x12b                               
  0106  les bx, ptr [bp + 6]                    
  0109  les bx, ptr es:[bx + 8]                 
  010D  push word ptr es:[bx + 0x46]            
  0111  push word ptr es:[bx + 0x44]            
  0115  les bx, ptr [bp + 6]                    
  0118  cmp word ptr es:[bx + 0x4a], 5          
  011D  jne 0x125                               
  011F  mov ax, 0x17d7                          
  0122  jmp 0x1bf                               
L_0125:
  0125  mov ax, 0x1007                          
  0128  jmp 0x1bf                               
L_012B:
  012B  les bx, ptr [bp + 6]                    
  012E  les bx, ptr es:[bx + 0xc]               
  0132  cmp word ptr es:[bx + 0xe], 0x131       
  0138  jne 0x15d                               
  013A  les bx, ptr [bp + 6]                    
  013D  les bx, ptr es:[bx + 8]                 
  0141  push word ptr es:[bx + 0x46]            
  0145  push word ptr es:[bx + 0x44]            
  0149  les bx, ptr [bp + 6]                    
  014C  cmp word ptr es:[bx + 0x4a], 5          
  0151  jne 0x158                               
  0153  mov ax, 0x17d8                          
  0156  jmp 0x1bf                               
L_0158:
  0158  mov ax, 0x1008                          
  015B  jmp 0x1bf                               
L_015D:
  015D  les bx, ptr [bp + 6]                    
  0160  les bx, ptr es:[bx + 0xc]               
  0164  cmp word ptr es:[bx + 0xe], 0x132       
  016A  jne 0x18f                               
  016C  les bx, ptr [bp + 6]                    
  016F  les bx, ptr es:[bx + 8]                 
  0173  push word ptr es:[bx + 0x46]            
  0177  push word ptr es:[bx + 0x44]            
  017B  les bx, ptr [bp + 6]                    
  017E  cmp word ptr es:[bx + 0x4a], 5          
  0183  jne 0x18a                               
  0185  mov ax, 0x17d9                          
  0188  jmp 0x1bf                               
L_018A:
  018A  mov ax, 0x1009                          
  018D  jmp 0x1bf                               
L_018F:
  018F  les bx, ptr [bp + 6]                    
  0192  les bx, ptr es:[bx + 0xc]               
  0196  cmp word ptr es:[bx + 0xe], 0x133       
  019C  jne 0x1c2                               
  019E  les bx, ptr [bp + 6]                    
  01A1  les bx, ptr es:[bx + 8]                 
  01A5  push word ptr es:[bx + 0x46]            
  01A9  push word ptr es:[bx + 0x44]            
  01AD  les bx, ptr [bp + 6]                    
  01B0  cmp word ptr es:[bx + 0x4a], 5          
  01B5  jne 0x1bc                               
  01B7  mov ax, 0x17d9                          
  01BA  jmp 0x1bf                               
L_01BC:
  01BC  mov ax, 0x100a                          
L_01BF:
  01BF  push ax                                 
  01C0  jmp 0x1ea                               
L_01C2:
  01C2  les bx, ptr [bp + 6]                    
  01C5  les bx, ptr es:[bx + 0xc]               
  01C9  cmp word ptr es:[bx + 0xe], 0x134       
  01CF  jne 0x20a                               
  01D1  les bx, ptr [bp + 6]                    
  01D4  cmp word ptr es:[bx + 0x4a], 5          
  01D9  jne 0x1ff                               
  01DB  les bx, ptr es:[bx + 8]                 
  01DF  push word ptr es:[bx + 0x46]            
  01E3  push word ptr es:[bx + 0x44]            
  01E7  push 0x17d9                             
L_01EA:
  01EA  les bx, ptr [bp + 6]                    
  01ED  push word ptr es:[bx + 6]               
  01F1  push word ptr es:[bx + 4]               
  01F5  lcall 0, 0xffff                         ; cArtFile::LoadImage
  01FA  add sp, 0xa                             
  01FD  jmp 0x242                               
L_01FF:
  01FF  les bx, ptr [bp + 6]                    
  0202  mov word ptr es:[bx + 0x3e], 0          
  0208  jmp 0x242                               
L_020A:
  020A  les bx, ptr [bp + 6]                    
  020D  les bx, ptr es:[bx + 0xc]               
  0211  cmp word ptr es:[bx + 0xe], 0x135       
  0217  jne 0x21b                               
  0219  jmp 0x22a                               
L_021B:
  021B  les bx, ptr [bp + 6]                    
  021E  les bx, ptr es:[bx + 0xc]               
  0222  cmp word ptr es:[bx + 0xe], 0x136       
  0228  jne 0x233                               
L_022A:
  022A  les bx, ptr [bp + 6]                    
  022D  mov word ptr es:[bx + 0x48], 1          
L_0233:
  0233  les bx, ptr [bp + 6]                    
  0236  mov word ptr es:[bx + 0x4e], 0xffff     ; "land C++ - Copyright 1994 Borland Intl."
  023C  mov word ptr es:[bx + 0x4c], 0xffff     ; "orland C++ - Copyright 1994 Borland Intl."
L_0242:
  0242  les bx, ptr [bp + 6]                    
  0245  cmp word ptr es:[bx + 0x48], 0          
  024A  je 0x24f                                
  024C  jmp 0x3c9                               
L_024F:
  024F  push word ptr es:[bx + 0x16]            
  0253  push word ptr es:[bx + 0x14]            
  0257  les bx, ptr es:[bx + 0xc]               
  025B  push word ptr es:[bx + 0xe]             
  025F  les bx, ptr [bp + 6]                    
  0262  push word ptr es:[bx + 6]               
  0266  push word ptr es:[bx + 4]               
  026A  lcall 0, 0xffff                         ; cArtFile::LoadImage
  026F  add sp, 0xa                             
  0272  les bx, ptr [bp + 6]                    
  0275  push word ptr es:[bx + 0x16]            
  0279  push word ptr es:[bx + 0x14]            
  027D  lcall 0, 0xffff                         ; cImage::Rect
  0282  add sp, 4                               
  0285  mov word ptr [bp - 4], dx               
  0288  mov word ptr [bp - 6], ax               
  028B  les bx, ptr [bp + 6]                    
  028E  push word ptr es:[bx + 0x1a]            
  0292  push word ptr es:[bx + 0x18]            
  0296  push dx                                 
  0297  push ax                                 
  0298  lcall 0, 0xffff                         ; cRect::Copy
  029D  add sp, 8                               
  02A0  jmp 0x3c9                               
  02A3  les bx, ptr [bp + 6]                    
  02A6  cmp word ptr es:[bx + 0x48], 0          
  02AB  je 0x2b0                                
  02AD  jmp 0x3c9                               
L_02B0:
  02B0  push word ptr es:[bx + 0x16]            
  02B4  push word ptr es:[bx + 0x14]            
  02B8  lcall 0, 0xffff                         ; BuildMask
  02BD  add sp, 4                               
  02C0  les bx, ptr [bp + 6]                    
  02C3  mov word ptr es:[bx + 0x42], dx         
  02C7  mov word ptr es:[bx + 0x40], ax         
  02CB  jmp 0x3c9                               
  02CE  les bx, ptr [bp + 6]                    
  02D1  mov ax, word ptr es:[bx + 0x2e]         
  02D5  or ax, word ptr es:[bx + 0x30]          
  02D9  je 0x2fa                                
  02DB  push word ptr es:[bx + 0x30]            
  02DF  push word ptr es:[bx + 0x2e]            
  02E3  lcall 0, 0xffff                         ; operator_delete_far
  02E8  add sp, 4                               
  02EB  les bx, ptr [bp + 6]                    
  02EE  mov word ptr es:[bx + 0x30], 0          
  02F4  mov word ptr es:[bx + 0x2e], 0          
L_02FA:
  02FA  les bx, ptr [bp + 6]                    
  02FD  les bx, ptr es:[bx + 0xc]               
  0301  push word ptr es:[bx + 0x10]            
  0305  les bx, ptr [bp + 6]                    
  0308  push word ptr es:[bx + 6]               
  030C  push word ptr es:[bx + 4]               
  0310  lcall 0, 0xffff                         ; cArtFile::NewPointList
  0315  add sp, 6                               
  0318  les bx, ptr [bp + 6]                    
  031B  mov word ptr es:[bx + 0x30], dx         
  031F  mov word ptr es:[bx + 0x2e], ax         
  0323  push word ptr es:[bx + 0x30]            
  0327  push word ptr es:[bx + 0x2e]            
  032B  lcall 0, 0xffff                         ; cWorkList::Count
  0330  add sp, 4                               
  0333  les bx, ptr [bp + 6]                    
  0336  mov word ptr es:[bx + 0x28], ax         
  033A  mov word ptr es:[bx + 0x24], 0xffff     
  0340  jmp 0x3c9                               
  0343  push 0                                  
  0345  push 0                                  
  0347  push 0                                  
  0349  push 0                                  
  034B  les bx, ptr [bp + 6]                    
  034E  push word ptr es:[bx + 0x22]            
  0352  push word ptr es:[bx + 0x20]            
  0356  lcall 0, 0xffff                         ; cRect::Set
  035B  add sp, 0xc                             
  035E  lcall 0, 0xffff                         ; EngineTick
  0363  les bx, ptr [bp + 6]                    
  0366  mov word ptr es:[bx + 0x3c], dx         
  036A  mov word ptr es:[bx + 0x3a], ax         
  036E  les bx, ptr es:[bx + 0xc]               
  0372  mov cx, word ptr es:[bx + 6]            
  0376  mov bx, word ptr es:[bx + 4]            
  037A  sub bx, word ptr [bp + 0xa]             
  037D  sbb cx, word ptr [bp + 0xc]             
  0380  xor dx, dx                              
  0382  mov ax, 0x3c                            
  0385  lcall 0, 0xffff                         ; rtl_lmul
  038A  les bx, ptr [bp + 6]                    
  038D  mov word ptr es:[bx + 0x34], dx         
  0391  mov word ptr es:[bx + 0x32], ax         
  0395  les bx, ptr es:[bx + 0xc]               
  0399  mov cx, word ptr es:[bx + 0xc]          
  039D  mov bx, word ptr es:[bx + 0xa]          
  03A1  xor dx, dx                              
  03A3  mov ax, 0x3c                            
  03A6  lcall 0, 0xffff                         ; rtl_lmul
  03AB  les bx, ptr [bp + 6]                    
  03AE  add ax, word ptr es:[bx + 0x32]         
  03B2  adc dx, word ptr es:[bx + 0x34]         
  03B6  mov word ptr es:[bx + 0x38], dx         
  03BA  mov word ptr es:[bx + 0x36], ax         
  03BE  jmp 0x3c9                               
L_03C0:
  03C0  les bx, ptr [bp + 6]                    
  03C3  mov word ptr es:[bx + 0x44], 0          
L_03C9:
  03C9  les bx, ptr [bp + 6]                    
  03CC  inc word ptr es:[bx + 0x46]             
  03D0  pop di                                  
  03D1  pop si                                  
  03D2  pop cx                                  
  03D3  pop cx                                  
  03D4  pop ds                                  
  03D5  pop bp                                  
  03D6  dec bp                                  
  03D7  retf                                    
  03D8  dec bp                                  
  03D9  add byte ptr [bp + di - 0x31fe], ah     
  03DD  add al, byte ptr [bp + di + 3]          

;--- cFairy::Move (seg9:03E0) ------------------------------
  03E0  mov ax, ss                              
  03E2  nop                                     
  03E3  inc bp                                  
  03E4  push bp                                 
  03E5  mov bp, sp                              
  03E7  push ds                                 
  03E8  mov ds, ax                              
  03EA  sub sp, 0x2e                            
  03ED  push si                                 
  03EE  push di                                 
  03EF  mov word ptr [bp - 8], 0                
  03F4  mov word ptr [bp - 0xa], 0              
  03F9  lcall 0, 0xffff                         ; EngineTick
  03FE  les bx, ptr [bp + 6]                    
  0401  sub ax, word ptr es:[bx + 0x3a]         
  0405  sbb dx, word ptr es:[bx + 0x3c]         
  0409  mov word ptr [bp - 0xc], dx             
  040C  mov word ptr [bp - 0xe], ax             
  040F  push word ptr es:[bx + 0x38]            
  0413  push word ptr es:[bx + 0x36]            
  0417  push dx                                 
  0418  push ax                                 
  0419  push word ptr es:[bx + 0x34]            
  041D  push word ptr es:[bx + 0x32]            
  0421  lcall 0, 0xffff                         ; Progress
  0426  add sp, 0xc                             
  0429  mov word ptr [bp - 6], ax               
  042C  les bx, ptr [bp + 6]                    
  042F  mov ax, word ptr es:[bx + 0x24]         
  0433  cmp ax, word ptr [bp - 6]               
  0436  je 0x46f                                
  0438  les bx, ptr [bp + 6]                    
  043B  mov ax, word ptr [bp - 6]               
  043E  mov word ptr es:[bx + 0x24], ax         
  0442  push 0                                  
  0444  push 0x3e9                              
  0447  mov ax, word ptr es:[bx + 0x28]         
  044B  cdq                                     
  044C  push ax                                 
  044D  mov ax, word ptr [bp - 6]               
  0450  push dx                                 
  0451  cdq                                     
  0452  pop cx                                  
  0453  pop bx                                  
  0454  lcall 0, 0xffff                         ; rtl_lmul
  0459  push dx                                 
  045A  push ax                                 
  045B  lcall 0, 0xffff                         ; rtl_ldiv
  0460  mov word ptr [bp - 4], ax               
  0463  les bx, ptr [bp + 6]                    
  0466  mov ax, word ptr es:[bx + 0x26]         
  046A  cmp ax, word ptr [bp - 4]               
  046D  jne 0x474                               
L_046F:
  046F  xor ax, ax                              
  0471  jmp 0x7e3                               
L_0474:
  0474  les bx, ptr [bp + 6]                    
  0477  cmp word ptr es:[bx + 0x48], 0          
  047C  jne 0x481                               
  047E  jmp 0x64b                               
L_0481:
  0481  push 0                                  
  0483  push 0x3e9                              
  0486  mov ax, word ptr [bp - 6]               
  0489  cdq                                     
  048A  push ax                                 
  048B  push dx                                 
  048C  xor dx, dx                              
  048E  mov ax, 9                               
  0491  pop cx                                  
  0492  pop bx                                  
  0493  lcall 0, 0xffff                         ; rtl_lmul
  0498  push dx                                 
  0499  push ax                                 
  049A  lcall 0, 0xffff                         ; rtl_ldiv
  049F  mov dx, ax                              
  04A1  les bx, ptr [bp + 6]                    
  04A4  cmp word ptr es:[bx + 0x4e], dx         ; "land C++ - Copyright 1994 Borland Intl."
  04A8  jne 0x4ad                               
  04AA  jmp 0x543                               
L_04AD:
  04AD  mov word ptr es:[bx + 0x4e], dx         ; "land C++ - Copyright 1994 Borland Intl."
  04B1  les bx, ptr es:[bx + 0xc]               
  04B5  cmp word ptr es:[bx + 0xe], 0x135       
  04BB  jne 0x4d1                               
  04BD  les bx, ptr [bp + 6]                    
  04C0  push word ptr es:[bx + 0x16]            
  04C4  push word ptr es:[bx + 0x14]            
  04C8  mov ax, word ptr es:[bx + 0x4e]         ; "land C++ - Copyright 1994 Borland Intl."
  04CC  add ax, 0x12c                           
  04CF  jmp 0x4e3                               
L_04D1:
  04D1  les bx, ptr [bp + 6]                    
  04D4  push word ptr es:[bx + 0x16]            
  04D8  push word ptr es:[bx + 0x14]            
  04DC  mov ax, 0x134                           
  04DF  sub ax, word ptr es:[bx + 0x4e]         ; "land C++ - Copyright 1994 Borland Intl."
L_04E3:
  04E3  push ax                                 
  04E4  les bx, ptr [bp + 6]                    
  04E7  push word ptr es:[bx + 6]               
  04EB  push word ptr es:[bx + 4]               
  04EF  lcall 0, 0xffff                         ; cArtFile::LoadImage
  04F4  add sp, 0xa                             
  04F7  les bx, ptr [bp + 6]                    
  04FA  push word ptr es:[bx + 0x16]            
  04FE  push word ptr es:[bx + 0x14]            
  0502  lcall 0, 0xffff                         ; cImage::Rect
  0507  add sp, 4                               
  050A  mov word ptr [bp - 0x10], dx            
  050D  mov word ptr [bp - 0x12], ax            
  0510  les bx, ptr [bp + 6]                    
  0513  push word ptr es:[bx + 0x1a]            
  0517  push word ptr es:[bx + 0x18]            
  051B  push dx                                 
  051C  push ax                                 
  051D  lcall 0, 0xffff                         ; cRect::Copy
  0522  add sp, 8                               
  0525  les bx, ptr [bp + 6]                    
  0528  push word ptr es:[bx + 0x16]            
  052C  push word ptr es:[bx + 0x14]            
  0530  lcall 0, 0xffff                         ; BuildMask
  0535  add sp, 4                               
  0538  les bx, ptr [bp + 6]                    
  053B  mov word ptr es:[bx + 0x42], dx         
  053F  mov word ptr es:[bx + 0x40], ax         
L_0543:
  0543  push 0                                  
  0545  push 0x3e9                              
  0548  les bx, ptr [bp + 6]                    
  054B  mov ax, word ptr es:[bx + 0x4a]         
  054F  cdq                                     
  0550  push ax                                 
  0551  mov ax, word ptr [bp - 6]               
  0554  push dx                                 
  0555  cdq                                     
  0556  pop cx                                  
  0557  pop bx                                  
  0558  lcall 0, 0xffff                         ; rtl_lmul
  055D  push dx                                 
  055E  push ax                                 
  055F  lcall 0, 0xffff                         ; rtl_ldiv
  0564  mov dx, ax                              
  0566  les bx, ptr [bp + 6]                    
  0569  cmp word ptr es:[bx + 0x4c], dx         ; "orland C++ - Copyright 1994 Borland Intl."
  056D  jne 0x572                               
  056F  jmp 0x64b                               
L_0572:
  0572  mov word ptr es:[bx + 0x4c], dx         ; "orland C++ - Copyright 1994 Borland Intl."
  0576  les bx, ptr es:[bx + 0xc]               
  057A  cmp word ptr es:[bx + 0xe], 0x135       
  0580  jne 0x5cf                               
  0582  les bx, ptr [bp + 6]                    
  0585  push es                                 
  0586  mov si, word ptr [bp + 6]               
  0589  mov ax, word ptr es:[si + 0x4a]         
  058D  dec ax                                  
  058E  pop es                                  
  058F  cmp word ptr es:[bx + 0x4c], ax         ; "orland C++ - Copyright 1994 Borland Intl."
  0593  jne 0x59f                               
  0595  mov es, word ptr [bp + 8]               
  0598  cmp word ptr es:[bx + 0x4a], 5          
  059D  jne 0x5e0                               
L_059F:
  059F  les bx, ptr [bp + 6]                    
  05A2  mov word ptr es:[bx + 0x3e], 1          
  05A8  les bx, ptr es:[bx + 8]                 
  05AC  push word ptr es:[bx + 0x46]            
  05B0  push word ptr es:[bx + 0x44]            
  05B4  les bx, ptr [bp + 6]                    
  05B7  cmp word ptr es:[bx + 0x4a], 5          
  05BC  jne 0x5c3                               
  05BE  mov ax, 0x17d4                          
  05C1  jmp 0x5c6                               
L_05C3:
  05C3  mov ax, 0x1004                          
L_05C6:
  05C6  les bx, ptr [bp + 6]                    
  05C9  add ax, word ptr es:[bx + 0x4c]         ; "orland C++ - Copyright 1994 Borland Intl."
  05CD  jmp 0x619                               
L_05CF:
  05CF  les bx, ptr [bp + 6]                    
  05D2  cmp word ptr es:[bx + 0x4c], 0          ; "orland C++ - Copyright 1994 Borland Intl."
  05D7  jne 0x5eb                               
  05D9  cmp word ptr es:[bx + 0x4a], 5          
  05DE  je 0x5eb                                
L_05E0:
  05E0  les bx, ptr [bp + 6]                    
  05E3  mov word ptr es:[bx + 0x3e], 0          
  05E9  jmp 0x64b                               
L_05EB:
  05EB  les bx, ptr [bp + 6]                    
  05EE  mov word ptr es:[bx + 0x3e], 1          
  05F4  les bx, ptr es:[bx + 8]                 
  05F8  push word ptr es:[bx + 0x46]            
  05FC  push word ptr es:[bx + 0x44]            
  0600  les bx, ptr [bp + 6]                    
  0603  cmp word ptr es:[bx + 0x4a], 5          
  0608  jne 0x60f                               
  060A  mov ax, 0x17d8                          
  060D  jmp 0x612                               
L_060F:
  060F  mov ax, 0x100a                          
L_0612:
  0612  les bx, ptr [bp + 6]                    
  0615  sub ax, word ptr es:[bx + 0x4c]         ; "orland C++ - Copyright 1994 Borland Intl."
L_0619:
  0619  push ax                                 
  061A  les bx, ptr [bp + 6]                    
  061D  push word ptr es:[bx + 6]               
  0621  push word ptr es:[bx + 4]               
  0625  lcall 0, 0xffff                         ; cArtFile::LoadImage
  062A  add sp, 0xa                             
  062D  les bx, ptr [bp + 6]                    
  0630  push word ptr es:[bx + 0x16]            
  0634  push word ptr es:[bx + 0x14]            
  0638  lcall 0, 0xffff                         ; BuildMask
  063D  add sp, 4                               
  0640  les bx, ptr [bp + 6]                    
  0643  mov word ptr es:[bx + 0x42], dx         
  0647  mov word ptr es:[bx + 0x40], ax         
L_064B:
  064B  push ss                                 
  064C  lea ax, [bp - 0x30]                     
  064F  push ax                                 
  0650  lcall 0, 0xffff                         ; PushErrorFrame
  0655  add sp, 4                               
  0658  push ss                                 
  0659  lea ax, [bp - 0x2e]                     
  065C  push ax                                 
  065D  lcall 0, 0xffff                         ; rtl_setjmp
  0662  or ax, ax                               
  0664  je 0x669                                
  0666  jmp 0x7ab                               
L_0669:
  0669  les bx, ptr [bp + 6]                    
  066C  mov ax, word ptr [bp - 4]               
  066F  mov word ptr es:[bx + 0x26], ax         
  0673  push ax                                 
  0674  push word ptr es:[bx + 0x30]            
  0678  push word ptr es:[bx + 0x2e]            
  067C  lcall 0, 0xffff                         ; cWorkList::At
  0681  add sp, 6                               
  0684  mov word ptr [bp - 8], dx               
  0687  mov word ptr [bp - 0xa], ax             
  068A  les bx, ptr [bp + 6]                    
  068D  push word ptr es:[bx + 0x2c]            
  0691  push word ptr es:[bx + 0x2a]            
  0695  push word ptr es:[bx + 0x22]            
  0699  push word ptr es:[bx + 0x20]            
  069D  lcall 0, 0xffff                         ; cRect::Copy
  06A2  add sp, 8                               
  06A5  les bx, ptr [bp + 6]                    
  06A8  push word ptr es:[bx + 0x1a]            
  06AC  push word ptr es:[bx + 0x18]            
  06B0  push word ptr [bp - 8]                  
  06B3  push word ptr [bp - 0xa]                
  06B6  lcall 0, 0xffff                         ; cRect::CentreOnPoint
  06BB  add sp, 8                               
  06BE  mov ax, word ptr [bp - 0xa]             
  06C1  or ax, word ptr [bp - 8]                
  06C4  je 0x6d4                                
  06C6  push word ptr [bp - 8]                  
  06C9  push word ptr [bp - 0xa]                
  06CC  lcall 0, 0xffff                         ; operator_delete_far
  06D1  add sp, 4                               
L_06D4:
  06D4  les bx, ptr [bp + 6]                    
  06D7  push word ptr es:[bx + 0x22]            
  06DB  push word ptr es:[bx + 0x20]            
  06DF  les bx, ptr es:[bx + 8]                 
  06E3  push word ptr es:[bx + 0x1c]            
  06E7  push word ptr es:[bx + 0x1a]            
  06EB  lcall 0, 0xffff                         ; cImage::Rect
  06F0  add sp, 4                               
  06F3  push dx                                 
  06F4  push ax                                 
  06F5  les bx, ptr [bp + 6]                    
  06F8  push word ptr es:[bx + 0x1a]            
  06FC  push word ptr es:[bx + 0x18]            
  0700  lcall 0, 0xffff                         ; cRect::Intersect
  0705  add sp, 0xc                             
  0708  or ax, ax                               
  070A  je 0x766                                
  070C  les bx, ptr [bp + 6]                    
  070F  push word ptr es:[bx + 0x1e]            
  0713  push word ptr es:[bx + 0x1c]            
  0717  push word ptr es:[bx + 0x22]            
  071B  push word ptr es:[bx + 0x20]            
  071F  lcall 0, 0xffff                         ; cRect::Copy
  0724  add sp, 8                               
  0727  les bx, ptr [bp + 6]                    
  072A  push word ptr es:[bx + 0x1a]            
  072E  push word ptr es:[bx + 0x18]            
  0732  lcall 0, 0xffff                         ; cRect::Top
  0737  add sp, 4                               
  073A  neg ax                                  
  073C  push ax                                 
  073D  les bx, ptr [bp + 6]                    
  0740  push word ptr es:[bx + 0x1a]            
  0744  push word ptr es:[bx + 0x18]            
  0748  lcall 0, 0xffff                         ; cRect::Left
  074D  add sp, 4                               
  0750  neg ax                                  
  0752  push ax                                 
  0753  les bx, ptr [bp + 6]                    
  0756  push word ptr es:[bx + 0x1e]            
  075A  push word ptr es:[bx + 0x1c]            
  075E  lcall 0, 0xffff                         ; cRect::Offset
  0763  add sp, 8                               
L_0766:
  0766  les bx, ptr [bp + 6]                    
  0769  push word ptr es:[bx + 0x2c]            
  076D  push word ptr es:[bx + 0x2a]            
  0771  push word ptr es:[bx + 0x22]            
  0775  push word ptr es:[bx + 0x20]            
  0779  push word ptr es:[bx + 0x2c]            
  077D  push word ptr es:[bx + 0x2a]            
  0781  lcall 0, 0xffff                         ; cRect::Union
  0786  add sp, 0xc                             
  0789  les bx, ptr [bp + 6]                    
  078C  push word ptr es:[bx + 0x2c]            
  0790  push word ptr es:[bx + 0x2a]            
  0794  push word ptr es:[bx + 0xa]             
  0798  push word ptr es:[bx + 8]               
  079C  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  07A1  add sp, 8                               
  07A4  lcall 0, 0xffff                         ; PopErrorFrame
  07A9  jmp 0x7e0                               
L_07AB:
  07AB  mov ax, word ptr [bp - 0xa]             
  07AE  or ax, word ptr [bp - 8]                
  07B1  je 0x7c1                                
  07B3  push word ptr [bp - 8]                  
  07B6  push word ptr [bp - 0xa]                
  07B9  lcall 0, 0xffff                         ; operator_delete_far
  07BE  add sp, 4                               
L_07C1:
  07C1  cmp byte ptr [bp - 0x2f], 0             
  07C5  je 0x7e0                                
  07C7  lcall 0, 0xffff                         ; PopErrorFrame
  07CC  push word ptr [0x9860]                  
  07D0  push word ptr [0x985e]                  
  07D4  push word ptr [0x985c]                  
  07D8  lcall 0, 0xffff                         ; rtl_throw_helper
  07DD  add sp, 6                               
L_07E0:
  07E0  mov ax, 1                               
L_07E3:
  07E3  pop di                                  
  07E4  pop si                                  
  07E5  lea sp, [bp - 2]                        
  07E8  pop ds                                  
  07E9  pop bp                                  
  07EA  dec bp                                  
  07EB  retf                                    

;--- cFeb::Init (seg9:07EC) ------------------------------
  07EC  mov ax, ss                              
  07EE  nop                                     
  07EF  inc bp                                  
  07F0  push bp                                 
  07F1  mov bp, sp                              
  07F3  push ds                                 
  07F4  mov ds, ax                              
  07F6  push si                                 
  07F7  push di                                 
  07F8  push word ptr [bp + 8]                  
  07FB  push word ptr [bp + 6]                  
  07FE  lcall 0, 0xffff                         ; cMonth::Init
  0803  add sp, 4                               
  0806  les bx, ptr [bp + 6]                    
  0809  mov word ptr es:[bx + 0x7a], 0          
  080F  mov word ptr es:[bx + 0x78], 0          
  0815  mov word ptr es:[bx + 0x76], 0          
  081B  mov word ptr es:[bx + 0x74], 0          
  0821  mov word ptr es:[bx + 0x7e], 0          
  0827  mov word ptr es:[bx + 0x7c], 0          
  082D  mov word ptr es:[bx + 0x82], 0          
  0834  mov word ptr es:[bx + 0x80], 0          
  083B  mov word ptr es:[bx + 0x86], 0          
  0842  mov word ptr es:[bx + 0x84], 0          
  0849  mov word ptr es:[bx + 0x8a], 0          
  0850  mov word ptr es:[bx + 0x88], 0          
  0857  mov word ptr es:[bx + 0x8e], 0          
  085E  mov word ptr es:[bx + 0x8c], 0          
  0865  pop di                                  
  0866  pop si                                  
  0867  pop ds                                  
  0868  pop bp                                  
  0869  dec bp                                  
  086A  retf                                    

;--- sub_9_086B (seg9:086B) ------------------------------
  086B  db 0xff                                 
  086C  inc word ptr [bx + si]                  
  086E  add byte ptr [bx - 0x5e0], al           
  0872  inc word ptr [bx + si]                  
  0874  add byte ptr [bx + si], al              
  0876  add byte ptr [bx + si], al              
  0878  add bh, bh                              ; seg6:12AA
  087A  inc word ptr [bx + si]                  
  087C  add byte ptr [bx - 0x9e0], al           
  0880  inc word ptr [bx + si]                  
  0882  add byte ptr [bx + si], al              
  0884  add byte ptr [bx + si], al              
  0886  add byte ptr [bx + si], al              
  0888  add byte ptr [bx + si], al              
  088A  add al, bl                              
  088C  inc word ptr [bx + si]                  
  088E  add byte ptr [di], al                   
  0890  add byte ptr [bx + si], al              
  0892  add bh, bh                              
  0894  inc word ptr [0x500]                    
  0898  add byte ptr [bx + si], al              
  089A  add bh, bh                              ; seg9:086B
  089C  inc word ptr [bx + si]                  
  089E  add byte ptr [di], al                   
  08A0  add byte ptr [bx + si], al              
  08A2  add bh, bh                              
  08A4  call word ptr [0x500]                   
  08A8  add byte ptr [bx + si], al              
  08AA  add bh, bh                              ; seg9:0879
  08AC  dec word ptr [si - 0x6f30]              
  08B0  inc bp                                  
  08B1  push bp                                 
  08B2  mov bp, sp                              
  08B4  push ds                                 
  08B5  mov ds, ax                              
  08B7  sub sp, 0x26                            
  08BA  push si                                 
  08BB  push di                                 
  08BC  mov ax, 0xffff                          ; SEG cFeb::Init
  08BF  mov bx, 0xffff                          ; seg9:0887
  08C2  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  08C7  push word ptr [bp + 8]                  
  08CA  push word ptr [bp + 6]                  
  08CD  lcall 0, 0xffff                         ; cMonth::CreateMembers
  08D2  add sp, 4                               
  08D5  les bx, ptr [bp + 6]                    
  08D8  mov word ptr es:[bx + 0xe], 0x7d0       
  08DE  push 0xc                                
  08E0  lcall 0, 0xffff                         ; operator_new
  08E5  pop cx                                  
  08E6  mov word ptr [bp - 4], dx               
  08E9  mov word ptr [bp - 6], ax               
  08EC  or ax, dx                               
  08EE  je 0x92d                                
  08F0  mov word ptr [bp - 0x1c], 0xe           
  08F5  les bx, ptr [bp - 6]                    
  08F8  mov word ptr es:[bx + 2], 0x82c9        
  08FE  add word ptr ss:[0x10], 1               
  0904  adc word ptr ss:[0x12], 0               
  090A  mov word ptr es:[bx + 2], 0x85a2        
  0910  add word ptr ss:[0x10], 1               
  0916  adc word ptr ss:[0x12], 0               
  091C  sub word ptr ss:[0x10], 2               
  0922  sbb word ptr ss:[0x12], 0               
  0928  mov word ptr [bp - 0x1c], 6             
L_092D:
  092D  mov dx, word ptr [bp - 4]               
  0930  mov ax, word ptr [bp - 6]               
  0933  push dx                                 
  0934  push ax                                 
  0935  lcall 0, 0xffff                         ; ConstructObject
  093A  add sp, 4                               
  093D  les bx, ptr [bp + 6]                    
  0940  mov word ptr es:[bx + 0x8a], dx         
  0945  mov word ptr es:[bx + 0x88], ax         
  094A  push 0xc                                
  094C  lcall 0, 0xffff                         ; operator_new
  0951  pop cx                                  
  0952  mov word ptr [bp - 8], dx               
  0955  mov word ptr [bp - 0xa], ax             
  0958  or ax, dx                               
  095A  je 0x999                                
  095C  mov word ptr [bp - 0x1c], 0x1e          
  0961  les bx, ptr [bp - 0xa]                  
  0964  mov word ptr es:[bx + 2], 0x82c9        
  096A  add word ptr ss:[0x10], 1               
  0970  adc word ptr ss:[0x12], 0               
  0976  mov word ptr es:[bx + 2], 0x85a2        
  097C  add word ptr ss:[0x10], 1               
  0982  adc word ptr ss:[0x12], 0               
  0988  sub word ptr ss:[0x10], 2               
  098E  sbb word ptr ss:[0x12], 0               
  0994  mov word ptr [bp - 0x1c], 0x16          
L_0999:
  0999  mov dx, word ptr [bp - 8]               
  099C  mov ax, word ptr [bp - 0xa]             
  099F  push dx                                 
  09A0  push ax                                 
  09A1  lcall 0, 0xffff                         ; ConstructObject
  09A6  add sp, 4                               
  09A9  les bx, ptr [bp + 6]                    
  09AC  mov word ptr es:[bx + 0x8e], dx         
  09B1  mov word ptr es:[bx + 0x8c], ax         
  09B6  mov ax, word ptr [bp - 0x28]            
  09B9  mov word ptr ss:[0x14], ax              
  09BD  pop di                                  
  09BE  pop si                                  
  09BF  lea sp, [bp - 2]                        
  09C2  pop ds                                  
  09C3  pop bp                                  
  09C4  dec bp                                  
  09C5  retf                                    

;--- cFeb::~cFeb (seg9:09C6) ------------------------------
  09C6  mov ax, ss                              
  09C8  nop                                     
  09C9  inc bp                                  
  09CA  push bp                                 
  09CB  mov bp, sp                              
  09CD  push ds                                 
  09CE  mov ds, ax                              
  09D0  push si                                 
  09D1  push di                                 
  09D2  sub word ptr ss:[0x10], 1               
  09D8  sbb word ptr ss:[0x12], 0               
  09DE  mov ax, word ptr [bp + 6]               
  09E1  or ax, word ptr [bp + 8]                
  09E4  jne 0x9e9                               
  09E6  jmp 0xb5f                               
L_09E9:
  09E9  les bx, ptr [bp + 6]                    
  09EC  mov word ptr es:[bx + 2], 0x86ea        
  09F2  mov ax, word ptr es:[bx + 0x78]         
  09F6  or ax, word ptr es:[bx + 0x7a]          
  09FA  je 0xa1b                                
  09FC  push word ptr es:[bx + 0x7a]            
  0A00  push word ptr es:[bx + 0x78]            
  0A04  lcall 0, 0xffff                         ; operator_delete_far
  0A09  add sp, 4                               
  0A0C  les bx, ptr [bp + 6]                    
  0A0F  mov word ptr es:[bx + 0x7a], 0          
  0A15  mov word ptr es:[bx + 0x78], 0          
L_0A1B:
  0A1B  les bx, ptr [bp + 6]                    
  0A1E  mov ax, word ptr es:[bx + 0x74]         
  0A22  or ax, word ptr es:[bx + 0x76]          
  0A26  je 0xa47                                
  0A28  push word ptr es:[bx + 0x76]            
  0A2C  push word ptr es:[bx + 0x74]            
  0A30  lcall 0, 0xffff                         ; operator_delete_far
  0A35  add sp, 4                               
  0A38  les bx, ptr [bp + 6]                    
  0A3B  mov word ptr es:[bx + 0x76], 0          
  0A41  mov word ptr es:[bx + 0x74], 0          
L_0A47:
  0A47  les bx, ptr [bp + 6]                    
  0A4A  mov ax, word ptr es:[bx + 0x7c]         
  0A4E  or ax, word ptr es:[bx + 0x7e]          
  0A52  je 0xa73                                
  0A54  push word ptr es:[bx + 0x7e]            
  0A58  push word ptr es:[bx + 0x7c]            
  0A5C  lcall 0, 0xffff                         ; operator_delete_far
  0A61  add sp, 4                               
  0A64  les bx, ptr [bp + 6]                    
  0A67  mov word ptr es:[bx + 0x7e], 0          
  0A6D  mov word ptr es:[bx + 0x7c], 0          
L_0A73:
  0A73  les bx, ptr [bp + 6]                    
  0A76  mov ax, word ptr es:[bx + 0x80]         
  0A7B  or ax, word ptr es:[bx + 0x82]          
  0A80  je 0xaa5                                
  0A82  push word ptr es:[bx + 0x82]            
  0A87  push word ptr es:[bx + 0x80]            
  0A8C  lcall 0, 0xffff                         ; operator_delete_far
  0A91  add sp, 4                               
  0A94  les bx, ptr [bp + 6]                    
  0A97  mov word ptr es:[bx + 0x82], 0          
  0A9E  mov word ptr es:[bx + 0x80], 0          
L_0AA5:
  0AA5  les bx, ptr [bp + 6]                    
  0AA8  mov ax, word ptr es:[bx + 0x84]         
  0AAD  or ax, word ptr es:[bx + 0x86]          
  0AB2  je 0xad7                                
  0AB4  push word ptr es:[bx + 0x86]            
  0AB9  push word ptr es:[bx + 0x84]            
  0ABE  lcall 0, 0xffff                         ; operator_delete_far
  0AC3  add sp, 4                               
  0AC6  les bx, ptr [bp + 6]                    
  0AC9  mov word ptr es:[bx + 0x86], 0          
  0AD0  mov word ptr es:[bx + 0x84], 0          
L_0AD7:
  0AD7  les bx, ptr [bp + 6]                    
  0ADA  mov ax, word ptr es:[bx + 0x88]         
  0ADF  or ax, word ptr es:[bx + 0x8a]          
  0AE4  je 0xb09                                
  0AE6  push word ptr es:[bx + 0x8a]            
  0AEB  push word ptr es:[bx + 0x88]            
  0AF0  lcall 0, 0xffff                         ; operator_delete_far
  0AF5  add sp, 4                               
  0AF8  les bx, ptr [bp + 6]                    
  0AFB  mov word ptr es:[bx + 0x8a], 0          
  0B02  mov word ptr es:[bx + 0x88], 0          
L_0B09:
  0B09  les bx, ptr [bp + 6]                    
  0B0C  mov ax, word ptr es:[bx + 0x8c]         
  0B11  or ax, word ptr es:[bx + 0x8e]          
  0B16  je 0xb3b                                
  0B18  push word ptr es:[bx + 0x8e]            
  0B1D  push word ptr es:[bx + 0x8c]            
  0B22  lcall 0, 0xffff                         ; operator_delete_far
  0B27  add sp, 4                               
  0B2A  les bx, ptr [bp + 6]                    
  0B2D  mov word ptr es:[bx + 0x8e], 0          
  0B34  mov word ptr es:[bx + 0x8c], 0          
L_0B3B:
  0B3B  push 0                                  
  0B3D  push word ptr [bp + 8]                  
  0B40  push word ptr [bp + 6]                  
  0B43  lcall 0, 0xffff                         ; cMonth::Destroy
  0B48  add sp, 6                               
  0B4B  test byte ptr [bp + 0xa], 1             
  0B4F  je 0xb5f                                
  0B51  push word ptr [bp + 8]                  
  0B54  push word ptr [bp + 6]                  
  0B57  lcall 0, 0xffff                         ; operator_delete
  0B5C  add sp, 4                               
L_0B5F:
  0B5F  pop di                                  
  0B60  pop si                                  
  0B61  pop ds                                  
  0B62  pop bp                                  
  0B63  dec bp                                  
  0B64  retf                                    

;--- cFeb::Load (seg9:0B65) ------------------------------
  0B65  mov ax, ss                              
  0B67  nop                                     
  0B68  inc bp                                  
  0B69  push bp                                 
  0B6A  mov bp, sp                              
  0B6C  push ds                                 
  0B6D  mov ds, ax                              
  0B6F  push si                                 
  0B70  push di                                 
  0B71  push word ptr [bp + 0xc]                
  0B74  push word ptr [bp + 0xa]                
  0B77  push word ptr [bp + 8]                  
  0B7A  push word ptr [bp + 6]                  
  0B7D  lcall 0, 0xffff                         ; cMonth::AttachArt
  0B82  add sp, 8                               
  0B85  les bx, ptr [bp + 6]                    
  0B88  push word ptr es:[bx + 0x2e]            
  0B8C  push word ptr es:[bx + 0x2c]            
  0B90  push 0x7d0                              
  0B93  push word ptr es:[bx + 0x32]            
  0B97  push word ptr es:[bx + 0x30]            
  0B9B  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  0BA0  add sp, 0xa                             
  0BA3  les bx, ptr [bp + 6]                    
  0BA6  push word ptr es:[bx + 0x3e]            
  0BAA  push word ptr es:[bx + 0x3c]            
  0BAE  push 0x7d0                              
  0BB1  push word ptr es:[bx + 0x32]            
  0BB5  push word ptr es:[bx + 0x30]            
  0BB9  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  0BBE  add sp, 0xa                             
  0BC1  les bx, ptr [bp + 6]                    
  0BC4  push word ptr es:[bx + 0x3a]            
  0BC8  push word ptr es:[bx + 0x38]            
  0BCC  push 0x7d0                              
  0BCF  push word ptr es:[bx + 0x32]            
  0BD3  push word ptr es:[bx + 0x30]            
  0BD7  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  0BDC  add sp, 0xa                             
  0BDF  les bx, ptr [bp + 6]                    
  0BE2  push word ptr es:[bx + 0x46]            
  0BE6  push word ptr es:[bx + 0x44]            
  0BEA  push 0x7d2                              
  0BED  push word ptr es:[bx + 0x32]            
  0BF1  push word ptr es:[bx + 0x30]            
  0BF5  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0BFA  add sp, 0xa                             
  0BFD  pop di                                  
  0BFE  pop si                                  
  0BFF  pop ds                                  
  0C00  pop bp                                  
  0C01  dec bp                                  
  0C02  retf                                    

;--- sub_9_0C03 (seg9:0C03) ------------------------------
  0C03  db 0xff                                 
  0C04  inc word ptr [bx + si]                  
  0C06  add byte ptr [bx - 0x5e0], al           
  0C0A  inc word ptr [bx + si]                  
  0C0C  add byte ptr [bx + si], al              
  0C0E  add byte ptr [bx + si], al              
  0C10  add bh, bh                              ; seg8:1B48
  0C12  inc word ptr [bx + si]                  
  0C14  add byte ptr [bx - 0x9e0], al           
  0C18  inc word ptr [bx + si]                  
  0C1A  add byte ptr [bx + si], al              
  0C1C  add byte ptr [bx + si], al              
  0C1E  add bh, bh                              ; seg6:12E4
  0C20  inc word ptr [bx + si]                  
  0C22  add byte ptr [bx - 0xde0], al           
  0C26  inc word ptr [bx + si]                  
  0C28  add byte ptr [bx + si], al              
  0C2A  add byte ptr [bx + si], al              
  0C2C  add bh, bh                              ; seg6:12E4
  0C2E  inc word ptr [bx + si]                  
  0C30  add byte ptr [bx - 0x11e0], al          
  0C34  inc word ptr [bx + si]                  
  0C36  add byte ptr [bx + si], al              
  0C38  add byte ptr [bx + si], al              
  0C3A  add bh, bh                              ; seg9:1A1A
  0C3C  inc word ptr [bx + si]                  
  0C3E  add byte ptr [bx - 0x15e0], al          
  0C42  inc word ptr [bx + si]                  
  0C44  add byte ptr [bx + si], al              
  0C46  add byte ptr [bx + si], al              
  0C48  add bh, bh                              ; seg8:1B5B
  0C4A  inc word ptr [bx + si]                  
  0C4C  add byte ptr [bx - 0x19e0], al          
  0C50  inc word ptr [bx + si]                  
  0C52  add byte ptr [bx + si], al              
  0C54  add byte ptr [bx + si], al              
  0C56  add bh, bh                              ; seg6:12E4
  0C58  inc word ptr [bx + si]                  
  0C5A  add byte ptr [bx - 0x1de0], al          
  0C5E  inc word ptr [bx + si]                  
  0C60  add byte ptr [bx + si], al              
  0C62  add byte ptr [bx + si], al              
  0C64  add byte ptr [bx + si], al              
  0C66  add byte ptr [bx + si], al              
  0C68  add ah, al                              
  0C6A  inc word ptr [bx + si]                  
  0C6C  add byte ptr [di], al                   
  0C6E  add byte ptr [bx + si], al              
  0C70  add bh, bh                              
  0C72  inc word ptr [0x500]                    
  0C76  add byte ptr [bx + si], al              
  0C78  add bh, bh                              ; seg9:0C03
  0C7A  inc word ptr [bx + si]                  
  0C7C  add byte ptr [di], al                   
  0C7E  add byte ptr [bx + si], al              
  0C80  add bh, bh                              
  0C82  call word ptr [0x500]                   
  0C86  add byte ptr [bx + si], al              
  0C88  add bh, bh                              ; seg9:0C11
  0C8A  inc word ptr [bx + si]                  
  0C8C  add byte ptr [di], al                   
  0C8E  add byte ptr [bx + si], al              
  0C90  add bh, bh                              
  0C92  jmp word ptr [0x500]                    
  0C96  add byte ptr [bx + si], al              
  0C98  add bh, bh                              ; seg9:0C1F
  0C9A  inc word ptr [bx + si]                  
  0C9C  add byte ptr [di], al                   
  0C9E  add byte ptr [bx + si], al              
  0CA0  add bh, bh                              
  0CA2  push word ptr [0x500]                   
  0CA6  add byte ptr [bx + si], al              
  0CA8  add bh, bh                              ; seg9:0C2D
  0CAA  inc word ptr [bx + si]                  
  0CAC  add byte ptr [di], al                   
  0CAE  add byte ptr [bx + si], al              
  0CB0  add bh, bh                              
  0CB2  inc word ptr [bp]                       
  0CB5  add ax, 0                               
  0CB8  add bh, bh                              ; seg9:0C3B
  0CBA  inc word ptr [bx + si]                  
  0CBC  add byte ptr [di], al                   
  0CBE  add byte ptr [bx + si], al              
  0CC0  add bh, bh                              
  0CC2  call word ptr [bp]                      
  0CC5  add ax, 0                               
  0CC8  add bh, bh                              ; seg9:0C49
  0CCA  inc word ptr [bx + si]                  
  0CCC  add byte ptr [di], al                   
  0CCE  add byte ptr [bx + si], al              
  0CD0  add bh, bh                              
  0CD2  jmp word ptr [bp]                       
  0CD5  add ax, 0                               
  0CD8  add bh, bh                              ; seg9:0C57
  0CDA  dec word ptr [si - 0x6f30]              
  0CDE  inc bp                                  
  0CDF  push bp                                 
  0CE0  mov bp, sp                              
  0CE2  push ds                                 
  0CE3  mov ds, ax                              
  0CE5  sub sp, 0x62                            ; " 1994 Borland Intl."
  0CE8  push si                                 
  0CE9  push di                                 
  0CEA  mov ax, 0xffff                          ; SEG cFeb::Init
  0CED  mov bx, 0xffff                          ; seg9:0C65
  0CF0  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0CF5  mov word ptr [bp - 0x3e], 0             
  0CFA  mov word ptr [bp - 0x40], 0             
  0CFF  mov word ptr [bp - 0x42], 0             
  0D04  mov word ptr [bp - 0x44], 0             
  0D09  push ss                                 
  0D0A  lea ax, [bp - 0x64]                     ; "994 Borland Intl."
  0D0D  push ax                                 
  0D0E  lcall 0, 0xffff                         ; PushErrorFrame
  0D13  add sp, 4                               
  0D16  push ss                                 
  0D17  lea ax, [bp - 0x62]                     ; " 1994 Borland Intl."
  0D1A  push ax                                 
  0D1B  lcall 0, 0xffff                         ; rtl_setjmp
  0D20  or ax, ax                               
  0D22  je 0xd27                                
  0D24  jmp 0x12f7                              
L_0D27:
  0D27  push word ptr [bp + 0xc]                
  0D2A  push word ptr [bp + 0xa]                
  0D2D  lcall 0, 0xffff                         ; cArtEvent::Kind
  0D32  add sp, 4                               
  0D35  mov word ptr [bp - 0x46], ax            
  0D38  mov cx, 7                               
  0D3B  mov bx, 0x143a                          
L_0D3E:
  0D3E  mov ax, word ptr cs:[bx]                
  0D41  cmp ax, word ptr [bp - 0x46]            
  0D44  je 0xd4e                                
  0D46  add bx, 2                               
  0D49  loop 0xd3e                              
  0D4B  jmp 0x12d9                              
L_0D4E:
  0D4E  jmp word ptr cs:[bx + 0xe]              
  0D52  push 0x38                               
  0D54  lcall 0, 0xffff                         ; operator_new
  0D59  pop cx                                  
  0D5A  mov word ptr [bp - 4], dx               
  0D5D  mov word ptr [bp - 6], ax               
  0D60  or ax, dx                               
  0D62  je 0xdb3                                
  0D64  mov word ptr [bp - 0x30], 0xe           
  0D69  les bx, ptr [bp - 6]                    
  0D6C  mov word ptr es:[bx + 2], 0x82c9        
  0D72  add word ptr ss:[0x10], 1               
  0D78  adc word ptr ss:[0x12], 0               
  0D7E  mov word ptr es:[bx + 2], 0x853a        
  0D84  add word ptr ss:[0x10], 1               
  0D8A  adc word ptr ss:[0x12], 0               
  0D90  mov word ptr es:[bx + 2], 0x854e        
  0D96  add word ptr ss:[0x10], 1               
  0D9C  adc word ptr ss:[0x12], 0               
  0DA2  sub word ptr ss:[0x10], 3               
  0DA8  sbb word ptr ss:[0x12], 0               
  0DAE  mov word ptr [bp - 0x30], 6             
L_0DB3:
  0DB3  mov dx, word ptr [bp - 4]               
  0DB6  mov ax, word ptr [bp - 6]               
  0DB9  push dx                                 
  0DBA  push ax                                 
  0DBB  lcall 0, 0xffff                         ; ConstructObject
  0DC0  add sp, 4                               
  0DC3  les bx, ptr [bp + 6]                    
  0DC6  mov word ptr es:[bx + 0x7a], dx         
  0DCA  mov word ptr es:[bx + 0x78], ax         
  0DCE  push word ptr [bp + 0xc]                
  0DD1  push word ptr [bp + 0xa]                
  0DD4  push word ptr es:[bx + 0x32]            
  0DD8  push word ptr es:[bx + 0x30]            
  0DDC  push word ptr [bp + 8]                  
  0DDF  push bx                                 
  0DE0  push word ptr es:[bx + 0x7a]            
  0DE4  push word ptr es:[bx + 0x78]            
  0DE8  lcall 0, 0xffff                         ; cGraphic::Attach
  0DED  add sp, 0x10                            
  0DF0  push 3                                  
  0DF2  push 5                                  
  0DF4  push word ptr [bp + 0x10]               
  0DF7  push word ptr [bp + 0xe]                
  0DFA  les bx, ptr [bp + 0xa]                  
  0DFD  push word ptr es:[bx + 0xe]             
  0E01  les bx, ptr [bp + 6]                    
  0E04  push word ptr es:[bx + 0x7a]            
  0E08  push word ptr es:[bx + 0x78]            
L_0E0C:
  0E0C  lcall 0, 0xffff                         ; cTDiss::Spawn
  0E11  add sp, 0xe                             
  0E14  push word ptr [bp + 8]                  
  0E17  push word ptr [bp + 6]                  
  0E1A  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0E1F  add sp, 4                               
  0E22  jmp 0x12ef                              
  0E25  push 0x38                               
  0E27  lcall 0, 0xffff                         ; operator_new
  0E2C  pop cx                                  
  0E2D  mov word ptr [bp - 8], dx               
  0E30  mov word ptr [bp - 0xa], ax             
  0E33  or ax, dx                               
  0E35  je 0xe98                                
  0E37  mov word ptr [bp - 0x30], 0x1e          
  0E3C  les bx, ptr [bp - 0xa]                  
  0E3F  mov word ptr es:[bx + 2], 0x82c9        
  0E45  add word ptr ss:[0x10], 1               
  0E4B  adc word ptr ss:[0x12], 0               
  0E51  mov word ptr es:[bx + 2], 0x853a        
  0E57  add word ptr ss:[0x10], 1               
  0E5D  adc word ptr ss:[0x12], 0               
  0E63  mov word ptr es:[bx + 2], 0x854e        
  0E69  add word ptr ss:[0x10], 1               
  0E6F  adc word ptr ss:[0x12], 0               
  0E75  mov word ptr es:[bx + 2], 0x8656        
  0E7B  add word ptr ss:[0x10], 1               
  0E81  adc word ptr ss:[0x12], 0               
  0E87  sub word ptr ss:[0x10], 4               
  0E8D  sbb word ptr ss:[0x12], 0               
  0E93  mov word ptr [bp - 0x30], 0x16          
L_0E98:
  0E98  mov dx, word ptr [bp - 8]               
  0E9B  mov ax, word ptr [bp - 0xa]             
  0E9E  push dx                                 
  0E9F  push ax                                 
  0EA0  lcall 0, 0xffff                         ; ConstructObject
  0EA5  add sp, 4                               
  0EA8  les bx, ptr [bp + 6]                    
  0EAB  mov word ptr es:[bx + 0x76], dx         
  0EAF  mov word ptr es:[bx + 0x74], ax         
  0EB3  push word ptr [bp + 0xc]                
  0EB6  push word ptr [bp + 0xa]                
  0EB9  push word ptr es:[bx + 0x32]            
  0EBD  push word ptr es:[bx + 0x30]            
  0EC1  push word ptr [bp + 8]                  
  0EC4  push bx                                 
  0EC5  push word ptr es:[bx + 0x76]            
  0EC9  push word ptr es:[bx + 0x74]            
  0ECD  lcall 0, 0xffff                         ; cGraphic::Attach
  0ED2  add sp, 0x10                            
  0ED5  push 3                                  
  0ED7  push 3                                  
  0ED9  push word ptr [bp + 0x10]               
  0EDC  push word ptr [bp + 0xe]                
  0EDF  push 0x9a                               
  0EE2  les bx, ptr [bp + 6]                    
  0EE5  push word ptr es:[bx + 0x76]            
  0EE9  push word ptr es:[bx + 0x74]            
  0EED  jmp 0xe0c                               
  0EF0  push 0x1c                               
  0EF2  lcall 0, 0xffff                         ; operator_new
  0EF7  pop cx                                  
  0EF8  mov word ptr [bp - 0xc], dx             
  0EFB  mov word ptr [bp - 0xe], ax             
  0EFE  or ax, dx                               
  0F00  je 0xf51                                
  0F02  mov word ptr [bp - 0x30], 0x2e          
  0F07  les bx, ptr [bp - 0xe]                  
  0F0A  mov word ptr es:[bx + 2], 0x82c9        
  0F10  add word ptr ss:[0x10], 1               
  0F16  adc word ptr ss:[0x12], 0               
  0F1C  mov word ptr es:[bx + 2], 0x853a        
  0F22  add word ptr ss:[0x10], 1               
  0F28  adc word ptr ss:[0x12], 0               
  0F2E  mov word ptr es:[bx + 2], 0x84f6        
  0F34  add word ptr ss:[0x10], 1               
  0F3A  adc word ptr ss:[0x12], 0               
  0F40  sub word ptr ss:[0x10], 3               
  0F46  sbb word ptr ss:[0x12], 0               
  0F4C  mov word ptr [bp - 0x30], 0x26          
L_0F51:
  0F51  mov dx, word ptr [bp - 0xc]             
  0F54  mov ax, word ptr [bp - 0xe]             
  0F57  push dx                                 
  0F58  push ax                                 
  0F59  lcall 0, 0xffff                         ; ConstructObject
  0F5E  add sp, 4                               
  0F61  les bx, ptr [bp + 6]                    
  0F64  mov word ptr es:[bx + 0x7e], dx         
  0F68  mov word ptr es:[bx + 0x7c], ax         
  0F6C  push word ptr [bp + 0xc]                
  0F6F  push word ptr [bp + 0xa]                
  0F72  push word ptr es:[bx + 0x32]            
  0F76  push word ptr es:[bx + 0x30]            
  0F7A  push word ptr [bp + 8]                  
  0F7D  push bx                                 
  0F7E  push word ptr es:[bx + 0x7e]            
  0F82  push word ptr es:[bx + 0x7c]            
  0F86  lcall 0, 0xffff                         ; cGraphic::Attach
  0F8B  add sp, 0x10                            
  0F8E  push 1                                  
  0F90  push 0x7da                              
  0F93  les bx, ptr [bp + 6]                    
  0F96  push word ptr es:[bx + 0x7e]            
  0F9A  push word ptr es:[bx + 0x7c]            
  0F9E  les bx, ptr es:[bx + 0x7c]              
  0FA2  jmp 0x105e                              
  0FA5  push 0x1c                               
  0FA7  lcall 0, 0xffff                         ; operator_new
  0FAC  pop cx                                  
  0FAD  mov word ptr [bp - 0x10], dx            
  0FB0  mov word ptr [bp - 0x12], ax            
  0FB3  or ax, dx                               
  0FB5  je 0x1006                               
  0FB7  mov word ptr [bp - 0x30], 0x3e          
  0FBC  les bx, ptr [bp - 0x12]                 
  0FBF  mov word ptr es:[bx + 2], 0x82c9        
  0FC5  add word ptr ss:[0x10], 1               
  0FCB  adc word ptr ss:[0x12], 0               
  0FD1  mov word ptr es:[bx + 2], 0x853a        
  0FD7  add word ptr ss:[0x10], 1               
  0FDD  adc word ptr ss:[0x12], 0               
  0FE3  mov word ptr es:[bx + 2], 0x84f6        
  0FE9  add word ptr ss:[0x10], 1               
  0FEF  adc word ptr ss:[0x12], 0               
  0FF5  sub word ptr ss:[0x10], 3               
  0FFB  sbb word ptr ss:[0x12], 0               
  1001  mov word ptr [bp - 0x30], 0x36          
L_1006:
  1006  mov dx, word ptr [bp - 0x10]            
  1009  mov ax, word ptr [bp - 0x12]            
  100C  push dx                                 
  100D  push ax                                 
  100E  lcall 0, 0xffff                         ; ConstructObject
  1013  add sp, 4                               
  1016  les bx, ptr [bp + 6]                    
  1019  mov word ptr es:[bx + 0x82], dx         
  101E  mov word ptr es:[bx + 0x80], ax         
  1023  push word ptr [bp + 0xc]                
  1026  push word ptr [bp + 0xa]                
  1029  push word ptr es:[bx + 0x32]            
  102D  push word ptr es:[bx + 0x30]            
  1031  push word ptr [bp + 8]                  
  1034  push bx                                 
  1035  push word ptr es:[bx + 0x82]            
  103A  push word ptr es:[bx + 0x80]            
  103F  lcall 0, 0xffff                         ; cGraphic::Attach
  1044  add sp, 0x10                            
  1047  push 1                                  
  1049  push 0x7df                              
  104C  les bx, ptr [bp + 6]                    
  104F  push word ptr es:[bx + 0x82]            
  1054  push word ptr es:[bx + 0x80]            
  1059  les bx, ptr es:[bx + 0x80]              
L_105E:
  105E  mov bx, word ptr es:[bx + 2]            
  1062  lcall [bx + 0xc]                        
  1065  add sp, 8                               
  1068  jmp 0x12ef                              
  106B  push 0x40                               
  106D  lcall 0, 0xffff                         ; operator_new
  1072  pop cx                                  
  1073  mov word ptr [bp - 0x14], dx            
  1076  mov word ptr [bp - 0x16], ax            
  1079  or ax, dx                               
  107B  je 0x10de                               
  107D  mov word ptr [bp - 0x30], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  1082  les bx, ptr [bp - 0x16]                 
  1085  mov word ptr es:[bx + 2], 0x82c9        
  108B  add word ptr ss:[0x10], 1               
  1091  adc word ptr ss:[0x12], 0               
  1097  mov word ptr es:[bx + 2], 0x853a        
  109D  add word ptr ss:[0x10], 1               
  10A3  adc word ptr ss:[0x12], 0               
  10A9  mov word ptr es:[bx + 2], 0x8616        
  10AF  add word ptr ss:[0x10], 1               
  10B5  adc word ptr ss:[0x12], 0               
  10BB  mov word ptr es:[bx + 2], 0x86be        
  10C1  add word ptr ss:[0x10], 1               
  10C7  adc word ptr ss:[0x12], 0               
  10CD  sub word ptr ss:[0x10], 4               
  10D3  sbb word ptr ss:[0x12], 0               
  10D9  mov word ptr [bp - 0x30], 0x46          
L_10DE:
  10DE  mov dx, word ptr [bp - 0x14]            
  10E1  mov ax, word ptr [bp - 0x16]            
  10E4  push dx                                 
  10E5  push ax                                 
  10E6  lcall 0, 0xffff                         ; ConstructObject
  10EB  add sp, 4                               
  10EE  les bx, ptr [bp + 6]                    
  10F1  mov word ptr es:[bx + 0x86], dx         
  10F6  mov word ptr es:[bx + 0x84], ax         
  10FB  push word ptr [bp + 0xc]                
  10FE  push word ptr [bp + 0xa]                
  1101  push word ptr es:[bx + 0x32]            
  1105  push word ptr es:[bx + 0x30]            
  1109  push word ptr [bp + 8]                  
  110C  push bx                                 
  110D  push word ptr es:[bx + 0x86]            
  1112  push word ptr es:[bx + 0x84]            
  1117  lcall 0, 0xffff                         ; cGraphic::Attach
  111C  add sp, 0x10                            
  111F  push 0xb0                               
  1122  push 0x866                              
  1125  push 6                                  
  1127  push 0x866                              
  112A  les bx, ptr [bp + 6]                    
  112D  push word ptr es:[bx + 0x86]            
  1132  push word ptr es:[bx + 0x84]            
  1137  lcall 0, 0xffff                         ; cSStar::Spawn
  113C  add sp, 0xc                             
  113F  jmp 0x12ef                              
  1142  push 0x32                               
  1144  lcall 0, 0xffff                         ; operator_new
  1149  pop cx                                  
  114A  mov word ptr [bp - 0x18], dx            
  114D  mov word ptr [bp - 0x1a], ax            
  1150  or ax, dx                               
  1152  je 0x11a3                               
  1154  mov word ptr [bp - 0x30], 0x5e          ; "ight 1994 Borland Intl."
  1159  les bx, ptr [bp - 0x1a]                 
  115C  mov word ptr es:[bx + 2], 0x82c9        
  1162  add word ptr ss:[0x10], 1               
  1168  adc word ptr ss:[0x12], 0               
  116E  mov word ptr es:[bx + 2], 0x853a        
  1174  add word ptr ss:[0x10], 1               
  117A  adc word ptr ss:[0x12], 0               
  1180  mov word ptr es:[bx + 2], 0x8602        
  1186  add word ptr ss:[0x10], 1               
  118C  adc word ptr ss:[0x12], 0               
  1192  sub word ptr ss:[0x10], 3               
  1198  sbb word ptr ss:[0x12], 0               
  119E  mov word ptr [bp - 0x30], 0x56          ; " - Copyright 1994 Borland Intl."
L_11A3:
  11A3  mov dx, word ptr [bp - 0x18]            
  11A6  mov ax, word ptr [bp - 0x1a]            
  11A9  push dx                                 
  11AA  push ax                                 
  11AB  lcall 0, 0xffff                         ; ConstructObject
  11B0  add sp, 4                               
  11B3  mov word ptr [bp - 0x3e], dx            
  11B6  mov word ptr [bp - 0x40], ax            
  11B9  push word ptr [bp + 0xc]                
  11BC  push word ptr [bp + 0xa]                
  11BF  les bx, ptr [bp + 6]                    
  11C2  push word ptr es:[bx + 0x32]            
  11C6  push word ptr es:[bx + 0x30]            
  11CA  push word ptr [bp + 8]                  
  11CD  push bx                                 
  11CE  push dx                                 
  11CF  push ax                                 
  11D0  lcall 0, 0xffff                         ; cGraphic::Attach
  11D5  add sp, 0x10                            
  11D8  push word ptr [bp + 0x10]               
  11DB  push word ptr [bp + 0xe]                
  11DE  push word ptr [bp - 0x3e]               
  11E1  push word ptr [bp - 0x40]               
  11E4  lcall 0, 0xffff                         ; cCloud::Load
  11E9  add sp, 8                               
  11EC  push word ptr [bp - 0x3e]               
  11EF  push word ptr [bp - 0x40]               
  11F2  les bx, ptr [bp + 6]                    
  11F5  push word ptr es:[bx + 0x8a]            
  11FA  push word ptr es:[bx + 0x88]            
  11FF  lcall 0, 0xffff                         ; cList::Append
  1204  add sp, 8                               
  1207  jmp 0x12ef                              
  120A  push 0x1c                               
  120C  lcall 0, 0xffff                         ; operator_new
  1211  pop cx                                  
  1212  mov word ptr [bp - 0x1c], dx            
  1215  mov word ptr [bp - 0x1e], ax            
  1218  or ax, dx                               
  121A  je 0x126b                               
  121C  mov word ptr [bp - 0x30], 0x6e          ; "d Intl."
  1221  les bx, ptr [bp - 0x1e]                 
  1224  mov word ptr es:[bx + 2], 0x82c9        
  122A  add word ptr ss:[0x10], 1               
  1230  adc word ptr ss:[0x12], 0               
  1236  mov word ptr es:[bx + 2], 0x853a        
  123C  add word ptr ss:[0x10], 1               
  1242  adc word ptr ss:[0x12], 0               
  1248  mov word ptr es:[bx + 2], 0x84f6        
  124E  add word ptr ss:[0x10], 1               
  1254  adc word ptr ss:[0x12], 0               
  125A  sub word ptr ss:[0x10], 3               
  1260  sbb word ptr ss:[0x12], 0               
  1266  mov word ptr [bp - 0x30], 0x66          ; "4 Borland Intl."
L_126B:
  126B  mov dx, word ptr [bp - 0x1c]            
  126E  mov ax, word ptr [bp - 0x1e]            
  1271  push dx                                 
  1272  push ax                                 
  1273  lcall 0, 0xffff                         ; ConstructObject
  1278  add sp, 4                               
  127B  mov word ptr [bp - 0x42], dx            
  127E  mov word ptr [bp - 0x44], ax            
  1281  push word ptr [bp + 0xc]                
  1284  push word ptr [bp + 0xa]                
  1287  les bx, ptr [bp + 6]                    
  128A  push word ptr es:[bx + 0x32]            
  128E  push word ptr es:[bx + 0x30]            
  1292  push word ptr [bp + 8]                  
  1295  push bx                                 
  1296  push dx                                 
  1297  push ax                                 
  1298  lcall 0, 0xffff                         ; cGraphic::Attach
  129D  add sp, 0x10                            
  12A0  push 1                                  
  12A2  les bx, ptr [bp + 0xa]                  
  12A5  push word ptr es:[bx + 0xe]             
  12A9  push word ptr [bp - 0x42]               
  12AC  push word ptr [bp - 0x44]               
  12AF  les bx, ptr [bp - 0x44]                 
  12B2  mov bx, word ptr es:[bx + 2]            
  12B6  lcall [bx + 0xc]                        
  12B9  add sp, 8                               
  12BC  push word ptr [bp - 0x42]               
  12BF  push word ptr [bp - 0x44]               
  12C2  les bx, ptr [bp + 6]                    
  12C5  push word ptr es:[bx + 0x8e]            
  12CA  push word ptr es:[bx + 0x8c]            
  12CF  lcall 0, 0xffff                         ; cList::Append
  12D4  add sp, 8                               
  12D7  jmp 0x12ef                              
L_12D9:
  12D9  mov ax, word ptr [bp + 0xa]             
  12DC  or ax, word ptr [bp + 0xc]              
  12DF  je 0x12ef                               
  12E1  push word ptr [bp + 0xc]                
  12E4  push word ptr [bp + 0xa]                
  12E7  lcall 0, 0xffff                         ; operator_delete_far
  12EC  add sp, 4                               
L_12EF:
  12EF  lcall 0, 0xffff                         ; PopErrorFrame
  12F4  jmp 0x142a                              
L_12F7:
  12F7  mov ax, word ptr [bp - 0x40]            
  12FA  or ax, word ptr [bp - 0x3e]             
  12FD  je 0x130d                               
  12FF  push word ptr [bp - 0x3e]               
  1302  push word ptr [bp - 0x40]               
  1305  lcall 0, 0xffff                         ; operator_delete_far
  130A  add sp, 4                               
L_130D:
  130D  mov ax, word ptr [bp - 0x44]            
  1310  or ax, word ptr [bp - 0x42]             
  1313  je 0x1323                               
  1315  push word ptr [bp - 0x42]               
  1318  push word ptr [bp - 0x44]               
  131B  lcall 0, 0xffff                         ; operator_delete_far
  1320  add sp, 4                               
L_1323:
  1323  les bx, ptr [bp + 6]                    
  1326  mov ax, word ptr es:[bx + 0x78]         
  132A  or ax, word ptr es:[bx + 0x7a]          
  132E  je 0x134f                               
  1330  push word ptr es:[bx + 0x7a]            
  1334  push word ptr es:[bx + 0x78]            
  1338  lcall 0, 0xffff                         ; operator_delete_far
  133D  add sp, 4                               
  1340  les bx, ptr [bp + 6]                    
  1343  mov word ptr es:[bx + 0x7a], 0          
  1349  mov word ptr es:[bx + 0x78], 0          
L_134F:
  134F  les bx, ptr [bp + 6]                    
  1352  mov ax, word ptr es:[bx + 0x74]         
  1356  or ax, word ptr es:[bx + 0x76]          
  135A  je 0x137b                               
  135C  push word ptr es:[bx + 0x76]            
  1360  push word ptr es:[bx + 0x74]            
  1364  lcall 0, 0xffff                         ; operator_delete_far
  1369  add sp, 4                               
  136C  les bx, ptr [bp + 6]                    
  136F  mov word ptr es:[bx + 0x76], 0          
  1375  mov word ptr es:[bx + 0x74], 0          
L_137B:
  137B  les bx, ptr [bp + 6]                    
  137E  mov ax, word ptr es:[bx + 0x7c]         
  1382  or ax, word ptr es:[bx + 0x7e]          
  1386  je 0x13a7                               
  1388  push word ptr es:[bx + 0x7e]            
  138C  push word ptr es:[bx + 0x7c]            
  1390  lcall 0, 0xffff                         ; operator_delete_far
  1395  add sp, 4                               
  1398  les bx, ptr [bp + 6]                    
  139B  mov word ptr es:[bx + 0x7e], 0          
  13A1  mov word ptr es:[bx + 0x7c], 0          
L_13A7:
  13A7  les bx, ptr [bp + 6]                    
  13AA  mov ax, word ptr es:[bx + 0x80]         
  13AF  or ax, word ptr es:[bx + 0x82]          
  13B4  je 0x13d9                               
  13B6  push word ptr es:[bx + 0x82]            
  13BB  push word ptr es:[bx + 0x80]            
  13C0  lcall 0, 0xffff                         ; operator_delete_far
  13C5  add sp, 4                               
  13C8  les bx, ptr [bp + 6]                    
  13CB  mov word ptr es:[bx + 0x82], 0          
  13D2  mov word ptr es:[bx + 0x80], 0          
L_13D9:
  13D9  les bx, ptr [bp + 6]                    
  13DC  mov ax, word ptr es:[bx + 0x84]         
  13E1  or ax, word ptr es:[bx + 0x86]          
  13E6  je 0x140b                               
  13E8  push word ptr es:[bx + 0x86]            
  13ED  push word ptr es:[bx + 0x84]            
  13F2  lcall 0, 0xffff                         ; operator_delete_far
  13F7  add sp, 4                               
  13FA  les bx, ptr [bp + 6]                    
  13FD  mov word ptr es:[bx + 0x86], 0          
  1404  mov word ptr es:[bx + 0x84], 0          
L_140B:
  140B  cmp byte ptr [bp - 0x63], 0             ; "1994 Borland Intl."
  140F  je 0x142a                               
  1411  lcall 0, 0xffff                         ; PopErrorFrame
  1416  push word ptr [0x9860]                  
  141A  push word ptr [0x985e]                  
  141E  push word ptr [0x985c]                  
  1422  lcall 0, 0xffff                         ; rtl_throw_helper
  1427  add sp, 6                               
L_142A:
  142A  mov ax, word ptr [bp - 0x3c]            
  142D  mov word ptr ss:[0x14], ax              
  1431  pop di                                  
  1432  pop si                                  
  1433  lea sp, [bp - 2]                        
  1436  pop ds                                  
  1437  pop bp                                  
  1438  dec bp                                  
  1439  retf                                    
  143A  add ax, 0x900                           
  143D  add byte ptr [bp + di], cl              
  143F  add byte ptr [bp + di], dl              
  1441  add byte ptr [bx + si], ah              
  1443  add byte ptr [bp + di], ch              
  1445  add byte ptr [si], ch                   
  1447  add byte ptr [di], ah                   
  1449  push cs                                 
  144A  push dx                                 
  144B  or ax, 0x1142                           
  144E  imul dx, word ptr [bx + si], -0x10      
  1451  push cs                                 
  1452  movsw word ptr es:[di], word ptr [si]   
  1453  db 0x0f                                 
  1454  or dl, byte ptr [bp + si]               

;--- cFeb::Draw (seg9:1456) ------------------------------
  1456  mov ax, ss                              
  1458  nop                                     
  1459  inc bp                                  
  145A  push bp                                 
  145B  mov bp, sp                              
  145D  push ds                                 
  145E  mov ds, ax                              
  1460  sub sp, 8                               
  1463  push si                                 
  1464  push di                                 
  1465  les bx, ptr [bp + 6]                    
  1468  mov ax, word ptr es:[bx + 0x7c]         
  146C  or ax, word ptr es:[bx + 0x7e]          
  1470  je 0x1488                               
  1472  push word ptr es:[bx + 0x7e]            
  1476  push word ptr es:[bx + 0x7c]            
  147A  les bx, ptr es:[bx + 0x7c]              
  147E  mov bx, word ptr es:[bx + 2]            
  1482  lcall [bx + 0x10]                       
  1485  add sp, 4                               
L_1488:
  1488  les bx, ptr [bp + 6]                    
  148B  mov ax, word ptr es:[bx + 0x80]         
  1490  or ax, word ptr es:[bx + 0x82]          
  1495  je 0x14b0                               
  1497  push word ptr es:[bx + 0x82]            
  149C  push word ptr es:[bx + 0x80]            
  14A1  les bx, ptr es:[bx + 0x80]              
  14A6  mov bx, word ptr es:[bx + 2]            
  14AA  lcall [bx + 0x10]                       
  14AD  add sp, 4                               
L_14B0:
  14B0  les bx, ptr [bp + 6]                    
  14B3  mov ax, word ptr es:[bx + 0x78]         
  14B7  or ax, word ptr es:[bx + 0x7a]          
  14BB  je 0x14cb                               
  14BD  push word ptr es:[bx + 0x7a]            
  14C1  push word ptr es:[bx + 0x78]            
  14C5  les bx, ptr es:[bx + 0x78]              
  14C9  jmp 0x14e4                              
L_14CB:
  14CB  les bx, ptr [bp + 6]                    
  14CE  mov ax, word ptr es:[bx + 0x74]         
  14D2  or ax, word ptr es:[bx + 0x76]          
  14D6  je 0x14ee                               
  14D8  push word ptr es:[bx + 0x76]            
  14DC  push word ptr es:[bx + 0x74]            
  14E0  les bx, ptr es:[bx + 0x74]              
L_14E4:
  14E4  mov bx, word ptr es:[bx + 2]            
  14E8  lcall [bx + 0x10]                       
  14EB  add sp, 4                               
L_14EE:
  14EE  les bx, ptr [bp + 6]                    
  14F1  mov ax, word ptr es:[bx + 0x84]         
  14F6  or ax, word ptr es:[bx + 0x86]          
  14FB  je 0x1516                               
  14FD  push word ptr es:[bx + 0x86]            
  1502  push word ptr es:[bx + 0x84]            
  1507  les bx, ptr es:[bx + 0x84]              
  150C  mov bx, word ptr es:[bx + 2]            
  1510  lcall [bx + 0x1c]                       
  1513  add sp, 4                               
L_1516:
  1516  les bx, ptr [bp + 6]                    
  1519  push word ptr es:[bx + 0x8a]            
  151E  push word ptr es:[bx + 0x88]            
  1523  lcall 0, 0xffff                         ; cList::Count
  1528  add sp, 4                               
  152B  mov word ptr [bp - 4], ax               
  152E  mov word ptr [bp - 6], 0                
  1533  jmp 0x1561                              
L_1535:
  1535  push word ptr [bp - 6]                  
  1538  les bx, ptr [bp + 6]                    
  153B  push word ptr es:[bx + 0x8a]            
  1540  push word ptr es:[bx + 0x88]            
  1545  les bx, ptr es:[bx + 0x88]              
  154A  mov bx, word ptr es:[bx + 2]            
  154E  lcall [bx + 0xc]                        
  1551  add sp, 6                               
  1554  push dx                                 
  1555  push ax                                 
  1556  lcall 0, 0xffff                         ; cCloud::Draw
  155B  add sp, 4                               
  155E  inc word ptr [bp - 6]                   
L_1561:
  1561  mov ax, word ptr [bp - 6]               
  1564  cmp ax, word ptr [bp - 4]               
  1567  jl 0x1535                               
  1569  les bx, ptr [bp + 6]                    
  156C  push word ptr es:[bx + 0x8e]            
  1571  push word ptr es:[bx + 0x8c]            
  1576  lcall 0, 0xffff                         ; cList::Count
  157B  add sp, 4                               
  157E  mov word ptr [bp - 4], ax               
  1581  mov word ptr [bp - 6], 0                
  1586  jmp 0x15bf                              
L_1588:
  1588  push word ptr [bp - 6]                  
  158B  les bx, ptr [bp + 6]                    
  158E  push word ptr es:[bx + 0x8e]            
  1593  push word ptr es:[bx + 0x8c]            
  1598  les bx, ptr es:[bx + 0x8c]              
  159D  mov bx, word ptr es:[bx + 2]            
  15A1  lcall [bx + 0xc]                        
  15A4  add sp, 6                               
  15A7  mov word ptr [bp - 8], dx               
  15AA  mov word ptr [bp - 0xa], ax             
  15AD  push dx                                 
  15AE  push ax                                 
  15AF  les bx, ptr [bp - 0xa]                  
  15B2  mov bx, word ptr es:[bx + 2]            
  15B6  lcall [bx + 0x10]                       
  15B9  add sp, 4                               
  15BC  inc word ptr [bp - 6]                   
L_15BF:
  15BF  mov ax, word ptr [bp - 6]               
  15C2  cmp ax, word ptr [bp - 4]               
  15C5  jl 0x1588                               
  15C7  les bx, ptr [bp + 6]                    
  15CA  mov ax, word ptr es:[bx + 0x78]         
  15CE  or ax, word ptr es:[bx + 0x7a]          
  15D2  je 0x15e2                               
  15D4  push word ptr es:[bx + 0x7a]            
  15D8  push word ptr es:[bx + 0x78]            
  15DC  les bx, ptr es:[bx + 0x78]              
  15E0  jmp 0x15fb                              
L_15E2:
  15E2  les bx, ptr [bp + 6]                    
  15E5  mov ax, word ptr es:[bx + 0x74]         
  15E9  or ax, word ptr es:[bx + 0x76]          
  15ED  je 0x1605                               
  15EF  push word ptr es:[bx + 0x76]            
  15F3  push word ptr es:[bx + 0x74]            
  15F7  les bx, ptr es:[bx + 0x74]              
L_15FB:
  15FB  mov bx, word ptr es:[bx + 2]            
  15FF  lcall [bx + 0x14]                       
  1602  add sp, 4                               
L_1605:
  1605  pop di                                  
  1606  pop si                                  
  1607  lea sp, [bp - 2]                        
  160A  pop ds                                  
  160B  pop bp                                  
  160C  dec bp                                  
  160D  retf                                    

;--- cFeb::Reset (seg9:160E) ------------------------------
  160E  mov ax, ss                              
  1610  nop                                     
  1611  inc bp                                  
  1612  push bp                                 
  1613  mov bp, sp                              
  1615  push ds                                 
  1616  mov ds, ax                              
  1618  push si                                 
  1619  push di                                 
  161A  les bx, ptr [bp + 6]                    
  161D  mov ax, word ptr es:[bx + 0x78]         
  1621  or ax, word ptr es:[bx + 0x7a]          
  1625  je 0x1646                               
  1627  push word ptr es:[bx + 0x7a]            
  162B  push word ptr es:[bx + 0x78]            
  162F  lcall 0, 0xffff                         ; operator_delete_far
  1634  add sp, 4                               
  1637  les bx, ptr [bp + 6]                    
  163A  mov word ptr es:[bx + 0x7a], 0          
  1640  mov word ptr es:[bx + 0x78], 0          
L_1646:
  1646  les bx, ptr [bp + 6]                    
  1649  mov ax, word ptr es:[bx + 0x74]         
  164D  or ax, word ptr es:[bx + 0x76]          
  1651  je 0x1672                               
  1653  push word ptr es:[bx + 0x76]            
  1657  push word ptr es:[bx + 0x74]            
  165B  lcall 0, 0xffff                         ; operator_delete_far
  1660  add sp, 4                               
  1663  les bx, ptr [bp + 6]                    
  1666  mov word ptr es:[bx + 0x76], 0          
  166C  mov word ptr es:[bx + 0x74], 0          
L_1672:
  1672  les bx, ptr [bp + 6]                    
  1675  mov ax, word ptr es:[bx + 0x7c]         
  1679  or ax, word ptr es:[bx + 0x7e]          
  167D  je 0x169e                               
  167F  push word ptr es:[bx + 0x7e]            
  1683  push word ptr es:[bx + 0x7c]            
  1687  lcall 0, 0xffff                         ; operator_delete_far
  168C  add sp, 4                               
  168F  les bx, ptr [bp + 6]                    
  1692  mov word ptr es:[bx + 0x7e], 0          
  1698  mov word ptr es:[bx + 0x7c], 0          
L_169E:
  169E  les bx, ptr [bp + 6]                    
  16A1  mov ax, word ptr es:[bx + 0x80]         
  16A6  or ax, word ptr es:[bx + 0x82]          
  16AB  je 0x16d0                               
  16AD  push word ptr es:[bx + 0x82]            
  16B2  push word ptr es:[bx + 0x80]            
  16B7  lcall 0, 0xffff                         ; operator_delete_far
  16BC  add sp, 4                               
  16BF  les bx, ptr [bp + 6]                    
  16C2  mov word ptr es:[bx + 0x82], 0          
  16C9  mov word ptr es:[bx + 0x80], 0          
L_16D0:
  16D0  les bx, ptr [bp + 6]                    
  16D3  mov ax, word ptr es:[bx + 0x84]         
  16D8  or ax, word ptr es:[bx + 0x86]          
  16DD  je 0x1702                               
  16DF  push word ptr es:[bx + 0x86]            
  16E4  push word ptr es:[bx + 0x84]            
  16E9  lcall 0, 0xffff                         ; operator_delete_far
  16EE  add sp, 4                               
  16F1  les bx, ptr [bp + 6]                    
  16F4  mov word ptr es:[bx + 0x86], 0          
  16FB  mov word ptr es:[bx + 0x84], 0          
L_1702:
  1702  les bx, ptr [bp + 6]                    
  1705  push word ptr es:[bx + 0x8a]            
  170A  push word ptr es:[bx + 0x88]            
  170F  lcall 0, 0xffff                         ; cList::Clear
  1714  add sp, 4                               
  1717  les bx, ptr [bp + 6]                    
  171A  push word ptr es:[bx + 0x8e]            
  171F  push word ptr es:[bx + 0x8c]            
  1724  lcall 0, 0xffff                         ; cList::Clear
  1729  add sp, 4                               
  172C  push word ptr [bp + 8]                  
  172F  push word ptr [bp + 6]                  
  1732  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1737  add sp, 4                               
  173A  pop di                                  
  173B  pop si                                  
  173C  pop ds                                  
  173D  pop bp                                  
  173E  dec bp                                  
  173F  retf                                    

;--- cFeb::Update (seg9:1740) ------------------------------
  1740  mov ax, ss                              
  1742  nop                                     
  1743  inc bp                                  
  1744  push bp                                 
  1745  mov bp, sp                              
  1747  push ds                                 
  1748  mov ds, ax                              
  174A  sub sp, 4                               
  174D  push si                                 
  174E  push di                                 
  174F  les bx, ptr [bp + 6]                    
  1752  mov ax, word ptr es:[bx + 0x80]         
  1757  or ax, word ptr es:[bx + 0x82]          
  175C  je 0x17ac                               
  175E  push word ptr [bp + 0xc]                
  1761  push word ptr [bp + 0xa]                
  1764  push word ptr es:[bx + 0x82]            
  1769  push word ptr es:[bx + 0x80]            
  176E  lcall 0, 0xffff                         ; cTOver::Update
  1773  add sp, 8                               
  1776  or ax, ax                               
  1778  jne 0x17ac                              
  177A  les bx, ptr [bp + 6]                    
  177D  mov ax, word ptr es:[bx + 0x80]         
  1782  or ax, word ptr es:[bx + 0x82]          
  1787  je 0x17ac                               
  1789  push word ptr es:[bx + 0x82]            
  178E  push word ptr es:[bx + 0x80]            
  1793  lcall 0, 0xffff                         ; operator_delete_far
  1798  add sp, 4                               
  179B  les bx, ptr [bp + 6]                    
  179E  mov word ptr es:[bx + 0x82], 0          
  17A5  mov word ptr es:[bx + 0x80], 0          
L_17AC:
  17AC  les bx, ptr [bp + 6]                    
  17AF  mov ax, word ptr es:[bx + 0x7c]         
  17B3  or ax, word ptr es:[bx + 0x7e]          
  17B7  je 0x17ff                               
  17B9  push word ptr [bp + 0xc]                
  17BC  push word ptr [bp + 0xa]                
  17BF  push word ptr es:[bx + 0x7e]            
  17C3  push word ptr es:[bx + 0x7c]            
  17C7  lcall 0, 0xffff                         ; cTOver::Update
  17CC  add sp, 8                               
  17CF  or ax, ax                               
  17D1  jne 0x17ff                              
  17D3  les bx, ptr [bp + 6]                    
  17D6  mov ax, word ptr es:[bx + 0x7c]         
  17DA  or ax, word ptr es:[bx + 0x7e]          
  17DE  je 0x17ff                               
  17E0  push word ptr es:[bx + 0x7e]            
  17E4  push word ptr es:[bx + 0x7c]            
  17E8  lcall 0, 0xffff                         ; operator_delete_far
  17ED  add sp, 4                               
  17F0  les bx, ptr [bp + 6]                    
  17F3  mov word ptr es:[bx + 0x7e], 0          
  17F9  mov word ptr es:[bx + 0x7c], 0          
L_17FF:
  17FF  les bx, ptr [bp + 6]                    
  1802  mov ax, word ptr es:[bx + 0x78]         
  1806  or ax, word ptr es:[bx + 0x7a]          
  180A  je 0x1857                               
  180C  push word ptr [bp + 0xc]                
  180F  push word ptr [bp + 0xa]                
  1812  push word ptr es:[bx + 0x7a]            
  1816  push word ptr es:[bx + 0x78]            
  181A  lcall 0, 0xffff                         ; cTDiss::Update
  181F  add sp, 8                               
  1822  or ax, ax                               
  1824  je 0x1829                               
  1826  jmp 0x18b8                              
L_1829:
  1829  les bx, ptr [bp + 6]                    
  182C  mov ax, word ptr es:[bx + 0x78]         
  1830  or ax, word ptr es:[bx + 0x7a]          
  1834  je 0x18aa                               
  1836  push word ptr es:[bx + 0x7a]            
  183A  push word ptr es:[bx + 0x78]            
  183E  lcall 0, 0xffff                         ; operator_delete_far
  1843  add sp, 4                               
  1846  les bx, ptr [bp + 6]                    
  1849  mov word ptr es:[bx + 0x7a], 0          
  184F  mov word ptr es:[bx + 0x78], 0          
  1855  jmp 0x18aa                              
L_1857:
  1857  les bx, ptr [bp + 6]                    
  185A  mov ax, word ptr es:[bx + 0x74]         
  185E  or ax, word ptr es:[bx + 0x76]          
  1862  je 0x18b8                               
  1864  push word ptr [bp + 0xc]                
  1867  push word ptr [bp + 0xa]                
  186A  push word ptr es:[bx + 0x76]            
  186E  push word ptr es:[bx + 0x74]            
  1872  lcall 0, 0xffff                         ; cTDiss::Update
  1877  add sp, 8                               
  187A  or ax, ax                               
  187C  jne 0x18b8                              
  187E  les bx, ptr [bp + 6]                    
  1881  mov ax, word ptr es:[bx + 0x74]         
  1885  or ax, word ptr es:[bx + 0x76]          
  1889  je 0x18aa                               
  188B  push word ptr es:[bx + 0x76]            
  188F  push word ptr es:[bx + 0x74]            
  1893  lcall 0, 0xffff                         ; operator_delete_far
  1898  add sp, 4                               
  189B  les bx, ptr [bp + 6]                    
  189E  mov word ptr es:[bx + 0x76], 0          
  18A4  mov word ptr es:[bx + 0x74], 0          
L_18AA:
  18AA  push word ptr [bp + 8]                  
  18AD  push word ptr [bp + 6]                  
  18B0  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  18B5  add sp, 4                               
L_18B8:
  18B8  les bx, ptr [bp + 6]                    
  18BB  mov ax, word ptr es:[bx + 0x84]         
  18C0  or ax, word ptr es:[bx + 0x86]          
  18C5  je 0x191c                               
  18C7  push word ptr [bp + 0xc]                
  18CA  push word ptr [bp + 0xa]                
  18CD  push word ptr es:[bx + 0x86]            
  18D2  push word ptr es:[bx + 0x84]            
  18D7  les bx, ptr es:[bx + 0x84]              
  18DC  mov bx, word ptr es:[bx + 2]            
  18E0  lcall [bx + 0x18]                       
  18E3  add sp, 8                               
  18E6  or ax, ax                               
  18E8  jne 0x191c                              
  18EA  les bx, ptr [bp + 6]                    
  18ED  mov ax, word ptr es:[bx + 0x84]         
  18F2  or ax, word ptr es:[bx + 0x86]          
  18F7  je 0x191c                               
  18F9  push word ptr es:[bx + 0x86]            
  18FE  push word ptr es:[bx + 0x84]            
  1903  lcall 0, 0xffff                         ; operator_delete_far
  1908  add sp, 4                               
  190B  les bx, ptr [bp + 6]                    
  190E  mov word ptr es:[bx + 0x86], 0          
  1915  mov word ptr es:[bx + 0x84], 0          
L_191C:
  191C  les bx, ptr [bp + 6]                    
  191F  push word ptr es:[bx + 0x8a]            
  1924  push word ptr es:[bx + 0x88]            
  1929  lcall 0, 0xffff                         ; cList::Count
  192E  add sp, 4                               
  1931  mov word ptr [bp - 6], ax               
  1934  mov word ptr [bp - 4], 0                
  1939  jmp 0x198f                              
L_193B:
  193B  push word ptr [bp + 0xc]                
  193E  push word ptr [bp + 0xa]                
  1941  push word ptr [bp - 4]                  
  1944  les bx, ptr [bp + 6]                    
  1947  push word ptr es:[bx + 0x8a]            
  194C  push word ptr es:[bx + 0x88]            
  1951  les bx, ptr es:[bx + 0x88]              
  1956  mov bx, word ptr es:[bx + 2]            
  195A  lcall [bx + 0xc]                        
  195D  add sp, 6                               
  1960  push dx                                 
  1961  push ax                                 
  1962  lcall 0, 0xffff                         ; cCloud::Tick
  1967  add sp, 8                               
  196A  or ax, ax                               
  196C  jne 0x198c                              
  196E  push word ptr [bp - 4]                  
  1971  les bx, ptr [bp + 6]                    
  1974  push word ptr es:[bx + 0x8a]            
  1979  push word ptr es:[bx + 0x88]            
  197E  lcall 0, 0xffff                         ; cList::RemoveAt
  1983  add sp, 6                               
  1986  dec word ptr [bp - 4]                   
  1989  dec word ptr [bp - 6]                   
L_198C:
  198C  inc word ptr [bp - 4]                   
L_198F:
  198F  mov ax, word ptr [bp - 4]               
  1992  cmp ax, word ptr [bp - 6]               
  1995  jl 0x193b                               
  1997  les bx, ptr [bp + 6]                    
  199A  push word ptr es:[bx + 0x8e]            
  199F  push word ptr es:[bx + 0x8c]            
  19A4  lcall 0, 0xffff                         ; cList::Count
  19A9  add sp, 4                               
  19AC  mov word ptr [bp - 6], ax               
  19AF  mov word ptr [bp - 4], 0                
  19B4  jmp 0x1a0a                              
L_19B6:
  19B6  push word ptr [bp + 0xc]                
  19B9  push word ptr [bp + 0xa]                
  19BC  push word ptr [bp - 4]                  
  19BF  les bx, ptr [bp + 6]                    
  19C2  push word ptr es:[bx + 0x8e]            
  19C7  push word ptr es:[bx + 0x8c]            
  19CC  les bx, ptr es:[bx + 0x8c]              
  19D1  mov bx, word ptr es:[bx + 2]            
  19D5  lcall [bx + 0xc]                        
  19D8  add sp, 6                               
  19DB  push dx                                 
  19DC  push ax                                 
  19DD  lcall 0, 0xffff                         ; cTOver::Update
  19E2  add sp, 8                               
  19E5  or ax, ax                               
  19E7  jne 0x1a07                              
  19E9  push word ptr [bp - 4]                  
  19EC  les bx, ptr [bp + 6]                    
  19EF  push word ptr es:[bx + 0x8e]            
  19F4  push word ptr es:[bx + 0x8c]            
  19F9  lcall 0, 0xffff                         ; cList::RemoveAt
  19FE  add sp, 6                               
  1A01  dec word ptr [bp - 4]                   
  1A04  dec word ptr [bp - 6]                   
L_1A07:
  1A07  inc word ptr [bp - 4]                   
L_1A0A:
  1A0A  mov ax, word ptr [bp - 4]               
  1A0D  cmp ax, word ptr [bp - 6]               
  1A10  jl 0x19b6                               
  1A12  pop di                                  
  1A13  pop si                                  
  1A14  pop cx                                  
  1A15  pop cx                                  
  1A16  pop ds                                  
  1A17  pop bp                                  
  1A18  dec bp                                  
  1A19  retf                                    

;--- sub_9_1A1A (seg9:1A1A) ------------------------------
  1A1A  add al, 0                               
  1A1C  nop                                     
  1A1D  and byte ptr [bp + si], cl              
  1A1F  add bh, bh                              ; seg9:1A2D
  1A21  inc word ptr [bx + si]                  
  1A23  add byte ptr [bp + di + 0x53], ah       ; "C++ - Copyright 1994 Borland Intl."
  1A26  push bx                                 
  1A27  je 0x1a8a                               
  1A29  jb 0x1a4b                               
  1A2B  sub al, byte ptr [bx + si]              

;--- sub_9_1A2D (seg9:1A2D) ------------------------------
  1A2D  inc ax                                  
  1A2E  add byte ptr [bp + di], al              
  1A30  add byte ptr [0x200], ah                
  1A34  add byte ptr [bx], dh                   
  1A37  add byte ptr cs:[bp + si], bh           
  1A3A  add byte ptr [bx + si], al              
  1A3C  add byte ptr [bx + si], al              
  1A3E  add byte ptr [bx + si], al              
  1A40  add byte ptr [bx + si], al              
  1A42  add byte ptr [bx + si], al              
  1A44  add byte ptr [bx + si], al              
  1A46  add byte ptr [si], al                   
  1A48  add byte ptr [si], al                   
  1A4A  add bh, bh                              ; cSStar::~cSStar
  1A4C  inc word ptr [bx + si]                  
  1A4E  add byte ptr [di], al                   
  1A50  add byte ptr [0x6300], bh               
  1A54  push bx                                 
  1A55  push bx                                 
  1A56  je 0x1ab9                               
  1A58  jb 0x1a5a                               
L_1A5A:
  1A5A  add bh, bh                              ; seg7:14AE
  1A5C  inc word ptr [bx + si]                  
  1A5E  add byte ptr [bx + si], al              
  1A60  add byte ptr [bp + di], al              
  1A62  add byte ptr [bx + si], al              
  1A64  add byte ptr [bx + si], al              
  1A66  add byte ptr [bx + si], al              
  1A68  add byte ptr [bx + si], al              
  1A6A  add byte ptr [bx + si], al              
  1A6C  add byte ptr [bx + si], al              
  1A6E  add byte ptr [si - 0x6f30], cl          
  1A72  inc bp                                  
  1A73  push bp                                 
  1A74  mov bp, sp                              
  1A76  push ds                                 
  1A77  mov ds, ax                              
  1A79  push si                                 
  1A7A  push di                                 
  1A7B  mov ax, word ptr [bp + 6]               
  1A7E  or ax, word ptr [bp + 8]                
  1A81  je 0x1ab7                               
  1A83  sub word ptr ss:[0x10], 1               
  1A89  sbb word ptr ss:[0x12], 0               
  1A8F  push 0                                  
  1A91  push word ptr [bp + 8]                  
  1A94  push word ptr [bp + 6]                  
  1A97  lcall 0, 0xffff                         ; cCycOver::~cCycOver
  1A9C  add sp, 6                               
  1A9F  test byte ptr [bp + 0xa], 1             
  1AA3  je 0x1ab5                               
  1AA5  push word ptr [bp + 8]                  
  1AA8  push word ptr [bp + 6]                  
  1AAB  lcall 0, 0xffff                         ; operator_delete
  1AB0  add sp, 4                               
  1AB3  jmp 0x1ab9                              
L_1AB5:
  1AB5  jmp 0x1ab9                              
L_1AB7:
  1AB7  xor ax, ax                              
L_1AB9:
  1AB9  pop di                                  
  1ABA  pop si                                  
  1ABB  pop ds                                  
  1ABC  pop bp                                  
  1ABD  dec bp                                  
  1ABE  retf                                    

;--- sub_9_1ABF (seg9:1ABF) ------------------------------
  1ABF  nop                                     
  1AC0  add byte ptr [bp + di], al              
  1AC2  add byte ptr [0x200], ah                
  1AC6  add byte ptr [bx], dh                   
  1AC9  sub al, 0                               
  1ACB  cmp byte ptr [bx + si], al              
  1ACD  add byte ptr [bx + si], al              
  1ACF  add byte ptr [bx + si], al              
  1AD1  add byte ptr [bx + si], al              
  1AD3  add byte ptr [bx + si], al              
  1AD5  add byte ptr [bx + si], al              
  1AD7  add byte ptr [bx + si], al              
  1AD9  add ax, word ptr [bx + si]              
  1ADB  add ax, word ptr [bx + si]              
  1ADD  db 0xff                                 
  1ADE  inc word ptr [bx + si]                  
  1AE0  add byte ptr [di], al                   
  1AE2  add byte ptr [si], bh                   
  1AE4  add byte ptr [bp + di + 0x46], ah       
  1AE7  bound ax, dword ptr gs:[bx + si]        
  1AEA  add bh, bh                              ; seg6:15AE
  1AEC  inc word ptr [bx + si]                  
  1AEE  add byte ptr [bx + si], al              
  1AF0  add byte ptr [bp + di], al              
  1AF2  add byte ptr [bx + si], al              
  1AF4  add byte ptr [bx + si], al              
  1AF6  add byte ptr [bx + si], al              
  1AF8  add byte ptr [bx + si], al              
  1AFA  add byte ptr [bx + si], al              
  1AFC  add byte ptr [bx + si], al              
  1AFE  db 0x00                                 
