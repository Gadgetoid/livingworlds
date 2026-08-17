; ================ SEGMENT 5 (CODE) len=0x1CD0 file=0x9C00 ================

;--- Tab_Control_Enum (seg5:0000) ------------------------------
  0000  mov ax, ss                              
  0002  nop                                     
  0003  inc bp                                  
  0004  push bp                                 
  0005  mov bp, sp                              
  0007  push ds                                 
  0008  mov ds, ax                              
  000A  sub sp, 6                               
  000D  push si                                 
  000E  push di                                 
  000F  mov word ptr [bp - 4], 0                
  0014  mov ax, word ptr [bp + 6]               
  0017  or ax, word ptr [bp + 8]                
  001A  je 0x36                                 
  001C  push word ptr [bp + 0xa]                
  001F  push -0x10                              
  0021  lcall 0, 0xffff                         ; USER.GetWindowLong
  0026  mov word ptr [bp - 6], dx               
  0029  mov word ptr [bp - 8], ax               
  002C  and ax, 0                               
  002F  and dx, 1                               
  0032  or ax, dx                               
  0034  je 0x3b                                 
L_0036:
  0036  mov word ptr [bp - 4], 1                
L_003B:
  003B  cmp word ptr [bp - 4], 0                
  003F  je 0x56                                 ; " - Copyright 1994 Borland Intl."
  0041  mov ax, word ptr [0x9844]               
  0044  add ax, ax                              
  0046  les bx, ptr [0x9840]                    
  004A  add bx, ax                              
  004C  mov ax, word ptr [bp + 0xa]             
  004F  mov word ptr es:[bx], ax                
  0052  inc word ptr [0x9844]                   
L_0056:
  0056  mov ax, 1                               
  0059  pop di                                  
  005A  pop si                                  
  005B  lea sp, [bp - 2]                        
  005E  pop ds                                  
  005F  pop bp                                  
  0060  dec bp                                  
  0061  retf 6                                  

;--- DlgMoveFocusToNextTabstop (seg5:0064) ------------------------------
  0064  mov ax, ss                              
  0066  nop                                     
  0067  inc bp                                  
  0068  push bp                                 
  0069  mov bp, sp                              
  006B  push ds                                 
  006C  mov ds, ax                              
  006E  sub sp, 0x216                           
  0072  push si                                 
  0073  push di                                 
  0074  mov word ptr [0x9844], 0                
  007A  lea ax, [bp - 0x218]                    
  007E  mov word ptr [0x9842], ss               
  0082  mov word ptr [0x9840], ax               
  0085  push 0xffff                             ; SEG Tab_Control_Enum
  0088  push 0xffff                             ; Tab_Control_Enum
  008B  push word ptr [0x8f68]                  
  008F  lcall 0, 0xffff                         ; KERNEL.MakeProcInstance
  0094  mov word ptr [bp - 4], dx               
  0097  mov word ptr [bp - 6], ax               
  009A  push word ptr [bp + 6]                  
  009D  push dx                                 
  009E  push ax                                 
  009F  push 0                                  
  00A1  push 1                                  
  00A3  lcall 0, 0xffff                         ; USER.EnumChildWindows
  00A8  push word ptr [bp - 4]                  
  00AB  push word ptr [bp - 6]                  
  00AE  lcall 0, 0xffff                         ; KERNEL.FreeProcInstance
  00B3  lcall 0, 0xffff                         ; USER.GetFocus
  00B8  mov word ptr [bp - 0xc], ax             
  00BB  xor ax, ax                              
  00BD  mov word ptr [bp - 8], ax               
  00C0  mov cx, ax                              
  00C2  mov dx, cx                              
  00C4  add dx, dx                              
  00C6  lea ax, [bp - 0x218]                    
  00CA  add dx, ax                              
  00CC  jmp 0x102                               
L_00CE:
  00CE  mov bx, dx                              
  00D0  mov ax, word ptr ss:[bx]                
  00D3  cmp ax, word ptr [bp - 0xc]             
  00D6  jne 0xfe                                
  00D8  cmp word ptr [0x8432], 0                
  00DD  je 0xe4                                 
  00DF  mov ax, 0xffff                          
  00E2  jmp 0xe7                                
L_00E4:
  00E4  mov ax, 1                               
L_00E7:
  00E7  mov dx, cx                              
  00E9  add dx, word ptr [0x9844]               
  00ED  add ax, dx                              
  00EF  cdq                                     
  00F0  idiv word ptr [0x9844]                  
  00F4  mov word ptr [bp - 0xa], dx             
  00F7  mov word ptr [bp - 8], 1                
  00FC  jmp 0x108                               
L_00FE:
  00FE  add dx, 2                               
  0101  inc cx                                  
L_0102:
  0102  cmp cx, word ptr [0x9844]               
  0106  jl 0xce                                 
L_0108:
  0108  cmp word ptr [bp - 8], 0                
  010C  jne 0x120                               
  010E  cmp word ptr [0x8432], 0                
  0113  je 0x11b                                
  0115  mov ax, word ptr [0x9844]               
  0118  dec ax                                  
  0119  jmp 0x11d                               
L_011B:
  011B  xor ax, ax                              
L_011D:
  011D  mov word ptr [bp - 0xa], ax             
L_0120:
  0120  mov bx, word ptr [bp - 0xa]             
  0123  add bx, bx                              
  0125  lea ax, [bp - 0x218]                    
  0129  add bx, ax                              
  012B  mov ax, word ptr ss:[bx]                
  012E  mov word ptr [bp - 0xc], ax             
  0131  push ax                                 
  0132  lcall 0, 0xffff                         ; USER.SetFocus
  0137  push word ptr [bp - 0xc]                
  013A  push ss                                 
  013B  lea ax, [bp - 0x18]                     
  013E  push ax                                 
  013F  push 0xa                                
  0141  lcall 0, 0xffff                         ; USER.GetClassName
  0146  push ss                                 
  0147  lea ax, [bp - 0x18]                     
  014A  push ax                                 
  014B  push ds                                 
  014C  push 0x8438                             ; "Edit"
  014F  lcall 0, 0xffff                         ; USER.lstrcmp
  0154  or ax, ax                               
  0156  jne 0x169                               
  0158  push word ptr [bp - 0xc]                
  015B  push 0x401                              
  015E  push 0                                  
  0160  push -1                                 
  0162  push 0                                  
  0164  lcall 0, 0xffff                         ; USER.SendMessage
L_0169:
  0169  pop di                                  
  016A  pop si                                  
  016B  lea sp, [bp - 2]                        
  016E  pop ds                                  
  016F  pop bp                                  
  0170  dec bp                                  
  0171  retf                                    

;--- DlgHandleMnemonic (seg5:0172) ------------------------------
  0172  mov ax, ss                              
  0174  nop                                     
  0175  inc bp                                  
  0176  push bp                                 
  0177  mov bp, sp                              
  0179  push ds                                 
  017A  mov ds, ax                              
  017C  sub sp, 0x246                           
  0180  push si                                 
  0181  push di                                 
  0182  les bx, ptr [bp + 8]                    
  0185  cmp word ptr es:[bx + 2], 0x104         
  018B  je 0x190                                
  018D  jmp 0x336                               
L_0190:
  0190  cmp word ptr es:[bx + 4], 0x12          
  0195  jne 0x19a                               
  0197  jmp 0x336                               
L_019A:
  019A  mov dx, word ptr es:[bx + 8]            
  019E  mov ax, word ptr es:[bx + 6]            
  01A2  and ax, 0                               
  01A5  and dx, 0x2000                          
  01A9  or ax, dx                               
  01AB  jne 0x1b0                               
  01AD  jmp 0x336                               
L_01B0:
  01B0  mov word ptr [0x9844], 0                
  01B6  lea ax, [bp - 0x214]                    
  01BA  mov word ptr [0x9842], ss               
  01BE  mov word ptr [0x9840], ax               
  01C1  push 0xffff                             ; SEG Tab_Control_Enum
  01C4  push 0xffff                             ; Tab_Control_Enum
  01C7  push word ptr [0x8f68]                  
  01CB  lcall 0, 0xffff                         ; KERNEL.MakeProcInstance
  01D0  mov word ptr [bp - 0xa], dx             
  01D3  mov word ptr [bp - 0xc], ax             
  01D6  push word ptr [bp + 6]                  
  01D9  push dx                                 
  01DA  push ax                                 
  01DB  push 0                                  
  01DD  push 0                                  
  01DF  lcall 0, 0xffff                         ; USER.EnumChildWindows
  01E4  push word ptr [bp - 0xa]                
  01E7  push word ptr [bp - 0xc]                
  01EA  lcall 0, 0xffff                         ; KERNEL.FreeProcInstance
  01EF  mov word ptr [bp - 0xe], 0              
  01F4  lea ax, [bp - 0x214]                    
  01F8  mov word ptr [bp - 4], ax               
  01FB  jmp 0x32a                               
L_01FE:
  01FE  mov bx, word ptr [bp - 4]               
  0201  push word ptr ss:[bx]                   
  0204  push ss                                 
  0205  lea ax, [bp - 0x248]                    
  0209  push ax                                 
  020A  push 0x32                               
  020C  lcall 0, 0xffff                         ; USER.GetClassName
  0211  push ss                                 
  0212  lea ax, [bp - 0x248]                    
  0216  push ax                                 
  0217  push ds                                 
  0218  push 0x8438                             ; "Edit"
  021B  lcall 0, 0xffff                         ; USER.lstrcmp
  0220  or ax, ax                               
  0222  jne 0x227                               
  0224  jmp 0x323                               
L_0227:
  0227  push ss                                 
  0228  lea ax, [bp - 0x248]                    
  022C  push ax                                 
  022D  push ds                                 
  022E  push 0x843d                             ; "Static"
  0231  lcall 0, 0xffff                         ; USER.lstrcmp
  0236  or ax, ax                               
  0238  jne 0x241                               
  023A  mov word ptr [bp - 0x10], 1             
  023F  jmp 0x246                               
L_0241:
  0241  mov word ptr [bp - 0x10], 0             
L_0246:
  0246  mov bx, word ptr [bp - 4]               
  0249  push word ptr ss:[bx]                   
  024C  push ss                                 
  024D  lea ax, [bp - 0x248]                    
  0251  push ax                                 
  0252  push 0x32                               
  0254  lcall 0, 0xffff                         ; USER.GetWindowText
  0259  push ss                                 
  025A  lea ax, [bp - 0x248]                    
  025E  push ax                                 
  025F  lcall 0, 0xffff                         ; BC450RTL.#209
  0264  add sp, 4                               
  0267  push 0x26                               
  0269  push ss                                 
  026A  lea ax, [bp - 0x248]                    
  026E  push ax                                 
  026F  lcall 0, 0xffff                         ; rtl_strchr
  0274  add sp, 6                               
  0277  mov word ptr [bp - 6], dx               
  027A  mov word ptr [bp - 8], ax               
  027D  or ax, word ptr [bp - 6]                
  0280  jne 0x285                               
  0282  jmp 0x323                               
L_0285:
  0285  les bx, ptr [bp - 8]                    
  0288  mov al, byte ptr es:[bx + 1]            
  028C  cwde                                    
  028D  les bx, ptr [bp + 8]                    
  0290  cmp ax, word ptr es:[bx + 4]            
  0294  je 0x299                                
  0296  jmp 0x323                               
L_0299:
  0299  cmp word ptr [bp - 0x10], 0             
  029D  je 0x2a2                                
  029F  inc word ptr [bp - 0xe]                 
L_02A2:
  02A2  mov bx, word ptr [bp - 0xe]             
  02A5  add bx, bx                              
  02A7  lea ax, [bp - 0x214]                    
  02AB  add bx, ax                              
  02AD  mov ax, word ptr ss:[bx]                
  02B0  mov word ptr [bp - 0x12], ax            
  02B3  push ax                                 
  02B4  lcall 0, 0xffff                         ; USER.SetFocus
  02B9  push word ptr [bp - 0x12]               
  02BC  push ss                                 
  02BD  lea ax, [bp - 0x248]                    
  02C1  push ax                                 
  02C2  push 0x32                               
  02C4  lcall 0, 0xffff                         ; USER.GetClassName
  02C9  push ss                                 
  02CA  lea ax, [bp - 0x248]                    
  02CE  push ax                                 
  02CF  push ds                                 
  02D0  push 0x8438                             ; "Edit"
  02D3  lcall 0, 0xffff                         ; USER.lstrcmp
  02D8  or ax, ax                               
  02DA  jne 0x2ed                               
  02DC  push word ptr [bp - 0x12]               
  02DF  push 0x401                              
  02E2  push 0                                  
  02E4  push -1                                 
  02E6  push 0                                  
  02E8  lcall 0, 0xffff                         ; USER.SendMessage
L_02ED:
  02ED  push ss                                 
  02EE  lea ax, [bp - 0x248]                    
  02F2  push ax                                 
  02F3  push ds                                 
  02F4  push 0x8444                             ; "Button"
  02F7  lcall 0, 0xffff                         ; USER.lstrcmp
  02FC  or ax, ax                               
  02FE  jne 0x31e                               
  0300  push word ptr [bp - 0x12]               
  0303  push -0xc                               
  0305  lcall 0, 0xffff                         ; USER.GetWindowWord
  030A  mov word ptr [bp - 0x14], ax            
  030D  push word ptr [bp + 6]                  
  0310  push 0x111                              
  0313  push ax                                 
  0314  push 0                                  
  0316  push word ptr [bp - 0x12]               
  0319  lcall 0, 0xffff                         ; USER.SendMessage
L_031E:
  031E  mov ax, 1                               
  0321  jmp 0x338                               
L_0323:
  0323  add word ptr [bp - 4], 2                
  0327  inc word ptr [bp - 0xe]                 
L_032A:
  032A  mov ax, word ptr [bp - 0xe]             
  032D  cmp ax, word ptr [0x9844]               
  0331  jge 0x336                               
  0333  jmp 0x1fe                               
L_0336:
  0336  xor ax, ax                              
L_0338:
  0338  pop di                                  
  0339  pop si                                  
  033A  lea sp, [bp - 2]                        
  033D  pop ds                                  
  033E  pop bp                                  
  033F  dec bp                                  
  0340  retf                                    

;--- DlgPreProcessMessage (seg5:0341) ------------------------------
  0341  mov ax, ss                              
  0343  nop                                     
  0344  inc bp                                  
  0345  push bp                                 
  0346  mov bp, sp                              
  0348  push ds                                 
  0349  mov ds, ax                              
  034B  sub sp, 0xe                             
  034E  push si                                 
  034F  push di                                 
  0350  les bx, ptr [bp + 8]                    
  0353  cmp word ptr es:[bx + 2], 0x100         
  0359  je 0x35e                                
  035B  jmp 0x40b                               
L_035E:
  035E  cmp word ptr es:[bx + 4], 0x10          
  0363  jne 0x36e                               
  0365  mov word ptr [0x8432], 1                
  036B  jmp 0x423                               
L_036E:
  036E  les bx, ptr [bp + 8]                    
  0371  cmp word ptr es:[bx + 4], 9             
  0376  jne 0x393                               
  0378  push word ptr es:[bx]                   
  037B  lcall 0, 0xffff                         ; USER.GetParent
  0380  cmp ax, word ptr [bp + 6]               
  0383  jne 0x393                               
  0385  push word ptr [bp + 6]                  
  0388  push cs                                 
  0389  call 0x64                               ; "994 Borland Intl."
  038C  pop cx                                  
  038D  mov ax, 1                               
  0390  jmp 0x437                               
