; ================ SEGMENT 4 (CODE) len=0x15C2 file=0x8000 ================

;--- ColorDistanceSq (seg4:0000) ------------------------------
  0000  mov ax, ss                              
  0002  nop                                     
  0003  inc bp                                  
  0004  push bp                                 
  0005  mov bp, sp                              
  0007  push ds                                 
  0008  mov ds, ax                              
  000A  sub sp, 8                               
  000D  push si                                 
  000E  push di                                 
  000F  mov al, byte ptr [bp + 6]               
  0012  mov ah, 0                               
  0014  xor dx, dx                              
  0016  mov bl, byte ptr [bp + 0xa]             
  0019  mov bh, 0                               
  001B  sub ax, bx                              
  001D  sbb dx, 0                               
  0020  mov word ptr [bp - 8], dx               
  0023  mov word ptr [bp - 0xa], ax             
  0026  mov cx, word ptr [bp - 8]               
  0029  mov bx, word ptr [bp - 0xa]             
  002C  lcall 0, 0xffff                         ; rtl_lmul
  0031  mov word ptr [bp - 4], dx               
  0034  mov word ptr [bp - 6], ax               
  0037  mov al, byte ptr [bp + 7]               
  003A  mov ah, 0                               
  003C  xor dx, dx                              
  003E  mov bl, byte ptr [bp + 0xb]             
  0041  mov bh, 0                               
  0043  sub ax, bx                              
  0045  sbb dx, 0                               
  0048  mov word ptr [bp - 8], dx               
  004B  mov word ptr [bp - 0xa], ax             
  004E  mov cx, word ptr [bp - 8]               
  0051  mov bx, word ptr [bp - 0xa]             
  0054  lcall 0, 0xffff                         ; rtl_lmul
  0059  add word ptr [bp - 6], ax               
  005C  adc word ptr [bp - 4], dx               
  005F  mov al, byte ptr [bp + 8]               
  0062  mov ah, 0                               
  0064  xor dx, dx                              
  0066  mov bl, byte ptr [bp + 0xc]             
  0069  mov bh, 0                               
  006B  sub ax, bx                              
  006D  sbb dx, 0                               
  0070  mov word ptr [bp - 8], dx               
  0073  mov word ptr [bp - 0xa], ax             
  0076  mov cx, word ptr [bp - 8]               
  0079  mov bx, word ptr [bp - 0xa]             
  007C  lcall 0, 0xffff                         ; rtl_lmul
  0081  add word ptr [bp - 6], ax               
  0084  adc word ptr [bp - 4], dx               
  0087  mov dx, word ptr [bp - 4]               
  008A  mov ax, word ptr [bp - 6]               
  008D  pop di                                  
  008E  pop si                                  
  008F  lea sp, [bp - 2]                        
  0092  pop ds                                  
  0093  pop bp                                  
  0094  dec bp                                  
  0095  retf                                    

;--- BuildInverseColorTable (seg4:0096) ------------------------------
  0096  mov ax, ss                              
  0098  nop                                     
  0099  inc bp                                  
  009A  push bp                                 
  009B  mov bp, sp                              
  009D  push ds                                 
  009E  mov ds, ax                              
  00A0  sub sp, 0x5a                            ; "opyright 1994 Borland Intl."
  00A3  push si                                 
  00A4  push di                                 
  00A5  push 0x1000                             
  00A8  lcall 0, 0xffff                         ; rtl_farmalloc
  00AD  pop cx                                  
  00AE  mov word ptr [0x8fb2], dx               
  00B2  mov word ptr [0x8fb0], ax               
  00B5  push 0x1000                             
  00B8  lcall 0, 0xffff                         ; rtl_farmalloc
  00BD  pop cx                                  
  00BE  mov word ptr [0x8fb6], dx               
  00C2  mov word ptr [0x8fb4], ax               
  00C5  mov word ptr [bp - 4], 0                
L_00CA:
  00CA  mov word ptr [bp - 8], 0xfff            
  00CF  mov word ptr [bp - 0xa], 0xffff         
  00D4  mov word ptr [bp - 0x10], 0             
  00D9  mov word ptr [bp - 6], 0                
  00DE  mov ax, word ptr [bp + 6]               
  00E1  mov word ptr [bp - 0x16], ax            
  00E4  jmp 0x158                               
L_00E6:
  00E6  mov ax, word ptr [bp - 4]               
  00E9  shr ax, 4                               
  00EC  and al, 3                               
  00EE  shl al, 6                               
  00F1  or al, 0x3f                             
  00F3  mov byte ptr [bp - 0x14], al            
  00F6  mov ax, word ptr [bp - 4]               
  00F9  shr ax, 2                               
  00FC  and al, 3                               
  00FE  shl al, 6                               
  0101  or al, 0x3f                             
  0103  mov byte ptr [bp - 0x13], al            
  0106  mov al, byte ptr [bp - 4]               
  0109  and al, 3                               
  010B  shl al, 6                               
  010E  or al, 0x3f                             
  0110  mov byte ptr [bp - 0x12], al            
  0113  mov es, word ptr [bp + 8]               
  0116  mov bx, word ptr [bp - 0x16]            
  0119  push word ptr es:[bx + 2]               
  011D  push word ptr es:[bx]                   
  0120  push word ptr [bp - 0x12]               
  0123  push word ptr [bp - 0x14]               
  0126  push cs                                 
  0127  call 0                                  
  012A  add sp, 8                               
  012D  mov word ptr [bp - 0xc], dx             
  0130  mov word ptr [bp - 0xe], ax             
  0133  cmp dx, word ptr [bp - 8]               
  0136  jg 0x151                                
  0138  jl 0x13f                                
  013A  cmp ax, word ptr [bp - 0xa]             
  013D  jae 0x151                               
L_013F:
  013F  mov ax, word ptr [bp - 6]               
  0142  mov word ptr [bp - 0x10], ax            
  0145  mov dx, word ptr [bp - 0xc]             
  0148  mov ax, word ptr [bp - 0xe]             
  014B  mov word ptr [bp - 8], dx               
  014E  mov word ptr [bp - 0xa], ax             
L_0151:
  0151  add word ptr [bp - 0x16], 4             
  0155  inc word ptr [bp - 6]                   
L_0158:
  0158  mov ax, word ptr [bp - 6]               
  015B  cmp ax, word ptr [bp + 0xa]             
  015E  jb 0xe6                                 
  0160  cmp word ptr [bp - 0x10], 7             
  0164  jle 0x16f                               
  0166  mov ax, word ptr [bp - 0x10]            
  0169  add ax, 0xf0                            
  016C  mov word ptr [bp - 0x10], ax            
L_016F:
  016F  lea bx, [bp - 0x5c]                     ; "yright 1994 Borland Intl."
  0172  add bx, word ptr [bp - 4]               
  0175  mov al, byte ptr [bp - 0x10]            
  0178  mov byte ptr ss:[bx], al                
  017B  inc word ptr [bp - 4]                   
  017E  cmp word ptr [bp - 4], 0x40             
  0182  jae 0x187                               
  0184  jmp 0xca                                
L_0187:
  0187  mov word ptr [bp - 4], 0                
L_018C:
  018C  mov ax, word ptr [bp - 4]               
  018F  shr ax, 6                               
  0192  and ax, 0x30                            
  0195  mov word ptr [bp - 0x18], ax            
  0198  mov ax, word ptr [bp - 4]               
  019B  shr ax, 4                               
  019E  and ax, 0xc                             
  01A1  mov word ptr [bp - 0x1a], ax            
  01A4  mov ax, word ptr [bp - 4]               
  01A7  shr ax, 2                               
  01AA  and ax, 3                               
  01AD  mov word ptr [bp - 0x1c], ax            
  01B0  mov ax, word ptr [bp - 0x18]            
  01B3  or ax, word ptr [bp - 0x1a]             
  01B6  or ax, word ptr [bp - 0x1c]             
  01B9  mov word ptr [bp - 6], ax               
  01BC  lea bx, [bp - 0x5c]                     ; "yright 1994 Borland Intl."
  01BF  add bx, word ptr [bp - 6]               
  01C2  mov al, byte ptr ss:[bx]                
  01C5  les bx, ptr [0x8fb0]                    
  01C9  add bx, word ptr [bp - 4]               
  01CC  mov byte ptr es:[bx], al                
  01CF  inc word ptr [bp - 4]                   
  01D2  cmp word ptr [bp - 4], 0x1000           
  01D7  jb 0x18c                                
  01D9  pop di                                  
  01DA  pop si                                  
  01DB  lea sp, [bp - 2]                        
  01DE  pop ds                                  
  01DF  pop bp                                  
  01E0  dec bp                                  
  01E1  retf                                    

;--- BuildDitherTable (seg4:01E2) ------------------------------
  01E2  mov ax, ss                              
  01E4  nop                                     
  01E5  inc bp                                  
  01E6  push bp                                 
  01E7  mov bp, sp                              
  01E9  push ds                                 
  01EA  mov ds, ax                              
  01EC  sub sp, 0x116                           
  01F0  push si                                 
  01F1  push di                                 
  01F2  mov dx, word ptr [0x8382]               
  01F6  mov ax, word ptr [0x8380]               
  01F9  mov word ptr [bp - 0xc], dx             
  01FC  mov word ptr [bp - 0xe], ax             
  01FF  mov word ptr [bp - 6], 0                
  0204  les bx, ptr [bp - 0xe]                  
  0207  mov al, byte ptr es:[bx]                
  020A  mov ah, 0                               
  020C  mov word ptr [bp - 4], ax               
  020F  mov word ptr [bp - 0x14], 0             
  0214  jmp 0x263                               
L_0216:
  0216  xor cx, cx                              
L_0218:
  0218  mov dx, cx                              
  021A  cmp dx, word ptr [bp - 4]               
  021D  jle 0x224                               
  021F  add dx, 5                               
  0222  jmp 0x22c                               
L_0224:
  0224  cmp dx, word ptr [bp - 4]               
  0227  jge 0x22c                               
  0229  sub dx, 5                               
L_022C:
  022C  or dx, dx                               
  022E  jge 0x232                               
  0230  xor dx, dx                              
L_0232:
  0232  cmp dx, 0xf                             
  0235  jle 0x23a                               
  0237  mov dx, 0xf                             
L_023A:
  023A  mov bx, word ptr [bp - 0x14]            
  023D  or bx, cx                               
  023F  lea ax, [bp - 0x118]                    
  0243  add bx, ax                              
  0245  mov byte ptr ss:[bx], dl                
  0248  inc cx                                  
  0249  cmp cx, 0x10                            
  024C  jl 0x218                                
  024E  add word ptr [bp - 0x14], 0x10          
  0252  inc word ptr [bp - 6]                   
  0255  les bx, ptr [bp - 0xe]                  
  0258  inc word ptr [bp - 0xe]                 
  025B  mov al, byte ptr es:[bx]                
  025E  mov ah, 0                               
  0260  mov word ptr [bp - 4], ax               
L_0263:
  0263  cmp word ptr [bp - 6], 0x10             
  0267  jb 0x216                                
  0269  xor cx, cx                              
  026B  mov dx, word ptr [bp + 8]               
  026E  mov ax, word ptr [bp + 6]               
  0271  mov word ptr [bp - 0x10], dx            
  0274  mov word ptr [bp - 0x12], ax            
  0277  jmp 0x332                               
L_027A:
  027A  mov word ptr [bp - 6], 0                
  027F  mov word ptr [bp - 0x16], 0             
  0284  mov word ptr [bp - 0x18], 0             