L_0393:
  0393  les bx, ptr [bp + 8]                    
  0396  cmp word ptr es:[bx + 4], 0xd           
  039B  jne 0x3f0                               
  039D  push word ptr es:[bx]                   
  03A0  lcall 0, 0xffff                         ; USER.GetParent
  03A5  cmp ax, word ptr [bp + 6]               
  03A8  jne 0x3f0                               
  03AA  les bx, ptr [bp + 8]                    
  03AD  mov ax, word ptr es:[bx]                
  03B0  mov word ptr [bp - 0xe], ax             
  03B3  push ax                                 
  03B4  push ss                                 
  03B5  lea ax, [bp - 0xc]                      
  03B8  push ax                                 
  03B9  push 0xa                                
  03BB  lcall 0, 0xffff                         ; USER.GetClassName
  03C0  push ss                                 
  03C1  lea ax, [bp - 0xc]                      
  03C4  push ax                                 
  03C5  push ds                                 
  03C6  push 0x8444                             ; "Button"
  03C9  lcall 0, 0xffff                         ; USER.lstrcmp
  03CE  or ax, ax                               
  03D0  jne 0x3f0                               
  03D2  push word ptr [bp - 0xe]                
  03D5  push -0xc                               
  03D7  lcall 0, 0xffff                         ; USER.GetWindowWord
  03DC  mov word ptr [bp - 0x10], ax            
  03DF  push word ptr [bp + 6]                  
  03E2  push 0x111                              
  03E5  push ax                                 
  03E6  push 0                                  
  03E8  push word ptr [bp - 0xe]                
  03EB  lcall 0, 0xffff                         ; USER.SendMessage
L_03F0:
  03F0  les bx, ptr [bp + 8]                    
  03F3  cmp word ptr es:[bx + 4], 0x1b          
  03F8  jne 0x40b                               
  03FA  push word ptr [bp + 6]                  
  03FD  push 0x111                              
  0400  push 2                                  
  0402  push 0                                  
  0404  push 0                                  
  0406  lcall 0, 0xffff                         ; USER.SendMessage
L_040B:
  040B  les bx, ptr [bp + 8]                    
  040E  cmp word ptr es:[bx + 2], 0x101         
  0414  jne 0x427                               
  0416  cmp word ptr es:[bx + 4], 0x10          
  041B  jne 0x427                               
  041D  mov word ptr [0x8432], 0                
L_0423:
  0423  xor ax, ax                              
  0425  jmp 0x437                               
L_0427:
  0427  push word ptr [bp + 0xa]                
  042A  push word ptr [bp + 8]                  
  042D  push word ptr [bp + 6]                  
  0430  push cs                                 
  0431  call 0x172                              
  0434  add sp, 6                               
L_0437:
  0437  pop di                                  
  0438  pop si                                  
  0439  lea sp, [bp - 2]                        
  043C  pop ds                                  
  043D  pop bp                                  
  043E  dec bp                                  
  043F  retf                                    

;--- PrefsSetMonthAndHour (seg5:0440) ------------------------------
  0440  mov ax, ss                              
  0442  nop                                     
  0443  inc bp                                  
  0444  push bp                                 
  0445  mov bp, sp                              
  0447  push ds                                 
  0448  mov ds, ax                              
  044A  sub sp, 0x18                            
  044D  push si                                 
  044E  push di                                 
  044F  push ss                                 
  0450  lea ax, [bp - 0xa]                      
  0453  push ax                                 
  0454  lcall 0, 0xffff                         ; rtl_dos_gettime
  0459  add sp, 4                               
  045C  push ss                                 
  045D  lea ax, [bp - 0x12]                     
  0460  push ax                                 
  0461  lcall 0, 0xffff                         ; rtl_dos_getdate
  0466  add sp, 4                               
  0469  mov dx, word ptr [bp - 8]               
  046C  mov ax, word ptr [bp - 0xa]             
  046F  mov word ptr [bp - 4], dx               
  0472  mov word ptr [bp - 6], ax               
  0475  mov dx, word ptr [bp - 0x10]            
  0478  mov ax, word ptr [bp - 0x12]            
  047B  mov word ptr [bp - 0xc], dx             
  047E  mov word ptr [bp - 0xe], ax             
  0481  mov al, byte ptr [bp + 6]               
  0484  mov byte ptr [bp - 0xb], al             
  0487  mov al, byte ptr [bp + 8]               
  048A  mov byte ptr [bp - 5], al               
  048D  push ss                                 
  048E  lea ax, [bp - 6]                        
  0491  push ax                                 
  0492  push ss                                 
  0493  lea ax, [bp - 0xe]                      
  0496  push ax                                 
  0497  lcall 0, 0xffff                         ; BC450RTL.#212
  049C  add sp, 8                               
  049F  mov word ptr [bp - 0x14], dx            
  04A2  mov word ptr [bp - 0x16], ax            
  04A5  push ss                                 
  04A6  lea ax, [bp - 0xa]                      
  04A9  push ax                                 
  04AA  push ss                                 
  04AB  lea ax, [bp - 0x12]                     
  04AE  push ax                                 
  04AF  lcall 0, 0xffff                         ; BC450RTL.#212
  04B4  add sp, 8                               
  04B7  mov word ptr [bp - 0x18], dx            
  04BA  mov word ptr [bp - 0x1a], ax            
  04BD  mov dx, word ptr [bp - 0x14]            
  04C0  mov ax, word ptr [bp - 0x16]            
  04C3  sub ax, word ptr [bp - 0x1a]            
  04C6  sbb dx, word ptr [bp - 0x18]            
  04C9  les bx, ptr [0x8f98]                    
  04CD  mov word ptr es:[bx + 6], dx            
  04D1  mov word ptr es:[bx + 4], ax            
  04D5  mov al, byte ptr [bp - 0xb]             
  04D8  cwde                                    
  04D9  les bx, ptr [0x8f94]                    
  04DD  cmp ax, word ptr es:[bx + 8]            
  04E1  jne 0x4f2                               
  04E3  push word ptr [0x8f96]                  
  04E7  push bx                                 
  04E8  mov bx, word ptr es:[bx + 2]            
  04EC  lcall [bx + 0x14]                       
  04EF  add sp, 4                               
L_04F2:
  04F2  mov word ptr [0x9830], 0                
  04F8  xor ax, ax                              
  04FA  pop di                                  
  04FB  pop si                                  
  04FC  lea sp, [bp - 2]                        
  04FF  pop ds                                  
  0500  pop bp                                  
  0501  dec bp                                  
  0502  retf                                    

;--- PrefsSetMonth (seg5:0503) ------------------------------
  0503  mov ax, ss                              
  0505  nop                                     
  0506  inc bp                                  
  0507  push bp                                 
  0508  mov bp, sp                              
  050A  push ds                                 
  050B  mov ds, ax                              
  050D  sub sp, 0x18                            
  0510  push si                                 
  0511  push di                                 
  0512  push ss                                 
  0513  lea ax, [bp - 0xa]                      
  0516  push ax                                 
  0517  lcall 0, 0xffff                         ; rtl_dos_gettime
  051C  add sp, 4                               
  051F  push ss                                 
  0520  lea ax, [bp - 0x12]                     
  0523  push ax                                 
  0524  lcall 0, 0xffff                         ; rtl_dos_getdate
  0529  add sp, 4                               
  052C  mov dx, word ptr [bp - 8]               
  052F  mov ax, word ptr [bp - 0xa]             
  0532  mov word ptr [bp - 4], dx               
  0535  mov word ptr [bp - 6], ax               
  0538  mov dx, word ptr [bp - 0x10]            
  053B  mov ax, word ptr [bp - 0x12]            
  053E  mov word ptr [bp - 0xc], dx             
  0541  mov word ptr [bp - 0xe], ax             
  0544  mov al, byte ptr [bp + 6]               
  0547  mov byte ptr [bp - 0xb], al             
  054A  push ss                                 
  054B  lea ax, [bp - 6]                        
  054E  push ax                                 
  054F  push ss                                 
  0550  lea ax, [bp - 0xe]                      
  0553  push ax                                 
  0554  lcall 0, 0xffff                         ; BC450RTL.#212
  0559  add sp, 8                               
  055C  mov word ptr [bp - 0x14], dx            
  055F  mov word ptr [bp - 0x16], ax            
  0562  push ss                                 
  0563  lea ax, [bp - 0xa]                      
  0566  push ax                                 
  0567  push ss                                 
  0568  lea ax, [bp - 0x12]                     
  056B  push ax                                 
  056C  lcall 0, 0xffff                         ; BC450RTL.#212
  0571  add sp, 8                               
  0574  mov word ptr [bp - 0x18], dx            
  0577  mov word ptr [bp - 0x1a], ax            
  057A  mov dx, word ptr [bp - 0x14]            
  057D  mov ax, word ptr [bp - 0x16]            
  0580  sub ax, word ptr [bp - 0x1a]            
  0583  sbb dx, word ptr [bp - 0x18]            
  0586  les bx, ptr [0x8f98]                    
  058A  mov word ptr es:[bx + 6], dx            
  058E  mov word ptr es:[bx + 4], ax            
  0592  mov al, byte ptr [bp - 0xb]             
  0595  cwde                                    
  0596  les bx, ptr [0x8f94]                    
  059A  cmp ax, word ptr es:[bx + 8]            
  059E  jne 0x5af                               
  05A0  push word ptr [0x8f96]                  
  05A4  push bx                                 
  05A5  mov bx, word ptr es:[bx + 2]            
  05A9  lcall [bx + 0x14]                       
  05AC  add sp, 4                               
L_05AF:
  05AF  mov word ptr [0x9830], 0                
  05B5  xor ax, ax                              
  05B7  pop di                                  
  05B8  pop si                                  
  05B9  lea sp, [bp - 2]                        
  05BC  pop ds                                  
  05BD  pop bp                                  
  05BE  dec bp                                  
  05BF  retf                                    

;--- PrefsRestoreSavedTime (seg5:05C0) ------------------------------
  05C0  mov ax, ss                              
  05C2  nop                                     
  05C3  inc bp                                  
  05C4  push bp                                 
  05C5  mov bp, sp                              
  05C7  push ds                                 
  05C8  mov ds, ax                              
  05CA  sub sp, 0x18                            
  05CD  push si                                 
  05CE  push di                                 
  05CF  push ss                                 
  05D0  lea ax, [bp - 0xa]                      
  05D3  push ax                                 
  05D4  lcall 0, 0xffff                         ; rtl_dos_gettime
  05D9  add sp, 4                               
  05DC  push ss                                 
  05DD  lea ax, [bp - 0x12]                     
  05E0  push ax                                 
  05E1  lcall 0, 0xffff                         ; rtl_dos_getdate
  05E6  add sp, 4                               
  05E9  mov dx, word ptr [bp - 8]               
  05EC  mov ax, word ptr [bp - 0xa]             
  05EF  mov word ptr [bp - 4], dx               
  05F2  mov word ptr [bp - 6], ax               
  05F5  mov dx, word ptr [bp - 0x10]            
  05F8  mov ax, word ptr [bp - 0x12]            
  05FB  mov word ptr [bp - 0xc], dx             
  05FE  mov word ptr [bp - 0xe], ax             
  0601  mov al, byte ptr [0x9834]               
  0604  mov byte ptr [bp - 5], al               
  0607  mov al, byte ptr [0x9836]               
  060A  mov byte ptr [bp - 6], al               
  060D  mov al, byte ptr [0x9838]               
  0610  mov byte ptr [bp - 3], al               
  0613  mov al, byte ptr [0x983a]               
  0616  mov byte ptr [bp - 0xb], al             
  0619  mov al, byte ptr [0x983c]               
  061C  mov byte ptr [bp - 0xc], al             
  061F  mov word ptr [0x9830], 1                
  0625  push ss                                 
  0626  lea ax, [bp - 6]                        
  0629  push ax                                 
  062A  push ss                                 
  062B  lea ax, [bp - 0xe]                      
  062E  push ax                                 
  062F  lcall 0, 0xffff                         ; BC450RTL.#212
  0634  add sp, 8                               
  0637  mov word ptr [bp - 0x14], dx            
  063A  mov word ptr [bp - 0x16], ax            
  063D  push ss                                 
  063E  lea ax, [bp - 0xa]                      
  0641  push ax                                 
  0642  push ss                                 
  0643  lea ax, [bp - 0x12]                     
  0646  push ax                                 
  0647  lcall 0, 0xffff                         ; BC450RTL.#212
  064C  add sp, 8                               
  064F  mov word ptr [bp - 0x18], dx            
  0652  mov word ptr [bp - 0x1a], ax            
  0655  mov dx, word ptr [bp - 0x14]            
  0658  mov ax, word ptr [bp - 0x16]            
  065B  sub ax, word ptr [bp - 0x1a]            
  065E  sbb dx, word ptr [bp - 0x18]            
  0661  les bx, ptr [0x8f98]                    
  0665  mov word ptr es:[bx + 6], dx            
  0669  mov word ptr es:[bx + 4], ax            
  066D  mov al, byte ptr [bp - 0xb]             
  0670  cwde                                    
  0671  les bx, ptr [0x8f94]                    
  0675  cmp ax, word ptr es:[bx + 8]            
  0679  jne 0x68a                               
  067B  push word ptr [0x8f96]                  
  067F  push bx                                 
  0680  mov bx, word ptr es:[bx + 2]            
  0684  lcall [bx + 0x14]                       
  0687  add sp, 4                               
L_068A:
  068A  mov word ptr [0x9830], 0                
  0690  xor ax, ax                              
  0692  pop di                                  
  0693  pop si                                  
  0694  lea sp, [bp - 2]                        
  0697  pop ds                                  
  0698  pop bp                                  
  0699  dec bp                                  
  069A  retf                                    

;--- TimeDlgProc (seg5:069B) ------------------------------
  069B  mov ax, ss                              
  069D  nop                                     
  069E  inc bp                                  
  069F  push bp                                 
  06A0  mov bp, sp                              
  06A2  push ds                                 
  06A3  mov ds, ax                              
  06A5  sub sp, 0x18                            
  06A8  push si                                 
  06A9  push di                                 
  06AA  mov ax, word ptr [bp + 0xc]             
  06AD  mov word ptr [bp - 4], ax               
  06B0  mov cx, 5                               
  06B3  mov bx, 0x1252                          
L_06B6:
  06B6  mov ax, word ptr cs:[bx]                
  06B9  cmp ax, word ptr [bp - 4]               
  06BC  je 0x6c6                                
  06BE  add bx, 2                               
  06C1  loop 0x6b6                              
  06C3  jmp 0x11e6                              
L_06C6:
  06C6  jmp word ptr cs:[bx + 0xa]              
  06CA  lcall 0, 0xffff                         ; USER.ReleaseCapture
  06CF  mov word ptr [0x982e], ds               
  06D3  mov word ptr [0x982c], 0x9846           
  06D9  mov word ptr [0x8a], 1                  
  06DF  mov word ptr [0x9832], 1                
  06E5  push ds                                 
  06E6  push 0x9838                             
  06E9  push ds                                 
  06EA  push 0x9836                             
  06ED  push ds                                 
  06EE  push 0x9834                             
  06F1  push word ptr [0x8f9a]                  
  06F5  push word ptr [0x8f98]                  
  06F9  lcall 0, 0xffff                         ; SceneTimeOfDay
  06FE  add sp, 4                               
  0701  push dx                                 
  0702  push ax                                 
  0703  lcall 0, 0xffff                         ; SplitSeconds
  0708  add sp, 0x10                            
  070B  cmp word ptr [0x9834], 0xb              
  0710  jle 0x718                               
  0712  mov word ptr [0x8436], 1                
L_0718:
  0718  cmp word ptr [0x8436], 1                
  071D  jne 0x734                               
  071F  push word ptr [bp + 0xe]                
  0722  push 0x6a                               ; "rland Intl."
  0724  push 0x401                              
  0727  push word ptr [0x8436]                  
  072B  push 0                                  
  072D  push 0                                  
  072F  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
L_0734:
  0734  mov word ptr [0x9832], 0                
  073A  push word ptr [0x8f9a]                  
  073E  push word ptr [0x8f98]                  
  0742  lcall 0, 0xffff                         ; SceneDayOfMonth
  0747  add sp, 4                               
  074A  mov word ptr [0x983c], ax               
  074D  push word ptr [0x8f9a]                  
  0751  push word ptr [0x8f98]                  
  0755  lcall 0, 0xffff                         ; SceneMonth
  075A  add sp, 4                               
  075D  mov word ptr [0x983a], ax               
  0760  push word ptr [0x8f9a]                  
  0764  push word ptr [0x8f98]                  
  0768  lcall 0, 0xffff                         ; SceneYear
  076D  add sp, 4                               
  0770  mov word ptr [0x983e], ax               
  0773  mov word ptr [0x982e], ds               
  0777  mov word ptr [0x982c], 0x980a           
  077D  push word ptr [bp + 0xe]                
  0780  lcall 0, 0xffff                         ; USER.GetParent
  0785  push ax                                 
  0786  push -6                                 
  0788  lcall 0, 0xffff                         ; USER.GetWindowWord
  078D  mov dx, ax                              
  078F  push ax                                 
  0790  push word ptr [0x983a]                  
  0794  push ds                                 
  0795  push 0x980a                             
  0798  push 0xa                                
  079A  lcall 0, 0xffff                         ; USER.LoadString
  079F  push word ptr [bp + 0xe]                
  07A2  push 0x87                               
  07A5  lcall 0, 0xffff                         ; USER.GetDlgItem
  07AA  push ax                                 
  07AB  push word ptr [0x982e]                  
  07AF  push word ptr [0x982c]                  
  07B3  lcall 0, 0xffff                         ; USER.SetWindowText
  07B8  push word ptr [bp + 0xe]                
  07BB  push word ptr [0x8434]                  
  07BF  push 0x3e8                              
  07C2  push 0                                  
  07C4  push 0                                  
  07C6  lcall 0, 0xffff                         ; USER.SetTimer
  07CB  mov word ptr [0x8434], ax               
  07CE  mov word ptr [0x8430], 0x1f             
  07D4  cmp word ptr [0x983a], 2                
  07D9  jne 0x7e1                               
  07DB  mov word ptr [0x8430], 0x1c             
L_07E1:
  07E1  cmp word ptr [0x983a], 4                
  07E6  je 0x7fd                                
  07E8  cmp word ptr [0x983a], 6                
  07ED  je 0x7fd                                
  07EF  cmp word ptr [0x983a], 9                
  07F4  je 0x7fd                                
  07F6  cmp word ptr [0x983a], 0xb              
  07FB  jne 0x803                               
L_07FD:
  07FD  mov word ptr [0x8430], 0x1e             
L_0803:
  0803  push word ptr [bp + 0xe]                
  0806  push 0x6c                               ; "and Intl."
  0808  lcall 0, 0xffff                         ; USER.GetDlgItem
  080D  push ax                                 
  080E  push 2                                  
  0810  push 0                                  
  0812  mov ax, word ptr [0x8430]               
  0815  dec ax                                  
  0816  push ax                                 
  0817  push 0                                  
  0819  lcall 0, 0xffff                         ; USER.SetScrollRange
  081E  push word ptr [bp + 0xe]                
  0821  push 0x6c                               ; "and Intl."
  0823  lcall 0, 0xffff                         ; USER.GetDlgItem
  0828  push ax                                 
  0829  push 2                                  
  082B  mov ax, word ptr [0x983c]               
  082E  dec ax                                  
  082F  push ax                                 
  0830  push 1                                  
  0832  lcall 0, 0xffff                         ; USER.SetScrollPos
  0837  push word ptr [bp + 0xe]                
  083A  push 0xe6                               
  083D  lcall 0, 0xffff                         ; USER.GetDlgItem
  0842  push ax                                 
  0843  push 0xa                                
  0845  push word ptr [0x982e]                  
  0849  push word ptr [0x982c]                  
  084D  push word ptr [0x983c]                  
  0851  lcall 0, 0xffff                         ; BC450RTL.#130
  0856  add sp, 8                               
  0859  push dx                                 
  085A  push ax                                 
  085B  lcall 0, 0xffff                         ; USER.SetWindowText
  0860  push word ptr [bp + 0xe]                
  0863  push 0x6d                               ; "nd Intl."
  0865  lcall 0, 0xffff                         ; USER.GetDlgItem
  086A  push ax                                 
  086B  push 2                                  
  086D  push 0                                  
  086F  push 0xb                                
  0871  push 0                                  
  0873  lcall 0, 0xffff                         ; USER.SetScrollRange
  0878  cmp word ptr [0x8436], 1                
  087D  je 0x8b3                                
  087F  push word ptr [bp + 0xe]                
  0882  push 0x6d                               ; "nd Intl."
  0884  lcall 0, 0xffff                         ; USER.GetDlgItem
  0889  push ax                                 
  088A  push 2                                  
  088C  mov ax, word ptr [0x9834]               
  088F  dec ax                                  
  0890  push ax                                 
  0891  push 1                                  
  0893  lcall 0, 0xffff                         ; USER.SetScrollPos
  0898  push word ptr [bp + 0xe]                
  089B  push 0x72                               ; "tl."
  089D  lcall 0, 0xffff                         ; USER.GetDlgItem
  08A2  push ax                                 
  08A3  push 0xa                                
  08A5  push word ptr [0x982e]                  
  08A9  push word ptr [0x982c]                  
  08AD  push word ptr [0x9834]                  
  08B1  jmp 0x8ea                               
L_08B3:
  08B3  push word ptr [bp + 0xe]                
  08B6  push 0x6d                               ; "nd Intl."
  08B8  lcall 0, 0xffff                         ; USER.GetDlgItem
  08BD  push ax                                 
  08BE  push 2                                  
  08C0  mov ax, word ptr [0x9834]               
  08C3  add ax, 0xfff3                          
  08C6  push ax                                 
  08C7  push 1                                  
  08C9  lcall 0, 0xffff                         ; USER.SetScrollPos
  08CE  push word ptr [bp + 0xe]                
  08D1  push 0x72                               ; "tl."
  08D3  lcall 0, 0xffff                         ; USER.GetDlgItem
  08D8  push ax                                 
  08D9  push 0xa                                
  08DB  push word ptr [0x982e]                  
  08DF  push word ptr [0x982c]                  
  08E3  mov ax, word ptr [0x9834]               
  08E6  add ax, 0xfff4                          
  08E9  push ax                                 
L_08EA:
  08EA  lcall 0, 0xffff                         ; BC450RTL.#130
  08EF  add sp, 8                               
  08F2  push dx                                 
  08F3  push ax                                 
  08F4  lcall 0, 0xffff                         ; USER.SetWindowText
  08F9  push word ptr [bp + 0xe]                
  08FC  push 0xfa                               
  08FF  lcall 0, 0xffff                         ; USER.GetDlgItem
  0904  push ax                                 
  0905  push 2                                  
  0907  push 0                                  
  0909  push 0x3b                               
  090B  push 0                                  
  090D  lcall 0, 0xffff                         ; USER.SetScrollRange
  0912  push word ptr [bp + 0xe]                
  0915  push 0xfa                               
  0918  lcall 0, 0xffff                         ; USER.GetDlgItem
  091D  push ax                                 
  091E  push 2                                  
  0920  push word ptr [0x9836]                  
  0924  push 1                                  
  0926  lcall 0, 0xffff                         ; USER.SetScrollPos
  092B  push word ptr [bp + 0xe]                
  092E  push 0x73                               
  0930  lcall 0, 0xffff                         ; USER.GetDlgItem
  0935  push ax                                 
  0936  push 0xa                                
  0938  push word ptr [0x982e]                  
  093C  push word ptr [0x982c]                  
  0940  push word ptr [0x9836]                  
  0944  lcall 0, 0xffff                         ; BC450RTL.#130
  0949  add sp, 8                               
  094C  push dx                                 
  094D  push ax                                 
  094E  lcall 0, 0xffff                         ; USER.SetWindowText
  0953  mov word ptr [0x9830], 0                
  0959  jmp 0x11ea                              
  095C  cmp word ptr [0x9830], 0                
  0961  je 0x966                                
  0963  jmp 0x11ea                              
L_0966:
  0966  mov ax, word ptr [bp + 0xa]             
  0969  cmp ax, word ptr [0x8434]               
  096D  je 0x972                                
  096F  jmp 0x11ea                              
L_0972:
  0972  cmp ax, word ptr [0x8434]               
  0976  je 0x97b                                
  0978  jmp 0x11ea                              
L_097B:
  097B  push ds                                 
  097C  push 0x97f2                             
  097F  push word ptr [0x8f9a]                  
  0983  push word ptr [0x8f98]                  
  0987  lcall 0, 0xffff                         ; FormatRealTimeOfDay
  098C  add sp, 8                               
  098F  push ds                                 
  0990  push 0x97fe                             
  0993  push word ptr [0x8f9a]                  
  0997  push word ptr [0x8f98]                  
  099B  lcall 0, 0xffff                         ; FormatSceneTimeOfDay
  09A0  add sp, 8                               
  09A3  mov ax, ds                              
  09A5  mov si, 0x9814                          
  09A8  push ds                                 
  09A9  pop es                                  
  09AA  mov di, 0x97f2                          
  09AD  mov dx, 5                               
  09B0  cld                                     
  09B1  push ax                                 
  09B2  xor ax, ax                              
  09B4  mov cx, 0xffff                          
  09B7  repne scasb al, byte ptr es:[di]        
  09B9  not cx                                  
  09BB  sub di, cx                              
  09BD  mov ax, ds                              
  09BF  pop ds                                  
  09C0  push ax                                 
  09C1  xchg di, si                             
  09C3  mov bx, ds                              
  09C5  mov ax, es                              
  09C7  mov ds, ax                              
  09C9  mov es, bx                              
  09CB  sub dx, cx                              
  09CD  jae 0x9d3                               
  09CF  add cx, dx                              
  09D1  xor dx, dx                              
L_09D3:
  09D3  shr cx, 1                               
  09D5  rep movsw word ptr es:[di], word ptr [si]
  09D7  adc cx, cx                              
  09D9  rep movsb byte ptr es:[di], byte ptr [si]
  09DB  mov cx, dx                              
  09DD  xor ax, ax                              
  09DF  rep stosb byte ptr es:[di], al          
  09E1  pop ds                                  
  09E2  mov ax, ds                              
  09E4  mov si, 0x9820                          
  09E7  push ds                                 
  09E8  pop es                                  
  09E9  mov di, 0x97fe                          
  09EC  mov dx, 5                               
  09EF  cld                                     
  09F0  push ax                                 
  09F1  xor ax, ax                              
  09F3  mov cx, 0xffff                          
  09F6  repne scasb al, byte ptr es:[di]        
  09F8  not cx                                  
  09FA  sub di, cx                              
  09FC  mov ax, ds                              
  09FE  pop ds                                  
  09FF  push ax                                 
  0A00  xchg di, si                             
  0A02  mov bx, ds                              
  0A04  mov ax, es                              
  0A06  mov ds, ax                              
  0A08  mov es, bx                              
  0A0A  sub dx, cx                              
  0A0C  jae 0xa12                               
  0A0E  add cx, dx                              
  0A10  xor dx, dx                              
L_0A12:
  0A12  shr cx, 1                               
  0A14  rep movsw word ptr es:[di], word ptr [si]
  0A16  adc cx, cx                              
  0A18  rep movsb byte ptr es:[di], byte ptr [si]
  0A1A  mov cx, dx                              
  0A1C  xor ax, ax                              
  0A1E  rep stosb byte ptr es:[di], al          
  0A20  pop ds                                  
  0A21  push ds                                 
  0A22  pop es                                  
  0A23  mov di, 0x9814                          
  0A26  mov si, 0x844b                          
  0A29  cld                                     
  0A2A  mov cx, 0xffff                          
  0A2D  xor ax, ax                              
  0A2F  repne scasb al, byte ptr es:[di]        
  0A31  dec di                                  
  0A32  mov cx, 1                               
  0A35  rep movsb byte ptr es:[di], byte ptr [si]
  0A37  mov di, 0x9820                          
  0A3A  mov si, 0x844a                          
  0A3D  cld                                     
  0A3E  mov cx, 0xffff                          
  0A41  repne scasb al, byte ptr es:[di]        
  0A43  dec di                                  
  0A44  mov cx, 1                               
  0A47  rep movsb byte ptr es:[di], byte ptr [si]
  0A49  push word ptr [bp + 0xe]                
  0A4C  push 0xc6                               
  0A4F  lcall 0, 0xffff                         ; USER.GetDlgItem
  0A54  push ax                                 
  0A55  push ds                                 
  0A56  push 0x9814                             
  0A59  lcall 0, 0xffff                         ; USER.SetWindowText
  0A5E  push word ptr [bp + 0xe]                
  0A61  push 0xc7                               
  0A64  lcall 0, 0xffff                         ; USER.GetDlgItem
  0A69  push ax                                 
  0A6A  push ds                                 
  0A6B  push 0x9820                             
  0A6E  jmp 0x1161                              
  0A71  mov dx, word ptr [bp + 8]               
  0A74  mov word ptr [bp - 0x14], dx            
  0A77  push dx                                 
  0A78  lcall 0, 0xffff                         ; USER.GetDlgCtrlID
  0A7D  mov word ptr [bp - 0x16], ax            
  0A80  cmp ax, 0x6c                            ; "and Intl."
  0A83  je 0xa91                                
  0A85  cmp ax, 0x6d                            ; "nd Intl."
  0A88  je 0xa99                                
  0A8A  cmp ax, 0xfa                            
  0A8D  je 0xaa0                                
  0A8F  jmp 0xaa5                               
L_0A91:
  0A91  mov ax, word ptr [0x8430]               
  0A94  mov word ptr [bp - 8], ax               
  0A97  jmp 0xaa5                               
L_0A99:
  0A99  mov word ptr [bp - 8], 0xb              
  0A9E  jmp 0xaa5                               
L_0AA0:
  0AA0  mov word ptr [bp - 8], 0x3b             
L_0AA5:
  0AA5  push word ptr [bp - 0x14]               
  0AA8  push 2                                  
  0AAA  lcall 0, 0xffff                         ; USER.GetScrollPos
  0AAF  mov word ptr [bp - 0x1a], ax            
  0AB2  mov word ptr [bp - 0x18], ax            
  0AB5  mov bx, word ptr [bp + 0xa]             
  0AB8  cmp bx, 8                               
  0ABB  jbe 0xac0                               
  0ABD  jmp 0xb43                               
L_0AC0:
  0AC0  add bx, bx                              
  0AC2  jmp word ptr cs:[bx + 0x1240]           
  0AC7  mov word ptr [bp - 0x1a], 0             
  0ACC  jmp 0xb43                               
  0ACE  mov ax, word ptr [bp - 0x1a]            
  0AD1  dec ax                                  
  0AD2  cmp ax, 0xffff                          
  0AD5  jle 0xb43                               
  0AD7  dec word ptr [bp - 0x1a]                
  0ADA  jmp 0xb43                               
  0ADC  mov ax, word ptr [bp - 0x16]            
  0ADF  cmp ax, 0x6c                            ; "and Intl."
  0AE2  je 0xaf0                                
  0AE4  cmp ax, 0x6d                            ; "nd Intl."
  0AE7  je 0xafb                                
  0AE9  cmp ax, 0xfa                            
  0AEC  je 0xb06                                
  0AEE  jmp 0xb43                               
L_0AF0:
  0AF0  mov ax, word ptr [bp - 0x1a]            
  0AF3  inc ax                                  
  0AF4  cmp ax, word ptr [bp - 8]               
  0AF7  jge 0xb43                               
  0AF9  jmp 0xb0f                               