L_0289:
  0289  les bx, ptr [bp - 0x12]                 
  028C  mov al, byte ptr es:[bx]                
  028F  mov ah, 0                               
  0291  sar ax, 4                               
  0294  mov dx, ax                              
  0296  mov bx, word ptr [bp - 0x16]            
  0299  or bx, dx                               
  029B  lea ax, [bp - 0x118]                    
  029F  add bx, ax                              
  02A1  mov al, byte ptr ss:[bx]                
  02A4  mov ah, 0                               
  02A6  mov dx, ax                              
  02A8  mov bx, word ptr [bp - 0x12]            
  02AB  mov al, byte ptr es:[bx + 1]            
  02AF  mov ah, 0                               
  02B1  sar ax, 4                               
  02B4  mov word ptr [bp - 8], ax               
  02B7  mov bx, word ptr [bp - 0x16]            
  02BA  or bx, word ptr [bp - 8]                
  02BD  lea ax, [bp - 0x118]                    
  02C1  add bx, ax                              
  02C3  mov al, byte ptr ss:[bx]                
  02C6  mov ah, 0                               
  02C8  mov word ptr [bp - 8], ax               
  02CB  mov bx, word ptr [bp - 0x12]            
  02CE  mov al, byte ptr es:[bx + 2]            
  02D2  mov ah, 0                               
  02D4  sar ax, 4                               
  02D7  mov word ptr [bp - 0xa], ax             
  02DA  mov bx, word ptr [bp - 0x16]            
  02DD  or bx, word ptr [bp - 0xa]              
  02E0  lea ax, [bp - 0x118]                    
  02E4  add bx, ax                              
  02E6  mov al, byte ptr ss:[bx]                
  02E9  mov ah, 0                               
  02EB  mov word ptr [bp - 0xa], ax             
  02EE  mov bx, word ptr [bp - 8]               
  02F1  shl bx, 4                               
  02F4  or bx, word ptr [bp - 0xa]              
  02F7  mov ax, dx                              
  02F9  shl ax, 8                               
  02FC  or bx, ax                               
  02FE  mov es, word ptr [0x8fb2]               
  0302  add bx, word ptr [0x8fb0]               
  0306  mov al, byte ptr es:[bx]                
  0309  mov dx, word ptr [bp - 0x18]            
  030C  or dx, cx                               
  030E  les bx, ptr [0x8fb4]                    
  0312  add bx, dx                              
  0314  mov byte ptr es:[bx], al                
  0317  add word ptr [bp - 0x16], 0x10          
  031B  add word ptr [bp - 0x18], 0x100         
  0320  inc word ptr [bp - 6]                   
  0323  cmp word ptr [bp - 0x16], 0x100         
  0328  je 0x32d                                
  032A  jmp 0x289                               
L_032D:
  032D  inc cx                                  
  032E  add word ptr [bp - 0x12], 4             
L_0332:
  0332  cmp cx, word ptr [bp + 0xa]             
  0335  jge 0x33a                               
  0337  jmp 0x27a                               
L_033A:
  033A  pop di                                  
  033B  pop si                                  
  033C  lea sp, [bp - 2]                        
  033F  pop ds                                  
  0340  pop bp                                  
  0341  dec bp                                  
  0342  retf                                    
  0343  add byte ptr [si - 0x6f28], cl          
  0347  inc bp                                  
  0348  push bp                                 
  0349  mov bp, sp                              
  034B  push ds                                 
  034C  mov ds, ax                              
  034E  sub sp, 8                               
  0351  push si                                 
  0352  push di                                 
  0353  mov ax, word ptr [bp + 8]               
  0356  mov dx, word ptr [bp + 6]               
  0359  mov word ptr [bp - 4], ax               
  035C  mov word ptr [bp - 6], dx               
  035F  mov ax, word ptr [bp + 0xa]             
  0362  add ax, word ptr [bp + 0x12]            
  0365  cdq                                     
  0366  push ax                                 
  0367  mov ax, word ptr [bp + 0x10]            
  036A  push dx                                 
  036B  cdq                                     
  036C  pop cx                                  
  036D  pop bx                                  
  036E  lcall 0, 0xffff                         ; rtl_lmul
  0373  push ax                                 
  0374  mov ax, word ptr [bp + 0xe]             
  0377  push dx                                 
  0378  cdq                                     
  0379  pop bx                                  
  037A  pop cx                                  
  037B  add cx, ax                              
  037D  adc bx, dx                              
  037F  xor ax, ax                              
  0381  add word ptr [bp - 6], cx               
  0384  adc ax, bx                              
  0386  mov cx, 0                               ; + KERNEL.__AHSHIFT
  0389  shl ax, cl                              
  038B  add word ptr [bp - 4], ax               
  038E  mov cx, 0                               ; + KERNEL.__AHSHIFT
  0391  mov bx, 1                               
  0394  shl bx, cl                              
  0396  mov word ptr [bp - 0xa], bx             
  0399  mov bx, word ptr [bp + 0xa]             
  039C  add bx, word ptr [bp + 0xe]             
  039F  lds dx, ptr [0x8fb4]                    
  03A3  les di, ptr [bp - 6]                    
  03A6  mov ax, word ptr [bp + 0x10]            
  03A9  cmp ax, word ptr [bp + 0xc]             
  03AC  jge 0x406                               
L_03AE:
  03AE  mov cx, word ptr [bp + 0xe]             
  03B1  cmp cx, bx                              
  03B3  jge 0x3e1                               
  03B5  mov ax, word ptr [bp + 0x10]            
  03B8  and ax, 3                               
  03BB  shl ax, 0xa                             
  03BE  mov byte ptr [bp - 8], ah               
L_03C1:
  03C1  mov ah, cl                              
  03C3  and ah, 3                               
  03C6  mov al, byte ptr es:[di]                
  03C9  or ah, byte ptr [bp - 8]                
  03CC  add ax, dx                              
  03CE  mov si, ax                              
  03D0  movsb byte ptr es:[di], byte ptr [si]   
  03D1  test di, di                             
  03D3  jne 0x3dc                               
  03D5  mov ax, es                              
  03D7  add ax, word ptr [bp - 0xa]             
  03DA  mov es, ax                              
L_03DC:
  03DC  inc cx                                  
  03DD  cmp cx, bx                              
  03DF  jl 0x3c1                                
L_03E1:
  03E1  push bx                                 
  03E2  push dx                                 
  03E3  mov ax, word ptr [bp + 0x12]            
  03E6  cdq                                     
  03E7  xor bx, bx                              
  03E9  add di, ax                              
  03EB  adc bx, dx                              
  03ED  mov cx, 0                               ; + KERNEL.__AHSHIFT
  03F0  shl bx, cl                              
  03F2  mov ax, es                              
  03F4  add ax, bx                              
  03F6  mov es, ax                              
  03F8  pop dx                                  
  03F9  pop bx                                  
  03FA  mov ax, word ptr [bp + 0x10]            
  03FD  inc ax                                  
  03FE  cmp ax, word ptr [bp + 0xc]             
  0401  mov word ptr [bp + 0x10], ax            
  0404  jl 0x3ae                                
L_0406:
  0406  pop di                                  
  0407  pop si                                  
  0408  lea sp, [bp - 2]                        
  040B  pop ds                                  
  040C  pop bp                                  
  040D  dec bp                                  
  040E  retf                                    
  040F  add byte ptr [si - 0x6f30], cl          
  0413  inc bp                                  
  0414  push bp                                 
  0415  mov bp, sp                              
  0417  push ds                                 
  0418  mov ds, ax                              
  041A  push si                                 
  041B  push di                                 
  041C  push word ptr [bp + 8]                  
  041F  push word ptr [bp + 6]                  
  0422  lcall 0, 0xffff                         ; DibColorCount
  0427  add sp, 4                               
  042A  mov dx, ax                              
  042C  les bx, ptr [bp + 6]                    
  042F  cmp word ptr es:[bx + 2], 0             
  0434  jne 0x441                               
  0436  cmp word ptr es:[bx], 0xc               
  043A  jne 0x441                               
  043C  imul ax, ax, 3                          
  043F  jmp 0x446                               
L_0441:
  0441  mov ax, dx                              
  0443  shl ax, 2                               
L_0446:
  0446  pop di                                  
  0447  pop si                                  
  0448  pop ds                                  
  0449  pop bp                                  
  044A  dec bp                                  
  044B  retf                                    

;--- DibColorCount (seg4:044C) ------------------------------
  044C  mov ax, ss                              
  044E  nop                                     
  044F  inc bp                                  
  0450  push bp                                 
  0451  mov bp, sp                              
  0453  push ds                                 
  0454  mov ds, ax                              
  0456  push si                                 
  0457  push di                                 
  0458  les bx, ptr [bp + 6]                    
  045B  cmp word ptr es:[bx + 2], 0             
  0460  jne 0x468                               
  0462  cmp word ptr es:[bx], 0xc               
  0466  je 0x484                                
L_0468:
  0468  les bx, ptr [bp + 6]                    
  046B  mov ax, word ptr es:[bx + 0x20]         
  046F  or ax, word ptr es:[bx + 0x22]          
  0473  je 0x47b                                
  0475  mov ax, word ptr es:[bx + 0x20]         
  0479  jmp 0x4af                               
L_047B:
  047B  les bx, ptr [bp + 6]                    
  047E  mov dx, word ptr es:[bx + 0xe]          
  0482  jmp 0x48b                               
L_0484:
  0484  les bx, ptr [bp + 6]                    
  0487  mov dx, word ptr es:[bx + 0xa]          
L_048B:
  048B  mov ax, dx                              
  048D  cmp ax, 1                               
  0490  je 0x49e                                
  0492  cmp ax, 4                               
  0495  je 0x4a3                                
  0497  cmp ax, 8                               
  049A  je 0x4a8                                
  049C  jmp 0x4ad                               
L_049E:
  049E  mov ax, 2                               
  04A1  jmp 0x4af                               
L_04A3:
  04A3  mov ax, 0x10                            
  04A6  jmp 0x4af                               
L_04A8:
  04A8  mov ax, 0x100                           
  04AB  jmp 0x4af                               
L_04AD:
  04AD  xor ax, ax                              
L_04AF:
  04AF  pop di                                  
  04B0  pop si                                  
  04B1  pop ds                                  
  04B2  pop bp                                  
  04B3  dec bp                                  
  04B4  retf                                    

;--- SetDibColorTable (seg4:04B5) ------------------------------
  04B5  mov ax, ss                              
  04B7  nop                                     
  04B8  inc bp                                  
  04B9  push bp                                 
  04BA  mov bp, sp                              
  04BC  push ds                                 
  04BD  mov ds, ax                              
  04BF  sub sp, 0xe                             
  04C2  push si                                 
  04C3  push di                                 
  04C4  cmp word ptr [bp + 6], 0                
  04C8  je 0x4dd                                
  04CA  push word ptr [bp + 6]                  
  04CD  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  04D2  mov word ptr [bp - 4], dx               
  04D5  mov word ptr [bp - 6], ax               
  04D8  or ax, word ptr [bp - 4]                
  04DB  jne 0x4e1                               
L_04DD:
  04DD  xor ax, ax                              
  04DF  jmp 0x544                               
L_04E1:
  04E1  mov word ptr [bp - 0x10], 0x100         
  04E6  les bx, ptr [bp - 6]                    
  04E9  mov dx, word ptr [bp - 4]               
  04EC  mov ax, word ptr [bp - 6]               
  04EF  add ax, word ptr es:[bx]                
  04F2  mov word ptr [bp - 8], dx               
  04F5  mov word ptr [bp - 0xa], ax             
  04F8  mov ax, word ptr [bp + 0xc]             
  04FB  or ax, ax                               
  04FD  je 0x526                                
  04FF  cmp ax, 1                               
  0502  jne 0x526                               
  0504  mov dx, word ptr [bp - 8]               
  0507  mov ax, word ptr [bp - 0xa]             
  050A  mov word ptr [bp - 0xc], dx             
  050D  mov word ptr [bp - 0xe], ax             
  0510  xor dx, dx                              
  0512  jmp 0x51f                               
L_0514:
  0514  les bx, ptr [bp - 0xe]                  
  0517  mov word ptr es:[bx], dx                
  051A  inc dx                                  
  051B  add word ptr [bp - 0xe], 2              
L_051F:
  051F  cmp dx, word ptr [bp - 0x10]            
  0522  jl 0x514                                
  0524  jmp 0x539                               
L_0526:
  0526  les di, ptr [bp - 0xa]                  
  0529  mov dx, word ptr [bp + 0xa]             
  052C  mov si, word ptr [bp + 8]               
  052F  cld                                     
  0530  mov cx, 0x200                           
  0533  push ds                                 
  0534  mov ds, dx                              
  0536  rep movsw word ptr es:[di], word ptr [si]
  0538  pop ds                                  
L_0539:
  0539  push word ptr [bp + 6]                  
  053C  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  0541  mov ax, 1                               
L_0544:
  0544  pop di                                  
  0545  pop si                                  
  0546  lea sp, [bp - 2]                        
  0549  pop ds                                  
  054A  pop bp                                  
  054B  dec bp                                  
  054C  retf                                    