L_0AFB:
  0AFB  mov ax, word ptr [bp - 0x1a]            
  0AFE  inc ax                                  
  0AFF  cmp ax, 0xc                             
  0B02  jge 0xb43                               
  0B04  jmp 0xb0f                               
L_0B06:
  0B06  mov ax, word ptr [bp - 0x1a]            
  0B09  inc ax                                  
  0B0A  cmp ax, 0x3c                            
  0B0D  jge 0xb43                               
L_0B0F:
  0B0F  inc word ptr [bp - 0x1a]                
  0B12  jmp 0xb43                               
  0B14  mov ax, word ptr [bp - 0x1a]            
  0B17  cdq                                     
  0B18  sub ax, dx                              
  0B1A  sar ax, 1                               
  0B1C  mov dx, word ptr [bp - 0x1a]            
  0B1F  sub dx, ax                              
  0B21  mov word ptr [bp - 0x1a], dx            
  0B24  jmp 0xb43                               
  0B26  mov ax, word ptr [bp - 8]               
  0B29  sub ax, word ptr [bp - 0x1a]            
  0B2C  cdq                                     
  0B2D  sub ax, dx                              
  0B2F  sar ax, 1                               
  0B31  add ax, word ptr [bp - 0x1a]            
L_0B34:
  0B34  mov word ptr [bp - 0x1a], ax            
  0B37  jmp 0xb43                               
  0B39  mov ax, word ptr [bp - 8]               
  0B3C  jmp 0xb34                               
  0B3E  mov ax, word ptr [bp + 6]               
  0B41  jmp 0xb34                               
L_0B43:
  0B43  mov ax, word ptr [bp - 0x1a]            
  0B46  cmp ax, word ptr [bp - 0x18]            
  0B49  je 0xbc3                                
  0B4B  push word ptr [bp - 0x14]               
  0B4E  push 2                                  
  0B50  push ax                                 
  0B51  push 1                                  
  0B53  lcall 0, 0xffff                         ; USER.SetScrollPos
  0B58  mov ax, word ptr [bp - 0x16]            
  0B5B  cmp ax, 0x6c                            ; "and Intl."
  0B5E  je 0xb6c                                
  0B60  cmp ax, 0x6d                            ; "nd Intl."
  0B63  je 0xb75                                
  0B65  cmp ax, 0xfa                            
  0B68  je 0xb8c                                
  0B6A  jmp 0xbc3                               
L_0B6C:
  0B6C  mov ax, word ptr [bp - 0x1a]            
  0B6F  inc ax                                  
  0B70  mov word ptr [0x983c], ax               
  0B73  jmp 0xbbf                               
L_0B75:
  0B75  cmp word ptr [0x8436], 1                
  0B7A  je 0xb81                                
  0B7C  mov ax, word ptr [bp - 0x1a]            
  0B7F  jmp 0xb87                               
L_0B81:
  0B81  mov ax, word ptr [bp - 0x1a]            
  0B84  add ax, 0xc                             
L_0B87:
  0B87  mov word ptr [0x9834], ax               
  0B8A  jmp 0xbbf                               
L_0B8C:
  0B8C  mov ax, word ptr [bp - 0x1a]            
  0B8F  mov word ptr [0x9836], ax               
  0B92  cmp word ptr [0x9834], 0xc              
  0B97  jge 0xba8                               
  0B99  cmp word ptr [0x8436], 1                
  0B9E  jne 0xba8                               
  0BA0  mov ax, word ptr [0x9834]               
  0BA3  add ax, 0xc                             
  0BA6  jmp 0xbbc                               
L_0BA8:
  0BA8  cmp word ptr [0x9834], 0xc              
  0BAD  jle 0xbbf                               
  0BAF  cmp word ptr [0x8436], 0                
  0BB4  jne 0xbbf                               
  0BB6  mov ax, word ptr [0x9834]               
  0BB9  add ax, 0xfff4                          
L_0BBC:
  0BBC  mov word ptr [0x9834], ax               
L_0BBF:
  0BBF  push cs                                 
  0BC0  call 0x5c0                              
L_0BC3:
  0BC3  mov ax, word ptr [bp - 0x16]            
  0BC6  cmp ax, 0x6c                            ; "and Intl."
  0BC9  je 0xbd8                                
  0BCB  cmp ax, 0x6d                            ; "nd Intl."
  0BCE  je 0xc03                                
  0BD0  cmp ax, 0xfa                            
  0BD3  je 0xc3a                                
  0BD5  jmp 0x11ea                              
L_0BD8:
  0BD8  mov ax, word ptr [0x983c]               
  0BDB  cmp ax, word ptr [0x8430]               
  0BDF  jge 0xbe8                               
  0BE1  mov ax, word ptr [bp - 0x1a]            
  0BE4  inc ax                                  
  0BE5  mov word ptr [0x983c], ax               
L_0BE8:
  0BE8  push 0xa                                
  0BEA  push ss                                 
  0BEB  lea ax, [bp - 0x12]                     
  0BEE  push ax                                 
  0BEF  push word ptr [0x983c]                  
  0BF3  lcall 0, 0xffff                         ; BC450RTL.#130
  0BF8  add sp, 8                               
  0BFB  push word ptr [bp + 0xe]                
  0BFE  push 0xe6                               
  0C01  jmp 0xc58                               
L_0C03:
  0C03  mov ax, word ptr [bp - 0x1a]            
  0C06  mov word ptr [0x9834], ax               
  0C09  push 0xa                                
  0C0B  push ss                                 
  0C0C  lea ax, [bp - 0x12]                     
  0C0F  push ax                                 
  0C10  push word ptr [bp - 0x1a]               
  0C13  lcall 0, 0xffff                         ; BC450RTL.#130
  0C18  add sp, 8                               
  0C1B  cmp word ptr [0x9834], 0                
  0C20  jne 0xc33                               
  0C22  push 0xa                                
  0C24  push ss                                 
  0C25  lea ax, [bp - 0x12]                     
  0C28  push ax                                 
  0C29  push 0xc                                
  0C2B  lcall 0, 0xffff                         ; BC450RTL.#130
  0C30  add sp, 8                               
L_0C33:
  0C33  push word ptr [bp + 0xe]                
  0C36  push 0x72                               ; "tl."
  0C38  jmp 0xc58                               
L_0C3A:
  0C3A  mov ax, word ptr [bp - 0x1a]            
  0C3D  mov word ptr [0x9836], ax               
  0C40  push 0xa                                
  0C42  push ss                                 
  0C43  lea ax, [bp - 0x12]                     
  0C46  push ax                                 
  0C47  push word ptr [0x9836]                  
  0C4B  lcall 0, 0xffff                         ; BC450RTL.#130
  0C50  add sp, 8                               
  0C53  push word ptr [bp + 0xe]                
  0C56  push 0x73                               
L_0C58:
  0C58  push ss                                 
  0C59  lea ax, [bp - 0x12]                     
  0C5C  push ax                                 
  0C5D  lcall 0, 0xffff                         ; USER.SetDlgItemText
  0C62  jmp 0xe0a                               
  0C65  push ds                                 
  0C66  push 0x8ed2                             
  0C69  lcall 0, 0xffff                         ; USER.ClipCursor
  0C6E  jmp 0x11ea                              
  0C71  mov ax, word ptr [bp + 0xa]             
  0C74  mov word ptr [bp - 6], ax               
  0C77  mov cx, 0x12                            
  0C7A  mov bx, 0x11f8                          
L_0C7D:
  0C7D  mov ax, word ptr cs:[bx]                
  0C80  cmp ax, word ptr [bp - 6]               
  0C83  je 0xc8d                                
  0C85  add bx, 2                               
  0C88  loop 0xc7d                              
  0C8A  jmp 0x11ea                              
L_0C8D:
  0C8D  jmp word ptr cs:[bx + 0x24]             
  0C91  cmp word ptr [0x9832], 0                
  0C96  je 0xc9b                                
  0C98  jmp 0x11ea                              
L_0C9B:
  0C9B  mov ax, word ptr [0x8436]               
  0C9E  neg ax                                  
  0CA0  sbb ax, ax                              
  0CA2  inc ax                                  
  0CA3  mov word ptr [0x8436], ax               
  0CA6  cmp word ptr [0x9834], 0xc              
  0CAB  jge 0xcbc                               
  0CAD  cmp word ptr [0x8436], 1                
  0CB2  jne 0xcbc                               
  0CB4  mov ax, word ptr [0x9834]               
  0CB7  add ax, 0xc                             
  0CBA  jmp 0xcd0                               
L_0CBC:
  0CBC  cmp word ptr [0x9834], 0xc              
  0CC1  jle 0xcd3                               
  0CC3  cmp word ptr [0x8436], 0                
  0CC8  jne 0xcd3                               
  0CCA  mov ax, word ptr [0x9834]               
  0CCD  add ax, 0xfff4                          
L_0CD0:
  0CD0  mov word ptr [0x9834], ax               
L_0CD3:
  0CD3  push cs                                 
  0CD4  call 0x5c0                              
  0CD7  push word ptr [bp + 0xe]                
  0CDA  push 0x6a                               ; "rland Intl."
  0CDC  push 0x401                              
  0CDF  push word ptr [0x8436]                  
  0CE3  push 0                                  
  0CE5  push 0                                  
  0CE7  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  0CEC  jmp 0x11ea                              
  0CEF  push word ptr [0x8f68]                  
  0CF3  push 0                                  
  0CF5  push 6                                  
  0CF7  push word ptr [bp + 0xe]                
  0CFA  push word ptr [0x8f7a]                  
  0CFE  push word ptr [0x8f78]                  
  0D02  push word ptr [0x8f96]                  
  0D06  push word ptr [0x8f94]                  
  0D0A  lcall 0, 0xffff                         ; BWCC.#3
  0D0F  jmp 0x11ea                              
  0D12  push word ptr [0x8f68]                  
  0D16  push 0                                  
  0D18  push 5                                  
  0D1A  push word ptr [0x8fa0]                  
  0D1E  push word ptr [0x8f76]                  
  0D22  push word ptr [0x8f74]                  
  0D26  push word ptr [0x8f96]                  
  0D2A  push word ptr [0x8f94]                  
  0D2E  lcall 0, 0xffff                         ; BWCC.#3
  0D33  jmp 0x11ea                              
  0D36  push word ptr [bp + 0xe]                
  0D39  push 1                                  
  0D3B  lcall 0, 0xffff                         ; USER.EndDialog
  0D40  mov word ptr [0x8a], 0                  
  0D46  mov word ptr [0x84], 1                  
  0D4C  lcall 0, 0xffff                         ; ParkCursorOffScreen
  0D51  mov word ptr [0x8c], 0                  
  0D57  lcall 0, 0xffff                         ; ParkCursorOffScreen
  0D5C  push word ptr [bp + 0xe]                
  0D5F  lcall 0, 0xffff                         ; USER.GetParent
  0D64  push ax                                 
  0D65  push 0x401                              
  0D68  push 0                                  
  0D6A  push 0                                  
  0D6C  push 0                                  
  0D6E  lcall 0, 0xffff                         ; USER.PostMessage
  0D73  push word ptr [0x8fa0]                  
  0D77  lcall 0, 0xffff                         ; USER.SetCapture
  0D7C  lcall 0, 0xffff                         ; ParkCursorOffScreen
  0D81  jmp 0x11ea                              
  0D84  mov word ptr [0x983a], 1                
  0D8A  push cs                                 
  0D8B  call 0x5c0                              
  0D8E  mov word ptr [0x982e], ds               
  0D92  mov word ptr [0x982c], 0x980a           
  0D98  push word ptr [bp + 0xe]                
  0D9B  lcall 0, 0xffff                         ; USER.GetParent
  0DA0  push ax                                 
  0DA1  push -6                                 
  0DA3  lcall 0, 0xffff                         ; USER.GetWindowWord
  0DA8  mov dx, ax                              
  0DAA  push ax                                 
  0DAB  push word ptr [0x983a]                  
  0DAF  push ds                                 
  0DB0  push 0x980a                             
  0DB3  push 0xa                                
  0DB5  lcall 0, 0xffff                         ; USER.LoadString
  0DBA  push word ptr [bp + 0xe]                
  0DBD  push 0x87                               
  0DC0  lcall 0, 0xffff                         ; USER.GetDlgItem
  0DC5  push ax                                 
  0DC6  push word ptr [0x982e]                  
  0DCA  push word ptr [0x982c]                  
  0DCE  lcall 0, 0xffff                         ; USER.SetWindowText
  0DD3  push word ptr [bp + 0xe]                
  0DD6  push 0x6c                               ; "and Intl."
  0DD8  lcall 0, 0xffff                         ; USER.GetDlgItem
  0DDD  push ax                                 
  0DDE  push 2                                  
  0DE0  push 0                                  
  0DE2  push 0x1e                               
  0DE4  push 0                                  
  0DE6  lcall 0, 0xffff                         ; USER.SetScrollRange
  0DEB  mov word ptr [0x8430], 0x1f             
  0DF1  push word ptr [bp + 0xe]                
  0DF4  push 0x6c                               ; "and Intl."
  0DF6  lcall 0, 0xffff                         ; USER.GetDlgItem
  0DFB  push ax                                 
  0DFC  push 2                                  
  0DFE  mov ax, word ptr [0x983c]               
  0E01  dec ax                                  
  0E02  push ax                                 
  0E03  push 1                                  
  0E05  lcall 0, 0xffff                         ; USER.SetScrollPos
L_0E0A:
  0E0A  jmp 0x11ea                              
  0E0D  mov word ptr [0x983a], 2                
  0E13  push cs                                 
  0E14  call 0x5c0                              
  0E17  mov word ptr [0x982e], ds               
  0E1B  mov word ptr [0x982c], 0x980a           
  0E21  push word ptr [bp + 0xe]                
  0E24  lcall 0, 0xffff                         ; USER.GetParent
  0E29  push ax                                 
  0E2A  push -6                                 
  0E2C  lcall 0, 0xffff                         ; USER.GetWindowWord
  0E31  mov dx, ax                              
  0E33  push ax                                 
  0E34  push word ptr [0x983a]                  
  0E38  push ds                                 
  0E39  push 0x980a                             
  0E3C  push 0xa                                
  0E3E  lcall 0, 0xffff                         ; USER.LoadString
  0E43  push word ptr [bp + 0xe]                
  0E46  push 0x87                               
  0E49  lcall 0, 0xffff                         ; USER.GetDlgItem
  0E4E  push ax                                 
  0E4F  push word ptr [0x982e]                  
  0E53  push word ptr [0x982c]                  
  0E57  lcall 0, 0xffff                         ; USER.SetWindowText
  0E5C  cmp word ptr [0x983c], 0x1d             
  0E61  jle 0xe71                               
  0E63  mov word ptr [0x983c], 0x1d             
  0E69  mov word ptr [0x8430], 0x1d             
  0E6F  jmp 0xe84                               
L_0E71:
  0E71  cmp word ptr [0x983c], 0x1c             
  0E76  jle 0xe84                               
  0E78  mov word ptr [0x983c], 0x1c             
  0E7E  mov word ptr [0x8430], 0x1c             