;--- StretchDib (seg4:054D) ------------------------------
  054D  mov ax, ss                              
  054F  nop                                     
  0550  inc bp                                  
  0551  push bp                                 
  0552  mov bp, sp                              
  0554  push ds                                 
  0555  mov ds, ax                              
  0557  sub sp, 0xa                             
  055A  push si                                 
  055B  push di                                 
  055C  cmp word ptr [bp + 0x10], 0             
  0560  jne 0x57f                               
  0562  push word ptr [bp + 6]                  
  0565  push word ptr [bp + 8]                  
  0568  push word ptr [bp + 0xa]                
  056B  push word ptr [bp + 0xc]                
  056E  push word ptr [bp + 0xe]                
  0571  push word ptr [bp + 0x1c]               
  0574  push word ptr [bp + 0x1a]               
  0577  lcall 0, 0xffff                         ; GDI.PatBlt
  057C  jmp 0x65a                               
L_057F:
  057F  cmp word ptr [bp + 0x1e], 0             
  0583  jne 0x58a                               
  0585  mov word ptr [bp + 0x1e], 0             
L_058A:
  058A  push word ptr [bp + 0x10]               
  058D  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  0592  mov word ptr [bp - 4], dx               
  0595  mov word ptr [bp - 6], ax               
  0598  or ax, word ptr [bp - 4]                
  059B  jne 0x5a2                               
  059D  xor ax, ax                              
  059F  jmp 0x65a                               
L_05A2:
  05A2  cmp word ptr [bp + 0x16], -1            
  05A6  jne 0x5dc                               
  05A8  cmp word ptr [bp + 0x18], -1            
  05AC  jne 0x5dc                               
  05AE  les bx, ptr [bp - 6]                    
  05B1  cmp word ptr es:[bx + 2], 0             
  05B6  jne 0x5cb                               
  05B8  cmp word ptr es:[bx], 0xc               
  05BC  jne 0x5cb                               
  05BE  mov ax, word ptr es:[bx + 4]            
  05C2  mov word ptr [bp + 0x16], ax            
  05C5  mov ax, word ptr es:[bx + 6]            
  05C9  jmp 0x5d9                               
L_05CB:
  05CB  les bx, ptr [bp - 6]                    
  05CE  mov ax, word ptr es:[bx + 4]            
  05D2  mov word ptr [bp + 0x16], ax            
  05D5  mov ax, word ptr es:[bx + 8]            
L_05D9:
  05D9  mov word ptr [bp + 0x18], ax            
L_05DC:
  05DC  cmp word ptr [bp + 0xc], 0              
  05E0  jge 0x5fe                               
  05E2  cmp word ptr [bp + 0xe], 0              
  05E6  jge 0x5fe                               
  05E8  mov ax, word ptr [bp + 0xc]             
  05EB  neg ax                                  
  05ED  imul word ptr [bp + 0x16]               
  05F0  mov word ptr [bp + 0xc], ax             
  05F3  mov ax, word ptr [bp + 0xe]             
  05F6  neg ax                                  
  05F8  imul word ptr [bp + 0x18]               
  05FB  mov word ptr [bp + 0xe], ax             
L_05FE:
  05FE  push word ptr [bp - 4]                  
  0601  push word ptr [bp - 6]                  
  0604  push cs                                 
  0605  call 0x410                              
  0608  add sp, 4                               
  060B  les bx, ptr [bp - 6]                    
  060E  mov dx, word ptr [bp - 4]               
  0611  mov cx, word ptr [bp - 6]               
  0614  add cx, word ptr es:[bx]                
  0617  add ax, cx                              
  0619  mov word ptr [bp - 8], dx               
  061C  mov word ptr [bp - 0xa], ax             
  061F  push word ptr [bp + 6]                  
  0622  push word ptr [bp + 8]                  
  0625  push word ptr [bp + 0xa]                
  0628  push word ptr [bp + 0xc]                
  062B  push word ptr [bp + 0xe]                
  062E  push word ptr [bp + 0x12]               
  0631  push word ptr [bp + 0x14]               
  0634  push word ptr [bp + 0x16]               
  0637  push word ptr [bp + 0x18]               
  063A  push dx                                 
  063B  push ax                                 
  063C  push dx                                 
  063D  push bx                                 
  063E  push word ptr [bp + 0x1e]               
  0641  push word ptr [bp + 0x1c]               
  0644  push word ptr [bp + 0x1a]               
  0647  lcall 0, 0xffff                         ; GDI.StretchDIBits
  064C  mov word ptr [bp - 0xc], ax             
  064F  push word ptr [bp + 0x10]               
  0652  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  0657  mov ax, word ptr [bp - 0xc]             
L_065A:
  065A  pop di                                  
  065B  pop si                                  
  065C  lea sp, [bp - 2]                        
  065F  pop ds                                  
  0660  pop bp                                  
  0661  dec bp                                  
  0662  retf                                    

;--- DrawDib (seg4:0663) ------------------------------
  0663  mov ax, ss                              
  0665  nop                                     
  0666  inc bp                                  
  0667  push bp                                 
  0668  mov bp, sp                              
  066A  push ds                                 
  066B  mov ds, ax                              
  066D  sub sp, 0xa                             
  0670  push si                                 
  0671  push di                                 
  0672  cmp word ptr [bp + 0x10], 0             
  0676  jne 0x695                               
  0678  push word ptr [bp + 6]                  
  067B  push word ptr [bp + 8]                  
  067E  push word ptr [bp + 0xa]                
  0681  push word ptr [bp + 0xc]                
  0684  push word ptr [bp + 0xe]                
  0687  push word ptr [bp + 0x18]               
  068A  push word ptr [bp + 0x16]               
  068D  lcall 0, 0xffff                         ; GDI.PatBlt
  0692  jmp 0x74e                               
L_0695:
  0695  cmp word ptr [bp + 0x1a], 0             
  0699  jne 0x6a0                               
  069B  mov word ptr [bp + 0x1a], 0             
L_06A0:
  06A0  push word ptr [bp + 0x10]               
  06A3  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  06A8  mov word ptr [bp - 4], dx               
  06AB  mov word ptr [bp - 6], ax               
  06AE  or ax, word ptr [bp - 4]                
  06B1  jne 0x6b8                               
  06B3  xor ax, ax                              
  06B5  jmp 0x74e                               
L_06B8:
  06B8  cmp word ptr [bp + 0xc], -1             
  06BC  jne 0x6f2                               
  06BE  cmp word ptr [bp + 0xe], -1             
  06C2  jne 0x6f2                               
  06C4  les bx, ptr [bp - 6]                    
  06C7  cmp word ptr es:[bx + 2], 0             
  06CC  jne 0x6e1                               
  06CE  cmp word ptr es:[bx], 0xc               
  06D2  jne 0x6e1                               
  06D4  mov ax, word ptr es:[bx + 4]            
  06D8  mov word ptr [bp + 0xc], ax             
  06DB  mov ax, word ptr es:[bx + 6]            
  06DF  jmp 0x6ef                               
L_06E1:
  06E1  les bx, ptr [bp - 6]                    
  06E4  mov ax, word ptr es:[bx + 4]            
  06E8  mov word ptr [bp + 0xc], ax             
  06EB  mov ax, word ptr es:[bx + 8]            
L_06EF:
  06EF  mov word ptr [bp + 0xe], ax             
L_06F2:
  06F2  push word ptr [bp - 4]                  
  06F5  push word ptr [bp - 6]                  
  06F8  push cs                                 
  06F9  call 0x410                              
  06FC  add sp, 4                               
  06FF  les bx, ptr [bp - 6]                    
  0702  mov dx, word ptr [bp - 4]               
  0705  mov cx, word ptr [bp - 6]               
  0708  add cx, word ptr es:[bx]                
  070B  add ax, cx                              
  070D  mov word ptr [bp - 8], dx               
  0710  mov word ptr [bp - 0xa], ax             
  0713  push word ptr [bp + 6]                  
  0716  push word ptr [bp + 8]                  
  0719  push word ptr [bp + 0xa]                
  071C  push word ptr [bp + 0xc]                
  071F  push word ptr [bp + 0xe]                
  0722  push word ptr [bp + 0x12]               
  0725  push word ptr [bp + 0x14]               
  0728  push word ptr [bp + 0xc]                
  072B  push word ptr [bp + 0xe]                
  072E  push dx                                 
  072F  push ax                                 
  0730  push dx                                 
  0731  push bx                                 
  0732  push word ptr [bp + 0x1a]               
  0735  push word ptr [bp + 0x18]               
  0738  push word ptr [bp + 0x16]               
  073B  lcall 0, 0xffff                         ; GDI.StretchDIBits
  0740  mov word ptr [bp - 0xc], ax             
  0743  push word ptr [bp + 0x10]               
  0746  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  074B  mov ax, word ptr [bp - 0xc]             
L_074E:
  074E  pop di                                  
  074F  pop si                                  
  0750  lea sp, [bp - 2]                        
  0753  pop ds                                  
  0754  pop bp                                  
  0755  dec bp                                  
  0756  retf                                    

;--- CreateDib (seg4:0757) ------------------------------
  0757  mov ax, ss                              
  0759  nop                                     
  075A  inc bp                                  
  075B  push bp                                 
  075C  mov bp, sp                              
  075E  push ds                                 
  075F  mov ds, ax                              
  0761  sub sp, 0x34                            
  0764  push si                                 
  0765  push di                                 
  0766  cmp word ptr [bp + 6], 0                
  076A  jg 0x771                                
  076C  mov word ptr [bp + 6], 8                
L_0771:
  0771  mov word ptr [bp - 0x34], 0             
  0776  mov word ptr [bp - 0x36], 0x28          
  077B  mov word ptr [bp - 0x2a], 1             
  0780  mov ax, word ptr [bp + 6]               
  0783  mov word ptr [bp - 0x28], ax            
  0786  mov ax, word ptr [bp + 8]               
  0789  cdq                                     
  078A  mov word ptr [bp - 0x30], dx            
  078D  mov word ptr [bp - 0x32], ax            
  0790  mov ax, word ptr [bp + 0xa]             
  0793  cdq                                     
  0794  mov word ptr [bp - 0x2c], dx            
  0797  mov word ptr [bp - 0x2e], ax            
  079A  mov word ptr [bp - 0x24], 0             
  079F  mov word ptr [bp - 0x26], 0             
  07A4  mov word ptr [bp - 0x20], 0             
  07A9  mov word ptr [bp - 0x22], 0             
  07AE  mov word ptr [bp - 0x1c], 0             
  07B3  mov word ptr [bp - 0x1e], 0             
  07B8  mov word ptr [bp - 0x18], 0             
  07BD  mov word ptr [bp - 0x1a], 0             
  07C2  mov word ptr [bp - 0x14], 0             
  07C7  mov word ptr [bp - 0x16], 0             
  07CC  mov word ptr [bp - 0x10], 0             
  07D1  mov word ptr [bp - 0x12], 0             
  07D6  push ss                                 
  07D7  lea ax, [bp - 0x36]                     
  07DA  push ax                                 
  07DB  push cs                                 
  07DC  call 0x44c                              
  07DF  add sp, 4                               
  07E2  mov word ptr [bp - 0x14], 0             
  07E7  mov word ptr [bp - 0x16], ax            
  07EA  push 0x42                               
  07EC  mov ax, word ptr [bp + 0xa]             
  07EF  cdq                                     
  07F0  push ax                                 
  07F1  mov ax, word ptr [bp - 0x32]            
  07F4  push dx                                 
  07F5  imul word ptr [bp - 0x28]               
  07F8  add ax, 0x1f                            
  07FB  and ax, 0xffe0                          
  07FE  shr ax, 3                               
  0801  cdq                                     
  0802  pop cx                                  
  0803  pop bx                                  
  0804  lcall 0, 0xffff                         ; rtl_lmul
  0809  push ax                                 
  080A  push dx                                 
  080B  mov dx, word ptr [bp - 0x14]            
  080E  mov ax, word ptr [bp - 0x16]            
  0811  mov cl, 2                               
  0813  lcall 0, 0xffff                         ; rtl_llshift
  0818  pop bx                                  
  0819  pop cx                                  
  081A  add cx, ax                              
  081C  adc bx, dx                              
  081E  add cx, 0x28                            
  0821  adc bx, 0                               
  0824  push bx                                 
  0825  push cx                                 
  0826  lcall 0, 0xffff                         ; KERNEL.GlobalAlloc
  082B  mov word ptr [bp - 4], ax               
  082E  cmp word ptr [bp - 4], 0                
  0832  jne 0x837                               
  0834  jmp 0x8d4                               