L_0E84:
  0E84  push word ptr [bp + 0xe]                
  0E87  push 0x6c                               ; "and Intl."
  0E89  lcall 0, 0xffff                         ; USER.GetDlgItem
  0E8E  push ax                                 
  0E8F  push 2                                  
  0E91  push 0                                  
  0E93  push 0x1b                               
  0E95  jmp 0x111d                              
  0E98  mov word ptr [0x983a], 3                
  0E9E  jmp 0xf1c                               
  0EA0  mov word ptr [0x983a], 4                
  0EA6  push cs                                 
  0EA7  call 0x5c0                              
  0EAA  mov word ptr [0x982e], ds               
  0EAE  mov word ptr [0x982c], 0x980a           
  0EB4  push word ptr [bp + 0xe]                
  0EB7  lcall 0, 0xffff                         ; USER.GetParent
  0EBC  push ax                                 
  0EBD  push -6                                 
  0EBF  lcall 0, 0xffff                         ; USER.GetWindowWord
  0EC4  mov dx, ax                              
  0EC6  push ax                                 
  0EC7  push word ptr [0x983a]                  
  0ECB  push ds                                 
  0ECC  push 0x980a                             
  0ECF  push 0xa                                
  0ED1  lcall 0, 0xffff                         ; USER.LoadString
  0ED6  push word ptr [bp + 0xe]                
  0ED9  push 0x87                               
  0EDC  lcall 0, 0xffff                         ; USER.GetDlgItem
  0EE1  push ax                                 
  0EE2  push word ptr [0x982e]                  
  0EE6  push word ptr [0x982c]                  
  0EEA  lcall 0, 0xffff                         ; USER.SetWindowText
  0EEF  cmp word ptr [0x983c], 0x1e             
  0EF4  jle 0xefc                               
  0EF6  mov word ptr [0x983c], 0x1e             
L_0EFC:
  0EFC  mov word ptr [0x8430], 0x1d             
L_0F02:
  0F02  push word ptr [bp + 0xe]                
  0F05  push 0x6c                               ; "and Intl."
  0F07  lcall 0, 0xffff                         ; USER.GetDlgItem
  0F0C  push ax                                 
  0F0D  push 2                                  
  0F0F  push 0                                  
  0F11  push 0x1d                               
  0F13  jmp 0x111d                              
  0F16  mov word ptr [0x983a], 5                
L_0F1C:
  0F1C  push cs                                 
  0F1D  call 0x5c0                              
  0F20  mov word ptr [0x982e], ds               
  0F24  mov word ptr [0x982c], 0x980a           
  0F2A  push word ptr [bp + 0xe]                
  0F2D  lcall 0, 0xffff                         ; USER.GetParent
  0F32  push ax                                 
  0F33  push -6                                 
  0F35  lcall 0, 0xffff                         ; USER.GetWindowWord
  0F3A  mov dx, ax                              
  0F3C  push ax                                 
  0F3D  push word ptr [0x983a]                  
  0F41  push ds                                 
  0F42  push 0x980a                             
  0F45  push 0xa                                
  0F47  lcall 0, 0xffff                         ; USER.LoadString
  0F4C  push word ptr [bp + 0xe]                
  0F4F  push 0x87                               
  0F52  lcall 0, 0xffff                         ; USER.GetDlgItem
  0F57  push ax                                 
  0F58  push word ptr [0x982e]                  
  0F5C  push word ptr [0x982c]                  
  0F60  lcall 0, 0xffff                         ; USER.SetWindowText
  0F65  mov word ptr [0x8430], 0x1e             
  0F6B  jmp 0x110c                              
  0F6E  mov word ptr [0x983a], 6                
  0F74  push cs                                 
  0F75  call 0x5c0                              
  0F78  mov word ptr [0x982e], ds               
  0F7C  mov word ptr [0x982c], 0x980a           
  0F82  push word ptr [bp + 0xe]                
  0F85  lcall 0, 0xffff                         ; USER.GetParent
  0F8A  push ax                                 
  0F8B  push -6                                 
  0F8D  lcall 0, 0xffff                         ; USER.GetWindowWord
  0F92  mov dx, ax                              
  0F94  push ax                                 
  0F95  push word ptr [0x983a]                  
  0F99  push ds                                 
  0F9A  push 0x980a                             
  0F9D  push 0xa                                
  0F9F  lcall 0, 0xffff                         ; USER.LoadString
  0FA4  push word ptr [bp + 0xe]                
  0FA7  push 0x87                               
  0FAA  lcall 0, 0xffff                         ; USER.GetDlgItem
  0FAF  push ax                                 
  0FB0  push word ptr [0x982e]                  
  0FB4  push word ptr [0x982c]                  
  0FB8  lcall 0, 0xffff                         ; USER.SetWindowText
  0FBD  cmp word ptr [0x983c], 0x1e             
  0FC2  jg 0xfc7                                
  0FC4  jmp 0xf02                               
L_0FC7:
  0FC7  mov ax, 0x1e                            
  0FCA  mov word ptr [0x8430], ax               
  0FCD  mov word ptr [0x983c], ax               
  0FD0  jmp 0xf02                               
  0FD3  mov word ptr [0x983a], 7                
  0FD9  jmp 0x10bd                              
  0FDC  mov word ptr [0x983a], 8                
  0FE2  jmp 0x10bd                              
  0FE5  mov word ptr [0x983a], 9                
  0FEB  push cs                                 
  0FEC  call 0x5c0                              
  0FEF  mov word ptr [0x982e], ds               
  0FF3  mov word ptr [0x982c], 0x980a           
  0FF9  push word ptr [bp + 0xe]                
  0FFC  lcall 0, 0xffff                         ; USER.GetParent
  1001  push ax                                 
  1002  push -6                                 
  1004  lcall 0, 0xffff                         ; USER.GetWindowWord
  1009  mov dx, ax                              
  100B  push ax                                 
  100C  push word ptr [0x983a]                  
  1010  push ds                                 
  1011  push 0x980a                             
  1014  push 0xa                                
  1016  lcall 0, 0xffff                         ; USER.LoadString
  101B  push word ptr [bp + 0xe]                
  101E  push 0x87                               
  1021  lcall 0, 0xffff                         ; USER.GetDlgItem
  1026  push ax                                 
  1027  push word ptr [0x982e]                  
  102B  push word ptr [0x982c]                  
  102F  lcall 0, 0xffff                         ; USER.SetWindowText
  1034  cmp word ptr [0x983c], 0x1e             
  1039  jg 0x103e                               
  103B  jmp 0xf02                               
L_103E:
  103E  mov ax, 0x1e                            
  1041  mov word ptr [0x8430], ax               
  1044  mov word ptr [0x983c], ax               
  1047  jmp 0xf02                               
  104A  mov word ptr [0x983a], 0xa              
  1050  jmp 0x10bd                              
  1052  mov word ptr [0x983a], 0xb              
  1058  push cs                                 
  1059  call 0x5c0                              
  105C  mov word ptr [0x982e], ds               
  1060  mov word ptr [0x982c], 0x980a           
  1066  push word ptr [bp + 0xe]                
  1069  lcall 0, 0xffff                         ; USER.GetParent
  106E  push ax                                 
  106F  push -6                                 
  1071  lcall 0, 0xffff                         ; USER.GetWindowWord
  1076  mov dx, ax                              
  1078  push ax                                 
  1079  push word ptr [0x983a]                  
  107D  push ds                                 
  107E  push 0x980a                             
  1081  push 0xa                                
  1083  lcall 0, 0xffff                         ; USER.LoadString
  1088  push word ptr [bp + 0xe]                
  108B  push 0x87                               
  108E  lcall 0, 0xffff                         ; USER.GetDlgItem
  1093  push ax                                 
  1094  push word ptr [0x982e]                  
  1098  push word ptr [0x982c]                  
  109C  lcall 0, 0xffff                         ; USER.SetWindowText
  10A1  cmp word ptr [0x983c], 0x1e             
  10A6  jg 0x10ab                               
  10A8  jmp 0xf02                               
L_10AB:
  10AB  mov ax, 0x1e                            
  10AE  mov word ptr [0x8430], ax               
  10B1  mov word ptr [0x983c], ax               
  10B4  jmp 0xf02                               
  10B7  mov word ptr [0x983a], 0xc              
L_10BD:
  10BD  push cs                                 
  10BE  call 0x5c0                              
  10C1  mov word ptr [0x982e], ds               
  10C5  mov word ptr [0x982c], 0x980a           
  10CB  push word ptr [bp + 0xe]                
  10CE  lcall 0, 0xffff                         ; USER.GetParent
  10D3  push ax                                 
  10D4  push -6                                 
  10D6  lcall 0, 0xffff                         ; USER.GetWindowWord
  10DB  mov dx, ax                              
  10DD  push ax                                 
  10DE  push word ptr [0x983a]                  
  10E2  push ds                                 
  10E3  push 0x980a                             
  10E6  push 0xa                                
  10E8  lcall 0, 0xffff                         ; USER.LoadString
  10ED  push word ptr [bp + 0xe]                
  10F0  push 0x87                               
  10F3  lcall 0, 0xffff                         ; USER.GetDlgItem
  10F8  push ax                                 
  10F9  push word ptr [0x982e]                  
  10FD  push word ptr [0x982c]                  
  1101  lcall 0, 0xffff                         ; USER.SetWindowText
  1106  mov word ptr [0x8430], 0x1f             
L_110C:
  110C  push word ptr [bp + 0xe]                
  110F  push 0x6c                               ; "and Intl."
  1111  lcall 0, 0xffff                         ; USER.GetDlgItem
  1116  push ax                                 
  1117  push 2                                  
  1119  push 0                                  
  111B  push 0x1e                               
L_111D:
  111D  push 0                                  
  111F  lcall 0, 0xffff                         ; USER.SetScrollRange
  1124  push word ptr [bp + 0xe]                
  1127  push 0x6c                               ; "and Intl."
  1129  lcall 0, 0xffff                         ; USER.GetDlgItem
  112E  push ax                                 
  112F  push 2                                  
  1131  mov ax, word ptr [0x983c]               
  1134  dec ax                                  
  1135  push ax                                 
  1136  push 1                                  
  1138  lcall 0, 0xffff                         ; USER.SetScrollPos
  113D  push word ptr [bp + 0xe]                
  1140  push 0xe6                               
  1143  lcall 0, 0xffff                         ; USER.GetDlgItem
  1148  push ax                                 
  1149  push 0xa                                
  114B  push word ptr [0x982e]                  
  114F  push word ptr [0x982c]                  
  1153  push word ptr [0x983c]                  
  1157  lcall 0, 0xffff                         ; BC450RTL.#130
  115C  add sp, 8                               
  115F  push dx                                 
  1160  push ax                                 
L_1161:
  1161  lcall 0, 0xffff                         ; USER.SetWindowText
  1166  jmp 0x11ea                              
  1169  mov word ptr [0x84], 1                  
  116F  lcall 0, 0xffff                         ; ParkCursorOffScreen
  1174  les bx, ptr [0x8f98]                    
  1178  mov word ptr es:[bx + 6], 0             
  117E  mov word ptr es:[bx + 4], 0             
  1184  mov word ptr [0x8a], 0                  
  118A  push word ptr [bp + 0xe]                
  118D  push 1                                  
  118F  lcall 0, 0xffff                         ; USER.EndDialog
L_1194:
  1194  push word ptr [0x8fa0]                  
  1198  lcall 0, 0xffff                         ; USER.SetCapture
  119D  push word ptr [bp + 0xe]                
  11A0  lcall 0, 0xffff                         ; USER.GetParent
  11A5  push ax                                 
  11A6  push 0x401                              
  11A9  push 0                                  
  11AB  push 0                                  
  11AD  push 0                                  
  11AF  lcall 0, 0xffff                         ; USER.PostMessage
  11B4  jmp 0x11ea                              
  11B6  cmp word ptr [0x8434], 0                
  11BB  je 0x11c9                               
  11BD  push word ptr [bp + 0xe]                
  11C0  push word ptr [0x8434]                  
  11C4  lcall 0, 0xffff                         ; USER.KillTimer
L_11C9:
  11C9  push word ptr [bp + 0xe]                
  11CC  push 0                                  
  11CE  lcall 0, 0xffff                         ; USER.EndDialog
  11D3  mov word ptr [0x8a], 0                  
  11D9  mov word ptr [0x84], 1                  
  11DF  lcall 0, 0xffff                         ; ParkCursorOffScreen
  11E4  jmp 0x1194                              
L_11E6:
  11E6  xor ax, ax                              
  11E8  jmp 0x11ed                              
L_11EA:
  11EA  mov ax, 1                               
L_11ED:
  11ED  pop di                                  
  11EE  pop si                                  
  11EF  lea sp, [bp - 2]                        
  11F2  pop ds                                  
  11F3  pop bp                                  
  11F4  dec bp                                  
  11F5  retf 0xa                                
  11F8  add word ptr [bx + si], ax              
  11FA  add al, byte ptr [bx + si]              
  11FC  push 0                                  
  11FE  imul ax, word ptr [bx + si], 0x6e       ; "d Intl."
  1201  add byte ptr [di], dh                   
  1204  jbe 0x1206                              
L_1206:
  1206  ja 0x1208                               
L_1208:
  1208  js 0x120a                               
L_120A:
  120A  jns 0x120c                              
L_120C:
  120C  jp 0x120e                               
L_120E:
  120E  jnp 0x1210                              
L_1210:
  1210  jl 0x1212                               
L_1212:
  1212  jge 0x1214                              
L_1214:
  1214  jle 0x1216                              
L_1216:
  1216  jg 0x1218                               
L_1218:
  1218  pop word ptr [bx + di]                  
  121A  pop word ptr [bp + di]                  
  121C  or ax, 0x11b6                           
  1220  xchg cx, ax                             
  1221  or al, 0x84                             
  1223  or ax, 0x1169                           
  1226  cwde                                    
  1227  push cs                                 
  1228  push ss                                 
  1229  psrlq mm1, qword ptr [bx]               
  122C  in ax, 0xf                              
  122E  push dx                                 
  122F  adc byte ptr [di], cl                   
  1231  push cs                                 
  1232  mov al, byte ptr [0x6e0e]               
  1235  paddusb mm1, qword ptr [bx]             
  1238  dec dx                                  
  1239  adc byte ptr [bx + 0x1210], dh          
  123D  or ax, 0xcef                            
  1240  into                                    
  1241  or bl, ah                               
  1243  or dl, byte ptr [si]                    
  1245  or sp, word ptr [0x3e0b]                
  1249  or di, word ptr [0xc70b]                
  124D  or bh, byte ptr [bx + di]               
  124F  or ax, word ptr [bp + di + 0xb]         
  1252  add ax, word ptr [bx + si]              
  1254  adc byte ptr [bx + di], al              
  1256  adc word ptr [bx + di], ax              
  1258  adc ax, word ptr [bx + di]              
  125A  adc ax, 0x6501                          
  125D  or al, 0xca                             
  125F  push es                                 
  1260  jno 0x126e                              
  1262  pop sp                                  
  1263  or word ptr [bx + di + 0xa], si         

;--- ArtSelOnInitDialog (seg5:1266) ------------------------------
  1266  mov ax, ss                              
  1268  nop                                     
  1269  inc bp                                  
  126A  push bp                                 
  126B  mov bp, sp                              
  126D  push ds                                 
L_126E:
  126E  mov ds, ax                              
  1270  sub sp, 0x28                            
  1273  push si                                 
  1274  push di                                 
  1275  push word ptr [bp + 6]                  
  1278  push 0xc9                               
  127B  lcall 0, 0xffff                         ; USER.GetDlgItem
  1280  mov word ptr [bp - 4], ax               
  1283  mov word ptr [bp - 8], 0                
  1288  mov word ptr [bp - 0xa], 0              
  128D  push ss                                 
  128E  lea ax, [bp - 0x2a]                     
  1291  push ax                                 
  1292  lcall 0, 0xffff                         ; PushErrorFrame
  1297  add sp, 4                               
  129A  push ss                                 
  129B  lea ax, [bp - 0x28]                     
  129E  push ax                                 
  129F  lcall 0, 0xffff                         ; rtl_setjmp
  12A4  or ax, ax                               
  12A6  je 0x12ab                               
  12A8  jmp 0x13d7                              