L_0837:
  0837  push ax                                 
  0838  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  083D  mov word ptr [bp - 6], dx               
  0840  mov word ptr [bp - 8], ax               
  0843  push dx                                 
  0844  push ax                                 
  0845  lea ax, [bp - 0x36]                     
  0848  push ss                                 
  0849  push ax                                 
  084A  mov cx, 0x28                            
  084D  lcall 0, 0xffff                         ; rtl_memcpy
  0852  les bx, ptr [bp - 8]                    
  0855  mov dx, word ptr [bp - 6]               
  0858  mov ax, word ptr [bp - 8]               
  085B  add ax, word ptr es:[bx]                
  085E  mov word ptr [bp - 0xa], dx             
  0861  mov word ptr [bp - 0xc], ax             
  0864  cmp word ptr [bp + 6], 1                
  0868  jne 0x88c                               
  086A  les bx, ptr [bp - 0xc]                  
  086D  mov dx, word ptr [0x8386]               
  0871  mov ax, word ptr [0x8384]               
  0874  mov word ptr es:[bx + 2], dx            
  0878  mov word ptr es:[bx], ax                
  087B  mov dx, word ptr [0x83c2]               
  087F  mov ax, word ptr [0x83c0]               
  0882  mov word ptr es:[bx + 6], dx            
  0886  mov word ptr es:[bx + 4], ax            
  088A  jmp 0x8cc                               
L_088C:
  088C  xor cx, cx                              
  088E  mov ax, word ptr [bp - 0xc]             
  0891  mov word ptr [bp - 0xe], ax             
  0894  jmp 0x8bd                               
L_0896:
  0896  mov ax, cx                              
  0898  mov bx, 0x10                            
  089B  cdq                                     
  089C  idiv bx                                 
  089E  shl dx, 2                               
  08A1  mov bx, dx                              
  08A3  mov dx, word ptr [bx - 0x7c7a]          
  08A7  mov ax, word ptr [bx - 0x7c7c]          
  08AB  mov es, word ptr [bp - 0xa]             
  08AE  mov bx, word ptr [bp - 0xe]             
  08B1  mov word ptr es:[bx + 2], dx            
  08B5  mov word ptr es:[bx], ax                
  08B8  add word ptr [bp - 0xe], 4              
  08BC  inc cx                                  
L_08BD:
  08BD  mov ax, cx                              
  08BF  cdq                                     
  08C0  cmp dx, word ptr [bp - 0x14]            
  08C3  jb 0x896                                
  08C5  jne 0x8cc                               
  08C7  cmp ax, word ptr [bp - 0x16]            
  08CA  jb 0x896                                
L_08CC:
  08CC  push word ptr [bp - 4]                  
  08CF  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
L_08D4:
  08D4  mov ax, word ptr [bp - 4]               
  08D7  pop di                                  
  08D8  pop si                                  
  08D9  lea sp, [bp - 2]                        
  08DC  pop ds                                  
  08DD  pop bp                                  
  08DE  dec bp                                  
  08DF  retf                                    

;--- SetRealizeDC (seg4:08E0) ------------------------------
  08E0  mov ax, ss                              
  08E2  nop                                     
  08E3  inc bp                                  
  08E4  push bp                                 
  08E5  mov bp, sp                              
  08E7  push ds                                 
  08E8  mov ds, ax                              
  08EA  push si                                 
  08EB  push di                                 
  08EC  mov ax, word ptr [bp + 6]               
  08EF  mov word ptr [0x97ee], ax               
  08F2  pop di                                  
  08F3  pop si                                  
  08F4  pop ds                                  
  08F5  pop bp                                  
  08F6  dec bp                                  
  08F7  retf                                    

;--- RealizeScreenPalette (seg4:08F8) ------------------------------
  08F8  mov ax, ss                              
  08FA  nop                                     
  08FB  push ds                                 
  08FC  mov ds, ax                              
  08FE  push si                                 
  08FF  push di                                 
  0900  push word ptr [0x97ee]                  
  0904  lcall 0, 0xffff                         ; USER.RealizePalette
  0909  pop di                                  
  090A  pop si                                  
  090B  pop ds                                  
  090C  retf                                    

;--- EnableFadeRefresh (seg4:090D) ------------------------------
  090D  mov ax, ss                              
  090F  nop                                     
  0910  inc bp                                  
  0911  push bp                                 
  0912  mov bp, sp                              
  0914  push ds                                 
  0915  mov ds, ax                              
  0917  push si                                 
  0918  push di                                 
  0919  mov dx, word ptr [bp + 6]               
  091C  mov word ptr [0x8fc2], dx               
  0920  or dx, dx                               
  0922  je 0x944                                
  0924  push 0                                  
  0926  push 0                                  
  0928  lcall 0, 0xffff                         ; rtl_time
  092D  add sp, 4                               
  0930  push ax                                 
  0931  mov ax, word ptr [0x8fc4]               
  0934  push dx                                 
  0935  cdq                                     
  0936  pop bx                                  
  0937  pop cx                                  
  0938  add cx, ax                              
  093A  adc bx, dx                              
  093C  mov word ptr [0x8fc8], bx               
  0940  mov word ptr [0x8fc6], cx               
L_0944:
  0944  pop di                                  
  0945  pop si                                  
  0946  pop ds                                  
  0947  pop bp                                  
  0948  dec bp                                  
  0949  retf                                    

;--- CreateExplicitPalette (seg4:094A) ------------------------------
  094A  mov ax, ss                              
  094C  nop                                     
  094D  inc bp                                  
  094E  push bp                                 
  094F  mov bp, sp                              
  0951  push ds                                 
  0952  mov ds, ax                              
  0954  sub sp, 6                               
  0957  push si                                 
  0958  push di                                 
  0959  push 0x404                              
  095C  lcall 0, 0xffff                         ; rtl_farmalloc
  0961  pop cx                                  
  0962  mov word ptr [bp - 4], dx               
  0965  mov word ptr [bp - 6], ax               
  0968  or ax, word ptr [bp - 4]                
  096B  jne 0x971                               
  096D  xor ax, ax                              
  096F  jmp 0x9c1                               
L_0971:
  0971  xor cx, cx                              
  0973  mov dx, word ptr [bp - 6]               
L_0976:
  0976  mov es, word ptr [bp - 4]               
  0979  mov bx, dx                              
  097B  mov byte ptr es:[bx + 4], cl            
  097F  mov byte ptr es:[bx + 5], 0             
  0984  mov byte ptr es:[bx + 6], 0             
  0989  mov byte ptr es:[bx + 7], 6             
  098E  add dx, 4                               
  0991  inc cx                                  
  0992  cmp cx, 0x100                           
  0996  jl 0x976                                
  0998  les bx, ptr [bp - 6]                    
  099B  mov word ptr es:[bx], 0x300             
  09A0  mov word ptr es:[bx + 2], cx            
  09A4  push word ptr [bp - 4]                  
  09A7  push bx                                 
  09A8  lcall 0, 0xffff                         ; GDI.CreatePalette
  09AD  mov word ptr [bp - 8], ax               
  09B0  push word ptr [bp - 4]                  
  09B3  push word ptr [bp - 6]                  
  09B6  lcall 0, 0xffff                         ; farfree
  09BB  add sp, 4                               
  09BE  mov ax, word ptr [bp - 8]               
L_09C1:
  09C1  pop di                                  
  09C2  pop si                                  
  09C3  lea sp, [bp - 2]                        
  09C6  pop ds                                  
  09C7  pop bp                                  
  09C8  dec bp                                  
  09C9  retf                                    

;--- BuildDefaultPaletteUnused (seg4:09CA) ------------------------------
  09CA  mov ax, ss                              
  09CC  nop                                     
  09CD  inc bp                                  
  09CE  push bp                                 
  09CF  mov bp, sp                              
  09D1  push ds                                 
  09D2  mov ds, ax                              
  09D4  sub sp, 4                               
  09D7  push si                                 
  09D8  push di                                 
  09D9  mov word ptr [bp - 4], ds               
  09DC  mov word ptr [bp - 6], 0x93d0           
  09E1  xor cx, cx                              
  09E3  mov dx, word ptr [bp - 6]               
L_09E6:
  09E6  mov es, word ptr [bp - 4]               
  09E9  mov bx, dx                              
  09EB  mov byte ptr es:[bx + 2], 0xff          
  09F0  mov al, 0                               
  09F2  mov byte ptr es:[bx + 3], al            
  09F6  mov byte ptr es:[bx], al                
  09F9  mov byte ptr es:[bx + 1], al            
  09FD  add dx, 4                               
  0A00  inc cx                                  
  0A01  cmp cx, 0x100                           
  0A05  jl 0x9e6                                
  0A07  les bx, ptr [bp - 6]                    
  0A0A  mov al, 0                               
  0A0C  mov byte ptr es:[bx + 1], al            
  0A10  mov byte ptr es:[bx], al                
  0A13  mov byte ptr es:[bx + 2], al            
  0A17  mov al, 0xff                            
  0A19  mov byte ptr es:[bx + 0x3fd], al        
  0A1E  mov byte ptr es:[bx + 0x3fc], al        
  0A23  mov byte ptr es:[bx + 0x3fe], al        
  0A28  mov al, 0                               
  0A2A  mov byte ptr es:[bx + 0x261], al        
  0A2F  mov byte ptr es:[bx + 0x262], al        
  0A34  mov byte ptr es:[bx + 0x260], 0xff      
  0A3A  pop di                                  
  0A3B  pop si                                  
  0A3C  pop cx                                  
  0A3D  pop cx                                  
  0A3E  pop ds                                  
  0A3F  pop bp                                  
  0A40  dec bp                                  
  0A41  retf                                    

;--- DisplaySetPalette (seg4:0A42) ------------------------------
  0A42  mov ax, ss                              
  0A44  nop                                     
  0A45  inc bp                                  
  0A46  push bp                                 
  0A47  mov bp, sp                              
  0A49  push ds                                 
  0A4A  mov ds, ax                              
  0A4C  push si                                 
  0A4D  push di                                 
  0A4E  mov ax, word ptr [bp + 6]               
  0A51  mov word ptr [0x8fcc], ax               
  0A54  mov word ptr [0x8fbe], 1                
  0A5A  pop di                                  
  0A5B  pop si                                  
  0A5C  pop ds                                  
  0A5D  pop bp                                  
  0A5E  dec bp                                  
  0A5F  retf                                    

;--- DisplayPalette::SetRange (seg4:0A60) ------------------------------
  0A60  mov ax, ss                              
  0A62  nop                                     
  0A63  inc bp                                  
  0A64  push bp                                 
  0A65  mov bp, sp                              
  0A67  push ds                                 
  0A68  mov ds, ax                              
  0A6A  push si                                 
  0A6B  push di                                 
  0A6C  mov bx, word ptr [bp + 6]               
  0A6F  push ds                                 
  0A70  pop es                                  
  0A71  mov di, bx                              
  0A73  shl di, 2                               
  0A76  add di, 0x8fce                          
  0A7A  mov ax, word ptr [bp + 8]               
  0A7D  shl ax, 2                               
  0A80  mov dx, word ptr [bp + 0xc]             
  0A83  mov si, word ptr [bp + 0xa]             
  0A86  cld                                     
  0A87  mov cx, ax                              
  0A89  shr cx, 1                               
  0A8B  push ds                                 
  0A8C  mov ds, dx                              
  0A8E  rep movsw word ptr es:[di], word ptr [si]
  0A90  adc cx, cx                              
  0A92  rep movsb byte ptr es:[di], byte ptr [si]
  0A94  pop ds                                  
  0A95  cmp word ptr [0x8f6a], 0                
  0A9A  je 0xaaf                                
  0A9C  push word ptr [0x8fcc]                  
  0AA0  push bx                                 
  0AA1  push word ptr [bp + 8]                  
  0AA4  push dx                                 
  0AA5  push word ptr [bp + 0xa]                
  0AA8  lcall 0, 0xffff                         ; GDI.AnimatePalette
  0AAD  jmp 0xac2                               
L_0AAF:
  0AAF  push word ptr [0x8fcc]                  
  0AB3  push bx                                 
  0AB4  push word ptr [bp + 8]                  
  0AB7  push word ptr [bp + 0xc]                
  0ABA  push word ptr [bp + 0xa]                
  0ABD  lcall 0, 0xffff                         ; GDI.SetPaletteEntries
L_0AC2:
  0AC2  mov word ptr [0x8fbe], 1                
  0AC8  pop di                                  
  0AC9  pop si                                  
  0ACA  pop ds                                  
  0ACB  pop bp                                  
  0ACC  dec bp                                  
  0ACD  retf                                    