L_12AB:
  12AB  mov dx, word ptr [bp + 0xc]             
  12AE  mov ax, word ptr [bp + 0xa]             
  12B1  mov word ptr [0x9854], dx               
  12B5  mov word ptr [0x9852], ax               
  12B8  push dx                                 
  12B9  push ax                                 
  12BA  lcall 0, 0xffff                         ; CheckAlloc
  12BF  add sp, 4                               
  12C2  push word ptr [0x9854]                  
  12C6  push word ptr [0x9852]                  
  12CA  lcall 0, 0xffff                         ; cArt::SceneCount
  12CF  add sp, 4                               
  12D2  mov word ptr [0x9856], ax               
  12D5  les bx, ptr [0x9852]                    
  12D9  mov ax, word ptr es:[bx + 0xa]          
  12DD  mov word ptr [0x9858], ax               
  12E0  mov word ptr [0x985a], ax               
  12E3  push word ptr [0x9854]                  
  12E7  push bx                                 
  12E8  lcall 0, 0xffff                         ; cArt::AlmanacIntroTitle
  12ED  add sp, 4                               
  12F0  mov word ptr [bp - 8], dx               
  12F3  mov word ptr [bp - 0xa], ax             
  12F6  push word ptr [bp + 6]                  
  12F9  push 0xca                               
  12FC  lcall 0, 0xffff                         ; USER.GetDlgItem
  1301  push ax                                 
  1302  push word ptr [bp - 8]                  
  1305  push word ptr [bp - 0xa]                
  1308  lcall 0, 0xffff                         ; cHandle::Lock
  130D  add sp, 4                               
  1310  push dx                                 
  1311  push ax                                 
  1312  lcall 0, 0xffff                         ; USER.SetWindowText
  1317  push word ptr [bp - 8]                  
  131A  push word ptr [bp - 0xa]                
  131D  lcall 0, 0xffff                         ; cHandle::Unlock
  1322  add sp, 4                               
  1325  mov ax, word ptr [bp - 0xa]             
  1328  or ax, word ptr [bp - 8]                
  132B  je 0x1345                               
  132D  push word ptr [bp - 8]                  
  1330  push word ptr [bp - 0xa]                
  1333  lcall 0, 0xffff                         ; operator_delete_far
  1338  add sp, 4                               
  133B  mov word ptr [bp - 8], 0                
  1340  mov word ptr [bp - 0xa], 0              
L_1345:
  1345  mov word ptr [bp - 6], 0                
  134A  jmp 0x13af                              
L_134C:
  134C  push word ptr [bp - 6]                  
  134F  push word ptr [0x9854]                  
  1353  push word ptr [0x9852]                  
  1357  lcall 0, 0xffff                         ; cArt::AlmanacSceneLabel
  135C  add sp, 6                               
  135F  mov word ptr [bp - 8], dx               
  1362  mov word ptr [bp - 0xa], ax             
  1365  push word ptr [bp - 4]                  
  1368  push 0x401                              
  136B  push 0                                  
  136D  push dx                                 
  136E  push ax                                 
  136F  lcall 0, 0xffff                         ; cHandle::Lock
  1374  add sp, 4                               
  1377  push dx                                 
  1378  push ax                                 
  1379  lcall 0, 0xffff                         ; USER.SendMessage
  137E  push word ptr [bp - 8]                  
  1381  push word ptr [bp - 0xa]                
  1384  lcall 0, 0xffff                         ; cHandle::Unlock
  1389  add sp, 4                               
  138C  mov ax, word ptr [bp - 0xa]             
  138F  or ax, word ptr [bp - 8]                
  1392  je 0x13ac                               
  1394  push word ptr [bp - 8]                  
  1397  push word ptr [bp - 0xa]                
  139A  lcall 0, 0xffff                         ; operator_delete_far
  139F  add sp, 4                               
  13A2  mov word ptr [bp - 8], 0                
  13A7  mov word ptr [bp - 0xa], 0              
L_13AC:
  13AC  inc word ptr [bp - 6]                   
L_13AF:
  13AF  mov ax, word ptr [bp - 6]               
  13B2  cmp ax, word ptr [0x9856]               
  13B6  jl 0x134c                               
  13B8  push word ptr [bp - 4]                  
  13BB  push 0x407                              
  13BE  push word ptr [0x9858]                  
  13C2  push 0                                  
  13C4  push 0                                  
  13C6  lcall 0, 0xffff                         ; USER.SendMessage
  13CB  mov word ptr [bp - 0xc], 1              
  13D0  lcall 0, 0xffff                         ; PopErrorFrame
  13D5  jmp 0x13ff                              
L_13D7:
  13D7  mov byte ptr [bp - 0x29], 0             
  13DB  mov word ptr [bp - 0xc], 0              
  13E0  cmp byte ptr [bp - 0x29], 0             
  13E4  je 0x13ff                               
  13E6  lcall 0, 0xffff                         ; PopErrorFrame
  13EB  push word ptr [0x9860]                  
  13EF  push word ptr [0x985e]                  
  13F3  push word ptr [0x985c]                  
  13F7  lcall 0, 0xffff                         ; rtl_throw_helper
  13FC  add sp, 6                               
L_13FF:
  13FF  mov ax, word ptr [bp - 0xc]             
  1402  pop di                                  
  1403  pop si                                  
  1404  lea sp, [bp - 2]                        
  1407  pop ds                                  
  1408  pop bp                                  
  1409  dec bp                                  
  140A  retf                                    

;--- ArtSelOnCommand (seg5:140B) ------------------------------
  140B  mov ax, ss                              
  140D  nop                                     
  140E  inc bp                                  
  140F  push bp                                 
  1410  mov bp, sp                              
  1412  push ds                                 
  1413  mov ds, ax                              
  1415  sub sp, 4                               
  1418  push si                                 
  1419  push di                                 
  141A  mov ax, word ptr [bp + 8]               
  141D  mov word ptr [bp - 6], ax               
  1420  mov cx, 5                               
  1423  mov bx, 0x1505                          
L_1426:
  1426  mov ax, word ptr cs:[bx]                
  1429  cmp ax, word ptr [bp - 6]               
  142C  je 0x1436                               
  142E  add bx, 2                               
  1431  loop 0x1426                             
  1433  jmp 0x14fd                              
L_1436:
  1436  jmp word ptr cs:[bx + 0xa]              
  143A  push word ptr [bp + 6]                  
  143D  push 0xc9                               
  1440  lcall 0, 0xffff                         ; USER.GetDlgItem
  1445  push ax                                 
  1446  push 0x407                              
  1449  push word ptr [0x985a]                  
  144D  push 0                                  
  144F  push 0                                  
  1451  lcall 0, 0xffff                         ; USER.SendMessage
  1456  push 0                                  
  1458  push 0                                  
  145A  push 1                                  
  145C  push word ptr [bp + 6]                  
  145F  push cs                                 
  1460  call 0x140b                             
  1463  add sp, 8                               
  1466  jmp 0x14fd                              
  1469  cmp word ptr [bp + 0xc], 2              
  146D  je 0x1472                               
  146F  jmp 0x14fd                              
L_1472:
  1472  push 0                                  
  1474  push 0                                  
  1476  push 1                                  
  1478  push word ptr [bp + 6]                  
  147B  push cs                                 
  147C  call 0x140b                             
  147F  add sp, 8                               
  1482  jmp 0x14fd                              
  1484  push word ptr [bp + 6]                  
  1487  push 0xc9                               
  148A  lcall 0, 0xffff                         ; USER.GetDlgItem
  148F  push ax                                 
  1490  push 0x409                              
  1493  push 0                                  
  1495  push 0                                  
  1497  push 0                                  
  1499  lcall 0, 0xffff                         ; USER.SendMessage
  149E  mov word ptr [bp - 4], ax               
  14A1  cmp word ptr [bp - 4], -1               
  14A5  jne 0x14a9                              
  14A7  jmp 0x14fd                              
L_14A9:
  14A9  mov ax, word ptr [bp - 4]               
  14AC  cmp ax, word ptr [0x9858]               
  14B0  je 0x14c9                               
  14B2  push ax                                 
  14B3  push word ptr [0x9854]                  
  14B7  push word ptr [0x9852]                  
  14BB  les bx, ptr [0x9852]                    
  14BF  mov bx, word ptr es:[bx + 2]            
  14C3  lcall [bx + 0x24]                       
  14C6  add sp, 6                               
L_14C9:
  14C9  mov ax, word ptr [bp - 4]               
  14CC  mov word ptr [0x9858], ax               
  14CF  cmp word ptr [bp + 8], 1                
  14D3  jne 0x14fd                              
  14D5  push word ptr [bp + 6]                  
  14D8  push 1                                  
  14DA  jmp 0x14e1                              
  14DC  push word ptr [bp + 6]                  
  14DF  push 0                                  
L_14E1:
  14E1  lcall 0, 0xffff                         ; USER.EndDialog
  14E6  push word ptr [bp + 6]                  
  14E9  lcall 0, 0xffff                         ; USER.GetParent
  14EE  push ax                                 
  14EF  push 0x401                              
  14F2  push 0                                  
  14F4  push 0                                  
  14F6  push 0                                  
  14F8  lcall 0, 0xffff                         ; USER.PostMessage
L_14FD:
  14FD  pop di                                  
  14FE  pop si                                  
  14FF  pop cx                                  
  1500  pop cx                                  
  1501  pop ds                                  
  1502  pop bp                                  
  1503  dec bp                                  
  1504  retf                                    
  1505  add word ptr [bx + si], ax              
  1507  add al, byte ptr [bx + si]              
  1509  imul ax, word ptr [bx + si], 0x6e       ; "d Intl."
  150C  add cl, cl                              
  150E  add byte ptr [si - 0x23ec], al          
  1512  adc al, 0x84                            
  1514  adc al, 0x3a                            
  1516  adc al, 0x69                            ; "orland Intl."
  1518  adc al, 0x8c                            
  151A  rcl byte ptr [bx + si + 0x5545]         
  151E  mov bp, sp                              
  1520  push ds                                 
  1521  mov ds, ax                              
  1523  push si                                 
  1524  push di                                 
  1525  mov dx, word ptr [bp + 0xe]             
  1528  mov bx, word ptr [bp + 0xa]             
  152B  mov ax, word ptr [bp + 0xc]             
  152E  cmp ax, 0x110                           
  1531  je 0x153a                               
  1533  cmp ax, 0x111                           
  1536  je 0x154b                               
  1538  jmp 0x155f                              
L_153A:
  153A  push word ptr [bp + 8]                  
  153D  push word ptr [bp + 6]                  
  1540  push bx                                 
  1541  push dx                                 
  1542  push cs                                 
  1543  call 0x1266                             
  1546  add sp, 8                               
  1549  jmp 0x1561                              
L_154B:
  154B  push word ptr [bp + 8]                  
  154E  push word ptr [bp + 6]                  
  1551  push bx                                 
  1552  push dx                                 
  1553  push cs                                 
  1554  call 0x140b                             
  1557  add sp, 8                               
  155A  mov ax, 1                               
  155D  jmp 0x1561                              
L_155F:
  155F  xor ax, ax                              
L_1561:
  1561  pop di                                  
  1562  pop si                                  
  1563  pop ds                                  
  1564  pop bp                                  
  1565  dec bp                                  
  1566  retf 0xa                                
  1569  add byte ptr [si - 0x6f30], cl          
  156D  inc bp                                  
  156E  push bp                                 
  156F  mov bp, sp                              
  1571  push ds                                 
  1572  mov ds, ax                              
  1574  push si                                 
  1575  push di                                 
  1576  mov ax, word ptr [bp + 6]               
  1579  or ax, word ptr [bp + 8]                
  157C  jne 0x1591                              
  157E  push 0x408                              
  1581  lcall 0, 0xffff                         ; operator_new
  1586  pop cx                                  
  1587  mov word ptr [bp + 8], dx               
  158A  mov word ptr [bp + 6], ax               
  158D  or ax, dx                               
  158F  je 0x15ba                               
L_1591:
  1591  les bx, ptr [bp + 6]                    
  1594  mov word ptr es:[bx + 2], 0x82c9        
  159A  add word ptr ss:[0x10], 1               
  15A0  adc word ptr ss:[0x12], 0               
  15A6  mov word ptr es:[bx + 2], 0x8456        
  15AC  mov word ptr es:[bx + 0x404], 0         
  15B3  mov word ptr es:[bx + 0x406], 0         
L_15BA:
  15BA  add word ptr ss:[0x10], 1               
  15C0  adc word ptr ss:[0x12], 0               
  15C6  mov dx, word ptr [bp + 8]               
  15C9  mov ax, word ptr [bp + 6]               
  15CC  pop di                                  
  15CD  pop si                                  
  15CE  pop ds                                  
  15CF  pop bp                                  
  15D0  dec bp                                  
  15D1  retf                                    

;--- cWinColorTable::vf2 (seg5:15D2) ------------------------------
  15D2  mov ax, ss                              
  15D4  nop                                     
  15D5  inc bp                                  
  15D6  push bp                                 
  15D7  mov bp, sp                              
  15D9  push ds                                 
  15DA  mov ds, ax                              
  15DC  push si                                 
  15DD  push di                                 
  15DE  sub word ptr ss:[0x10], 1               
  15E4  sbb word ptr ss:[0x12], 0               
  15EA  mov ax, word ptr [bp + 6]               
  15ED  or ax, word ptr [bp + 8]                
  15F0  je 0x1639                               
  15F2  les bx, ptr [bp + 6]                    
  15F5  mov word ptr es:[bx + 2], 0x8456        
  15FB  cmp word ptr es:[bx + 0x404], 0         
  1601  je 0x1615                               
  1603  cmp word ptr es:[bx + 0x406], 0         
  1609  jne 0x1615                              
  160B  push word ptr es:[bx + 0x404]           
  1610  lcall 0, 0xffff                         ; GDI.DeleteObject
L_1615:
  1615  push 0                                  
  1617  push word ptr [bp + 8]                  
  161A  push word ptr [bp + 6]                  
  161D  lcall 0, 0xffff                         ; cObject::~cObject
  1622  add sp, 6                               
  1625  test byte ptr [bp + 0xa], 1             
  1629  je 0x1639                               
  162B  push word ptr [bp + 8]                  
  162E  push word ptr [bp + 6]                  
  1631  lcall 0, 0xffff                         ; operator_delete
  1636  add sp, 4                               
L_1639:
  1639  pop di                                  
  163A  pop si                                  
  163B  pop ds                                  
  163C  pop bp                                  
  163D  dec bp                                  
  163E  retf                                    

;--- cWinColorTable::SetDC (seg5:163F) ------------------------------
  163F  mov ax, ss                              
  1641  nop                                     
  1642  inc bp                                  
  1643  push bp                                 
  1644  mov bp, sp                              
  1646  push ds                                 
  1647  mov ds, ax                              
  1649  push si                                 
  164A  push di                                 
  164B  push word ptr [bp + 0xa]                
  164E  lcall 0, 0xffff                         ; SetRealizeDC
  1653  pop cx                                  
  1654  les bx, ptr [bp + 6]                    
  1657  mov ax, word ptr [0x97e4]               
  165A  mov word ptr es:[bx + 0x406], ax        
  165F  pop di                                  
  1660  pop si                                  
  1661  pop ds                                  
  1662  pop bp                                  
  1663  dec bp                                  
  1664  retf                                    

;--- cWinColorTable::ClearDC (seg5:1665) ------------------------------
  1665  mov ax, ss                              
  1667  nop                                     
  1668  inc bp                                  
  1669  push bp                                 
  166A  mov bp, sp                              
  166C  push ds                                 
  166D  mov ds, ax                              
  166F  push si                                 
  1670  push di                                 
  1671  les bx, ptr [bp + 6]                    
  1674  mov word ptr es:[bx + 0x406], 0         
  167B  pop di                                  
  167C  pop si                                  
  167D  pop ds                                  
  167E  pop bp                                  
  167F  dec bp                                  
  1680  retf                                    