;--- DisplayInit (seg4:0ACE) ------------------------------
  0ACE  mov ax, ss                              
  0AD0  nop                                     
  0AD1  inc bp                                  
  0AD2  push bp                                 
  0AD3  mov bp, sp                              
  0AD5  push ds                                 
  0AD6  mov ds, ax                              
  0AD8  sub sp, 0x4bc                           
  0ADC  push si                                 
  0ADD  push di                                 
  0ADE  mov word ptr [bp - 8], 0                
  0AE3  push ds                                 
  0AE4  push 0x83c6                             ; "DISPLAY"
  0AE7  push 0                                  
  0AE9  push 0                                  
  0AEB  push 0                                  
  0AED  push 0                                  
  0AEF  push 0                                  
  0AF1  push 0                                  
  0AF3  lcall 0, 0xffff                         ; GDI.CreateIC
  0AF8  mov word ptr [bp - 0xc], ax             
  0AFB  push ax                                 
  0AFC  push 0x26                               
  0AFE  lcall 0, 0xffff                         ; GDI.GetDeviceCaps
  0B03  mov word ptr [bp - 6], ax               
  0B06  push word ptr [bp - 0xc]                
  0B09  push 0xc                                
  0B0B  lcall 0, 0xffff                         ; GDI.GetDeviceCaps
  0B10  push ax                                 
  0B11  push word ptr [bp - 0xc]                
  0B14  push 0xe                                
  0B16  lcall 0, 0xffff                         ; GDI.GetDeviceCaps
  0B1B  mov dx, ax                              
  0B1D  pop ax                                  
  0B1E  imul dx                                 
  0B20  mov word ptr [bp - 0xa], ax             
  0B23  push word ptr [bp - 0xc]                
  0B26  lcall 0, 0xffff                         ; GDI.DeleteDC
  0B2B  test byte ptr [bp - 5], 1               
  0B2F  je 0xb36                                
  0B31  mov ax, 1                               
  0B34  jmp 0xb38                               
L_0B36:
  0B36  xor ax, ax                              
L_0B38:
  0B38  mov word ptr [bp - 4], ax               
  0B3B  cmp word ptr [bp - 0xa], 8              
  0B3F  jl 0xb4f                                
  0B41  cmp word ptr [bp - 4], 0                
  0B45  je 0xb4f                                
  0B47  mov word ptr [0x8fb8], 0                
  0B4D  jmp 0xb63                               
L_0B4F:
  0B4F  cmp word ptr [bp - 0xa], 8              
  0B53  jge 0xb5d                               
  0B55  mov word ptr [0x8fb8], 1                
  0B5B  jmp 0xb63                               
L_0B5D:
  0B5D  mov word ptr [0x8fb8], 2                
L_0B63:
  0B63  push word ptr [0x92]                    
  0B67  push word ptr [0x90]                    
  0B6B  push 0x80                               
  0B6E  push ss                                 
  0B6F  lea ax, [bp - 0x496]                    
  0B73  push ax                                 
  0B74  push word ptr [bp + 6]                  
  0B77  lcall 0, 0xffff                         ; BuildIniPath
  0B7C  add sp, 0xc                             
  0B7F  push ds                                 
  0B80  push 0x83ce                             ; "Artside"
  0B83  push ds                                 
  0B84  push 0x83d6                             ; "Cycling"
  0B87  push 1                                  
  0B89  push ss                                 
  0B8A  lea ax, [bp - 0x496]                    
  0B8E  push ax                                 
  0B8F  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  0B94  mov word ptr [0x8fbc], ax               
  0B97  wait                                    ; + OSFIX(5,0)
  0B98  fld dword ptr [0x841a]                  
  0B9C  sub sp, 8                               
  0B9F  wait                                    ; + OSFIX(5,0)
  0BA0  fstp qword ptr [bp - 0x4ca]             
  0BA4  push ds                                 
  0BA5  push 0x83de                             ; "%.3f"
  0BA8  push ss                                 
  0BA9  nop                                     ; + OSFIX(6,0)
  0BAA  wait                                    
  0BAB  lea ax, [bp - 0x4aa]                    
  0BAF  push ax                                 
  0BB0  lcall 0, 0xffff                         ; BC450RTL.#176
  0BB5  add sp, 0x10                            
  0BB8  push ds                                 
  0BB9  push 0x83ce                             ; "Artside"
  0BBC  push ds                                 
  0BBD  push 0x83e3                             ; "Brightness"
  0BC0  push ss                                 
  0BC1  lea ax, [bp - 0x4aa]                    
  0BC5  push ax                                 
  0BC6  push ss                                 
  0BC7  lea ax, [bp - 0x4be]                    
  0BCB  push ax                                 
  0BCC  push 0x14                               
  0BCE  push ss                                 
  0BCF  lea ax, [bp - 0x496]                    
  0BD3  push ax                                 
  0BD4  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileString
  0BD9  push ss                                 
  0BDA  lea ax, [bp - 0x14]                     
  0BDD  push ax                                 
  0BDE  push ds                                 
  0BDF  push 0x83ee                             
  0BE2  push ss                                 
  0BE3  lea ax, [bp - 0x4be]                    
  0BE7  push ax                                 
  0BE8  lcall 0, 0xffff                         ; BC450RTL.#178
  0BED  add sp, 0xc                             
  0BF0  push word ptr [bp - 0x12]               
  0BF3  push word ptr [bp - 0x14]               
  0BF6  lcall 0, 0xffff                         ; SetBrightness
  0BFB  wait                                    ; + OSFIX(5,0)
  0BFC  fstp st(0)                              
  0BFE  add sp, 4                               
  0C01  push ds                                 
  0C02  push 0x83ce                             ; "Artside"
  0C05  push ds                                 
  0C06  push 0x83f1                             ; "Use16colors"
  0C09  push 0                                  
  0C0B  push ss                                 
  0C0C  lea ax, [bp - 0x496]                    
  0C10  push ax                                 
  0C11  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  0C16  mov word ptr [0x8fba], ax               
  0C19  push ds                                 
  0C1A  push 0x83ce                             ; "Artside"
  0C1D  push ds                                 
  0C1E  push 0x83fd                             ; "FadeInterval"
  0C21  push 0x3c                               
  0C23  push ss                                 
  0C24  lea ax, [bp - 0x496]                    
  0C28  push ax                                 
  0C29  lcall 0, 0xffff                         ; KERNEL.GetPrivateProfileInt
  0C2E  mov word ptr [0x8fc4], ax               
  0C31  mov word ptr [0x8f6a], 0                
  0C37  cmp word ptr [0x8fbc], 0                
  0C3C  je 0xc52                                
  0C3E  cmp word ptr [0x8fba], 0                
  0C43  jne 0xc52                               
  0C45  cmp word ptr [0x8fb8], 0                
  0C4A  jne 0xc52                               
  0C4C  mov word ptr [0x8f6a], 1                
L_0C52:
  0C52  push word ptr [0x8f6a]                  
  0C56  lcall 0, 0xffff                         ; SetPaletteAnimatable
  0C5B  pop cx                                  
  0C5C  push cs                                 
  0C5D  call 0x94a                              
  0C60  mov word ptr [0x93ce], ax               
  0C63  cmp word ptr [0x93ce], 0                
  0C68  jne 0xc6f                               
  0C6A  mov word ptr [bp - 8], 1                
L_0C6F:
  0C6F  push cs                                 
  0C70  call 0x9ca                              
  0C73  mov ax, word ptr [bp + 0xa]             
  0C76  mov word ptr [0x97d4], ax               
  0C79  mov bx, 4                               
  0C7C  cdq                                     
  0C7D  idiv bx                                 
  0C7F  or dx, dx                               
  0C81  je 0xc91                                
  0C83  mov ax, word ptr [bp + 0xa]             
  0C86  cdq                                     
  0C87  idiv bx                                 
  0C89  mov ax, 4                               
  0C8C  sub ax, dx                              
  0C8E  add word ptr [bp + 0xa], ax             
L_0C91:
  0C91  mov ax, word ptr [bp + 0xa]             
  0C94  mov word ptr [0x97d0], ax               
  0C97  mov ax, word ptr [bp + 0xc]             
  0C9A  mov word ptr [0x97d2], ax               
  0C9D  mov word ptr [0x8fc0], 0                
  0CA3  mov word ptr [0x8fc2], 0                
  0CA9  mov ax, word ptr [bp + 8]               
  0CAC  mov word ptr [0x8fca], ax               
  0CAF  push word ptr [0x97d2]                  
  0CB3  push word ptr [0x97d0]                  
  0CB7  push 8                                  
  0CB9  lcall 0, 0xffff                         ; CreateDib
  0CBE  add sp, 6                               
  0CC1  mov word ptr [0x97d6], ax               
  0CC4  cmp word ptr [0x97d6], 0                
  0CC9  jne 0xcce                               
  0CCB  jmp 0xdbc                               
L_0CCE:
  0CCE  push ax                                 
  0CCF  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  0CD4  mov word ptr [0x97da], dx               
  0CD8  mov word ptr [0x97d8], ax               
  0CDB  push ds                                 
  0CDC  push 0x840a                             ; "DIB"
  0CDF  push 0                                  
  0CE1  push 0                                  
  0CE3  push 0                                  
  0CE5  push 0                                  
  0CE7  push dx                                 
  0CE8  push ax                                 
  0CE9  lcall 0, 0xffff                         ; GDI.CreateDC
  0CEE  mov word ptr [0x97e4], ax               
  0CF1  push ax                                 
  0CF2  push 1                                  
  0CF4  push 1                                  
  0CF6  lcall 0, 0xffff                         ; GDI.CreateCompatibleBitmap
  0CFB  mov word ptr [0x97f0], ax               
  0CFE  push word ptr [0x97e4]                  
  0D02  push ax                                 
  0D03  lcall 0, 0xffff                         ; GDI.SelectObject
  0D08  mov dx, word ptr [0x97da]               
  0D0C  mov ax, word ptr [0x97d8]               
  0D0F  add ax, 0x28                            
  0D12  mov word ptr [0x97de], dx               
  0D16  mov word ptr [0x97dc], ax               
  0D19  push word ptr [0x97da]                  
  0D1D  push word ptr [0x97d8]                  
  0D21  lcall 0, 0xffff                         ; DibColorTableBytes
  0D26  add sp, 4                               
  0D29  les bx, ptr [0x97d8]                    
  0D2D  mov dx, word ptr [0x97da]               
  0D31  mov cx, word ptr [0x97d8]               
  0D35  add cx, word ptr es:[bx]                
  0D38  add ax, cx                              
  0D3A  mov word ptr [0x97e2], dx               
  0D3E  mov word ptr [0x97e0], ax               
  0D41  push 0xf                                
  0D43  lcall 0, 0xffff                         ; GDI.GetStockObject
  0D48  push ax                                 
  0D49  push 0                                  
  0D4B  push 0x14                               
  0D4D  push ss                                 
  0D4E  lea ax, [bp - 0x414]                    
  0D52  push ax                                 
  0D53  lcall 0, 0xffff                         ; GDI.GetPaletteEntries
  0D58  mov dx, ax                              
  0D5A  cmp dx, 0x10                            
  0D5D  jle 0xd99                               
  0D5F  mov word ptr [bp - 0xe], 8              
  0D64  mov word ptr [bp - 0x10], 0x20          
L_0D69:
  0D69  mov bx, word ptr [bp - 0x10]            
  0D6C  lea ax, [bp - 0x404]                    
  0D70  add bx, ax                              
  0D72  mov dx, word ptr ss:[bx + 2]            
  0D76  mov ax, word ptr ss:[bx]                
  0D79  mov bx, word ptr [bp - 0x10]            
  0D7C  lea cx, [bp - 0x414]                    
  0D80  add bx, cx                              
  0D82  mov word ptr ss:[bx + 2], dx            
  0D86  mov word ptr ss:[bx], ax                
  0D89  add word ptr [bp - 0x10], 4             
  0D8D  inc word ptr [bp - 0xe]                 
  0D90  cmp word ptr [bp - 0x10], 0x40          
  0D94  jne 0xd69                               
  0D96  mov dx, 0x10                            
L_0D99:
  0D99  push dx                                 
  0D9A  push ss                                 
  0D9B  lea ax, [bp - 0x414]                    
  0D9F  push ax                                 
  0DA0  nop                                     
  0DA1  push cs                                 
  0DA2  call 0x96                               
  0DA5  add sp, 6                               
  0DA8  push 1                                  
  0DAA  push 0                                  
  0DAC  push 0                                  
  0DAE  push word ptr [0x97d6]                  
  0DB2  lcall 0, 0xffff                         ; SetDibColorTable
  0DB7  add sp, 8                               
  0DBA  jmp 0xdc1                               
L_0DBC:
  0DBC  mov word ptr [bp - 8], 1                
L_0DC1:
  0DC1  push 0                                  
  0DC3  push 0                                  
  0DC5  push 0                                  
  0DC7  push 0                                  
  0DC9  lcall 0, 0xffff                         ; GDI.CreateRectRgn
  0DCE  mov word ptr [0x97ea], ax               
  0DD1  cmp word ptr [0x97ea], 0                
  0DD6  jne 0xddd                               
  0DD8  mov word ptr [bp - 8], 1                
L_0DDD:
  0DDD  push 0                                  
  0DDF  push 0                                  
  0DE1  push word ptr [0x97d4]                  
  0DE5  push word ptr [bp + 0xc]                
  0DE8  lcall 0, 0xffff                         ; GDI.CreateRectRgn
  0DED  mov word ptr [0x97e8], ax               
  0DF0  cmp word ptr [0x97e8], 0                
  0DF5  jne 0xdfc                               
  0DF7  mov word ptr [bp - 8], 1                
L_0DFC:
  0DFC  mov word ptr [0x97e6], 1                
  0E02  mov word ptr [0x8fbe], 0                
  0E08  cmp word ptr [bp - 8], 0                
  0E0C  je 0xe1b                                
  0E0E  push word ptr [bp + 6]                  
  0E11  lcall 0, 0xffff                         ; DisplayShutdown
  0E16  pop cx                                  
  0E17  xor ax, ax                              
  0E19  jmp 0xe1e                               
L_0E1B:
  0E1B  mov ax, 1                               
L_0E1E:
  0E1E  pop di                                  
  0E1F  pop si                                  
  0E20  lea sp, [bp - 2]                        
  0E23  pop ds                                  
  0E24  pop bp                                  
  0E25  dec bp                                  
  0E26  retf                                    

;--- DisplayShutdown (seg4:0E27) ------------------------------
  0E27  mov ax, ss                              
  0E29  nop                                     
  0E2A  inc bp                                  
  0E2B  push bp                                 
  0E2C  mov bp, sp                              
  0E2E  push ds                                 
  0E2F  mov ds, ax                              
  0E31  sub sp, 0x96                            
  0E35  push si                                 
  0E36  push di                                 
  0E37  cmp word ptr [0x97ea], 0                
  0E3C  je 0xe47                                
  0E3E  push word ptr [0x97ea]                  
  0E42  lcall 0, 0xffff                         ; GDI.DeleteObject
L_0E47:
  0E47  cmp word ptr [0x97e8], 0                
  0E4C  je 0xe57                                
  0E4E  push word ptr [0x97e8]                  
  0E52  lcall 0, 0xffff                         ; GDI.DeleteObject
L_0E57:
  0E57  cmp word ptr [0x97d6], 0                
  0E5C  je 0xe70                                
  0E5E  push word ptr [0x97d6]                  
  0E62  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  0E67  push word ptr [0x97d6]                  
  0E6B  lcall 0, 0xffff                         ; KERNEL.GlobalFree
L_0E70:
  0E70  cmp word ptr [0x97e4], 0                
  0E75  je 0xe80                                
  0E77  push word ptr [0x97e4]                  
  0E7B  lcall 0, 0xffff                         ; GDI.DeleteDC
L_0E80:
  0E80  cmp word ptr [0x93ce], 0                
  0E85  je 0xe90                                
  0E87  push word ptr [0x93ce]                  
  0E8B  lcall 0, 0xffff                         ; GDI.DeleteObject
L_0E90:
  0E90  cmp word ptr [0x8fcc], 0                
  0E95  je 0xea0                                
  0E97  push word ptr [0x8fcc]                  
  0E9B  lcall 0, 0xffff                         ; GDI.DeleteObject
L_0EA0:
  0EA0  cmp word ptr [0x97f0], 0                
  0EA5  je 0xeb0                                
  0EA7  push word ptr [0x97f0]                  
  0EAB  lcall 0, 0xffff                         ; GDI.DeleteObject
L_0EB0:
  0EB0  mov word ptr [0x97d6], 0                
  0EB6  push word ptr [0x92]                    
  0EBA  push word ptr [0x90]                    
  0EBE  push 0x80                               
  0EC1  push ss                                 
  0EC2  lea ax, [bp - 0x84]                     
  0EC6  push ax                                 
  0EC7  push word ptr [bp + 6]                  
  0ECA  lcall 0, 0xffff                         ; BuildIniPath
  0ECF  add sp, 0xc                             
  0ED2  push ds                                 
  0ED3  push 0x83ce                             ; "Artside"
  0ED6  push ds                                 
  0ED7  push 0x83d6                             ; "Cycling"
  0EDA  push 0xa                                
  0EDC  push ss                                 
  0EDD  lea ax, [bp - 0x98]                     
  0EE1  push ax                                 
  0EE2  push word ptr [0x8fbc]                  
  0EE6  lcall 0, 0xffff                         ; BC450RTL.#130
  0EEB  add sp, 8                               
  0EEE  push dx                                 
  0EEF  push ax                                 
  0EF0  push ss                                 
  0EF1  lea ax, [bp - 0x84]                     
  0EF5  push ax                                 
  0EF6  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0EFB  wait                                    ; + OSFIX(5,0)
  0EFC  fld dword ptr [0x841a]                  
  0F00  sub sp, 8                               
  0F03  wait                                    ; + OSFIX(5,0)
  0F04  fstp qword ptr [bp - 0xa4]              
  0F08  push ds                                 
  0F09  push 0x83de                             ; "%.3f"
  0F0C  push ss                                 
  0F0D  nop                                     ; + OSFIX(6,0)
  0F0E  wait                                    
  0F0F  lea ax, [bp - 0x98]                     
  0F13  push ax                                 
  0F14  lcall 0, 0xffff                         ; BC450RTL.#176
  0F19  add sp, 0x10                            
  0F1C  push ds                                 
  0F1D  push 0x83ce                             ; "Artside"
  0F20  push ds                                 
  0F21  push 0x83e3                             ; "Brightness"
  0F24  push ss                                 
  0F25  lea ax, [bp - 0x98]                     
  0F29  push ax                                 
  0F2A  push ss                                 
  0F2B  lea ax, [bp - 0x84]                     
  0F2F  push ax                                 
  0F30  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0F35  push ds                                 
  0F36  push 0x83ce                             ; "Artside"
  0F39  push ds                                 
  0F3A  push 0x840e                             ; "Use16Colors"
  0F3D  push 0xa                                
  0F3F  push ss                                 
  0F40  lea ax, [bp - 0x98]                     
  0F44  push ax                                 
  0F45  push word ptr [0x8fba]                  
  0F49  lcall 0, 0xffff                         ; BC450RTL.#130
  0F4E  add sp, 8                               
  0F51  push dx                                 
  0F52  push ax                                 
  0F53  push ss                                 
  0F54  lea ax, [bp - 0x84]                     
  0F58  push ax                                 
  0F59  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0F5E  push ds                                 
  0F5F  push 0x83ce                             ; "Artside"
  0F62  push ds                                 
  0F63  push 0x83fd                             ; "FadeInterval"
  0F66  push 0xa                                
  0F68  push ss                                 
  0F69  lea ax, [bp - 0x98]                     
  0F6D  push ax                                 
  0F6E  push word ptr [0x8fc4]                  
  0F72  lcall 0, 0xffff                         ; BC450RTL.#130
  0F77  add sp, 8                               
  0F7A  push dx                                 
  0F7B  push ax                                 
  0F7C  push ss                                 
  0F7D  lea ax, [bp - 0x84]                     
  0F81  push ax                                 
  0F82  lcall 0, 0xffff                         ; KERNEL.WritePrivateProfileString
  0F87  mov ax, 1                               
  0F8A  pop di                                  
  0F8B  pop si                                  
  0F8C  lea sp, [bp - 2]                        
  0F8F  pop ds                                  
  0F90  pop bp                                  
  0F91  dec bp                                  
  0F92  retf                                    

;--- DisplayPresent (seg4:0F93) ------------------------------
  0F93  mov ax, ss                              
  0F95  nop                                     
  0F96  inc bp                                  
  0F97  push bp                                 
  0F98  mov bp, sp                              
  0F9A  push ds                                 
  0F9B  mov ds, ax                              
  0F9D  sub sp, 0x1c                            
  0FA0  push si                                 
  0FA1  push di                                 
  0FA2  cmp word ptr [0x8fba], 0                
  0FA7  jne 0xfb0                               
  0FA9  cmp word ptr [0x8fb8], 1                
  0FAE  jne 0xfb9                               
L_0FB0:
  0FB0  push word ptr [bp + 8]                  
  0FB3  push word ptr [0x93ce]                  
  0FB7  jmp 0xfc0                               
L_0FB9:
  0FB9  push word ptr [bp + 8]                  
  0FBC  push word ptr [0x8fcc]                  
L_0FC0:
  0FC0  push 0                                  
  0FC2  lcall 0, 0xffff                         ; USER.SelectPalette
  0FC7  push word ptr [bp + 8]                  
  0FCA  lcall 0, 0xffff                         ; USER.RealizePalette
  0FCF  mov word ptr [bp - 4], 1                
  0FD4  cmp word ptr [0x8fc0], 0                
  0FD9  je 0x1010                               
  0FDB  push word ptr [bp + 8]                  
  0FDE  push word ptr [bp + 0xa]                
  0FE1  lcall 0, 0xffff                         ; GDI.SelectObject
  0FE6  push word ptr [bp - 4]                  
  0FE9  push 0xcc                               
  0FEC  push 0x20                               
  0FEE  push 0                                  
  0FF0  push 0                                  
  0FF2  push word ptr [0x97d6]                  
  0FF6  push word ptr [0x97d2]                  
  0FFA  push word ptr [0x97d0]                  
  0FFE  push 0                                  
  1000  push 0                                  
  1002  push word ptr [bp + 8]                  
  1005  lcall 0, 0xffff                         ; DrawDib
  100A  add sp, 0x16                            
  100D  jmp 0x1131                              
L_1010:
  1010  push word ptr [bp + 6]                  
  1013  push ss                                 
  1014  lea ax, [bp - 0xe]                      
  1017  push ax                                 
  1018  lcall 0, 0xffff                         ; USER.GetClientRect
  101D  cmp word ptr [bp + 0xc], 0              
  1021  je 0x1026                               
  1023  jmp 0x10e7                              