;--- sub_5_1681 (seg5:1681) ------------------------------
  1681  mov ax, ss                              
  1683  nop                                     
  1684  push ds                                 
  1685  mov ds, ax                              
  1687  push si                                 
  1688  push di                                 
  1689  pop di                                  
  168A  pop si                                  
  168B  pop ds                                  
  168C  retf                                    

;--- cWinColorTable::Realize (seg5:168D) ------------------------------
  168D  mov ax, ss                              
  168F  nop                                     
  1690  push ds                                 
  1691  mov ds, ax                              
  1693  push si                                 
  1694  push di                                 
  1695  lcall 0, 0xffff                         ; RealizeScreenPalette
  169A  pop di                                  
  169B  pop si                                  
  169C  pop ds                                  
  169D  retf                                    

;--- sub_5_169E (seg5:169E) ------------------------------
  169E  mov ax, ss                              
  16A0  nop                                     
  16A1  push ds                                 
  16A2  mov ds, ax                              
  16A4  push si                                 
  16A5  push di                                 
  16A6  xor ax, ax                              
  16A8  pop di                                  
  16A9  pop si                                  
  16AA  pop ds                                  
  16AB  retf                                    

;--- cWinColorTable::InitEntries (seg5:16AC) ------------------------------
  16AC  mov ax, ss                              
  16AE  nop                                     
  16AF  inc bp                                  
  16B0  push bp                                 
  16B1  mov bp, sp                              
  16B3  push ds                                 
  16B4  mov ds, ax                              
  16B6  push si                                 
  16B7  push di                                 
  16B8  xor cx, cx                              
  16BA  mov ax, cx                              
  16BC  shl ax, 2                               
  16BF  les bx, ptr [bp + 6]                    
  16C2  add bx, ax                              
  16C4  mov al, 0xff                            
  16C6  mov byte ptr es:[bx + 1], al            
  16CA  mov byte ptr es:[bx + 2], al            
  16CE  mov byte ptr es:[bx], al                
  16D1  mov byte ptr es:[bx + 3], 0             
  16D6  mov cx, 0xec                            
  16D9  mov dx, word ptr [bp + 6]               
  16DC  add dx, 0x3b0                           
  16E0  jmp 0x16fd                              
L_16E2:
  16E2  mov es, word ptr [bp + 8]               
  16E5  mov bx, dx                              
  16E7  mov al, 0                               
  16E9  mov byte ptr es:[bx + 1], al            
  16ED  mov byte ptr es:[bx + 2], al            
  16F1  mov byte ptr es:[bx], al                
  16F4  mov byte ptr es:[bx + 3], 0             
  16F9  add dx, 4                               
  16FC  inc cx                                  
L_16FD:
  16FD  cmp cx, 0xff                            
  1701  jle 0x16e2                              
  1703  mov cx, 1                               
  1706  mov dx, word ptr [bp + 6]               
  1709  add dx, 4                               
  170C  jmp 0x1729                              
L_170E:
  170E  mov es, word ptr [bp + 8]               
  1711  mov bx, dx                              
  1713  mov al, 0                               
  1715  mov byte ptr es:[bx + 1], al            
  1719  mov byte ptr es:[bx + 2], al            
  171D  mov byte ptr es:[bx], al                
  1720  mov byte ptr es:[bx + 3], 1             
  1725  add dx, 4                               
  1728  inc cx                                  
L_1729:
  1729  cmp cx, 0xec                            
  172D  jle 0x170e                              
  172F  pop di                                  
  1730  pop si                                  
  1731  pop ds                                  
  1732  pop bp                                  
  1733  dec bp                                  
  1734  retf                                    

;--- cWinAnimColors::vf1 (seg5:1735) ------------------------------
  1735  mov ax, ss                              
  1737  nop                                     
  1738  inc bp                                  
  1739  push bp                                 
  173A  mov bp, sp                              
  173C  push ds                                 
  173D  mov ds, ax                              
  173F  sub sp, 0x22                            
  1742  push si                                 
  1743  push di                                 
  1744  mov ax, word ptr [bp + 6]               
  1747  add ax, 4                               
  174A  push word ptr [bp + 8]                  
  174D  push ax                                 
  174E  push cs                                 
  174F  call 0x16ac                             
  1752  add sp, 4                               
  1755  push 0x408                              
  1758  lcall 0, 0xffff                         ; rtl_operator_new_far
  175D  pop cx                                  
  175E  mov word ptr [bp - 4], dx               
  1761  mov word ptr [bp - 6], ax               
  1764  push dx                                 
  1765  push ax                                 
  1766  lcall 0, 0xffff                         ; CheckAlloc
  176B  add sp, 4                               
  176E  les bx, ptr [bp - 6]                    
  1771  mov word ptr es:[bx], 0x300             
  1776  mov word ptr es:[bx + 2], 0x100         
  177C  mov di, word ptr [bp - 6]               
  177F  add di, 4                               
  1782  mov dx, word ptr [bp + 8]               
  1785  mov si, word ptr [bp + 6]               
  1788  add si, 4                               
  178B  cld                                     
  178C  mov cx, 0x200                           
  178F  push ds                                 
  1790  mov ds, dx                              
  1792  rep movsw word ptr es:[di], word ptr [si]
  1794  pop ds                                  
  1795  push ss                                 
  1796  lea ax, [bp - 0x24]                     
  1799  push ax                                 
  179A  lcall 0, 0xffff                         ; PushErrorFrame
  179F  add sp, 4                               
  17A2  push ss                                 
  17A3  lea ax, [bp - 0x22]                     
  17A6  push ax                                 
  17A7  lcall 0, 0xffff                         ; rtl_setjmp
  17AC  or ax, ax                               
  17AE  jne 0x180d                              
  17B0  push word ptr [bp - 4]                  
  17B3  push word ptr [bp - 6]                  
  17B6  lcall 0, 0xffff                         ; GDI.CreatePalette
  17BB  les bx, ptr [bp + 6]                    
  17BE  mov word ptr es:[bx + 0x404], ax        
  17C3  push word ptr es:[bx + 0x404]           
  17C8  lcall 0, 0xffff                         ; DisplaySetPalette
  17CD  pop cx                                  
  17CE  mov ax, word ptr [bp + 6]               
  17D1  add ax, 4                               
  17D4  push word ptr [bp + 8]                  
  17D7  push ax                                 
  17D8  push 0x100                              
  17DB  push 0                                  
  17DD  lcall 0, 0xffff                         ; DisplayPalette::SetRange
  17E2  add sp, 8                               
  17E5  les bx, ptr [bp + 6]                    
  17E8  cmp word ptr es:[bx + 0x404], 0         
  17EE  jne 0x17f8                              
  17F0  push 1                                  
  17F2  lcall 0, 0xffff                         ; ThrowCode
  17F7  pop cx                                  
L_17F8:
  17F8  push word ptr [bp - 4]                  
  17FB  push word ptr [bp - 6]                  
  17FE  lcall 0, 0xffff                         ; operator_delete
  1803  add sp, 4                               
  1806  lcall 0, 0xffff                         ; PopErrorFrame
  180B  jmp 0x183a                              
L_180D:
  180D  push word ptr [bp - 4]                  
  1810  push word ptr [bp - 6]                  
  1813  lcall 0, 0xffff                         ; operator_delete
  1818  add sp, 4                               
  181B  cmp byte ptr [bp - 0x23], 0             
  181F  je 0x183a                               
  1821  lcall 0, 0xffff                         ; PopErrorFrame
  1826  push word ptr [0x9860]                  
  182A  push word ptr [0x985e]                  
  182E  push word ptr [0x985c]                  
  1832  lcall 0, 0xffff                         ; rtl_throw_helper
  1837  add sp, 6                               
L_183A:
  183A  pop di                                  
  183B  pop si                                  
  183C  lea sp, [bp - 2]                        
  183F  pop ds                                  
  1840  pop bp                                  
  1841  dec bp                                  
  1842  retf                                    

;--- cWinAnimColors::SetRange (seg5:1843) ------------------------------
  1843  mov ax, ss                              
  1845  nop                                     
  1846  inc bp                                  
  1847  push bp                                 
  1848  mov bp, sp                              
  184A  push ds                                 
  184B  mov ds, ax                              
  184D  push si                                 
  184E  push di                                 
  184F  les bx, ptr [bp + 6]                    
  1852  cmp word ptr es:[bx + 0x404], 0         
  1858  je 0x186e                               
  185A  push word ptr [bp + 0xc]                
  185D  push word ptr [bp + 0xa]                
  1860  push word ptr [bp + 0x10]               
  1863  push word ptr [bp + 0xe]                
  1866  lcall 0, 0xffff                         ; DisplayPalette::SetRange
  186B  add sp, 8                               
L_186E:
  186E  pop di                                  
  186F  pop si                                  
  1870  pop ds                                  
  1871  pop bp                                  
  1872  dec bp                                  
  1873  retf                                    

;--- cWinStatColors::vf1 (seg5:1874) ------------------------------
  1874  mov ax, ss                              
  1876  nop                                     
  1877  inc bp                                  
  1878  push bp                                 
  1879  mov bp, sp                              
  187B  push ds                                 
  187C  mov ds, ax                              
  187E  sub sp, 0x22                            
  1881  push si                                 
  1882  push di                                 
  1883  mov ax, word ptr [bp + 6]               
  1886  add ax, 4                               
  1889  push word ptr [bp + 8]                  
  188C  push ax                                 
  188D  push cs                                 
  188E  call 0x16ac                             
  1891  add sp, 4                               
  1894  push 0x408                              
  1897  lcall 0, 0xffff                         ; rtl_operator_new_far
  189C  pop cx                                  
  189D  mov word ptr [bp - 4], dx               
  18A0  mov word ptr [bp - 6], ax               
  18A3  push dx                                 
  18A4  push ax                                 
  18A5  lcall 0, 0xffff                         ; CheckAlloc
  18AA  add sp, 4                               
  18AD  les bx, ptr [bp - 6]                    
  18B0  mov word ptr es:[bx], 0x300             
  18B5  mov word ptr es:[bx + 2], 0x100         
  18BB  mov di, word ptr [bp - 6]               
  18BE  add di, 4                               
  18C1  mov dx, word ptr [bp + 8]               
  18C4  mov si, word ptr [bp + 6]               
  18C7  add si, 4                               
  18CA  cld                                     
  18CB  mov cx, 0x200                           
  18CE  push ds                                 
  18CF  mov ds, dx                              
  18D1  rep movsw word ptr es:[di], word ptr [si]
  18D3  pop ds                                  
  18D4  push ss                                 
  18D5  lea ax, [bp - 0x24]                     
  18D8  push ax                                 
  18D9  lcall 0, 0xffff                         ; PushErrorFrame
  18DE  add sp, 4                               
  18E1  push ss                                 
  18E2  lea ax, [bp - 0x22]                     
  18E5  push ax                                 
  18E6  lcall 0, 0xffff                         ; rtl_setjmp
  18EB  or ax, ax                               
  18ED  jne 0x194c                              
  18EF  push word ptr [bp - 4]                  
  18F2  push word ptr [bp - 6]                  
  18F5  lcall 0, 0xffff                         ; GDI.CreatePalette
  18FA  les bx, ptr [bp + 6]                    
  18FD  mov word ptr es:[bx + 0x404], ax        
  1902  push word ptr es:[bx + 0x404]           
  1907  lcall 0, 0xffff                         ; DisplaySetPalette
  190C  pop cx                                  
  190D  mov ax, word ptr [bp + 6]               
  1910  add ax, 4                               
  1913  push word ptr [bp + 8]                  
  1916  push ax                                 
  1917  push 0x100                              
  191A  push 0                                  
  191C  lcall 0, 0xffff                         ; DisplayPalette::SetRange
  1921  add sp, 8                               
  1924  les bx, ptr [bp + 6]                    
  1927  cmp word ptr es:[bx + 0x404], 0         
  192D  jne 0x1937                              
  192F  push 1                                  
  1931  lcall 0, 0xffff                         ; ThrowCode
  1936  pop cx                                  
L_1937:
  1937  push word ptr [bp - 4]                  
  193A  push word ptr [bp - 6]                  
  193D  lcall 0, 0xffff                         ; operator_delete
  1942  add sp, 4                               
  1945  lcall 0, 0xffff                         ; PopErrorFrame
  194A  jmp 0x1979                              
L_194C:
  194C  push word ptr [bp - 4]                  
  194F  push word ptr [bp - 6]                  
  1952  lcall 0, 0xffff                         ; operator_delete
  1957  add sp, 4                               
  195A  cmp byte ptr [bp - 0x23], 0             
  195E  je 0x1979                               
  1960  lcall 0, 0xffff                         ; PopErrorFrame
  1965  push word ptr [0x9860]                  
  1969  push word ptr [0x985e]                  
  196D  push word ptr [0x985c]                  
  1971  lcall 0, 0xffff                         ; rtl_throw_helper
  1976  add sp, 6                               
L_1979:
  1979  pop di                                  
  197A  pop si                                  
  197B  lea sp, [bp - 2]                        
  197E  pop ds                                  
  197F  pop bp                                  
  1980  dec bp                                  
  1981  retf                                    

;--- cWinStatColors::vf3 (seg5:1982) ------------------------------
  1982  mov ax, ss                              
  1984  nop                                     
  1985  inc bp                                  
  1986  push bp                                 
  1987  mov bp, sp                              
  1989  push ds                                 
  198A  mov ds, ax                              
  198C  push si                                 
  198D  push di                                 
  198E  les bx, ptr [bp + 6]                    
  1991  push word ptr es:[bx + 0x404]           
  1996  push word ptr [bp + 0xe]                
  1999  push word ptr [bp + 0x10]               
  199C  push word ptr [bp + 0xc]                
  199F  push word ptr [bp + 0xa]                
  19A2  lcall 0, 0xffff                         ; GDI.SetPaletteEntries
  19A7  push word ptr [bp + 8]                  
  19AA  push word ptr [bp + 6]                  
  19AD  push cs                                 
  19AE  call 0x168d                             
  19B1  add sp, 4                               
  19B4  push word ptr [bp + 0xc]                
  19B7  push word ptr [bp + 0xa]                
  19BA  push word ptr [bp + 0x10]               
  19BD  push word ptr [bp + 0xe]                
  19C0  lcall 0, 0xffff                         ; DisplayPalette::SetRange
  19C5  add sp, 8                               
  19C8  pop di                                  
  19C9  pop si                                  
  19CA  pop ds                                  
  19CB  pop bp                                  
  19CC  dec bp                                  
  19CD  retf                                    

;--- PushErrorFrame (seg5:19CE) ------------------------------
  19CE  mov ax, ss                              
  19D0  nop                                     
  19D1  inc bp                                  
  19D2  push bp                                 
  19D3  mov bp, sp                              
  19D5  push ds                                 
  19D6  mov ds, ax                              
  19D8  push si                                 
  19D9  push di                                 
  19DA  les bx, ptr [bp + 6]                    
  19DD  mov al, byte ptr [0x8466]               
  19E0  mov byte ptr es:[bx + 1], al            
  19E4  mov byte ptr es:[bx], 1                 
  19E8  mov dx, word ptr [0x846a]               
  19EC  mov ax, word ptr [0x8468]               
  19EF  mov word ptr es:[bx + 0x1c], dx         
  19F3  mov word ptr es:[bx + 0x1a], ax         
  19F7  mov dx, word ptr [bp + 8]               
  19FA  mov ax, word ptr [bp + 6]               
  19FD  mov word ptr [0x846a], dx               
  1A01  mov word ptr [0x8468], ax               
  1A04  pop di                                  
  1A05  pop si                                  
  1A06  pop ds                                  
  1A07  pop bp                                  
  1A08  dec bp                                  
  1A09  retf                                    