L_1026:
  1026  push word ptr [bp + 0xa]                
  1029  push ss                                 
  102A  lea ax, [bp - 0x16]                     
  102D  push ax                                 
  102E  lcall 0, 0xffff                         ; GDI.GetRgnBox
  1033  mov ax, word ptr [bp - 0xa]             
  1036  sub ax, word ptr [bp - 0xe]             
  1039  mov word ptr [bp - 6], ax               
  103C  wait                                    ; + OSFIX(5,0)
  103D  fild word ptr [bp - 6]                  
  1040  mov ax, word ptr [0x97d4]               
  1043  mov word ptr [bp - 6], ax               
  1046  wait                                    ; + OSFIX(5,0)
  1047  fild word ptr [bp - 6]                  
  104A  wait                                    ; + OSFIX(5,0)
  104B  fdivp st(1)                             
  104D  wait                                    ; + OSFIX(5,0)
  104E  fstp dword ptr [bp - 0x1a]              
  1051  nop                                     ; + OSFIX(6,0)
  1052  wait                                    
  1053  mov ax, word ptr [bp - 8]               
  1056  sub ax, word ptr [bp - 0xc]             
  1059  mov word ptr [bp - 6], ax               
  105C  wait                                    ; + OSFIX(5,0)
  105D  fild word ptr [bp - 6]                  
  1060  mov ax, word ptr [0x97d2]               
  1063  mov word ptr [bp - 6], ax               
  1066  wait                                    ; + OSFIX(5,0)
  1067  fild word ptr [bp - 6]                  
  106A  wait                                    ; + OSFIX(5,0)
  106B  fdivp st(1)                             
  106D  wait                                    ; + OSFIX(5,0)
  106E  fstp dword ptr [bp - 0x1e]              
  1071  nop                                     ; + OSFIX(6,0)
  1072  wait                                    
  1073  mov ax, word ptr [bp - 0x14]            
  1076  mov word ptr [bp - 6], ax               
  1079  wait                                    ; + OSFIX(5,0)
  107A  fild word ptr [bp - 6]                  
  107D  wait                                    ; + OSFIX(5,0)
  107E  fmul dword ptr [bp - 0x1e]              
  1081  lcall 0, 0xffff                         ; rtl_ftol
  1086  mov word ptr [bp - 0x14], ax            
  1089  mov ax, word ptr [bp - 0x10]            
  108C  mov word ptr [bp - 6], ax               
  108F  wait                                    ; + OSFIX(5,0)
  1090  fild word ptr [bp - 6]                  
  1093  wait                                    ; + OSFIX(5,0)
  1094  fmul dword ptr [bp - 0x1e]              
  1097  lcall 0, 0xffff                         ; rtl_ftol
  109C  mov word ptr [bp - 0x10], ax            
  109F  mov ax, word ptr [bp - 0x16]            
  10A2  mov word ptr [bp - 6], ax               
  10A5  wait                                    ; + OSFIX(5,0)
  10A6  fild word ptr [bp - 6]                  
  10A9  wait                                    ; + OSFIX(5,0)
  10AA  fmul dword ptr [bp - 0x1a]              
  10AD  lcall 0, 0xffff                         ; rtl_ftol
  10B2  mov word ptr [bp - 0x16], ax            
  10B5  mov ax, word ptr [bp - 0x12]            
  10B8  mov word ptr [bp - 6], ax               
  10BB  wait                                    ; + OSFIX(5,0)
  10BC  fild word ptr [bp - 6]                  
  10BF  wait                                    ; + OSFIX(5,0)
  10C0  fmul dword ptr [bp - 0x1a]              
  10C3  lcall 0, 0xffff                         ; rtl_ftol
  10C8  mov word ptr [bp - 0x12], ax            
  10CB  push word ptr [bp + 0xa]                
  10CE  mov ax, word ptr [bp - 0x16]            
  10D1  dec ax                                  
  10D2  push ax                                 
  10D3  mov ax, word ptr [bp - 0x14]            
  10D6  dec ax                                  
  10D7  push ax                                 
  10D8  mov ax, word ptr [bp - 0x12]            
  10DB  inc ax                                  
  10DC  push ax                                 
  10DD  mov ax, word ptr [bp - 0x10]            
  10E0  inc ax                                  
  10E1  push ax                                 
  10E2  lcall 0, 0xffff                         ; GDI.SetRectRgn
L_10E7:
  10E7  push word ptr [bp + 8]                  
  10EA  push word ptr [bp + 0xa]                
  10ED  lcall 0, 0xffff                         ; GDI.SelectObject
  10F2  push word ptr [bp + 8]                  
  10F5  push 3                                  
  10F7  lcall 0, 0xffff                         ; GDI.SetStretchBltMode
  10FC  push word ptr [bp - 4]                  
  10FF  push 0xcc                               
  1102  push 0x20                               
  1104  push word ptr [0x97d2]                  
  1108  push word ptr [0x97d4]                  
  110C  push 0                                  
  110E  push 0                                  
  1110  push word ptr [0x97d6]                  
  1114  mov ax, word ptr [bp - 8]               
  1117  sub ax, word ptr [bp - 0xc]             
  111A  push ax                                 
  111B  mov ax, word ptr [bp - 0xa]             
  111E  sub ax, word ptr [bp - 0xe]             
  1121  push ax                                 
  1122  push 0                                  
  1124  push 0                                  
  1126  push word ptr [bp + 8]                  
  1129  lcall 0, 0xffff                         ; StretchDib
  112E  add sp, 0x1a                            
L_1131:
  1131  push word ptr [bp + 8]                  
  1134  push 0                                  
  1136  lcall 0, 0xffff                         ; GDI.SelectClipRgn
  113B  pop di                                  
  113C  pop si                                  
  113D  lea sp, [bp - 2]                        
  1140  pop ds                                  
  1141  pop bp                                  
  1142  dec bp                                  
  1143  retf                                    

;--- DisplayClearSurface (seg4:1144) ------------------------------
  1144  mov ax, ss                              
  1146  nop                                     
  1147  push ds                                 
  1148  mov ds, ax                              
  114A  push si                                 
  114B  push di                                 
  114C  push word ptr [0x97e4]                  
  1150  push 0                                  
  1152  push 0                                  
  1154  push word ptr [0x97d0]                  
  1158  push word ptr [0x97d2]                  
  115C  push word ptr [0x97e4]                  
  1160  push 0                                  
  1162  push 0                                  
  1164  cmp word ptr [0x8fb8], 1                
  1169  jne 0x1172                              
  116B  xor dx, dx                              
  116D  mov ax, 0x42                            
  1170  jmp 0x1178                              
L_1172:
  1172  mov dx, 0xff                            
  1175  mov ax, 0x62                            ; " 1994 Borland Intl."
L_1178:
  1178  push dx                                 
  1179  push ax                                 
  117A  lcall 0, 0xffff                         ; GDI.BitBlt
  117F  pop di                                  
  1180  pop si                                  
  1181  pop ds                                  
  1182  retf                                    

;--- DisplayAddDirtyRect (seg4:1183) ------------------------------
  1183  mov ax, ss                              
  1185  nop                                     
  1186  inc bp                                  
  1187  push bp                                 
  1188  mov bp, sp                              
  118A  push ds                                 
  118B  mov ds, ax                              
  118D  sub sp, 8                               
  1190  push si                                 
  1191  push di                                 
  1192  mov ax, word ptr [bp + 6]               
  1195  cmp word ptr [0x97e6], 0                
  119A  je 0x11a6                               
  119C  push word ptr [0x97ea]                  
  11A0  push ax                                 
  11A1  push ax                                 
  11A2  push 5                                  
  11A4  jmp 0x11b1                              
L_11A6:
  11A6  push word ptr [0x97ea]                  
  11AA  push word ptr [0x97ea]                  
  11AE  push ax                                 
  11AF  push 2                                  
L_11B1:
  11B1  lcall 0, 0xffff                         ; GDI.CombineRgn
  11B6  push word ptr [0x97ea]                  
  11BA  push ss                                 
  11BB  lea ax, [bp - 0xa]                      
  11BE  push ax                                 
  11BF  lcall 0, 0xffff                         ; GDI.GetRgnBox
  11C4  push word ptr [0x97ea]                  
  11C8  push word ptr [bp - 0xa]                
  11CB  push word ptr [bp - 8]                  
  11CE  push word ptr [bp - 6]                  
  11D1  push word ptr [bp - 4]                  
  11D4  lcall 0, 0xffff                         ; GDI.SetRectRgn
  11D9  mov word ptr [0x97e6], 0                
  11DF  mov ax, word ptr [bp + 8]               
  11E2  mov word ptr [0x97ec], ax               
  11E5  pop di                                  
  11E6  pop si                                  
  11E7  lea sp, [bp - 2]                        
  11EA  pop ds                                  
  11EB  pop bp                                  
  11EC  dec bp                                  
  11ED  retf                                    

;--- DisplayFlush (seg4:11EE) ------------------------------
  11EE  mov ax, ss                              
  11F0  nop                                     
  11F1  inc bp                                  
  11F2  push bp                                 
  11F3  mov bp, sp                              
  11F5  push ds                                 
  11F6  mov ds, ax                              
  11F8  sub sp, 0xc                             
  11FB  push si                                 
  11FC  push di                                 
  11FD  cmp word ptr [0x8fc2], 0                
  1202  je 0x124c                               
  1204  cmp word ptr [0x8fba], 0                
  1209  jne 0x1212                              
  120B  cmp word ptr [0x8fb8], 1                
  1210  jne 0x124c                              
L_1212:
  1212  cmp word ptr [0x8fbe], 0                
  1217  je 0x124c                               
  1219  push 0                                  
  121B  push 0                                  
  121D  lcall 0, 0xffff                         ; rtl_time
  1222  add sp, 4                               
  1225  cmp dx, word ptr [0x8fc8]               
  1229  jl 0x124c                               
  122B  jne 0x1233                              
  122D  cmp ax, word ptr [0x8fc6]               
  1231  jb 0x124c                               
L_1233:
  1233  push word ptr [0x97ea]                  
  1237  push word ptr [0x97e8]                  
  123B  push word ptr [0x97e8]                  
  123F  push 5                                  
  1241  lcall 0, 0xffff                         ; GDI.CombineRgn
  1246  mov word ptr [0x97e6], 0                
L_124C:
  124C  cmp word ptr [0x97e6], 0                
  1251  je 0x1256                               
  1253  jmp 0x139f                              
L_1256:
  1256  push word ptr [0x97ea]                  
  125A  push word ptr [0x97ea]                  
  125E  push word ptr [0x97e8]                  
  1262  push 1                                  
  1264  lcall 0, 0xffff                         ; GDI.CombineRgn
  1269  push word ptr [0x97ea]                  
  126D  push word ptr [0x97e8]                  
  1271  lcall 0, 0xffff                         ; GDI.EqualRgn
  1276  or ax, ax                               
  1278  je 0x129a                               
  127A  push 0                                  
  127C  push 0                                  
  127E  lcall 0, 0xffff                         ; rtl_time
  1283  add sp, 4                               
  1286  push ax                                 
  1287  mov ax, word ptr [0x8fc4]               
  128A  push dx                                 
  128B  cdq                                     
  128C  pop bx                                  
  128D  pop cx                                  
  128E  add cx, ax                              
  1290  adc bx, dx                              
  1292  mov word ptr [0x8fc8], bx               
  1296  mov word ptr [0x8fc6], cx               
L_129A:
  129A  push word ptr [0x97ea]                  
  129E  push ss                                 
  129F  lea ax, [bp - 0xa]                      
  12A2  push ax                                 
  12A3  lcall 0, 0xffff                         ; GDI.GetRgnBox
  12A8  mov ax, word ptr [0x97e4]               
  12AB  mov word ptr [bp - 0xc], ax             
  12AE  push ax                                 
  12AF  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  12B4  mov word ptr [bp - 0xe], ax             
  12B7  push ax                                 
  12B8  push word ptr [0x97ec]                  
  12BC  lcall 0, 0xffff                         ; GDI.SelectObject
  12C1  push word ptr [bp - 0xc]                
  12C4  push word ptr [bp - 0xa]                
  12C7  push word ptr [bp - 8]                  
  12CA  mov ax, word ptr [bp - 6]               
  12CD  sub ax, word ptr [bp - 0xa]             
  12D0  push ax                                 
  12D1  mov ax, word ptr [bp - 4]               
  12D4  sub ax, word ptr [bp - 8]               
  12D7  push ax                                 
  12D8  push word ptr [bp - 0xe]                
  12DB  push word ptr [bp - 0xa]                
  12DE  push word ptr [bp - 8]                  
  12E1  push 0xcc                               
  12E4  push 0x20                               
  12E6  lcall 0, 0xffff                         ; GDI.BitBlt
  12EB  push word ptr [bp - 0xe]                
  12EE  lcall 0, 0xffff                         ; GDI.DeleteDC
  12F3  cmp word ptr [0x8fba], 0                
  12F8  jne 0x1301                              
  12FA  cmp word ptr [0x8fb8], 1                
  12FF  jne 0x1359                              
L_1301:
  1301  cmp word ptr [0x8fbe], 0                
  1306  je 0x1317                               
  1308  push 0x100                              
  130B  push ds                                 
  130C  push 0x8fce                             
  130F  nop                                     
  1310  push cs                                 
  1311  call 0x1e2                              
  1314  add sp, 6                               
L_1317:
  1317  mov word ptr [0x8fbe], 0                
  131D  mov ax, word ptr [bp - 6]               
  1320  sub ax, word ptr [bp - 0xa]             
  1323  mov dx, word ptr [0x97d0]               
  1327  sub dx, ax                              
  1329  push dx                                 
  132A  mov ax, word ptr [0x97d2]               
  132D  sub ax, word ptr [bp - 4]               
  1330  push ax                                 
  1331  push word ptr [bp - 0xa]                
  1334  mov ax, word ptr [bp - 4]               
  1337  sub ax, word ptr [bp - 8]               
  133A  add ax, word ptr [0x97d2]               
  133E  sub ax, word ptr [bp - 4]               
  1341  push ax                                 
  1342  mov ax, word ptr [bp - 6]               
  1345  sub ax, word ptr [bp - 0xa]             
  1348  push ax                                 
  1349  push word ptr [0x97e2]                  
  134D  push word ptr [0x97e0]                  
  1351  lcall 0, 0xffff                         ; DitherRectInPlace
  1356  add sp, 0xe                             