;--- PopErrorFrame (seg5:1A0A) ------------------------------
  1A0A  mov ax, ss                              
  1A0C  nop                                     
  1A0D  push ds                                 
  1A0E  mov ds, ax                              
  1A10  push si                                 
  1A11  push di                                 
  1A12  les bx, ptr [0x8468]                    
  1A16  mov dx, word ptr es:[bx + 0x1c]         
  1A1A  mov ax, word ptr es:[bx + 0x1a]         
  1A1E  mov word ptr [0x846a], dx               
  1A22  mov word ptr [0x8468], ax               
  1A25  pop di                                  
  1A26  pop si                                  
  1A27  pop ds                                  
  1A28  retf                                    

;--- rtl_throw_helper (seg5:1A29) ------------------------------
  1A29  mov ax, ss                              
  1A2B  nop                                     
  1A2C  inc bp                                  
  1A2D  push bp                                 
  1A2E  mov bp, sp                              
  1A30  push ds                                 
  1A31  mov ds, ax                              
  1A33  push si                                 
  1A34  push di                                 
  1A35  mov bx, word ptr [bp + 6]               
  1A38  mov ax, word ptr [0x8468]               
  1A3B  or ax, word ptr [0x846a]                
  1A3F  je 0x1a65                               
  1A41  mov word ptr [0x985c], bx               
  1A45  mov dx, word ptr [bp + 0xa]             
  1A48  mov ax, word ptr [bp + 8]               
  1A4B  mov word ptr [0x9860], dx               
  1A4F  mov word ptr [0x985e], ax               
  1A52  mov ax, word ptr [0x8468]               
  1A55  add ax, 2                               
  1A58  push word ptr [0x846a]                  
  1A5C  push ax                                 
  1A5D  push bx                                 
  1A5E  lcall 0, 0xffff                         ; rtl_longjmp
  1A63  jmp 0x1a6d                              
L_1A65:
  1A65  push -1                                 
  1A67  lcall 0, 0xffff                         ; rtl_exit
  1A6C  pop cx                                  
L_1A6D:
  1A6D  pop di                                  
  1A6E  pop si                                  
  1A6F  pop ds                                  
  1A70  pop bp                                  
  1A71  dec bp                                  
  1A72  retf                                    

;--- CheckHandle (seg5:1A73) ------------------------------
  1A73  mov ax, ss                              
  1A75  nop                                     
  1A76  inc bp                                  
  1A77  push bp                                 
  1A78  mov bp, sp                              
  1A7A  push ds                                 
  1A7B  mov ds, ax                              
  1A7D  push si                                 
  1A7E  push di                                 
  1A7F  cmp word ptr [bp + 6], 0                
  1A83  jne 0x1a92                              
  1A85  push 0                                  
  1A87  push 0                                  
  1A89  push 0                                  
  1A8B  push cs                                 
  1A8C  call 0x1a29                             
  1A8F  add sp, 6                               
L_1A92:
  1A92  pop di                                  
  1A93  pop si                                  
  1A94  pop ds                                  
  1A95  pop bp                                  
  1A96  dec bp                                  
  1A97  retf                                    

;--- CheckAlloc (seg5:1A98) ------------------------------
  1A98  mov ax, ss                              
  1A9A  nop                                     
  1A9B  inc bp                                  
  1A9C  push bp                                 
  1A9D  mov bp, sp                              
  1A9F  push ds                                 
  1AA0  mov ds, ax                              
  1AA2  push si                                 
  1AA3  push di                                 
  1AA4  mov ax, word ptr [bp + 6]               
  1AA7  or ax, word ptr [bp + 8]                
  1AAA  jne 0x1ab9                              
  1AAC  push 0                                  
  1AAE  push 0                                  
  1AB0  push 0                                  
  1AB2  push cs                                 
  1AB3  call 0x1a29                             
  1AB6  add sp, 6                               
L_1AB9:
  1AB9  pop di                                  
  1ABA  pop si                                  
  1ABB  pop ds                                  
  1ABC  pop bp                                  
  1ABD  dec bp                                  
  1ABE  retf                                    

;--- ThrowCode (seg5:1ABF) ------------------------------
  1ABF  mov ax, ss                              
  1AC1  nop                                     
  1AC2  inc bp                                  
  1AC3  push bp                                 
  1AC4  mov bp, sp                              
  1AC6  push ds                                 
  1AC7  mov ds, ax                              
  1AC9  push si                                 
  1ACA  push di                                 
  1ACB  push 0                                  
  1ACD  push 0                                  
  1ACF  push word ptr [bp + 6]                  
  1AD2  push cs                                 
  1AD3  call 0x1a29                             
  1AD6  add sp, 6                               
  1AD9  pop di                                  
  1ADA  pop si                                  
  1ADB  pop ds                                  
  1ADC  pop bp                                  
  1ADD  dec bp                                  
  1ADE  retf                                    
  1ADF  add byte ptr [si - 0x6f30], cl          
  1AE3  inc bp                                  
  1AE4  push bp                                 
  1AE5  mov bp, sp                              
  1AE7  push ds                                 
  1AE8  mov ds, ax                              
  1AEA  push si                                 
  1AEB  push di                                 
  1AEC  push word ptr [bp + 6]                  
  1AEF  lcall 0, 0xffff                         ; RandomBelowImpl
  1AF4  pop cx                                  
  1AF5  pop di                                  
  1AF6  pop si                                  
  1AF7  pop ds                                  
  1AF8  pop bp                                  
  1AF9  dec bp                                  
  1AFA  retf                                    

;--- ShowErrorBox (seg5:1AFB) ------------------------------
  1AFB  mov ax, ss                              
  1AFD  nop                                     
  1AFE  inc bp                                  
  1AFF  push bp                                 
  1B00  mov bp, sp                              
  1B02  push ds                                 
  1B03  mov ds, ax                              
  1B05  push si                                 
  1B06  push di                                 
  1B07  mov ax, word ptr [0x8f8c]               
  1B0A  or ax, word ptr [0x8f8e]                
  1B0E  je 0x1b1a                               
  1B10  les bx, ptr [0x8f8c]                    
  1B14  mov ax, word ptr es:[bx + 4]            
  1B18  jmp 0x1b1c                              
L_1B1A:
  1B1A  xor ax, ax                              
L_1B1C:
  1B1C  push ax                                 
  1B1D  push word ptr [bp + 8]                  
  1B20  push word ptr [bp + 6]                  
  1B23  push ds                                 
  1B24  push 0x846c                             ; "Artside Error"
  1B27  push word ptr [bp + 0xa]                
  1B2A  lcall 0, 0xffff                         ; USER.MessageBox
  1B2F  pop di                                  
  1B30  pop si                                  
  1B31  pop ds                                  
  1B32  pop bp                                  
  1B33  dec bp                                  
  1B34  retf                                    

;--- dead_ShowInfoBox (seg5:1B35) ------------------------------
  1B35  mov ax, ss                              
  1B37  nop                                     
  1B38  inc bp                                  
  1B39  push bp                                 
  1B3A  mov bp, sp                              
  1B3C  push ds                                 
  1B3D  mov ds, ax                              
  1B3F  push si                                 
  1B40  push di                                 
  1B41  push 0x40                               
  1B43  push word ptr [bp + 8]                  
  1B46  push word ptr [bp + 6]                  
  1B49  push cs                                 
  1B4A  call 0x1afb                             
  1B4D  add sp, 6                               
  1B50  pop di                                  
  1B51  pop si                                  
  1B52  pop ds                                  
  1B53  pop bp                                  
  1B54  dec bp                                  
  1B55  retf                                    

;--- SetWaitCursor (seg5:1B56) ------------------------------
  1B56  mov ax, ss                              
  1B58  nop                                     
  1B59  inc bp                                  
  1B5A  push bp                                 
  1B5B  mov bp, sp                              
  1B5D  push ds                                 
  1B5E  mov ds, ax                              
  1B60  push si                                 
  1B61  push di                                 
  1B62  cmp word ptr [bp + 6], 0                
  1B66  je 0x1b71                               
  1B68  push 0                                  
  1B6A  push 0                                  
  1B6C  push 0x7f02                             
  1B6F  jmp 0x1b78                              
L_1B71:
  1B71  push 0                                  
  1B73  push 0                                  
  1B75  push 0x7f00                             
L_1B78:
  1B78  lcall 0, 0xffff                         ; USER.LoadCursor
  1B7D  push ax                                 
  1B7E  lcall 0, 0xffff                         ; USER.SetCursor
  1B83  pop di                                  
  1B84  pop si                                  
  1B85  pop ds                                  
  1B86  pop bp                                  
  1B87  dec bp                                  
  1B88  retf                                    

;--- RandomBelowImpl (seg5:1B89) ------------------------------
  1B89  mov ax, ss                              
  1B8B  nop                                     
  1B8C  inc bp                                  
  1B8D  push bp                                 
  1B8E  mov bp, sp                              
  1B90  push ds                                 
  1B91  mov ds, ax                              
  1B93  push si                                 
  1B94  push di                                 
  1B95  push 0                                  
  1B97  push 0x8000                             ; "w Creation Failed"
  1B9A  lcall 0, 0xffff                         ; rtl_rand
  1B9F  cdq                                     
  1BA0  push ax                                 
  1BA1  mov ax, word ptr [bp + 6]               
  1BA4  push dx                                 
  1BA5  cdq                                     
  1BA6  pop cx                                  
  1BA7  pop bx                                  
  1BA8  lcall 0, 0xffff                         ; rtl_lmul
  1BAD  push dx                                 
  1BAE  push ax                                 
  1BAF  lcall 0, 0xffff                         ; rtl_ldiv
  1BB4  pop di                                  
  1BB5  pop si                                  
  1BB6  pop ds                                  
  1BB7  pop bp                                  
  1BB8  dec bp                                  
  1BB9  retf                                    

;--- cWindow::vf0 (seg5:1BBA) ------------------------------
  1BBA  mov ax, ss                              
  1BBC  nop                                     
  1BBD  inc bp                                  
  1BBE  push bp                                 
  1BBF  mov bp, sp                              
  1BC1  push ds                                 
  1BC2  mov ds, ax                              
  1BC4  push si                                 
  1BC5  push di                                 
  1BC6  push word ptr [bp + 8]                  
  1BC9  push word ptr [bp + 6]                  
  1BCC  lcall 0, 0xffff                         ; cObject::vf0_nop
  1BD1  add sp, 4                               
  1BD4  les bx, ptr [bp + 6]                    
  1BD7  mov word ptr es:[bx + 4], 0             
  1BDD  pop di                                  
  1BDE  pop si                                  
  1BDF  pop ds                                  
  1BE0  pop bp                                  
  1BE1  dec bp                                  
  1BE2  retf                                    

;--- cWindow::SetHandle (seg5:1BE3) ------------------------------
  1BE3  mov ax, ss                              
  1BE5  nop                                     
  1BE6  inc bp                                  
  1BE7  push bp                                 
  1BE8  mov bp, sp                              
  1BEA  push ds                                 
  1BEB  mov ds, ax                              
  1BED  push si                                 
  1BEE  push di                                 
  1BEF  les bx, ptr [bp + 6]                    
  1BF2  mov ax, word ptr [bp + 0xa]             
  1BF5  mov word ptr es:[bx + 4], ax            
  1BF9  pop di                                  
  1BFA  pop si                                  
  1BFB  pop ds                                  
  1BFC  pop bp                                  
  1BFD  dec bp                                  
  1BFE  retf                                    

;--- GetSurfaceDC (seg5:1BFF) ------------------------------
  1BFF  mov ax, ss                              
  1C01  nop                                     
  1C02  push ds                                 
  1C03  mov ds, ax                              
  1C05  push si                                 
  1C06  push di                                 
  1C07  lcall 0, 0xffff                         ; GetSurfaceDC
  1C0C  pop di                                  
  1C0D  pop si                                  
  1C0E  pop ds                                  
  1C0F  retf                                    

;--- ReleaseSurfaceDC (seg5:1C10) ------------------------------
  1C10  mov ax, ss                              
  1C12  nop                                     
  1C13  inc bp                                  
  1C14  push bp                                 
  1C15  mov bp, sp                              
  1C17  push ds                                 
  1C18  mov ds, ax                              
  1C1A  push si                                 
  1C1B  push di                                 
  1C1C  push word ptr [bp + 0xa]                
  1C1F  lcall 0, 0xffff                         ; ReleaseSurfaceDCNop
  1C24  pop cx                                  
  1C25  pop di                                  
  1C26  pop si                                  
  1C27  pop ds                                  
  1C28  pop bp                                  
  1C29  dec bp                                  
  1C2A  retf                                    

;--- cWindow::InvalidateRect (seg5:1C2B) ------------------------------
  1C2B  mov ax, ss                              
  1C2D  nop                                     
  1C2E  inc bp                                  
  1C2F  push bp                                 
  1C30  mov bp, sp                              
  1C32  push ds                                 
  1C33  mov ds, ax                              
  1C35  push si                                 
  1C36  push di                                 
  1C37  les bx, ptr [bp + 6]                    
  1C3A  push word ptr es:[bx + 4]               
  1C3E  push ss                                 
  1C3F  lea ax, [bp + 0xa]                      
  1C42  push ax                                 
  1C43  push 0                                  
  1C45  lcall 0, 0xffff                         ; USER.InvalidateRect
  1C4A  pop di                                  
  1C4B  pop si                                  
  1C4C  pop ds                                  
  1C4D  pop bp                                  
  1C4E  dec bp                                  
  1C4F  retf                                    

;--- cWindow::InvalidateAll (seg5:1C50) ------------------------------
  1C50  mov ax, ss                              
  1C52  nop                                     
  1C53  inc bp                                  
  1C54  push bp                                 
  1C55  mov bp, sp                              
  1C57  push ds                                 
  1C58  mov ds, ax                              
  1C5A  push si                                 
  1C5B  push di                                 
  1C5C  les bx, ptr [bp + 6]                    
  1C5F  push word ptr es:[bx + 4]               
  1C63  push 0                                  
  1C65  push 0                                  
  1C67  push 0                                  
  1C69  lcall 0, 0xffff                         ; USER.InvalidateRect
  1C6E  pop di                                  
  1C6F  pop si                                  
  1C70  pop ds                                  
  1C71  pop bp                                  
  1C72  dec bp                                  
  1C73  retf                                    

;--- FillScreenBlack (seg5:1C74) ------------------------------
  1C74  mov ax, ss                              
  1C76  nop                                     
  1C77  inc bp                                  
  1C78  push bp                                 
  1C79  mov bp, sp                              
  1C7B  push ds                                 
  1C7C  mov ds, ax                              
  1C7E  sub sp, 0xa                             
  1C81  push si                                 
  1C82  push di                                 
  1C83  push word ptr [0x8fca]                  
  1C87  lcall 0, 0xffff                         ; USER.GetDC
  1C8C  mov word ptr [bp - 0xc], ax             
  1C8F  mov word ptr [bp - 8], 0xfc18           
  1C94  mov word ptr [bp - 4], 0x4e20           
  1C99  mov word ptr [bp - 0xa], 0xfc18         
  1C9E  mov word ptr [bp - 6], 0x4e20           
  1CA3  push ax                                 
  1CA4  push ss                                 
  1CA5  lea ax, [bp - 0xa]                      
  1CA8  push ax                                 
  1CA9  push 4                                  
  1CAB  lcall 0, 0xffff                         ; GDI.GetStockObject
  1CB0  push ax                                 
  1CB1  lcall 0, 0xffff                         ; USER.FillRect
  1CB6  push word ptr [0x8fca]                  
  1CBA  push word ptr [bp - 0xc]                
  1CBD  lcall 0, 0xffff                         ; USER.ReleaseDC
  1CC2  lcall 0, 0xffff                         ; DisplayClearSurface
  1CC7  pop di                                  
  1CC8  pop si                                  
  1CC9  lea sp, [bp - 2]                        
  1CCC  pop ds                                  
  1CCD  pop bp                                  
  1CCE  dec bp                                  
  1CCF  retf                                    