L_1359:
  1359  push word ptr [0x8fca]                  
  135D  lcall 0, 0xffff                         ; USER.GetDC
  1362  mov word ptr [bp - 0xc], ax             
  1365  push ax                                 
  1366  push word ptr [0x97ea]                  
  136A  lcall 0, 0xffff                         ; GDI.SelectObject
  136F  push 0                                  
  1371  push word ptr [0x97ea]                  
  1375  push word ptr [bp - 0xc]                
  1378  push word ptr [0x8fca]                  
  137C  push cs                                 
  137D  call 0xf93                              
  1380  add sp, 8                               
  1383  push word ptr [bp - 0xc]                
  1386  push 0                                  
  1388  lcall 0, 0xffff                         ; GDI.SelectClipRgn
  138D  push word ptr [0x8fca]                  
  1391  push word ptr [bp - 0xc]                
  1394  lcall 0, 0xffff                         ; USER.ReleaseDC
  1399  mov word ptr [0x97e6], 1                
L_139F:
  139F  pop di                                  
  13A0  pop si                                  
  13A1  lea sp, [bp - 2]                        
  13A4  pop ds                                  
  13A5  pop bp                                  
  13A6  dec bp                                  
  13A7  retf                                    

;--- GetSurfaceDC (seg4:13A8) ------------------------------
  13A8  mov ax, ss                              
  13AA  nop                                     
  13AB  push ds                                 
  13AC  mov ds, ax                              
  13AE  push si                                 
  13AF  push di                                 
  13B0  mov ax, word ptr [0x97e4]               
  13B3  pop di                                  
  13B4  pop si                                  
  13B5  pop ds                                  
  13B6  retf                                    

;--- ReleaseSurfaceDCNop (seg4:13B7) ------------------------------
  13B7  mov ax, ss                              
  13B9  nop                                     
  13BA  push ds                                 
  13BB  mov ds, ax                              
  13BD  push si                                 
  13BE  push di                                 
  13BF  pop di                                  
  13C0  pop si                                  
  13C1  pop ds                                  
  13C2  retf                                    
  13C3  add byte ptr [si - 0x6f30], cl          
  13C7  inc bp                                  
  13C8  push bp                                 
  13C9  mov bp, sp                              
  13CB  push ds                                 
  13CC  mov ds, ax                              
  13CE  sub sp, 4                               
  13D1  push si                                 
  13D2  push di                                 
  13D3  mov dx, word ptr [bp + 8]               
  13D6  mov ax, word ptr [bp + 6]               
  13D9  mov word ptr [bp - 4], dx               
  13DC  mov word ptr [bp - 6], ax               
  13DF  mov word ptr [0x841c], dx               
  13E3  mov word ptr [0x841a], ax               
  13E6  wait                                    ; + OSFIX(5,0)
  13E7  fld dword ptr [bp - 6]                  
  13EA  pop di                                  
  13EB  pop si                                  
  13EC  pop cx                                  
  13ED  pop cx                                  
  13EE  pop ds                                  
  13EF  pop bp                                  
  13F0  dec bp                                  
  13F1  retf                                    

;--- DisplaySetUnusedWord (seg4:13F2) ------------------------------
  13F2  mov ax, ss                              
  13F4  nop                                     
  13F5  inc bp                                  
  13F6  push bp                                 
  13F7  mov bp, sp                              
  13F9  push ds                                 
  13FA  mov ds, ax                              
  13FC  push si                                 
  13FD  push di                                 
  13FE  mov ax, word ptr [bp + 6]               
  1401  mov word ptr [0x841e], ax               
  1404  pop di                                  
  1405  pop si                                  
  1406  pop ds                                  
  1407  pop bp                                  
  1408  dec bp                                  
  1409  retf                                    

;--- DisplayPalette::SetAll (seg4:140A) ------------------------------
  140A  mov ax, ss                              
  140C  nop                                     
  140D  inc bp                                  
  140E  push bp                                 
  140F  mov bp, sp                              
  1411  push ds                                 
  1412  mov ds, ax                              
  1414  sub sp, 0x116                           
  1418  push si                                 
  1419  push di                                 
  141A  mov word ptr [bp - 6], 0                
  141F  mov word ptr [bp - 8], 0                
  1424  mov dx, word ptr [bp + 8]               
  1427  mov ax, word ptr [bp + 6]               
  142A  mov word ptr [bp - 0x12], dx            
  142D  mov word ptr [bp - 0x14], ax            
  1430  mov ax, 0xffff                          ; DisplaySetUnusedWord
  1433  or ax, 0xffff                           ; SEG SetBrightness
  1436  jne 0x143b                              
  1438  jmp 0x15b9                              
L_143B:
  143B  mov word ptr [bp - 4], 0                
  1440  jmp 0x1468                              
L_1442:
  1442  les bx, ptr [bp - 0x14]                 
  1445  mov al, byte ptr es:[bx]                
  1448  mov ah, 0                               
  144A  mov dl, byte ptr es:[bx + 1]            
  144E  mov dh, 0                               
  1450  add ax, dx                              
  1452  mov dl, byte ptr es:[bx + 2]            
  1456  mov dh, 0                               
  1458  add ax, dx                              
  145A  cdq                                     
  145B  add word ptr [bp - 8], ax               
  145E  adc word ptr [bp - 6], dx               
  1461  inc word ptr [bp - 4]                   
  1464  add word ptr [bp - 0x14], 4             
L_1468:
  1468  mov ax, word ptr [bp - 4]               
  146B  cmp ax, word ptr [bp + 0xa]             
  146E  jl 0x1442                               
  1470  mov dx, word ptr [bp - 6]               
  1473  mov ax, word ptr [bp - 8]               
  1476  mov word ptr [bp - 0x18], ax            
  1479  mov word ptr [bp - 0x16], dx            
  147C  wait                                    ; + OSFIX(5,0)
  147D  fild dword ptr [bp - 0x18]              
  1480  mov ax, word ptr [bp + 0xa]             
  1483  mov word ptr [bp - 0x18], ax            
  1486  wait                                    ; + OSFIX(5,0)
  1487  fild word ptr [bp - 0x18]               
  148A  wait                                    ; + OSFIX(5,0)
  148B  fmul dword ptr [0x8420]                 
  148F  wait                                    ; + OSFIX(5,0)
  1490  fdivp st(1)                             
  1492  wait                                    ; + OSFIX(5,0)
  1493  fstp dword ptr [bp - 0xc]               
  1496  wait                                    ; + OSFIX(5,0)
  1497  fld dword ptr [0x841a]                  
  149B  wait                                    ; + OSFIX(5,0)
  149C  fldz                                    
  149E  wait                                    ; + OSFIX(5,0)
  149F  fcompp                                  
  14A1  wait                                    ; + OSFIX(5,0)
  14A2  fnstsw word ptr [bp - 0x18]             
  14A5  nop                                     ; + OSFIX(6,0)
  14A6  wait                                    
  14A7  mov ax, word ptr [bp - 0x18]            
  14AA  sahf                                    
  14AB  jae 0x14b9                              
  14AD  wait                                    ; + OSFIX(5,0)
  14AE  fld dword ptr [bp - 0xc]                
  14B1  wait                                    ; + OSFIX(5,0)
  14B2  fld1                                    
  14B4  wait                                    ; + OSFIX(5,0)
  14B5  fsubrp st(1)                            
  14B7  jmp 0x14bd                              
L_14B9:
  14B9  wait                                    ; + OSFIX(5,0)
  14BA  fld dword ptr [bp - 0xc]                
L_14BD:
  14BD  sub sp, 8                               
  14C0  wait                                    ; + OSFIX(5,0)
  14C1  fstp qword ptr [bp - 0x124]             
  14C5  wait                                    ; + OSFIX(5,0)
  14C6  fld dword ptr [0x8424]                  
  14CA  sub sp, 8                               
  14CD  wait                                    ; + OSFIX(5,0)
  14CE  fstp qword ptr [bp - 0x12c]             
  14D2  nop                                     ; + OSFIX(6,0)
  14D3  wait                                    
  14D4  lcall 0, 0xffff                         ; BC450RTL.#632
  14D9  add sp, 0x10                            
  14DC  wait                                    ; + OSFIX(5,0)
  14DD  fld1                                    
  14DF  wait                                    ; + OSFIX(5,0)
  14E0  fsubp st(1)                             
  14E2  sub sp, 8                               
  14E5  wait                                    ; + OSFIX(5,0)
  14E6  fstp qword ptr [bp - 0x124]             
  14EA  wait                                    ; + OSFIX(5,0)
  14EB  fld dword ptr [0x8424]                  
  14EF  sub sp, 8                               
  14F2  wait                                    ; + OSFIX(5,0)
  14F3  fstp qword ptr [bp - 0x12c]             
  14F7  nop                                     ; + OSFIX(6,0)
  14F8  wait                                    
  14F9  lcall 0, 0xffff                         ; BC450RTL.#632
  14FE  add sp, 0x10                            
  1501  wait                                    ; + OSFIX(5,0)
  1502  fstp dword ptr [bp - 0x10]              
  1505  nop                                     ; + OSFIX(6,0)
  1506  wait                                    
  1507  wait                                    ; + OSFIX(5,0)
  1508  fld dword ptr [bp - 0x10]               
  150B  wait                                    ; + OSFIX(5,0)
  150C  fmul dword ptr [0x841a]                 
  1510  wait                                    ; + OSFIX(5,0)
  1511  fmul qword ptr [0x8428]                 
  1515  wait                                    ; + OSFIX(5,0)
  1516  fstp dword ptr [bp - 0x10]              
  1519  nop                                     ; + OSFIX(6,0)
  151A  wait                                    
  151B  mov word ptr [bp - 4], 0                
L_1520:
  1520  mov ax, word ptr [bp - 4]               
  1523  mov word ptr [bp - 0x18], ax            
  1526  wait                                    ; + OSFIX(5,0)
  1527  fild word ptr [bp - 0x18]               
  152A  mov word ptr [bp - 0x18], ax            
  152D  wait                                    ; + OSFIX(5,0)
  152E  fild word ptr [bp - 0x18]               
  1531  wait                                    ; + OSFIX(5,0)
  1532  fmul dword ptr [bp - 0x10]              
  1535  wait                                    ; + OSFIX(5,0)
  1536  faddp st(1)                             
  1538  lcall 0, 0xffff                         ; rtl_ftol
  153D  mov dx, ax                              
  153F  cmp dx, 0xff                            
  1543  jle 0x1548                              
  1545  mov dx, 0xff                            
L_1548:
  1548  or dx, dx                               
  154A  jge 0x154e                              
  154C  xor dx, dx                              
L_154E:
  154E  lea bx, [bp - 0x118]                    
  1552  add bx, word ptr [bp - 4]               
  1555  mov byte ptr ss:[bx], dl                
  1558  inc word ptr [bp - 4]                   
  155B  cmp word ptr [bp - 4], 0x100            
  1560  jl 0x1520                               
  1562  mov word ptr [bp - 4], 0                
  1567  jmp 0x15b1                              
L_1569:
  1569  les bx, ptr [bp + 6]                    
  156C  mov al, byte ptr es:[bx]                
  156F  mov ah, 0                               
  1571  lea dx, [bp - 0x118]                    
  1575  add ax, dx                              
  1577  mov bx, ax                              
  1579  mov al, byte ptr ss:[bx]                
  157C  mov bx, word ptr [bp + 6]               
  157F  mov byte ptr es:[bx], al                
  1582  mov al, byte ptr es:[bx + 1]            
  1586  mov ah, 0                               
  1588  add ax, dx                              
  158A  mov bx, ax                              
  158C  mov al, byte ptr ss:[bx]                
  158F  mov bx, word ptr [bp + 6]               
  1592  mov byte ptr es:[bx + 1], al            
  1596  mov al, byte ptr es:[bx + 2]            
  159A  mov ah, 0                               
  159C  add ax, dx                              
  159E  mov bx, ax                              
  15A0  mov al, byte ptr ss:[bx]                
  15A3  mov bx, word ptr [bp + 6]               
  15A6  mov byte ptr es:[bx + 2], al            
  15AA  inc word ptr [bp - 4]                   
  15AD  add word ptr [bp + 6], 4                
L_15B1:
  15B1  mov ax, word ptr [bp - 4]               
  15B4  cmp ax, word ptr [bp + 0xa]             
  15B7  jl 0x1569                               
L_15B9:
  15B9  pop di                                  
  15BA  pop si                                  
  15BB  lea sp, [bp - 2]                        
  15BE  pop ds                                  
  15BF  pop bp                                  
  15C0  dec bp                                  
  15C1  retf                                    
