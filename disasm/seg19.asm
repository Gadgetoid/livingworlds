; ================ SEGMENT 19 (CODE) len=0x1F66 file=0x26800 ================

;--- sub_19_0000 (seg19:0000) ------------------------------
  0000  db 0xff                                 
  0001  inc word ptr [bx + si]                  
  0003  add byte ptr [bx - 0x5e0], al           
  0007  inc word ptr [bx + si]                  
  0009  add byte ptr [bx + si], al              
  000B  add byte ptr [bx + si], al              
  000D  add byte ptr [bx + si], al              
  000F  add byte ptr [bx + si], al              
  0011  add ah, bl                              
  0013  inc word ptr [bx + si]                  
  0015  add byte ptr [di], al                   
  0017  add byte ptr [bx + si], al              
  0019  add bh, bh                              
  001B  inc word ptr [0x500]                    
  001F  add byte ptr [bx + si], al              
  0021  add bh, bh                              ; seg19:0000
  0023  dec word ptr [si - 0x6f30]              
  0027  inc bp                                  
  0028  push bp                                 
  0029  mov bp, sp                              
  002B  push ds                                 
  002C  mov ds, ax                              
  002E  sub sp, 0x48                            
  0031  push si                                 
  0032  push di                                 
  0033  mov ax, 0xffff                          ; SEG seg19:0000
  0036  mov bx, 0xffff                          ; seg19:000E
  0039  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  003E  mov word ptr [bp - 0x26], 0             
  0043  mov word ptr [bp - 0x28], 0             
  0048  mov word ptr [bp - 0x2a], 0             
  004D  mov word ptr [bp - 0x2c], 0             
  0052  push ss                                 
  0053  lea ax, [bp - 0x4a]                     
  0056  push ax                                 
  0057  lcall 0, 0xffff                         ; PushErrorFrame
  005C  add sp, 4                               
  005F  push ss                                 
  0060  lea ax, [bp - 0x48]                     
  0063  push ax                                 
  0064  lcall 0, 0xffff                         ; rtl_setjmp
  0069  or ax, ax                               
  006B  je 0x70                                 ; "Intl."
  006D  jmp 0x4c8                               
L_0070:
  0070  les bx, ptr [bp + 6]                    
  0073  push word ptr es:[bx + 0x18]            
  0077  push word ptr es:[bx + 0x16]            
  007B  push word ptr es:[bx + 0x14]            
  007F  push word ptr es:[bx + 6]               
  0083  push word ptr es:[bx + 4]               
  0087  lcall 0, 0xffff                         ; cArtFile::LoadImage
  008C  add sp, 0xa                             
  008F  les bx, ptr [bp + 6]                    
  0092  push word ptr es:[bx + 0x30]            
  0096  push word ptr es:[bx + 0x2e]            
  009A  push word ptr es:[bx + 0x18]            
  009E  push word ptr es:[bx + 0x16]            
  00A2  lcall 0, 0xffff                         ; cImage::Rect
  00A7  add sp, 4                               
  00AA  push dx                                 
  00AB  push ax                                 
  00AC  lcall 0, 0xffff                         ; cRect::Copy
  00B1  add sp, 8                               
  00B4  push 0x15                               
  00B6  lcall 0, 0xffff                         ; operator_new
  00BB  pop cx                                  
  00BC  mov word ptr [bp - 4], dx               
  00BF  mov word ptr [bp - 6], ax               
  00C2  or ax, dx                               
  00C4  je 0x103                                
  00C6  mov word ptr [bp - 0x18], 0xe           
  00CB  les bx, ptr [bp - 6]                    
  00CE  mov word ptr es:[bx + 2], 0x82c9        
  00D4  add word ptr ss:[0x10], 1               
  00DA  adc word ptr ss:[0x12], 0               
  00E0  mov word ptr es:[bx + 2], 0x82f4        
  00E6  add word ptr ss:[0x10], 1               
  00EC  adc word ptr ss:[0x12], 0               
  00F2  sub word ptr ss:[0x10], 2               
  00F8  sbb word ptr ss:[0x12], 0               
  00FE  mov word ptr [bp - 0x18], 6             
L_0103:
  0103  mov dx, word ptr [bp - 4]               
  0106  mov ax, word ptr [bp - 6]               
  0109  push dx                                 
  010A  push ax                                 
  010B  lcall 0, 0xffff                         ; ConstructObject
  0110  add sp, 4                               
  0113  mov word ptr [bp - 0x26], dx            
  0116  mov word ptr [bp - 0x28], ax            
  0119  push 8                                  
  011B  les bx, ptr [bp + 6]                    
  011E  push word ptr es:[bx + 0x30]            
  0122  push word ptr es:[bx + 0x2e]            
  0126  push dx                                 
  0127  push ax                                 
  0128  lcall 0, 0xffff                         ; cImage::CreateFromRect
  012D  add sp, 0xa                             
  0130  les bx, ptr [bp + 6]                    
  0133  push word ptr es:[bx + 0x30]            
  0137  push word ptr es:[bx + 0x2e]            
  013B  push word ptr es:[bx + 0x2c]            
  013F  push word ptr es:[bx + 0x2a]            
  0143  lcall 0, 0xffff                         ; cRect::CentreOnPoint
  0148  add sp, 8                               
  014B  push 0                                  
  014D  push word ptr [bp - 0x26]               
  0150  push word ptr [bp - 0x28]               
  0153  lcall 0, 0xffff                         ; cImage::Rect
  0158  add sp, 4                               
  015B  push dx                                 
  015C  push ax                                 
  015D  les bx, ptr [bp + 6]                    
  0160  push word ptr es:[bx + 0x18]            
  0164  push word ptr es:[bx + 0x16]            
  0168  lcall 0, 0xffff                         ; cImage::Rect
  016D  add sp, 4                               
  0170  push dx                                 
  0171  push ax                                 
  0172  push word ptr [bp - 0x26]               
  0175  push word ptr [bp - 0x28]               
  0178  les bx, ptr [bp + 6]                    
  017B  push word ptr es:[bx + 0x18]            
  017F  push word ptr es:[bx + 0x16]            
  0183  lcall 0, 0xffff                         ; BlitClipped
  0188  add sp, 0x12                            
  018B  push 8                                  
  018D  les bx, ptr [bp + 6]                    
  0190  les bx, ptr es:[bx + 8]                 
  0194  push word ptr es:[bx + 0x1c]            
  0198  push word ptr es:[bx + 0x1a]            
  019C  lcall 0, 0xffff                         ; cImage::Rect
  01A1  add sp, 4                               
  01A4  push dx                                 
  01A5  push ax                                 
  01A6  les bx, ptr [bp + 6]                    
  01A9  push word ptr es:[bx + 0x18]            
  01AD  push word ptr es:[bx + 0x16]            
  01B1  lcall 0, 0xffff                         ; cImage::CreateFromRect
  01B6  add sp, 0xa                             
  01B9  les bx, ptr [bp + 6]                    
  01BC  cmp word ptr es:[bx + 0x28], 3          
  01C1  jne 0x1f9                               
  01C3  push 0                                  
  01C5  push word ptr es:[bx + 0x30]            
  01C9  push word ptr es:[bx + 0x2e]            
  01CD  push word ptr [bp - 0x26]               
  01D0  push word ptr [bp - 0x28]               
  01D3  lcall 0, 0xffff                         ; cImage::Rect
  01D8  add sp, 4                               
  01DB  push dx                                 
  01DC  push ax                                 
  01DD  les bx, ptr [bp + 6]                    
  01E0  push word ptr es:[bx + 0x18]            
  01E4  push word ptr es:[bx + 0x16]            
  01E8  push word ptr [bp - 0x26]               
  01EB  push word ptr [bp - 0x28]               
  01EE  lcall 0, 0xffff                         ; BlitClipped
  01F3  add sp, 0x12                            
  01F6  jmp 0x48c                               
L_01F9:
  01F9  les bx, ptr [bp + 6]                    
  01FC  cmp word ptr es:[bx + 0x28], 1          
  0201  je 0x206                                
  0203  jmp 0x2f3                               
L_0206:
  0206  push 0                                  
  0208  push 0                                  
  020A  push word ptr es:[bx + 0xa]             
  020E  push word ptr es:[bx + 8]               
  0212  lcall 0, 0xffff                         ; cMonth::RestoreBackdrop
  0217  add sp, 8                               
  021A  les bx, ptr [bp + 6]                    
  021D  push word ptr es:[bx + 0xa]             
  0221  push word ptr es:[bx + 8]               
  0225  les bx, ptr es:[bx + 8]                 
  0229  mov bx, word ptr es:[bx + 2]            
  022D  lcall [bx + 0x18]                       
  0230  add sp, 4                               
  0233  push 0                                  
  0235  les bx, ptr [bp + 6]                    
  0238  push word ptr es:[bx + 0x18]            
  023C  push word ptr es:[bx + 0x16]            
  0240  lcall 0, 0xffff                         ; cImage::Rect
  0245  add sp, 4                               
  0248  push dx                                 
  0249  push ax                                 
  024A  les bx, ptr [bp + 6]                    
  024D  les bx, ptr es:[bx + 8]                 
  0251  push word ptr es:[bx + 0x18]            
  0255  push word ptr es:[bx + 0x16]            
  0259  lcall 0, 0xffff                         ; cImage::Rect
  025E  add sp, 4                               
  0261  push dx                                 
  0262  push ax                                 
  0263  les bx, ptr [bp + 6]                    
  0266  push word ptr es:[bx + 0x18]            
  026A  push word ptr es:[bx + 0x16]            
  026E  les bx, ptr es:[bx + 8]                 
  0272  push word ptr es:[bx + 0x18]            
  0276  push word ptr es:[bx + 0x16]            
  027A  lcall 0, 0xffff                         ; BlitClipped
  027F  add sp, 0x12                            
  0282  push word ptr [bp - 0x26]               
  0285  push word ptr [bp - 0x28]               
  0288  lcall 0, 0xffff                         ; cImage::Rect
  028D  add sp, 4                               
  0290  push dx                                 
  0291  push ax                                 
  0292  les bx, ptr [bp + 6]                    
  0295  les bx, ptr es:[bx + 8]                 
  0299  push word ptr es:[bx + 0x46]            
  029D  push word ptr es:[bx + 0x44]            
  02A1  lcall 0, 0xffff                         ; cImage::Rect
  02A6  add sp, 4                               
  02A9  push dx                                 
  02AA  push ax                                 
  02AB  push word ptr [bp - 0x26]               
  02AE  push word ptr [bp - 0x28]               
  02B1  les bx, ptr [bp + 6]                    
  02B4  les bx, ptr es:[bx + 8]                 
  02B8  push word ptr es:[bx + 0x46]            
  02BC  push word ptr es:[bx + 0x44]            
  02C0  lcall 0, 0xffff                         ; BlitBackdrop
  02C5  add sp, 0x10                            
  02C8  les bx, ptr [bp + 6]                    
  02CB  push word ptr es:[bx + 0x18]            
  02CF  push word ptr es:[bx + 0x16]            
  02D3  lcall 0, 0xffff                         ; cImage::Rect
  02D8  add sp, 4                               
  02DB  push dx                                 
  02DC  push ax                                 
  02DD  push word ptr [bp - 0x26]               
  02E0  push word ptr [bp - 0x28]               
  02E3  lcall 0, 0xffff                         ; cImage::Rect
  02E8  add sp, 4                               
  02EB  push dx                                 
  02EC  push ax                                 
  02ED  les bx, ptr [bp + 6]                    
  02F0  jmp 0x3ee                               
L_02F3:
  02F3  les bx, ptr [bp + 6]                    
  02F6  cmp word ptr es:[bx + 0x28], 2          
  02FB  je 0x300                                
  02FD  jmp 0x48c                               
L_0300:
  0300  push 0                                  
  0302  push 0                                  
  0304  push word ptr es:[bx + 0xa]             
  0308  push word ptr es:[bx + 8]               
  030C  lcall 0, 0xffff                         ; cMonth::RestoreBackdrop
  0311  add sp, 8                               
  0314  les bx, ptr [bp + 6]                    
  0317  push word ptr es:[bx + 0xa]             
  031B  push word ptr es:[bx + 8]               
  031F  les bx, ptr es:[bx + 8]                 
  0323  mov bx, word ptr es:[bx + 2]            
  0327  lcall [bx + 0x18]                       
  032A  add sp, 4                               
  032D  push 0                                  
  032F  les bx, ptr [bp + 6]                    
  0332  push word ptr es:[bx + 0x18]            
  0336  push word ptr es:[bx + 0x16]            
  033A  lcall 0, 0xffff                         ; cImage::Rect
  033F  add sp, 4                               
  0342  push dx                                 
  0343  push ax                                 
  0344  les bx, ptr [bp + 6]                    
  0347  les bx, ptr es:[bx + 8]                 
  034B  push word ptr es:[bx + 0x18]            
  034F  push word ptr es:[bx + 0x16]            
  0353  lcall 0, 0xffff                         ; cImage::Rect
  0358  add sp, 4                               
  035B  push dx                                 
  035C  push ax                                 
  035D  les bx, ptr [bp + 6]                    
  0360  push word ptr es:[bx + 0x18]            
  0364  push word ptr es:[bx + 0x16]            
  0368  les bx, ptr es:[bx + 8]                 
  036C  push word ptr es:[bx + 0x18]            
  0370  push word ptr es:[bx + 0x16]            
  0374  lcall 0, 0xffff                         ; BlitClipped
  0379  add sp, 0x12                            
  037C  push word ptr [bp - 0x26]               
  037F  push word ptr [bp - 0x28]               
  0382  lcall 0, 0xffff                         ; cImage::Rect
  0387  add sp, 4                               
  038A  push dx                                 
  038B  push ax                                 
  038C  les bx, ptr [bp + 6]                    
  038F  les bx, ptr es:[bx + 8]                 
  0393  push word ptr es:[bx + 0x46]            
  0397  push word ptr es:[bx + 0x44]            
  039B  lcall 0, 0xffff                         ; cImage::Rect
  03A0  add sp, 4                               
  03A3  push dx                                 
  03A4  push ax                                 
  03A5  push word ptr [bp - 0x26]               
  03A8  push word ptr [bp - 0x28]               
  03AB  les bx, ptr [bp + 6]                    
  03AE  les bx, ptr es:[bx + 8]                 
  03B2  push word ptr es:[bx + 0x46]            
  03B6  push word ptr es:[bx + 0x44]            
  03BA  lcall 0, 0xffff                         ; BlitBackdrop
  03BF  add sp, 0x10                            
  03C2  les bx, ptr [bp + 6]                    
  03C5  push word ptr es:[bx + 0x18]            
  03C9  push word ptr es:[bx + 0x16]            
  03CD  lcall 0, 0xffff                         ; cImage::Rect
  03D2  add sp, 4                               
  03D5  push dx                                 
  03D6  push ax                                 
  03D7  push word ptr [bp - 0x26]               
  03DA  push word ptr [bp - 0x28]               
  03DD  lcall 0, 0xffff                         ; cImage::Rect
  03E2  add sp, 4                               
  03E5  push dx                                 
  03E6  push ax                                 
  03E7  les bx, ptr [bp + 6]                    
  03EA  les bx, ptr es:[bx + 8]                 
L_03EE:
  03EE  push word ptr es:[bx + 0x18]            
  03F2  push word ptr es:[bx + 0x16]            
  03F6  push word ptr [bp - 0x26]               
  03F9  push word ptr [bp - 0x28]               
  03FC  lcall 0, 0xffff                         ; DrawMasked
  0401  add sp, 0x10                            
  0404  les bx, ptr [bp + 6]                    
  0407  push word ptr es:[bx + 0x34]            
  040B  push word ptr es:[bx + 0x32]            
  040F  push word ptr es:[bx + 0x30]            
  0413  push word ptr es:[bx + 0x2e]            
  0417  lcall 0, 0xffff                         ; cRect::Copy
  041C  add sp, 8                               
  041F  les bx, ptr [bp + 6]                    
  0422  les bx, ptr es:[bx + 8]                 
  0426  push word ptr es:[bx + 0x14]            
  042A  push word ptr es:[bx + 0x12]            
  042E  lcall 0, 0xffff                         ; cRect::Top
  0433  add sp, 4                               
  0436  push ax                                 
  0437  les bx, ptr [bp + 6]                    
  043A  les bx, ptr es:[bx + 8]                 
  043E  push word ptr es:[bx + 0x14]            
  0442  push word ptr es:[bx + 0x12]            
  0446  lcall 0, 0xffff                         ; cRect::Left
  044B  add sp, 4                               
  044E  push ax                                 
  044F  les bx, ptr [bp + 6]                    
  0452  push word ptr es:[bx + 0x30]            
  0456  push word ptr es:[bx + 0x2e]            
  045A  lcall 0, 0xffff                         ; cRect::Offset
  045F  add sp, 8                               
  0462  les bx, ptr [bp + 6]                    
  0465  les bx, ptr es:[bx + 8]                 
  0469  push word ptr es:[bx + 0x18]            
  046D  push word ptr es:[bx + 0x16]            
  0471  les bx, ptr [bp + 6]                    
  0474  push word ptr es:[bx + 0x18]            
  0478  push word ptr es:[bx + 0x16]            
  047C  push word ptr es:[bx + 0x1c]            
  0480  push word ptr es:[bx + 0x1a]            
  0484  lcall 0, 0xffff                         ; cDissolve::Attach
  0489  add sp, 0xc                             
L_048C:
  048C  mov ax, word ptr [bp - 0x2c]            
  048F  or ax, word ptr [bp - 0x2a]             
  0492  je 0x4a2                                
  0494  push word ptr [bp - 0x2a]               
  0497  push word ptr [bp - 0x2c]               
  049A  lcall 0, 0xffff                         ; operator_delete_far
  049F  add sp, 4                               
L_04A2:
  04A2  mov ax, word ptr [bp - 0x28]            
  04A5  or ax, word ptr [bp - 0x26]             
  04A8  je 0x4b8                                
  04AA  push word ptr [bp - 0x26]               
  04AD  push word ptr [bp - 0x28]               
  04B0  lcall 0, 0xffff                         ; operator_delete_far
  04B5  add sp, 4                               
L_04B8:
  04B8  les bx, ptr [bp + 6]                    
  04BB  mov word ptr es:[bx + 0x1e], 0          
  04C1  lcall 0, 0xffff                         ; PopErrorFrame
  04C6  jmp 0x513                               
L_04C8:
  04C8  mov ax, word ptr [bp - 0x2c]            
  04CB  or ax, word ptr [bp - 0x2a]             
  04CE  je 0x4de                                
  04D0  push word ptr [bp - 0x2a]               
  04D3  push word ptr [bp - 0x2c]               
  04D6  lcall 0, 0xffff                         ; operator_delete_far
  04DB  add sp, 4                               
L_04DE:
  04DE  mov ax, word ptr [bp - 0x28]            
  04E1  or ax, word ptr [bp - 0x26]             
  04E4  je 0x4f4                                
  04E6  push word ptr [bp - 0x26]               
  04E9  push word ptr [bp - 0x28]               
  04EC  lcall 0, 0xffff                         ; operator_delete_far
  04F1  add sp, 4                               
L_04F4:
  04F4  cmp byte ptr [bp - 0x49], 0             
  04F8  je 0x513                                
  04FA  lcall 0, 0xffff                         ; PopErrorFrame
  04FF  push word ptr [0x9860]                  
  0503  push word ptr [0x985e]                  
  0507  push word ptr [0x985c]                  
  050B  lcall 0, 0xffff                         ; rtl_throw_helper
  0510  add sp, 6                               
L_0513:
  0513  mov ax, word ptr [bp - 0x24]            
  0516  mov word ptr ss:[0x14], ax              
  051A  pop di                                  
  051B  pop si                                  
  051C  lea sp, [bp - 2]                        
  051F  pop ds                                  
  0520  pop bp                                  
  0521  dec bp                                  
  0522  retf                                    

;--- dead_cTDiss_DrawOverBackdrop (seg19:0523) ------------------------------
  0523  mov ax, ss                              
  0525  nop                                     
  0526  inc bp                                  
  0527  push bp                                 
  0528  mov bp, sp                              
  052A  push ds                                 
  052B  mov ds, ax                              
  052D  push si                                 
  052E  push di                                 
  052F  les bx, ptr [bp + 6]                    
  0532  cmp word ptr es:[bx + 0x28], 3          
  0537  je 0x53c                                
  0539  jmp 0x5c5                               
L_053C:
  053C  push word ptr es:[bx + 0x18]            
  0540  push word ptr es:[bx + 0x16]            
  0544  lcall 0, 0xffff                         ; cImage::Rect
  0549  add sp, 4                               
  054C  push dx                                 
  054D  push ax                                 
  054E  les bx, ptr [bp + 6]                    
  0551  les bx, ptr es:[bx + 8]                 
  0555  push word ptr es:[bx + 0x46]            
  0559  push word ptr es:[bx + 0x44]            
  055D  lcall 0, 0xffff                         ; cImage::Rect
  0562  add sp, 4                               
  0565  push dx                                 
  0566  push ax                                 
  0567  les bx, ptr [bp + 6]                    
  056A  push word ptr es:[bx + 0x18]            
  056E  push word ptr es:[bx + 0x16]            
  0572  les bx, ptr es:[bx + 8]                 
  0576  push word ptr es:[bx + 0x46]            
  057A  push word ptr es:[bx + 0x44]            
  057E  lcall 0, 0xffff                         ; BlitBackdrop
  0583  add sp, 0x10                            
  0586  les bx, ptr [bp + 6]                    
  0589  push word ptr es:[bx + 0x30]            
  058D  push word ptr es:[bx + 0x2e]            
  0591  push word ptr es:[bx + 0x18]            
  0595  push word ptr es:[bx + 0x16]            
  0599  lcall 0, 0xffff                         ; cImage::Rect
  059E  add sp, 4                               
  05A1  push dx                                 
  05A2  push ax                                 
  05A3  les bx, ptr [bp + 6]                    
  05A6  les bx, ptr es:[bx + 8]                 
  05AA  push word ptr es:[bx + 0x18]            
  05AE  push word ptr es:[bx + 0x16]            
  05B2  les bx, ptr [bp + 6]                    
  05B5  push word ptr es:[bx + 0x18]            
  05B9  push word ptr es:[bx + 0x16]            
  05BD  lcall 0, 0xffff                         ; DrawMasked
  05C2  add sp, 0x10                            
L_05C5:
  05C5  pop di                                  
  05C6  pop si                                  
  05C7  pop ds                                  
  05C8  pop bp                                  
  05C9  dec bp                                  
  05CA  retf                                    

;--- sub_19_05CB (seg19:05CB) ------------------------------
  05CB  db 0xff                                 
  05CC  inc word ptr [bx + si]                  
  05CE  add byte ptr [bx - 0x5e0], al           
  05D2  inc word ptr [bx + si]                  
  05D4  add byte ptr [bx + si], al              
  05D6  add byte ptr [bx + si], al              
  05D8  add byte ptr [bx + si], al              
  05DA  add byte ptr [bx + si], al              
  05DC  add ah, bl                              
  05DE  inc word ptr [bx + si]                  
  05E0  add byte ptr [di], al                   
  05E2  add byte ptr [bx + si], al              
  05E4  add bh, bh                              
  05E6  inc word ptr [0x500]                    
  05EA  add byte ptr [bx + si], al              
  05EC  add bh, bh                              ; seg19:05CB
  05EE  dec word ptr [si - 0x6f30]              
  05F2  inc bp                                  
  05F3  push bp                                 
  05F4  mov bp, sp                              
  05F6  push ds                                 
  05F7  mov ds, ax                              
  05F9  sub sp, 0x48                            
  05FC  push si                                 
  05FD  push di                                 
  05FE  mov ax, 0xffff                          ; SEG seg19:0000
  0601  mov bx, 0xffff                          ; seg19:05D9
  0604  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0609  mov word ptr [bp - 0x26], 0             
  060E  mov word ptr [bp - 0x28], 0             
  0613  mov word ptr [bp - 0x2a], 0             
  0618  mov word ptr [bp - 0x2c], 0             
  061D  les bx, ptr [bp + 6]                    
  0620  cmp word ptr es:[bx + 0x36], 0          
  0625  je 0x631                                
  0627  mov ax, word ptr [bp - 0x24]            
  062A  mov word ptr ss:[0x14], ax              
  062E  jmp 0xa9d                               
L_0631:
  0631  push ss                                 
  0632  lea ax, [bp - 0x4a]                     
  0635  push ax                                 
  0636  lcall 0, 0xffff                         ; PushErrorFrame
  063B  add sp, 4                               
  063E  push ss                                 
  063F  lea ax, [bp - 0x48]                     
  0642  push ax                                 
  0643  lcall 0, 0xffff                         ; rtl_setjmp
  0648  or ax, ax                               
  064A  je 0x64f                                
  064C  jmp 0xa4b                               
L_064F:
  064F  les bx, ptr [bp + 6]                    
  0652  cmp word ptr es:[bx + 0x28], 1          
  0657  je 0x663                                
  0659  cmp word ptr es:[bx + 0x28], 2          
  065E  je 0x663                                
  0660  jmp 0xa44                               
L_0663:
  0663  push 0xc                                
  0665  lcall 0, 0xffff                         ; operator_new
  066A  pop cx                                  
  066B  mov word ptr [bp - 4], dx               
  066E  mov word ptr [bp - 6], ax               
  0671  or ax, dx                               
  0673  je 0x6b2                                
  0675  mov word ptr [bp - 0x18], 0xe           
  067A  les bx, ptr [bp - 6]                    
  067D  mov word ptr es:[bx + 2], 0x82c9        
  0683  add word ptr ss:[0x10], 1               
  0689  adc word ptr ss:[0x12], 0               
  068F  mov word ptr es:[bx + 2], 0x8308        
  0695  add word ptr ss:[0x10], 1               
  069B  adc word ptr ss:[0x12], 0               
  06A1  sub word ptr ss:[0x10], 2               
  06A7  sbb word ptr ss:[0x12], 0               
  06AD  mov word ptr [bp - 0x18], 6             
L_06B2:
  06B2  mov dx, word ptr [bp - 4]               
  06B5  mov ax, word ptr [bp - 6]               
  06B8  push dx                                 
  06B9  push ax                                 
  06BA  lcall 0, 0xffff                         ; ConstructObject
  06BF  add sp, 4                               
  06C2  mov word ptr [bp - 0x2a], dx            
  06C5  mov word ptr [bp - 0x2c], ax            
  06C8  les bx, ptr [bp + 6]                    
  06CB  push word ptr es:[bx + 0x18]            
  06CF  push word ptr es:[bx + 0x16]            
  06D3  push word ptr es:[bx + 0x14]            
  06D7  push word ptr es:[bx + 6]               
  06DB  push word ptr es:[bx + 4]               
  06DF  lcall 0, 0xffff                         ; cArtFile::LoadImage
  06E4  add sp, 0xa                             
  06E7  push word ptr [bp - 0x2a]               
  06EA  push word ptr [bp - 0x2c]               
  06ED  les bx, ptr [bp + 6]                    
  06F0  push word ptr es:[bx + 0x18]            
  06F4  push word ptr es:[bx + 0x16]            
  06F8  lcall 0, 0xffff                         ; cImage::Rect
  06FD  add sp, 4                               
  0700  push dx                                 
  0701  push ax                                 
  0702  lcall 0, 0xffff                         ; cRect::Copy
  0707  add sp, 8                               
  070A  les bx, ptr [bp + 6]                    
  070D  push word ptr es:[bx + 0x30]            
  0711  push word ptr es:[bx + 0x2e]            
  0715  push word ptr [bp - 0x2a]               
  0718  push word ptr [bp - 0x2c]               
  071B  lcall 0, 0xffff                         ; cRect::Copy
  0720  add sp, 8                               
  0723  push word ptr [bp - 0x2a]               
  0726  push word ptr [bp - 0x2c]               
  0729  les bx, ptr [bp + 6]                    
  072C  push word ptr es:[bx + 0x2c]            
  0730  push word ptr es:[bx + 0x2a]            
  0734  lcall 0, 0xffff                         ; cRect::CentreOnPoint
  0739  add sp, 8                               
  073C  push 0                                  
  073E  push word ptr [bp - 0x26]               
  0741  push word ptr [bp - 0x28]               
  0744  lcall 0, 0xffff                         ; cImage::Rect
  0749  add sp, 4                               
  074C  push dx                                 
  074D  push ax                                 
  074E  push word ptr [bp - 0x2a]               
  0751  push word ptr [bp - 0x2c]               
  0754  push word ptr [bp - 0x26]               
  0757  push word ptr [bp - 0x28]               
  075A  les bx, ptr [bp + 6]                    
  075D  push word ptr es:[bx + 0x18]            
  0761  push word ptr es:[bx + 0x16]            
  0765  lcall 0, 0xffff                         ; BlitClipped
  076A  add sp, 0x12                            
  076D  push 8                                  
  076F  les bx, ptr [bp + 6]                    
  0772  les bx, ptr es:[bx + 8]                 
  0776  push word ptr es:[bx + 0x1c]            
  077A  push word ptr es:[bx + 0x1a]            
  077E  lcall 0, 0xffff                         ; cImage::Rect
  0783  add sp, 4                               
  0786  push dx                                 
  0787  push ax                                 
  0788  les bx, ptr [bp + 6]                    
  078B  push word ptr es:[bx + 0x18]            
  078F  push word ptr es:[bx + 0x16]            
  0793  lcall 0, 0xffff                         ; cImage::CreateFromRect
  0798  add sp, 0xa                             
  079B  les bx, ptr [bp + 6]                    
  079E  cmp word ptr es:[bx + 0x28], 3          
  07A3  jne 0x7e5                               
  07A5  push 0                                  
  07A7  push word ptr es:[bx + 0x18]            
  07AB  push word ptr es:[bx + 0x16]            
  07AF  lcall 0, 0xffff                         ; cImage::Rect
  07B4  add sp, 4                               
  07B7  push dx                                 
  07B8  push ax                                 
  07B9  push word ptr [bp - 0x26]               
  07BC  push word ptr [bp - 0x28]               
  07BF  lcall 0, 0xffff                         ; cImage::Rect
  07C4  add sp, 4                               
  07C7  push dx                                 
  07C8  push ax                                 
  07C9  les bx, ptr [bp + 6]                    
  07CC  push word ptr es:[bx + 0x18]            
  07D0  push word ptr es:[bx + 0x16]            
  07D4  push word ptr [bp - 0x26]               
  07D7  push word ptr [bp - 0x28]               
  07DA  lcall 0, 0xffff                         ; BlitClipped
  07DF  add sp, 0x12                            
  07E2  jmp 0xa18                               
L_07E5:
  07E5  les bx, ptr [bp + 6]                    
  07E8  cmp word ptr es:[bx + 0x28], 1          
  07ED  je 0x7f2                                
  07EF  jmp 0x8af                               
L_07F2:
  07F2  push 0                                  
  07F4  push word ptr es:[bx + 0x18]            
  07F8  push word ptr es:[bx + 0x16]            
  07FC  lcall 0, 0xffff                         ; cImage::Rect
  0801  add sp, 4                               
  0804  push dx                                 
  0805  push ax                                 
  0806  les bx, ptr [bp + 6]                    
  0809  les bx, ptr es:[bx + 8]                 
  080D  push word ptr es:[bx + 0x18]            
  0811  push word ptr es:[bx + 0x16]            
  0815  lcall 0, 0xffff                         ; cImage::Rect
  081A  add sp, 4                               
  081D  push dx                                 
  081E  push ax                                 
  081F  les bx, ptr [bp + 6]                    
  0822  push word ptr es:[bx + 0x18]            
  0826  push word ptr es:[bx + 0x16]            
  082A  les bx, ptr es:[bx + 8]                 
  082E  push word ptr es:[bx + 0x18]            
  0832  push word ptr es:[bx + 0x16]            
  0836  lcall 0, 0xffff                         ; BlitClipped
  083B  add sp, 0x12                            
  083E  push word ptr [bp - 0x26]               
  0841  push word ptr [bp - 0x28]               
  0844  lcall 0, 0xffff                         ; cImage::Rect
  0849  add sp, 4                               
  084C  push dx                                 
  084D  push ax                                 
  084E  les bx, ptr [bp + 6]                    
  0851  les bx, ptr es:[bx + 8]                 
  0855  push word ptr es:[bx + 0x46]            
  0859  push word ptr es:[bx + 0x44]            
  085D  lcall 0, 0xffff                         ; cImage::Rect
  0862  add sp, 4                               
  0865  push dx                                 
  0866  push ax                                 
  0867  push word ptr [bp - 0x26]               
  086A  push word ptr [bp - 0x28]               
  086D  les bx, ptr [bp + 6]                    
  0870  les bx, ptr es:[bx + 8]                 
  0874  push word ptr es:[bx + 0x46]            
  0878  push word ptr es:[bx + 0x44]            
  087C  lcall 0, 0xffff                         ; BlitBackdrop
  0881  add sp, 0x10                            
  0884  les bx, ptr [bp + 6]                    
  0887  push word ptr es:[bx + 0x18]            
  088B  push word ptr es:[bx + 0x16]            
  088F  lcall 0, 0xffff                         ; cImage::Rect
  0894  add sp, 4                               
  0897  push dx                                 
  0898  push ax                                 
  0899  push word ptr [bp - 0x26]               
  089C  push word ptr [bp - 0x28]               
  089F  lcall 0, 0xffff                         ; cImage::Rect
  08A4  add sp, 4                               
  08A7  push dx                                 
  08A8  push ax                                 
  08A9  les bx, ptr [bp + 6]                    
  08AC  jmp 0x97a                               
L_08AF:
  08AF  les bx, ptr [bp + 6]                    
  08B2  cmp word ptr es:[bx + 0x28], 2          
  08B7  je 0x8bc                                
  08B9  jmp 0xa18                               
L_08BC:
  08BC  push 0                                  
  08BE  push word ptr es:[bx + 0x18]            
  08C2  push word ptr es:[bx + 0x16]            
  08C6  lcall 0, 0xffff                         ; cImage::Rect
  08CB  add sp, 4                               
  08CE  push dx                                 
  08CF  push ax                                 
  08D0  les bx, ptr [bp + 6]                    
  08D3  les bx, ptr es:[bx + 8]                 
  08D7  push word ptr es:[bx + 0x18]            
  08DB  push word ptr es:[bx + 0x16]            
  08DF  lcall 0, 0xffff                         ; cImage::Rect
  08E4  add sp, 4                               
  08E7  push dx                                 
  08E8  push ax                                 
  08E9  les bx, ptr [bp + 6]                    
  08EC  push word ptr es:[bx + 0x18]            
  08F0  push word ptr es:[bx + 0x16]            
  08F4  les bx, ptr es:[bx + 8]                 
  08F8  push word ptr es:[bx + 0x18]            
  08FC  push word ptr es:[bx + 0x16]            
  0900  lcall 0, 0xffff                         ; BlitClipped
  0905  add sp, 0x12                            
  0908  push word ptr [bp - 0x26]               
  090B  push word ptr [bp - 0x28]               
  090E  lcall 0, 0xffff                         ; cImage::Rect
  0913  add sp, 4                               
  0916  push dx                                 
  0917  push ax                                 
  0918  les bx, ptr [bp + 6]                    
  091B  les bx, ptr es:[bx + 8]                 
  091F  push word ptr es:[bx + 0x46]            
  0923  push word ptr es:[bx + 0x44]            
  0927  lcall 0, 0xffff                         ; cImage::Rect
  092C  add sp, 4                               
  092F  push dx                                 
  0930  push ax                                 
  0931  push word ptr [bp - 0x26]               
  0934  push word ptr [bp - 0x28]               
  0937  les bx, ptr [bp + 6]                    
  093A  les bx, ptr es:[bx + 8]                 
  093E  push word ptr es:[bx + 0x46]            
  0942  push word ptr es:[bx + 0x44]            
  0946  lcall 0, 0xffff                         ; BlitBackdrop
  094B  add sp, 0x10                            
  094E  les bx, ptr [bp + 6]                    
  0951  push word ptr es:[bx + 0x18]            
  0955  push word ptr es:[bx + 0x16]            
  0959  lcall 0, 0xffff                         ; cImage::Rect
  095E  add sp, 4                               
  0961  push dx                                 
  0962  push ax                                 
  0963  push word ptr [bp - 0x26]               
  0966  push word ptr [bp - 0x28]               
  0969  lcall 0, 0xffff                         ; cImage::Rect
  096E  add sp, 4                               
  0971  push dx                                 
  0972  push ax                                 
  0973  les bx, ptr [bp + 6]                    
  0976  les bx, ptr es:[bx + 8]                 
L_097A:
  097A  push word ptr es:[bx + 0x18]            
  097E  push word ptr es:[bx + 0x16]            
  0982  push word ptr [bp - 0x26]               
  0985  push word ptr [bp - 0x28]               
  0988  lcall 0, 0xffff                         ; DrawMasked
  098D  add sp, 0x10                            
  0990  les bx, ptr [bp + 6]                    
  0993  push word ptr es:[bx + 0x34]            
  0997  push word ptr es:[bx + 0x32]            
  099B  push word ptr es:[bx + 0x30]            
  099F  push word ptr es:[bx + 0x2e]            
  09A3  lcall 0, 0xffff                         ; cRect::Copy
  09A8  add sp, 8                               
  09AB  les bx, ptr [bp + 6]                    
  09AE  les bx, ptr es:[bx + 8]                 
  09B2  push word ptr es:[bx + 0x14]            
  09B6  push word ptr es:[bx + 0x12]            
  09BA  lcall 0, 0xffff                         ; cRect::Top
  09BF  add sp, 4                               
  09C2  push ax                                 
  09C3  les bx, ptr [bp + 6]                    
  09C6  les bx, ptr es:[bx + 8]                 
  09CA  push word ptr es:[bx + 0x14]            
  09CE  push word ptr es:[bx + 0x12]            
  09D2  lcall 0, 0xffff                         ; cRect::Left
  09D7  add sp, 4                               
  09DA  push ax                                 
  09DB  les bx, ptr [bp + 6]                    
  09DE  push word ptr es:[bx + 0x30]            
  09E2  push word ptr es:[bx + 0x2e]            
  09E6  lcall 0, 0xffff                         ; cRect::Offset
  09EB  add sp, 8                               
  09EE  les bx, ptr [bp + 6]                    
  09F1  les bx, ptr es:[bx + 8]                 
  09F5  push word ptr es:[bx + 0x18]            
  09F9  push word ptr es:[bx + 0x16]            
  09FD  les bx, ptr [bp + 6]                    
  0A00  push word ptr es:[bx + 0x18]            
  0A04  push word ptr es:[bx + 0x16]            
  0A08  push word ptr es:[bx + 0x1c]            
  0A0C  push word ptr es:[bx + 0x1a]            
  0A10  lcall 0, 0xffff                         ; cDissolve::Attach
  0A15  add sp, 0xc                             
L_0A18:
  0A18  mov ax, word ptr [bp - 0x2c]            
  0A1B  or ax, word ptr [bp - 0x2a]             
  0A1E  je 0xa2e                                
  0A20  push word ptr [bp - 0x2a]               
  0A23  push word ptr [bp - 0x2c]               
  0A26  lcall 0, 0xffff                         ; operator_delete_far
  0A2B  add sp, 4                               
L_0A2E:
  0A2E  mov ax, word ptr [bp - 0x28]            
  0A31  or ax, word ptr [bp - 0x26]             
  0A34  je 0xa44                                
  0A36  push word ptr [bp - 0x26]               
  0A39  push word ptr [bp - 0x28]               
  0A3C  lcall 0, 0xffff                         ; operator_delete_far
  0A41  add sp, 4                               
L_0A44:
  0A44  lcall 0, 0xffff                         ; PopErrorFrame
  0A49  jmp 0xa96                               
L_0A4B:
  0A4B  mov ax, word ptr [bp - 0x2c]            
  0A4E  or ax, word ptr [bp - 0x2a]             
  0A51  je 0xa61                                
  0A53  push word ptr [bp - 0x2a]               
  0A56  push word ptr [bp - 0x2c]               
  0A59  lcall 0, 0xffff                         ; operator_delete_far
  0A5E  add sp, 4                               
L_0A61:
  0A61  mov ax, word ptr [bp - 0x28]            
  0A64  or ax, word ptr [bp - 0x26]             
  0A67  je 0xa77                                
  0A69  push word ptr [bp - 0x26]               
  0A6C  push word ptr [bp - 0x28]               
  0A6F  lcall 0, 0xffff                         ; operator_delete_far
  0A74  add sp, 4                               
L_0A77:
  0A77  cmp byte ptr [bp - 0x49], 0             
  0A7B  je 0xa96                                
  0A7D  lcall 0, 0xffff                         ; PopErrorFrame
  0A82  push word ptr [0x9860]                  
  0A86  push word ptr [0x985e]                  
  0A8A  push word ptr [0x985c]                  
  0A8E  lcall 0, 0xffff                         ; rtl_throw_helper
  0A93  add sp, 6                               
L_0A96:
  0A96  mov ax, word ptr [bp - 0x24]            
  0A99  mov word ptr ss:[0x14], ax              
L_0A9D:
  0A9D  pop di                                  
  0A9E  pop si                                  
  0A9F  lea sp, [bp - 2]                        
  0AA2  pop ds                                  
  0AA3  pop bp                                  
  0AA4  dec bp                                  
  0AA5  retf                                    

;--- cSep::vf0 (seg19:0AA6) ------------------------------
  0AA6  mov ax, ss                              
  0AA8  nop                                     
  0AA9  inc bp                                  
  0AAA  push bp                                 
  0AAB  mov bp, sp                              
  0AAD  push ds                                 
  0AAE  mov ds, ax                              
  0AB0  push si                                 
  0AB1  push di                                 
  0AB2  push word ptr [bp + 8]                  
  0AB5  push word ptr [bp + 6]                  
  0AB8  lcall 0, 0xffff                         ; cMonth::Init
  0ABD  add sp, 4                               
  0AC0  les bx, ptr [bp + 6]                    
  0AC3  mov word ptr es:[bx + 0x76], 0          
  0AC9  mov word ptr es:[bx + 0x74], 0          
  0ACF  mov word ptr es:[bx + 0x7a], 0          
  0AD5  mov word ptr es:[bx + 0x78], 0          
  0ADB  mov word ptr es:[bx + 0x7e], 0          
  0AE1  mov word ptr es:[bx + 0x7c], 0          
  0AE7  mov word ptr es:[bx + 0x84], 0          
  0AEE  mov word ptr es:[bx + 0x82], 0          
  0AF5  mov word ptr es:[bx + 0x88], 0          
  0AFC  mov word ptr es:[bx + 0x86], 0          
  0B03  mov word ptr es:[bx + 0x8c], 0          
  0B0A  mov word ptr es:[bx + 0x8a], 0          
  0B11  mov word ptr es:[bx + 0x90], 0          
  0B18  mov word ptr es:[bx + 0x8e], 0          
  0B1F  mov word ptr es:[bx + 0x94], 0          
  0B26  mov word ptr es:[bx + 0x92], 0          
  0B2D  pop di                                  
  0B2E  pop si                                  
  0B2F  pop ds                                  
  0B30  pop bp                                  
  0B31  dec bp                                  
  0B32  retf                                    

;--- sub_19_0B33 (seg19:0B33) ------------------------------
  0B33  db 0xff                                 
  0B34  inc word ptr [bx + si]                  
  0B36  add byte ptr [bx - 0x5e0], al           
  0B3A  inc word ptr [bx + si]                  
  0B3C  add byte ptr [bx + si], al              
  0B3E  add byte ptr [bx + si], al              
  0B40  add bh, bh                              ; seg6:12AA
  0B42  inc word ptr [bx + si]                  
  0B44  add byte ptr [bx - 0x9e0], al           
  0B48  inc word ptr [bx + si]                  
  0B4A  add byte ptr [bx + si], al              
  0B4C  add byte ptr [bx + si], al              
  0B4E  add bh, bh                              ; seg6:12AA
  0B50  inc word ptr [bx + si]                  
  0B52  add byte ptr [bx - 0xde0], al           
  0B56  inc word ptr [bx + si]                  
  0B58  add byte ptr [bx + si], al              
  0B5A  add byte ptr [bx + si], al              
  0B5C  add byte ptr [bx + si], al              
  0B5E  add byte ptr [bx + si], al              
  0B60  add ah, dl                              
  0B62  inc word ptr [bx + si]                  
  0B64  add byte ptr [di], al                   
  0B66  add byte ptr [bx + si], al              
  0B68  add bh, bh                              
  0B6A  inc word ptr [0x500]                    
  0B6E  add byte ptr [bx + si], al              
  0B70  add bh, bh                              ; seg19:0B33
  0B72  inc word ptr [bx + si]                  
  0B74  add byte ptr [di], al                   
  0B76  add byte ptr [bx + si], al              
  0B78  add bh, bh                              
  0B7A  call word ptr [0x500]                   
  0B7E  add byte ptr [bx + si], al              
  0B80  add bh, bh                              ; seg19:0B41
  0B82  inc word ptr [bx + si]                  
  0B84  add byte ptr [di], al                   
  0B86  add byte ptr [bx + si], al              
  0B88  add bh, bh                              
  0B8A  jmp word ptr [0x500]                    
  0B8E  add byte ptr [bx + si], al              
  0B90  add bh, bh                              ; seg19:0B4F
  0B92  dec word ptr [si - 0x6f30]              
  0B96  inc bp                                  
  0B97  push bp                                 
  0B98  mov bp, sp                              
  0B9A  push ds                                 
  0B9B  mov ds, ax                              
  0B9D  sub sp, 0x2a                            
  0BA0  push si                                 
  0BA1  push di                                 
  0BA2  mov ax, 0xffff                          ; SEG cSep::vf0
  0BA5  mov bx, 0xffff                          ; seg19:0B5D
  0BA8  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0BAD  push word ptr [bp + 8]                  
  0BB0  push word ptr [bp + 6]                  
  0BB3  lcall 0, 0xffff                         ; cMonth::CreateMembers
  0BB8  add sp, 4                               
  0BBB  les bx, ptr [bp + 6]                    
  0BBE  mov word ptr es:[bx + 0xe], 0x2328      
  0BC4  push 0xc                                
  0BC6  lcall 0, 0xffff                         ; operator_new
  0BCB  pop cx                                  
  0BCC  mov word ptr [bp - 4], dx               
  0BCF  mov word ptr [bp - 6], ax               
  0BD2  or ax, dx                               
  0BD4  je 0xc13                                
  0BD6  mov word ptr [bp - 0x20], 0xe           
  0BDB  les bx, ptr [bp - 6]                    
  0BDE  mov word ptr es:[bx + 2], 0x82c9        
  0BE4  add word ptr ss:[0x10], 1               
  0BEA  adc word ptr ss:[0x12], 0               
  0BF0  mov word ptr es:[bx + 2], 0x85a2        
  0BF6  add word ptr ss:[0x10], 1               
  0BFC  adc word ptr ss:[0x12], 0               
  0C02  sub word ptr ss:[0x10], 2               
  0C08  sbb word ptr ss:[0x12], 0               
  0C0E  mov word ptr [bp - 0x20], 6             
L_0C13:
  0C13  mov dx, word ptr [bp - 4]               
  0C16  mov ax, word ptr [bp - 6]               
  0C19  push dx                                 
  0C1A  push ax                                 
  0C1B  lcall 0, 0xffff                         ; ConstructObject
  0C20  add sp, 4                               
  0C23  les bx, ptr [bp + 6]                    
  0C26  mov word ptr es:[bx + 0x84], dx         
  0C2B  mov word ptr es:[bx + 0x82], ax         
  0C30  push 0xc                                
  0C32  lcall 0, 0xffff                         ; operator_new
  0C37  pop cx                                  
  0C38  mov word ptr [bp - 8], dx               
  0C3B  mov word ptr [bp - 0xa], ax             
  0C3E  or ax, dx                               
  0C40  je 0xc7f                                
  0C42  mov word ptr [bp - 0x20], 0x1e          
  0C47  les bx, ptr [bp - 0xa]                  
  0C4A  mov word ptr es:[bx + 2], 0x82c9        
  0C50  add word ptr ss:[0x10], 1               
  0C56  adc word ptr ss:[0x12], 0               
  0C5C  mov word ptr es:[bx + 2], 0x85a2        
  0C62  add word ptr ss:[0x10], 1               
  0C68  adc word ptr ss:[0x12], 0               
  0C6E  sub word ptr ss:[0x10], 2               
  0C74  sbb word ptr ss:[0x12], 0               
  0C7A  mov word ptr [bp - 0x20], 0x16          
L_0C7F:
  0C7F  mov dx, word ptr [bp - 8]               
  0C82  mov ax, word ptr [bp - 0xa]             
  0C85  push dx                                 
  0C86  push ax                                 
  0C87  lcall 0, 0xffff                         ; ConstructObject
  0C8C  add sp, 4                               
  0C8F  les bx, ptr [bp + 6]                    
  0C92  mov word ptr es:[bx + 0x88], dx         
  0C97  mov word ptr es:[bx + 0x86], ax         
  0C9C  push 0xc                                
  0C9E  lcall 0, 0xffff                         ; operator_new
  0CA3  pop cx                                  
  0CA4  mov word ptr [bp - 0xc], dx             
  0CA7  mov word ptr [bp - 0xe], ax             
  0CAA  or ax, dx                               
  0CAC  je 0xceb                                
  0CAE  mov word ptr [bp - 0x20], 0x2e          
  0CB3  les bx, ptr [bp - 0xe]                  
  0CB6  mov word ptr es:[bx + 2], 0x82c9        
  0CBC  add word ptr ss:[0x10], 1               
  0CC2  adc word ptr ss:[0x12], 0               
  0CC8  mov word ptr es:[bx + 2], 0x85a2        
  0CCE  add word ptr ss:[0x10], 1               
  0CD4  adc word ptr ss:[0x12], 0               
  0CDA  sub word ptr ss:[0x10], 2               
  0CE0  sbb word ptr ss:[0x12], 0               
  0CE6  mov word ptr [bp - 0x20], 0x26          
L_0CEB:
  0CEB  mov dx, word ptr [bp - 0xc]             
  0CEE  mov ax, word ptr [bp - 0xe]             
  0CF1  push dx                                 
  0CF2  push ax                                 
  0CF3  lcall 0, 0xffff                         ; ConstructObject
  0CF8  add sp, 4                               
  0CFB  les bx, ptr [bp + 6]                    
  0CFE  mov word ptr es:[bx + 0x94], dx         
  0D03  mov word ptr es:[bx + 0x92], ax         
  0D08  mov ax, word ptr [bp - 0x2c]            
  0D0B  mov word ptr ss:[0x14], ax              
  0D0F  pop di                                  
  0D10  pop si                                  
  0D11  lea sp, [bp - 2]                        
  0D14  pop ds                                  
  0D15  pop bp                                  
  0D16  dec bp                                  
  0D17  retf                                    

;--- cSep::vf2 (seg19:0D18) ------------------------------
  0D18  mov ax, ss                              
  0D1A  nop                                     
  0D1B  inc bp                                  
  0D1C  push bp                                 
  0D1D  mov bp, sp                              
  0D1F  push ds                                 
  0D20  mov ds, ax                              
  0D22  push si                                 
  0D23  push di                                 
  0D24  sub word ptr ss:[0x10], 1               
  0D2A  sbb word ptr ss:[0x12], 0               
  0D30  mov ax, word ptr [bp + 6]               
  0D33  or ax, word ptr [bp + 8]                
  0D36  jne 0xd3b                               
  0D38  jmp 0xee3                               
L_0D3B:
  0D3B  les bx, ptr [bp + 6]                    
  0D3E  mov word ptr es:[bx + 2], 0x8786        
  0D44  mov ax, word ptr es:[bx + 0x74]         
  0D48  or ax, word ptr es:[bx + 0x76]          
  0D4C  je 0xd6d                                
  0D4E  push word ptr es:[bx + 0x76]            
  0D52  push word ptr es:[bx + 0x74]            
  0D56  lcall 0, 0xffff                         ; operator_delete_far
  0D5B  add sp, 4                               
  0D5E  les bx, ptr [bp + 6]                    
  0D61  mov word ptr es:[bx + 0x76], 0          
  0D67  mov word ptr es:[bx + 0x74], 0          
L_0D6D:
  0D6D  les bx, ptr [bp + 6]                    
  0D70  mov ax, word ptr es:[bx + 0x78]         
  0D74  or ax, word ptr es:[bx + 0x7a]          
  0D78  je 0xd99                                
  0D7A  push word ptr es:[bx + 0x7a]            
  0D7E  push word ptr es:[bx + 0x78]            
  0D82  lcall 0, 0xffff                         ; operator_delete_far
  0D87  add sp, 4                               
  0D8A  les bx, ptr [bp + 6]                    
  0D8D  mov word ptr es:[bx + 0x7a], 0          
  0D93  mov word ptr es:[bx + 0x78], 0          
L_0D99:
  0D99  les bx, ptr [bp + 6]                    
  0D9C  mov ax, word ptr es:[bx + 0x7c]         
  0DA0  or ax, word ptr es:[bx + 0x7e]          
  0DA4  je 0xdc5                                
  0DA6  push word ptr es:[bx + 0x7e]            
  0DAA  push word ptr es:[bx + 0x7c]            
  0DAE  lcall 0, 0xffff                         ; operator_delete_far
  0DB3  add sp, 4                               
  0DB6  les bx, ptr [bp + 6]                    
  0DB9  mov word ptr es:[bx + 0x7e], 0          
  0DBF  mov word ptr es:[bx + 0x7c], 0          
L_0DC5:
  0DC5  les bx, ptr [bp + 6]                    
  0DC8  mov ax, word ptr es:[bx + 0x82]         
  0DCD  or ax, word ptr es:[bx + 0x84]          
  0DD2  je 0xdf7                                
  0DD4  push word ptr es:[bx + 0x84]            
  0DD9  push word ptr es:[bx + 0x82]            
  0DDE  lcall 0, 0xffff                         ; operator_delete_far
  0DE3  add sp, 4                               
  0DE6  les bx, ptr [bp + 6]                    
  0DE9  mov word ptr es:[bx + 0x84], 0          
  0DF0  mov word ptr es:[bx + 0x82], 0          
L_0DF7:
  0DF7  les bx, ptr [bp + 6]                    
  0DFA  mov ax, word ptr es:[bx + 0x86]         
  0DFF  or ax, word ptr es:[bx + 0x88]          
  0E04  je 0xe29                                
  0E06  push word ptr es:[bx + 0x88]            
  0E0B  push word ptr es:[bx + 0x86]            
  0E10  lcall 0, 0xffff                         ; operator_delete_far
  0E15  add sp, 4                               
  0E18  les bx, ptr [bp + 6]                    
  0E1B  mov word ptr es:[bx + 0x88], 0          
  0E22  mov word ptr es:[bx + 0x86], 0          
L_0E29:
  0E29  les bx, ptr [bp + 6]                    
  0E2C  mov ax, word ptr es:[bx + 0x8a]         
  0E31  or ax, word ptr es:[bx + 0x8c]          
  0E36  je 0xe5b                                
  0E38  push word ptr es:[bx + 0x8c]            
  0E3D  push word ptr es:[bx + 0x8a]            
  0E42  lcall 0, 0xffff                         ; operator_delete_far
  0E47  add sp, 4                               
  0E4A  les bx, ptr [bp + 6]                    
  0E4D  mov word ptr es:[bx + 0x8c], 0          
  0E54  mov word ptr es:[bx + 0x8a], 0          
L_0E5B:
  0E5B  les bx, ptr [bp + 6]                    
  0E5E  mov ax, word ptr es:[bx + 0x8e]         
  0E63  or ax, word ptr es:[bx + 0x90]          
  0E68  je 0xe8d                                
  0E6A  push word ptr es:[bx + 0x90]            
  0E6F  push word ptr es:[bx + 0x8e]            
  0E74  lcall 0, 0xffff                         ; operator_delete_far
  0E79  add sp, 4                               
  0E7C  les bx, ptr [bp + 6]                    
  0E7F  mov word ptr es:[bx + 0x90], 0          
  0E86  mov word ptr es:[bx + 0x8e], 0          
L_0E8D:
  0E8D  les bx, ptr [bp + 6]                    
  0E90  mov ax, word ptr es:[bx + 0x92]         
  0E95  or ax, word ptr es:[bx + 0x94]          
  0E9A  je 0xebf                                
  0E9C  push word ptr es:[bx + 0x94]            
  0EA1  push word ptr es:[bx + 0x92]            
  0EA6  lcall 0, 0xffff                         ; operator_delete_far
  0EAB  add sp, 4                               
  0EAE  les bx, ptr [bp + 6]                    
  0EB1  mov word ptr es:[bx + 0x94], 0          
  0EB8  mov word ptr es:[bx + 0x92], 0          
L_0EBF:
  0EBF  push 0                                  
  0EC1  push word ptr [bp + 8]                  
  0EC4  push word ptr [bp + 6]                  
  0EC7  lcall 0, 0xffff                         ; cMonth::Destroy
  0ECC  add sp, 6                               
  0ECF  test byte ptr [bp + 0xa], 1             
  0ED3  je 0xee3                                
  0ED5  push word ptr [bp + 8]                  
  0ED8  push word ptr [bp + 6]                  
  0EDB  lcall 0, 0xffff                         ; operator_delete
  0EE0  add sp, 4                               
L_0EE3:
  0EE3  pop di                                  
  0EE4  pop si                                  
  0EE5  pop ds                                  
  0EE6  pop bp                                  
  0EE7  dec bp                                  
  0EE8  retf                                    

;--- cSep::vf7 (seg19:0EE9) ------------------------------
  0EE9  mov ax, ss                              
  0EEB  nop                                     
  0EEC  inc bp                                  
  0EED  push bp                                 
  0EEE  mov bp, sp                              
  0EF0  push ds                                 
  0EF1  mov ds, ax                              
  0EF3  push si                                 
  0EF4  push di                                 
  0EF5  push word ptr [bp + 0xc]                
  0EF8  push word ptr [bp + 0xa]                
  0EFB  push word ptr [bp + 8]                  
  0EFE  push word ptr [bp + 6]                  
  0F01  lcall 0, 0xffff                         ; cMonth::AttachArt
  0F06  add sp, 8                               
  0F09  les bx, ptr [bp + 6]                    
  0F0C  push word ptr es:[bx + 0x2e]            
  0F10  push word ptr es:[bx + 0x2c]            
  0F14  push 0x2328                             
  0F17  push word ptr es:[bx + 0x32]            
  0F1B  push word ptr es:[bx + 0x30]            
  0F1F  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  0F24  add sp, 0xa                             
  0F27  les bx, ptr [bp + 6]                    
  0F2A  push word ptr es:[bx + 0x3e]            
  0F2E  push word ptr es:[bx + 0x3c]            
  0F32  push 0x2328                             
  0F35  push word ptr es:[bx + 0x32]            
  0F39  push word ptr es:[bx + 0x30]            
  0F3D  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  0F42  add sp, 0xa                             
  0F45  les bx, ptr [bp + 6]                    
  0F48  push word ptr es:[bx + 0x3a]            
  0F4C  push word ptr es:[bx + 0x38]            
  0F50  push 0x2328                             
  0F53  push word ptr es:[bx + 0x32]            
  0F57  push word ptr es:[bx + 0x30]            
  0F5B  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  0F60  add sp, 0xa                             
  0F63  les bx, ptr [bp + 6]                    
  0F66  push word ptr es:[bx + 0x46]            
  0F6A  push word ptr es:[bx + 0x44]            
  0F6E  push 0x232a                             
  0F71  push word ptr es:[bx + 0x32]            
  0F75  push word ptr es:[bx + 0x30]            
  0F79  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0F7E  add sp, 0xa                             
  0F81  pop di                                  
  0F82  pop si                                  
  0F83  pop ds                                  
  0F84  pop bp                                  
  0F85  dec bp                                  
  0F86  retf                                    

;--- sub_19_0F87 (seg19:0F87) ------------------------------
  0F87  db 0xff                                 
  0F88  inc word ptr [bx + si]                  
  0F8A  add byte ptr [bx - 0x5e0], al           
  0F8E  inc word ptr [bx + si]                  
  0F90  add byte ptr [bx + si], al              
  0F92  add byte ptr [bx + si], al              
  0F94  add bh, bh                              ; seg8:1B48
  0F96  inc word ptr [bx + si]                  
  0F98  add byte ptr [bx - 0x9e0], al           
  0F9C  inc word ptr [bx + si]                  
  0F9E  add byte ptr [bx + si], al              
  0FA0  add byte ptr [bx + si], al              
  0FA2  add bh, bh                              ; seg6:12BC
  0FA4  inc word ptr [bx + si]                  
  0FA6  add byte ptr [bx - 0xde0], al           
  0FAA  inc word ptr [bx + si]                  
  0FAC  add byte ptr [bx + si], al              
  0FAE  add byte ptr [bx + si], al              
  0FB0  add bh, bh                              ; seg8:1B5B
  0FB2  inc word ptr [bx + si]                  
  0FB4  add byte ptr [bx - 0x11e0], al          
  0FB8  inc word ptr [bx + si]                  
  0FBA  add byte ptr [bx + si], al              
  0FBC  add byte ptr [bx + si], al              
  0FBE  add bh, bh                              ; seg6:12E4
  0FC0  inc word ptr [bx + si]                  
  0FC2  add byte ptr [bx - 0x15e0], al          
  0FC6  inc word ptr [bx + si]                  
  0FC8  add byte ptr [bx + si], al              
  0FCA  add byte ptr [bx + si], al              
  0FCC  add bh, bh                              ; seg6:12E4
  0FCE  inc word ptr [bx + si]                  
  0FD0  add byte ptr [bx - 0x19e0], al          
  0FD4  inc word ptr [bx + si]                  
  0FD6  add byte ptr [bx + si], al              
  0FD8  add byte ptr [bx + si], al              
  0FDA  add bh, bh                              ; seg9:1A1A
  0FDC  inc word ptr [bx + si]                  
  0FDE  add byte ptr [bx - 0x1de0], al          
  0FE2  inc word ptr [bx + si]                  
  0FE4  add byte ptr [bx + si], al              
  0FE6  add byte ptr [bx + si], al              
  0FE8  add bh, bh                              ; seg6:12CF
  0FEA  inc word ptr [bx + si]                  
  0FEC  add byte ptr [bx - 0x21e0], al          
  0FF0  inc word ptr [bx + si]                  
  0FF2  add byte ptr [bx + si], al              
  0FF4  add byte ptr [bx + si], al              
  0FF6  add byte ptr [bx + si], al              
  0FF8  add byte ptr [bx + si], al              
  0FFA  add al, al                              
  0FFC  inc word ptr [bx + si]                  
  0FFE  add byte ptr [di], al                   
  1000  add byte ptr [bx + si], al              
  1002  add bh, bh                              
  1004  inc word ptr [0x500]                    
  1008  add byte ptr [bx + si], al              
  100A  add bh, bh                              ; seg19:0F87
  100C  inc word ptr [bx + si]                  
  100E  add byte ptr [di], al                   
  1010  add byte ptr [bx + si], al              
  1012  add bh, bh                              
  1014  call word ptr [0x500]                   
  1018  add byte ptr [bx + si], al              
  101A  add bh, bh                              ; seg19:0F95
  101C  inc word ptr [bx + si]                  
  101E  add byte ptr [di], al                   
  1020  add byte ptr [bx + si], al              
  1022  add bh, bh                              
  1024  jmp word ptr [0x500]                    
  1028  add byte ptr [bx + si], al              
  102A  add bh, bh                              ; seg19:0FA3
  102C  inc word ptr [bx + si]                  
  102E  add byte ptr [di], al                   
  1030  add byte ptr [bx + si], al              
  1032  add bh, bh                              
  1034  push word ptr [0x500]                   
  1038  add byte ptr [bx + si], al              
  103A  add bh, bh                              ; seg19:0FB1
  103C  inc word ptr [bx + si]                  
  103E  add byte ptr [di], al                   
  1040  add byte ptr [bx + si], al              
  1042  add bh, bh                              
  1044  inc word ptr [bp]                       
  1047  add ax, 0                               
  104A  add bh, bh                              ; seg19:0FBF
  104C  inc word ptr [bx + si]                  
  104E  add byte ptr [di], al                   
  1050  add byte ptr [bx + si], al              
  1052  add bh, bh                              
  1054  call word ptr [bp]                      
  1057  add ax, 0                               
  105A  add bh, bh                              ; seg19:0FCD
  105C  inc word ptr [bx + si]                  
  105E  add byte ptr [di], al                   
  1060  add byte ptr [bx + si], al              
  1062  add bh, bh                              
  1064  jmp word ptr [bp]                       
  1067  add ax, 0                               
  106A  add bh, bh                              ; seg19:0FDB
  106C  inc word ptr [bx + si]                  
  106E  add byte ptr [di], al                   
  1070  add byte ptr [bx + si], al              
  1072  add bh, bh                              
  1074  push word ptr [bp]                      
  1077  add ax, 0                               
  107A  add bh, bh                              ; seg19:0FE9
  107C  dec word ptr [si - 0x6f30]              
  1080  inc bp                                  
  1081  push bp                                 
  1082  mov bp, sp                              
  1084  push ds                                 
  1085  mov ds, ax                              
  1087  sub sp, 0x68                            ; "Borland Intl."
  108A  push si                                 
  108B  push di                                 
  108C  mov ax, 0xffff                          ; SEG cSep::vf0
  108F  mov bx, 0xffff                          ; seg19:0FF7
  1092  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1097  mov word ptr [bp - 0x42], 0             
  109C  mov word ptr [bp - 0x44], 0             
  10A1  mov word ptr [bp - 0x46], 0             
  10A6  mov word ptr [bp - 0x48], 0             
  10AB  mov word ptr [bp - 0x4a], 0             
  10B0  mov word ptr [bp - 0x4c], 0             ; "orland C++ - Copyright 1994 Borland Intl."
  10B5  push ss                                 
  10B6  lea ax, [bp - 0x6a]                     ; "rland Intl."
  10B9  push ax                                 
  10BA  lcall 0, 0xffff                         ; PushErrorFrame
  10BF  add sp, 4                               
  10C2  push ss                                 
  10C3  lea ax, [bp - 0x68]                     ; "Borland Intl."
  10C6  push ax                                 
  10C7  lcall 0, 0xffff                         ; rtl_setjmp
  10CC  or ax, ax                               
  10CE  je 0x10d3                               
  10D0  jmp 0x1775                              
L_10D3:
  10D3  push word ptr [bp + 0xc]                
  10D6  push word ptr [bp + 0xa]                
  10D9  lcall 0, 0xffff                         ; cArtEvent::Kind
  10DE  add sp, 4                               
  10E1  dec ax                                  
  10E2  mov bx, ax                              
  10E4  cmp bx, 0x16                            
  10E7  jbe 0x10ec                              
  10E9  jmp 0x1757                              
L_10EC:
  10EC  add bx, bx                              
  10EE  jmp word ptr cs:[bx + 0x18ce]           
  10F3  push 0x38                               
  10F5  lcall 0, 0xffff                         ; operator_new
  10FA  pop cx                                  
  10FB  mov word ptr [bp - 4], dx               
  10FE  mov word ptr [bp - 6], ax               
  1101  or ax, dx                               
  1103  je 0x1154                               
  1105  mov word ptr [bp - 0x34], 0xe           
  110A  les bx, ptr [bp - 6]                    
  110D  mov word ptr es:[bx + 2], 0x82c9        
  1113  add word ptr ss:[0x10], 1               
  1119  adc word ptr ss:[0x12], 0               
  111F  mov word ptr es:[bx + 2], 0x853a        
  1125  add word ptr ss:[0x10], 1               
  112B  adc word ptr ss:[0x12], 0               
  1131  mov word ptr es:[bx + 2], 0x854e        
  1137  add word ptr ss:[0x10], 1               
  113D  adc word ptr ss:[0x12], 0               
  1143  sub word ptr ss:[0x10], 3               
  1149  sbb word ptr ss:[0x12], 0               
  114F  mov word ptr [bp - 0x34], 6             
L_1154:
  1154  mov dx, word ptr [bp - 4]               
  1157  mov ax, word ptr [bp - 6]               
  115A  push dx                                 
  115B  push ax                                 
  115C  lcall 0, 0xffff                         ; ConstructObject
  1161  add sp, 4                               
  1164  les bx, ptr [bp + 6]                    
  1167  mov word ptr es:[bx + 0x76], dx         
  116B  mov word ptr es:[bx + 0x74], ax         
  116F  push word ptr [bp + 0xc]                
  1172  push word ptr [bp + 0xa]                
  1175  push word ptr es:[bx + 0x32]            
  1179  push word ptr es:[bx + 0x30]            
  117D  push word ptr [bp + 8]                  
  1180  push bx                                 
  1181  push word ptr es:[bx + 0x76]            
  1185  push word ptr es:[bx + 0x74]            
  1189  lcall 0, 0xffff                         ; cGraphic::Attach
  118E  add sp, 0x10                            
  1191  push 3                                  
  1193  push 0x14                               
  1195  push word ptr [bp + 0x10]               
  1198  push word ptr [bp + 0xe]                
  119B  push 0x2329                             
  119E  les bx, ptr [bp + 6]                    
  11A1  push word ptr es:[bx + 0x76]            
  11A5  push word ptr es:[bx + 0x74]            
  11A9  jmp 0x132d                              
  11AC  push 0x38                               
  11AE  lcall 0, 0xffff                         ; operator_new
  11B3  pop cx                                  
  11B4  mov word ptr [bp - 8], dx               
  11B7  mov word ptr [bp - 0xa], ax             
  11BA  or ax, dx                               
  11BC  je 0x121f                               
  11BE  mov word ptr [bp - 0x34], 0x1e          
  11C3  les bx, ptr [bp - 0xa]                  
  11C6  mov word ptr es:[bx + 2], 0x82c9        
  11CC  add word ptr ss:[0x10], 1               
  11D2  adc word ptr ss:[0x12], 0               
  11D8  mov word ptr es:[bx + 2], 0x853a        
  11DE  add word ptr ss:[0x10], 1               
  11E4  adc word ptr ss:[0x12], 0               
  11EA  mov word ptr es:[bx + 2], 0x854e        
  11F0  add word ptr ss:[0x10], 1               
  11F6  adc word ptr ss:[0x12], 0               
  11FC  mov word ptr es:[bx + 2], 0x8656        
  1202  add word ptr ss:[0x10], 1               
  1208  adc word ptr ss:[0x12], 0               
  120E  sub word ptr ss:[0x10], 4               
  1214  sbb word ptr ss:[0x12], 0               
  121A  mov word ptr [bp - 0x34], 0x16          
L_121F:
  121F  mov dx, word ptr [bp - 8]               
  1222  mov ax, word ptr [bp - 0xa]             
  1225  push dx                                 
  1226  push ax                                 
  1227  lcall 0, 0xffff                         ; ConstructObject
  122C  add sp, 4                               
  122F  les bx, ptr [bp + 6]                    
  1232  mov word ptr es:[bx + 0x7a], dx         
  1236  mov word ptr es:[bx + 0x78], ax         
  123A  push word ptr [bp + 0xc]                
  123D  push word ptr [bp + 0xa]                
  1240  push word ptr es:[bx + 0x32]            
  1244  push word ptr es:[bx + 0x30]            
  1248  push word ptr [bp + 8]                  
  124B  push bx                                 
  124C  push word ptr es:[bx + 0x7a]            
  1250  push word ptr es:[bx + 0x78]            
  1254  lcall 0, 0xffff                         ; cGraphic::Attach
  1259  add sp, 0x10                            
  125C  push 3                                  
  125E  push 3                                  
  1260  push word ptr [bp + 0x10]               
  1263  push word ptr [bp + 0xe]                
  1266  push 0x9a                               
  1269  les bx, ptr [bp + 6]                    
  126C  push word ptr es:[bx + 0x7a]            
  1270  push word ptr es:[bx + 0x78]            
  1274  jmp 0x132d                              
  1277  push 0x38                               
  1279  lcall 0, 0xffff                         ; operator_new
  127E  pop cx                                  
  127F  mov word ptr [bp - 0xc], dx             
  1282  mov word ptr [bp - 0xe], ax             
  1285  or ax, dx                               
  1287  je 0x12d8                               
  1289  mov word ptr [bp - 0x34], 0x2e          
  128E  les bx, ptr [bp - 0xe]                  
  1291  mov word ptr es:[bx + 2], 0x82c9        
  1297  add word ptr ss:[0x10], 1               
  129D  adc word ptr ss:[0x12], 0               
  12A3  mov word ptr es:[bx + 2], 0x853a        
  12A9  add word ptr ss:[0x10], 1               
  12AF  adc word ptr ss:[0x12], 0               
  12B5  mov word ptr es:[bx + 2], 0x854e        
  12BB  add word ptr ss:[0x10], 1               
  12C1  adc word ptr ss:[0x12], 0               
  12C7  sub word ptr ss:[0x10], 3               
  12CD  sbb word ptr ss:[0x12], 0               
  12D3  mov word ptr [bp - 0x34], 0x26          
L_12D8:
  12D8  mov dx, word ptr [bp - 0xc]             
  12DB  mov ax, word ptr [bp - 0xe]             
  12DE  push dx                                 
  12DF  push ax                                 
  12E0  lcall 0, 0xffff                         ; ConstructObject
  12E5  add sp, 4                               
  12E8  les bx, ptr [bp + 6]                    
  12EB  mov word ptr es:[bx + 0x7e], dx         
  12EF  mov word ptr es:[bx + 0x7c], ax         
  12F3  push word ptr [bp + 0xc]                
  12F6  push word ptr [bp + 0xa]                
  12F9  push word ptr es:[bx + 0x32]            
  12FD  push word ptr es:[bx + 0x30]            
  1301  push word ptr [bp + 8]                  
  1304  push bx                                 
  1305  push word ptr es:[bx + 0x7e]            
  1309  push word ptr es:[bx + 0x7c]            
  130D  lcall 0, 0xffff                         ; cGraphic::Attach
  1312  add sp, 0x10                            
  1315  push 1                                  
  1317  push 3                                  
  1319  push word ptr [bp + 0x10]               
  131C  push word ptr [bp + 0xe]                
  131F  push 0x232b                             
  1322  les bx, ptr [bp + 6]                    
  1325  push word ptr es:[bx + 0x7e]            
  1329  push word ptr es:[bx + 0x7c]            
L_132D:
  132D  lcall 0, 0xffff                         ; cTDiss::Spawn
  1332  add sp, 0xe                             
  1335  push word ptr [bp + 8]                  
  1338  push word ptr [bp + 6]                  
  133B  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1340  add sp, 4                               
  1343  jmp 0x176d                              
  1346  push 0x32                               
  1348  lcall 0, 0xffff                         ; operator_new
  134D  pop cx                                  
  134E  mov word ptr [bp - 0x10], dx            
  1351  mov word ptr [bp - 0x12], ax            
  1354  or ax, dx                               
  1356  je 0x13a7                               
  1358  mov word ptr [bp - 0x34], 0x3e          
  135D  les bx, ptr [bp - 0x12]                 
  1360  mov word ptr es:[bx + 2], 0x82c9        
  1366  add word ptr ss:[0x10], 1               
  136C  adc word ptr ss:[0x12], 0               
  1372  mov word ptr es:[bx + 2], 0x853a        
  1378  add word ptr ss:[0x10], 1               
  137E  adc word ptr ss:[0x12], 0               
  1384  mov word ptr es:[bx + 2], 0x8602        
  138A  add word ptr ss:[0x10], 1               
  1390  adc word ptr ss:[0x12], 0               
  1396  sub word ptr ss:[0x10], 3               
  139C  sbb word ptr ss:[0x12], 0               
  13A2  mov word ptr [bp - 0x34], 0x36          
L_13A7:
  13A7  mov dx, word ptr [bp - 0x10]            
  13AA  mov ax, word ptr [bp - 0x12]            
  13AD  push dx                                 
  13AE  push ax                                 
  13AF  lcall 0, 0xffff                         ; ConstructObject
  13B4  add sp, 4                               
  13B7  mov word ptr [bp - 0x42], dx            
  13BA  mov word ptr [bp - 0x44], ax            
  13BD  push word ptr [bp + 0xc]                
  13C0  push word ptr [bp + 0xa]                
  13C3  les bx, ptr [bp + 6]                    
  13C6  push word ptr es:[bx + 0x32]            
  13CA  push word ptr es:[bx + 0x30]            
  13CE  push word ptr [bp + 8]                  
  13D1  push bx                                 
  13D2  push dx                                 
  13D3  push ax                                 
  13D4  lcall 0, 0xffff                         ; cGraphic::Attach
  13D9  add sp, 0x10                            
  13DC  push word ptr [bp + 0x10]               
  13DF  push word ptr [bp + 0xe]                
  13E2  push word ptr [bp - 0x42]               
  13E5  push word ptr [bp - 0x44]               
  13E8  lcall 0, 0xffff                         ; cCloud::Load
  13ED  add sp, 8                               
  13F0  push word ptr [bp - 0x42]               
  13F3  push word ptr [bp - 0x44]               
  13F6  les bx, ptr [bp + 6]                    
  13F9  push word ptr es:[bx + 0x84]            
  13FE  push word ptr es:[bx + 0x82]            
  1403  lcall 0, 0xffff                         ; cList::Append
  1408  add sp, 8                               
  140B  jmp 0x176d                              
  140E  push 0x1c                               
  1410  lcall 0, 0xffff                         ; operator_new
  1415  pop cx                                  
  1416  mov word ptr [bp - 0x14], dx            
  1419  mov word ptr [bp - 0x16], ax            
  141C  or ax, dx                               
  141E  je 0x146f                               
  1420  mov word ptr [bp - 0x34], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  1425  les bx, ptr [bp - 0x16]                 
  1428  mov word ptr es:[bx + 2], 0x82c9        
  142E  add word ptr ss:[0x10], 1               
  1434  adc word ptr ss:[0x12], 0               
  143A  mov word ptr es:[bx + 2], 0x853a        
  1440  add word ptr ss:[0x10], 1               
  1446  adc word ptr ss:[0x12], 0               
  144C  mov word ptr es:[bx + 2], 0x84f6        
  1452  add word ptr ss:[0x10], 1               
  1458  adc word ptr ss:[0x12], 0               
  145E  sub word ptr ss:[0x10], 3               
  1464  sbb word ptr ss:[0x12], 0               
  146A  mov word ptr [bp - 0x34], 0x46          
L_146F:
  146F  mov dx, word ptr [bp - 0x14]            
  1472  mov ax, word ptr [bp - 0x16]            
  1475  push dx                                 
  1476  push ax                                 
  1477  lcall 0, 0xffff                         ; ConstructObject
  147C  add sp, 4                               
  147F  mov word ptr [bp - 0x46], dx            
  1482  mov word ptr [bp - 0x48], ax            
  1485  push word ptr [bp + 0xc]                
  1488  push word ptr [bp + 0xa]                
  148B  les bx, ptr [bp + 6]                    
  148E  push word ptr es:[bx + 0x32]            
  1492  push word ptr es:[bx + 0x30]            
  1496  push word ptr [bp + 8]                  
  1499  push bx                                 
  149A  push dx                                 
  149B  push ax                                 
  149C  lcall 0, 0xffff                         ; cGraphic::Attach
  14A1  add sp, 0x10                            
  14A4  push 1                                  
  14A6  les bx, ptr [bp + 0xa]                  
  14A9  push word ptr es:[bx + 0xe]             
  14AD  push word ptr [bp - 0x46]               
  14B0  push word ptr [bp - 0x48]               
  14B3  les bx, ptr [bp - 0x48]                 
  14B6  mov bx, word ptr es:[bx + 2]            
  14BA  lcall [bx + 0xc]                        
  14BD  add sp, 8                               
  14C0  push word ptr [bp - 0x46]               
  14C3  push word ptr [bp - 0x48]               
  14C6  les bx, ptr [bp + 6]                    
  14C9  push word ptr es:[bx + 0x88]            
  14CE  push word ptr es:[bx + 0x86]            
  14D3  lcall 0, 0xffff                         ; cList::Append
  14D8  add sp, 8                               
  14DB  jmp 0x176d                              
  14DE  push 0x1c                               
  14E0  lcall 0, 0xffff                         ; operator_new
  14E5  pop cx                                  
  14E6  mov word ptr [bp - 0x18], dx            
  14E9  mov word ptr [bp - 0x1a], ax            
  14EC  or ax, dx                               
  14EE  je 0x153f                               
  14F0  mov word ptr [bp - 0x34], 0x5e          ; "ight 1994 Borland Intl."
  14F5  les bx, ptr [bp - 0x1a]                 
  14F8  mov word ptr es:[bx + 2], 0x82c9        
  14FE  add word ptr ss:[0x10], 1               
  1504  adc word ptr ss:[0x12], 0               
  150A  mov word ptr es:[bx + 2], 0x853a        
  1510  add word ptr ss:[0x10], 1               
  1516  adc word ptr ss:[0x12], 0               
  151C  mov word ptr es:[bx + 2], 0x84f6        
  1522  add word ptr ss:[0x10], 1               
  1528  adc word ptr ss:[0x12], 0               
  152E  sub word ptr ss:[0x10], 3               
  1534  sbb word ptr ss:[0x12], 0               
  153A  mov word ptr [bp - 0x34], 0x56          ; " - Copyright 1994 Borland Intl."
L_153F:
  153F  mov dx, word ptr [bp - 0x18]            
  1542  mov ax, word ptr [bp - 0x1a]            
  1545  push dx                                 
  1546  push ax                                 
  1547  lcall 0, 0xffff                         ; ConstructObject
  154C  add sp, 4                               
  154F  les bx, ptr [bp + 6]                    
  1552  mov word ptr es:[bx + 0x90], dx         
  1557  mov word ptr es:[bx + 0x8e], ax         
  155C  push word ptr [bp + 0xc]                
  155F  push word ptr [bp + 0xa]                
  1562  push word ptr es:[bx + 0x32]            
  1566  push word ptr es:[bx + 0x30]            
  156A  push word ptr [bp + 8]                  
  156D  push bx                                 
  156E  push word ptr es:[bx + 0x90]            
  1573  push word ptr es:[bx + 0x8e]            
  1578  lcall 0, 0xffff                         ; cGraphic::Attach
  157D  add sp, 0x10                            
  1580  push 1                                  
  1582  push 0x2366                             
  1585  les bx, ptr [bp + 6]                    
  1588  push word ptr es:[bx + 0x90]            
  158D  push word ptr es:[bx + 0x8e]            
  1592  les bx, ptr es:[bx + 0x8e]              
  1597  mov bx, word ptr es:[bx + 2]            
  159B  lcall [bx + 0xc]                        
  159E  add sp, 8                               
  15A1  jmp 0x176d                              
  15A4  push 0x40                               
  15A6  lcall 0, 0xffff                         ; operator_new
  15AB  pop cx                                  
  15AC  mov word ptr [bp - 0x1c], dx            
  15AF  mov word ptr [bp - 0x1e], ax            
  15B2  or ax, dx                               
  15B4  je 0x1617                               
  15B6  mov word ptr [bp - 0x34], 0x6e          ; "d Intl."
  15BB  les bx, ptr [bp - 0x1e]                 
  15BE  mov word ptr es:[bx + 2], 0x82c9        
  15C4  add word ptr ss:[0x10], 1               
  15CA  adc word ptr ss:[0x12], 0               
  15D0  mov word ptr es:[bx + 2], 0x853a        
  15D6  add word ptr ss:[0x10], 1               
  15DC  adc word ptr ss:[0x12], 0               
  15E2  mov word ptr es:[bx + 2], 0x8616        
  15E8  add word ptr ss:[0x10], 1               
  15EE  adc word ptr ss:[0x12], 0               
  15F4  mov word ptr es:[bx + 2], 0x86be        
  15FA  add word ptr ss:[0x10], 1               
  1600  adc word ptr ss:[0x12], 0               
  1606  sub word ptr ss:[0x10], 4               
  160C  sbb word ptr ss:[0x12], 0               
  1612  mov word ptr [bp - 0x34], 0x66          ; "4 Borland Intl."
L_1617:
  1617  mov dx, word ptr [bp - 0x1c]            
  161A  mov ax, word ptr [bp - 0x1e]            
  161D  push dx                                 
  161E  push ax                                 
  161F  lcall 0, 0xffff                         ; ConstructObject
  1624  add sp, 4                               
  1627  les bx, ptr [bp + 6]                    
  162A  mov word ptr es:[bx + 0x8c], dx         
  162F  mov word ptr es:[bx + 0x8a], ax         
  1634  push word ptr [bp + 0xc]                
  1637  push word ptr [bp + 0xa]                
  163A  push word ptr es:[bx + 0x32]            
  163E  push word ptr es:[bx + 0x30]            
  1642  push word ptr [bp + 8]                  
  1645  push bx                                 
  1646  push word ptr es:[bx + 0x8c]            
  164B  push word ptr es:[bx + 0x8a]            
  1650  lcall 0, 0xffff                         ; cGraphic::Attach
  1655  add sp, 0x10                            
  1658  push 0xbf                               
  165B  push 0x23be                             
  165E  push 0xa                                
  1660  push 0x23be                             
  1663  les bx, ptr [bp + 6]                    
  1666  push word ptr es:[bx + 0x8c]            
  166B  push word ptr es:[bx + 0x8a]            
  1670  lcall 0, 0xffff                         ; cSStar::Spawn
  1675  add sp, 0xc                             
  1678  jmp 0x176d                              
  167B  push 0x30                               
  167D  lcall 0, 0xffff                         ; operator_new
  1682  pop cx                                  
  1683  mov word ptr [bp - 0x20], dx            
  1686  mov word ptr [bp - 0x22], ax            
  1689  or ax, dx                               
  168B  je 0x16ee                               
  168D  mov word ptr [bp - 0x34], 0x7e          
  1692  les bx, ptr [bp - 0x22]                 
  1695  mov word ptr es:[bx + 2], 0x82c9        
  169B  add word ptr ss:[0x10], 1               
  16A1  adc word ptr ss:[0x12], 0               
  16A7  mov word ptr es:[bx + 2], 0x853a        
  16AD  add word ptr ss:[0x10], 1               
  16B3  adc word ptr ss:[0x12], 0               
  16B9  mov word ptr es:[bx + 2], 0x8512        
  16BF  add word ptr ss:[0x10], 1               
  16C5  adc word ptr ss:[0x12], 0               
  16CB  mov word ptr es:[bx + 2], 0x8526        
  16D1  add word ptr ss:[0x10], 1               
  16D7  adc word ptr ss:[0x12], 0               
  16DD  sub word ptr ss:[0x10], 4               
  16E3  sbb word ptr ss:[0x12], 0               
  16E9  mov word ptr [bp - 0x34], 0x76          
L_16EE:
  16EE  mov dx, word ptr [bp - 0x20]            
  16F1  mov ax, word ptr [bp - 0x22]            
  16F4  push dx                                 
  16F5  push ax                                 
  16F6  lcall 0, 0xffff                         ; ConstructObject
  16FB  add sp, 4                               
  16FE  mov word ptr [bp - 0x4a], dx            
  1701  mov word ptr [bp - 0x4c], ax            ; "orland C++ - Copyright 1994 Borland Intl."
  1704  push word ptr [bp + 0xc]                
  1707  push word ptr [bp + 0xa]                
  170A  les bx, ptr [bp + 6]                    
  170D  push word ptr es:[bx + 0x32]            
  1711  push word ptr es:[bx + 0x30]            
  1715  push word ptr [bp + 8]                  
  1718  push bx                                 
  1719  push dx                                 
  171A  push ax                                 
  171B  lcall 0, 0xffff                         ; cGraphic::Attach
  1720  add sp, 0x10                            
  1723  push 0x14                               
  1725  push 1                                  
  1727  push 1                                  
  1729  push 0xe8                               
  172C  push word ptr [bp - 0x4a]               
  172F  push word ptr [bp - 0x4c]               ; "orland C++ - Copyright 1994 Borland Intl."
  1732  lcall 0, 0xffff                         ; cFireFly::Load
  1737  add sp, 0xc                             
  173A  push word ptr [bp - 0x4a]               
  173D  push word ptr [bp - 0x4c]               ; "orland C++ - Copyright 1994 Borland Intl."
  1740  les bx, ptr [bp + 6]                    
  1743  push word ptr es:[bx + 0x94]            
  1748  push word ptr es:[bx + 0x92]            
  174D  lcall 0, 0xffff                         ; cList::Append
  1752  add sp, 8                               
  1755  jmp 0x176d                              
L_1757:
  1757  mov ax, word ptr [bp + 0xa]             
  175A  or ax, word ptr [bp + 0xc]              
  175D  je 0x176d                               
  175F  push word ptr [bp + 0xc]                
  1762  push word ptr [bp + 0xa]                
  1765  lcall 0, 0xffff                         ; operator_delete_far
  176A  add sp, 4                               
L_176D:
  176D  lcall 0, 0xffff                         ; PopErrorFrame
  1772  jmp 0x18be                              
L_1775:
  1775  mov ax, word ptr [bp - 0x44]            
  1778  or ax, word ptr [bp - 0x42]             
  177B  je 0x178b                               
  177D  push word ptr [bp - 0x42]               
  1780  push word ptr [bp - 0x44]               
  1783  lcall 0, 0xffff                         ; operator_delete_far
  1788  add sp, 4                               
L_178B:
  178B  mov ax, word ptr [bp - 0x48]            
  178E  or ax, word ptr [bp - 0x46]             
  1791  je 0x17a1                               
  1793  push word ptr [bp - 0x46]               
  1796  push word ptr [bp - 0x48]               
  1799  lcall 0, 0xffff                         ; operator_delete_far
  179E  add sp, 4                               
L_17A1:
  17A1  mov ax, word ptr [bp - 0x4c]            ; "orland C++ - Copyright 1994 Borland Intl."
  17A4  or ax, word ptr [bp - 0x4a]             
  17A7  je 0x17b7                               
  17A9  push word ptr [bp - 0x4a]               
  17AC  push word ptr [bp - 0x4c]               ; "orland C++ - Copyright 1994 Borland Intl."
  17AF  lcall 0, 0xffff                         ; operator_delete_far
  17B4  add sp, 4                               
L_17B7:
  17B7  les bx, ptr [bp + 6]                    
  17BA  mov ax, word ptr es:[bx + 0x74]         
  17BE  or ax, word ptr es:[bx + 0x76]          
  17C2  je 0x17e3                               
  17C4  push word ptr es:[bx + 0x76]            
  17C8  push word ptr es:[bx + 0x74]            
  17CC  lcall 0, 0xffff                         ; operator_delete_far
  17D1  add sp, 4                               
  17D4  les bx, ptr [bp + 6]                    
  17D7  mov word ptr es:[bx + 0x76], 0          
  17DD  mov word ptr es:[bx + 0x74], 0          
L_17E3:
  17E3  les bx, ptr [bp + 6]                    
  17E6  mov ax, word ptr es:[bx + 0x78]         
  17EA  or ax, word ptr es:[bx + 0x7a]          
  17EE  je 0x180f                               
  17F0  push word ptr es:[bx + 0x7a]            
  17F4  push word ptr es:[bx + 0x78]            
  17F8  lcall 0, 0xffff                         ; operator_delete_far
  17FD  add sp, 4                               
  1800  les bx, ptr [bp + 6]                    
  1803  mov word ptr es:[bx + 0x7a], 0          
  1809  mov word ptr es:[bx + 0x78], 0          
L_180F:
  180F  les bx, ptr [bp + 6]                    
  1812  mov ax, word ptr es:[bx + 0x7c]         
  1816  or ax, word ptr es:[bx + 0x7e]          
  181A  je 0x183b                               
  181C  push word ptr es:[bx + 0x7e]            
  1820  push word ptr es:[bx + 0x7c]            
  1824  lcall 0, 0xffff                         ; operator_delete_far
  1829  add sp, 4                               
  182C  les bx, ptr [bp + 6]                    
  182F  mov word ptr es:[bx + 0x7e], 0          
  1835  mov word ptr es:[bx + 0x7c], 0          
L_183B:
  183B  les bx, ptr [bp + 6]                    
  183E  mov ax, word ptr es:[bx + 0x8a]         
  1843  or ax, word ptr es:[bx + 0x8c]          
  1848  je 0x186d                               
  184A  push word ptr es:[bx + 0x8c]            
  184F  push word ptr es:[bx + 0x8a]            
  1854  lcall 0, 0xffff                         ; operator_delete_far
  1859  add sp, 4                               
  185C  les bx, ptr [bp + 6]                    
  185F  mov word ptr es:[bx + 0x8c], 0          
  1866  mov word ptr es:[bx + 0x8a], 0          
L_186D:
  186D  les bx, ptr [bp + 6]                    
  1870  mov ax, word ptr es:[bx + 0x8e]         
  1875  or ax, word ptr es:[bx + 0x90]          
  187A  je 0x189f                               
  187C  push word ptr es:[bx + 0x90]            
  1881  push word ptr es:[bx + 0x8e]            
  1886  lcall 0, 0xffff                         ; operator_delete_far
  188B  add sp, 4                               
  188E  les bx, ptr [bp + 6]                    
  1891  mov word ptr es:[bx + 0x90], 0          
  1898  mov word ptr es:[bx + 0x8e], 0          
L_189F:
  189F  cmp byte ptr [bp - 0x69], 0             ; "orland Intl."
  18A3  je 0x18be                               
  18A5  lcall 0, 0xffff                         ; PopErrorFrame
  18AA  push word ptr [0x9860]                  
  18AE  push word ptr [0x985e]                  
  18B2  push word ptr [0x985c]                  
  18B6  lcall 0, 0xffff                         ; rtl_throw_helper
  18BB  add sp, 6                               
L_18BE:
  18BE  mov ax, word ptr [bp - 0x40]            
  18C1  mov word ptr ss:[0x14], ax              
  18C5  pop di                                  
  18C6  pop si                                  
  18C7  lea sp, [bp - 2]                        
  18CA  pop ds                                  
  18CB  pop bp                                  
  18CC  dec bp                                  
  18CD  retf                                    
  18CE  jnp 0x18e6                              
  18D0  push di                                 
  18D1  pop ss                                  
  18D2  push di                                 
  18D3  pop ss                                  
  18D4  adc byte ptr [si + 0x5711], ch          
  18D9  pop ss                                  
  18DA  push di                                 
  18DB  pop ss                                  
  18DC  push di                                 
  18DD  pop ss                                  
  18DE  push di                                 
  18DF  pop ss                                  
  18E0  ja 0x18f4                               
  18E2  inc si                                  
  18E3  adc dx, word ptr [bx + 0x17]            
L_18E6:
  18E6  push di                                 
  18E7  pop ss                                  
  18E8  push di                                 
  18E9  pop ss                                  
  18EA  push di                                 
  18EB  pop ss                                  
  18EC  push di                                 
  18ED  pop ss                                  
  18EE  push di                                 
  18EF  pop ss                                  
  18F0  push di                                 
  18F1  pop ss                                  
  18F2  movsb byte ptr es:[di], byte ptr [si]   
  18F3  adc ax, 0x14de                          
  18F6  push di                                 
  18F7  pop ss                                  
  18F8  push di                                 
  18F9  pop ss                                  
  18FA  push cs                                 
  18FB  adc al, 0x8c                            
  18FD  rcl byte ptr [bx + si + 0x5545]         
  1901  mov bp, sp                              
  1903  push ds                                 
  1904  mov ds, ax                              
  1906  sub sp, 8                               
  1909  push si                                 
  190A  push di                                 
  190B  les bx, ptr [bp + 6]                    
  190E  mov ax, word ptr es:[bx + 0x8e]         
  1913  or ax, word ptr es:[bx + 0x90]          
  1918  je 0x1933                               
  191A  push word ptr es:[bx + 0x90]            
  191F  push word ptr es:[bx + 0x8e]            
  1924  les bx, ptr es:[bx + 0x8e]              
  1929  mov bx, word ptr es:[bx + 2]            
  192D  lcall [bx + 0x10]                       
  1930  add sp, 4                               
L_1933:
  1933  les bx, ptr [bp + 6]                    
  1936  push word ptr es:[bx + 0x88]            
  193B  push word ptr es:[bx + 0x86]            
  1940  lcall 0, 0xffff                         ; cList::Count
  1945  add sp, 4                               
  1948  mov word ptr [bp - 4], ax               
  194B  mov word ptr [bp - 6], 0                
  1950  jmp 0x1989                              
L_1952:
  1952  push word ptr [bp - 6]                  
  1955  les bx, ptr [bp + 6]                    
  1958  push word ptr es:[bx + 0x88]            
  195D  push word ptr es:[bx + 0x86]            
  1962  les bx, ptr es:[bx + 0x86]              
  1967  mov bx, word ptr es:[bx + 2]            
  196B  lcall [bx + 0xc]                        
  196E  add sp, 6                               
  1971  mov word ptr [bp - 8], dx               
  1974  mov word ptr [bp - 0xa], ax             
  1977  push dx                                 
  1978  push ax                                 
  1979  les bx, ptr [bp - 0xa]                  
  197C  mov bx, word ptr es:[bx + 2]            
  1980  lcall [bx + 0x10]                       
  1983  add sp, 4                               
  1986  inc word ptr [bp - 6]                   
L_1989:
  1989  mov ax, word ptr [bp - 6]               
  198C  cmp ax, word ptr [bp - 4]               
  198F  jl 0x1952                               
  1991  les bx, ptr [bp + 6]                    
  1994  mov ax, word ptr es:[bx + 0x74]         
  1998  or ax, word ptr es:[bx + 0x76]          
  199C  je 0x19ac                               
  199E  push word ptr es:[bx + 0x76]            
  19A2  push word ptr es:[bx + 0x74]            
  19A6  les bx, ptr es:[bx + 0x74]              
  19AA  jmp 0x19e0                              
L_19AC:
  19AC  les bx, ptr [bp + 6]                    
  19AF  mov ax, word ptr es:[bx + 0x78]         
  19B3  or ax, word ptr es:[bx + 0x7a]          
  19B7  je 0x19c7                               
  19B9  push word ptr es:[bx + 0x7a]            
  19BD  push word ptr es:[bx + 0x78]            
  19C1  les bx, ptr es:[bx + 0x78]              
  19C5  jmp 0x19e0                              
L_19C7:
  19C7  les bx, ptr [bp + 6]                    
  19CA  mov ax, word ptr es:[bx + 0x7c]         
  19CE  or ax, word ptr es:[bx + 0x7e]          
  19D2  je 0x19ea                               
  19D4  push word ptr es:[bx + 0x7e]            
  19D8  push word ptr es:[bx + 0x7c]            
  19DC  les bx, ptr es:[bx + 0x7c]              
L_19E0:
  19E0  mov bx, word ptr es:[bx + 2]            
  19E4  lcall [bx + 0x10]                       
  19E7  add sp, 4                               
L_19EA:
  19EA  les bx, ptr [bp + 6]                    
  19ED  mov ax, word ptr es:[bx + 0x8a]         
  19F2  or ax, word ptr es:[bx + 0x8c]          
  19F7  je 0x1a12                               
  19F9  push word ptr es:[bx + 0x8c]            
  19FE  push word ptr es:[bx + 0x8a]            
  1A03  les bx, ptr es:[bx + 0x8a]              
  1A08  mov bx, word ptr es:[bx + 2]            
  1A0C  lcall [bx + 0x1c]                       
  1A0F  add sp, 4                               
L_1A12:
  1A12  les bx, ptr [bp + 6]                    
  1A15  push word ptr es:[bx + 0x84]            
  1A1A  push word ptr es:[bx + 0x82]            
  1A1F  lcall 0, 0xffff                         ; cList::Count
  1A24  add sp, 4                               
  1A27  mov word ptr [bp - 4], ax               
  1A2A  mov word ptr [bp - 6], 0                
  1A2F  jmp 0x1a5d                              
L_1A31:
  1A31  push word ptr [bp - 6]                  
  1A34  les bx, ptr [bp + 6]                    
  1A37  push word ptr es:[bx + 0x84]            
  1A3C  push word ptr es:[bx + 0x82]            
  1A41  les bx, ptr es:[bx + 0x82]              
  1A46  mov bx, word ptr es:[bx + 2]            
  1A4A  lcall [bx + 0xc]                        
  1A4D  add sp, 6                               
  1A50  push dx                                 
  1A51  push ax                                 
  1A52  lcall 0, 0xffff                         ; cCloud::Draw
  1A57  add sp, 4                               
  1A5A  inc word ptr [bp - 6]                   
L_1A5D:
  1A5D  mov ax, word ptr [bp - 6]               
  1A60  cmp ax, word ptr [bp - 4]               
  1A63  jl 0x1a31                               
  1A65  les bx, ptr [bp + 6]                    
  1A68  mov ax, word ptr es:[bx + 0x74]         
  1A6C  or ax, word ptr es:[bx + 0x76]          
  1A70  je 0x1a80                               
  1A72  push word ptr es:[bx + 0x76]            
  1A76  push word ptr es:[bx + 0x74]            
  1A7A  les bx, ptr es:[bx + 0x74]              
  1A7E  jmp 0x1ab4                              
L_1A80:
  1A80  les bx, ptr [bp + 6]                    
  1A83  mov ax, word ptr es:[bx + 0x78]         
  1A87  or ax, word ptr es:[bx + 0x7a]          
  1A8B  je 0x1a9b                               
  1A8D  push word ptr es:[bx + 0x7a]            
  1A91  push word ptr es:[bx + 0x78]            
  1A95  les bx, ptr es:[bx + 0x78]              
  1A99  jmp 0x1ab4                              
L_1A9B:
  1A9B  les bx, ptr [bp + 6]                    
  1A9E  mov ax, word ptr es:[bx + 0x7c]         
  1AA2  or ax, word ptr es:[bx + 0x7e]          
  1AA6  je 0x1abe                               
  1AA8  push word ptr es:[bx + 0x7e]            
  1AAC  push word ptr es:[bx + 0x7c]            
  1AB0  les bx, ptr es:[bx + 0x7c]              
L_1AB4:
  1AB4  mov bx, word ptr es:[bx + 2]            
  1AB8  lcall [bx + 0x14]                       
  1ABB  add sp, 4                               
L_1ABE:
  1ABE  pop di                                  
  1ABF  pop si                                  
  1AC0  lea sp, [bp - 2]                        
  1AC3  pop ds                                  
  1AC4  pop bp                                  
  1AC5  dec bp                                  
  1AC6  retf                                    

;--- cSep::vf9 (seg19:1AC7) ------------------------------
  1AC7  mov ax, ss                              
  1AC9  nop                                     
  1ACA  inc bp                                  
  1ACB  push bp                                 
  1ACC  mov bp, sp                              
  1ACE  push ds                                 
  1ACF  mov ds, ax                              
  1AD1  push si                                 
  1AD2  push di                                 
  1AD3  les bx, ptr [bp + 6]                    
  1AD6  mov ax, word ptr es:[bx + 0x74]         
  1ADA  or ax, word ptr es:[bx + 0x76]          
  1ADE  je 0x1aff                               
  1AE0  push word ptr es:[bx + 0x76]            
  1AE4  push word ptr es:[bx + 0x74]            
  1AE8  lcall 0, 0xffff                         ; operator_delete_far
  1AED  add sp, 4                               
  1AF0  les bx, ptr [bp + 6]                    
  1AF3  mov word ptr es:[bx + 0x76], 0          
  1AF9  mov word ptr es:[bx + 0x74], 0          
L_1AFF:
  1AFF  les bx, ptr [bp + 6]                    
  1B02  mov ax, word ptr es:[bx + 0x78]         
  1B06  or ax, word ptr es:[bx + 0x7a]          
  1B0A  je 0x1b2b                               
  1B0C  push word ptr es:[bx + 0x7a]            
  1B10  push word ptr es:[bx + 0x78]            
  1B14  lcall 0, 0xffff                         ; operator_delete_far
  1B19  add sp, 4                               
  1B1C  les bx, ptr [bp + 6]                    
  1B1F  mov word ptr es:[bx + 0x7a], 0          
  1B25  mov word ptr es:[bx + 0x78], 0          
L_1B2B:
  1B2B  les bx, ptr [bp + 6]                    
  1B2E  mov ax, word ptr es:[bx + 0x7c]         
  1B32  or ax, word ptr es:[bx + 0x7e]          
  1B36  je 0x1b57                               
  1B38  push word ptr es:[bx + 0x7e]            
  1B3C  push word ptr es:[bx + 0x7c]            
  1B40  lcall 0, 0xffff                         ; operator_delete_far
  1B45  add sp, 4                               
  1B48  les bx, ptr [bp + 6]                    
  1B4B  mov word ptr es:[bx + 0x7e], 0          
  1B51  mov word ptr es:[bx + 0x7c], 0          
L_1B57:
  1B57  les bx, ptr [bp + 6]                    
  1B5A  push word ptr es:[bx + 0x84]            
  1B5F  push word ptr es:[bx + 0x82]            
  1B64  lcall 0, 0xffff                         ; cList::Clear
  1B69  add sp, 4                               
  1B6C  les bx, ptr [bp + 6]                    
  1B6F  push word ptr es:[bx + 0x88]            
  1B74  push word ptr es:[bx + 0x86]            
  1B79  lcall 0, 0xffff                         ; cList::Clear
  1B7E  add sp, 4                               
  1B81  les bx, ptr [bp + 6]                    
  1B84  mov ax, word ptr es:[bx + 0x8a]         
  1B89  or ax, word ptr es:[bx + 0x8c]          
  1B8E  je 0x1bb3                               
  1B90  push word ptr es:[bx + 0x8c]            
  1B95  push word ptr es:[bx + 0x8a]            
  1B9A  lcall 0, 0xffff                         ; operator_delete_far
  1B9F  add sp, 4                               
  1BA2  les bx, ptr [bp + 6]                    
  1BA5  mov word ptr es:[bx + 0x8c], 0          
  1BAC  mov word ptr es:[bx + 0x8a], 0          
L_1BB3:
  1BB3  les bx, ptr [bp + 6]                    
  1BB6  mov ax, word ptr es:[bx + 0x8e]         
  1BBB  or ax, word ptr es:[bx + 0x90]          
  1BC0  je 0x1be5                               
  1BC2  push word ptr es:[bx + 0x90]            
  1BC7  push word ptr es:[bx + 0x8e]            
  1BCC  lcall 0, 0xffff                         ; operator_delete_far
  1BD1  add sp, 4                               
  1BD4  les bx, ptr [bp + 6]                    
  1BD7  mov word ptr es:[bx + 0x90], 0          
  1BDE  mov word ptr es:[bx + 0x8e], 0          
L_1BE5:
  1BE5  les bx, ptr [bp + 6]                    
  1BE8  push word ptr es:[bx + 0x94]            
  1BED  push word ptr es:[bx + 0x92]            
  1BF2  lcall 0, 0xffff                         ; cList::Clear
  1BF7  add sp, 4                               
  1BFA  push word ptr [bp + 8]                  
  1BFD  push word ptr [bp + 6]                  
  1C00  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1C05  add sp, 4                               
  1C08  pop di                                  
  1C09  pop si                                  
  1C0A  pop ds                                  
  1C0B  pop bp                                  
  1C0C  dec bp                                  
  1C0D  retf                                    

;--- cSep::vf10 (seg19:1C0E) ------------------------------
  1C0E  mov ax, ss                              
  1C10  nop                                     
  1C11  inc bp                                  
  1C12  push bp                                 
  1C13  mov bp, sp                              
  1C15  push ds                                 
  1C16  mov ds, ax                              
  1C18  sub sp, 4                               
  1C1B  push si                                 
  1C1C  push di                                 
  1C1D  les bx, ptr [bp + 6]                    
  1C20  mov ax, word ptr es:[bx + 0x74]         
  1C24  or ax, word ptr es:[bx + 0x76]          
  1C28  je 0x1c79                               
  1C2A  push word ptr [bp + 0xc]                
  1C2D  push word ptr [bp + 0xa]                
  1C30  push word ptr es:[bx + 0x76]            
  1C34  push word ptr es:[bx + 0x74]            
  1C38  lcall 0, 0xffff                         ; cTDiss::Update
  1C3D  add sp, 8                               
  1C40  or ax, ax                               
  1C42  je 0x1c47                               
  1C44  jmp 0x1d32                              
L_1C47:
  1C47  les bx, ptr [bp + 6]                    
  1C4A  mov ax, word ptr es:[bx + 0x74]         
  1C4E  or ax, word ptr es:[bx + 0x76]          
  1C52  jne 0x1c57                              
  1C54  jmp 0x1d24                              
L_1C57:
  1C57  push word ptr es:[bx + 0x76]            
  1C5B  push word ptr es:[bx + 0x74]            
  1C5F  lcall 0, 0xffff                         ; operator_delete_far
  1C64  add sp, 4                               
  1C67  les bx, ptr [bp + 6]                    
  1C6A  mov word ptr es:[bx + 0x76], 0          
  1C70  mov word ptr es:[bx + 0x74], 0          
  1C76  jmp 0x1d24                              
L_1C79:
  1C79  les bx, ptr [bp + 6]                    
  1C7C  mov ax, word ptr es:[bx + 0x78]         
  1C80  or ax, word ptr es:[bx + 0x7a]          
  1C84  je 0x1cd1                               
  1C86  push word ptr [bp + 0xc]                
  1C89  push word ptr [bp + 0xa]                
  1C8C  push word ptr es:[bx + 0x7a]            
  1C90  push word ptr es:[bx + 0x78]            
  1C94  lcall 0, 0xffff                         ; cTDiss::Update
  1C99  add sp, 8                               
  1C9C  or ax, ax                               
  1C9E  je 0x1ca3                               
  1CA0  jmp 0x1d32                              
L_1CA3:
  1CA3  les bx, ptr [bp + 6]                    
  1CA6  mov ax, word ptr es:[bx + 0x78]         
  1CAA  or ax, word ptr es:[bx + 0x7a]          
  1CAE  je 0x1d24                               
  1CB0  push word ptr es:[bx + 0x7a]            
  1CB4  push word ptr es:[bx + 0x78]            
  1CB8  lcall 0, 0xffff                         ; operator_delete_far
  1CBD  add sp, 4                               
  1CC0  les bx, ptr [bp + 6]                    
  1CC3  mov word ptr es:[bx + 0x7a], 0          
  1CC9  mov word ptr es:[bx + 0x78], 0          
  1CCF  jmp 0x1d24                              
L_1CD1:
  1CD1  les bx, ptr [bp + 6]                    
  1CD4  mov ax, word ptr es:[bx + 0x7c]         
  1CD8  or ax, word ptr es:[bx + 0x7e]          
  1CDC  je 0x1d32                               
  1CDE  push word ptr [bp + 0xc]                
  1CE1  push word ptr [bp + 0xa]                
  1CE4  push word ptr es:[bx + 0x7e]            
  1CE8  push word ptr es:[bx + 0x7c]            
  1CEC  lcall 0, 0xffff                         ; cTDiss::Update
  1CF1  add sp, 8                               
  1CF4  or ax, ax                               
  1CF6  jne 0x1d32                              
  1CF8  les bx, ptr [bp + 6]                    
  1CFB  mov ax, word ptr es:[bx + 0x7c]         
  1CFF  or ax, word ptr es:[bx + 0x7e]          
  1D03  je 0x1d24                               
  1D05  push word ptr es:[bx + 0x7e]            
  1D09  push word ptr es:[bx + 0x7c]            
  1D0D  lcall 0, 0xffff                         ; operator_delete_far
  1D12  add sp, 4                               
  1D15  les bx, ptr [bp + 6]                    
  1D18  mov word ptr es:[bx + 0x7e], 0          
  1D1E  mov word ptr es:[bx + 0x7c], 0          
L_1D24:
  1D24  push word ptr [bp + 8]                  
  1D27  push word ptr [bp + 6]                  
  1D2A  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1D2F  add sp, 4                               
L_1D32:
  1D32  les bx, ptr [bp + 6]                    
  1D35  push word ptr es:[bx + 0x88]            
  1D3A  push word ptr es:[bx + 0x86]            
  1D3F  lcall 0, 0xffff                         ; cList::Count
  1D44  add sp, 4                               
  1D47  mov word ptr [bp - 6], ax               
  1D4A  mov word ptr [bp - 4], 0                
  1D4F  jmp 0x1da5                              
L_1D51:
  1D51  push word ptr [bp + 0xc]                
  1D54  push word ptr [bp + 0xa]                
  1D57  push word ptr [bp - 4]                  
  1D5A  les bx, ptr [bp + 6]                    
  1D5D  push word ptr es:[bx + 0x88]            
  1D62  push word ptr es:[bx + 0x86]            
  1D67  les bx, ptr es:[bx + 0x86]              
  1D6C  mov bx, word ptr es:[bx + 2]            
  1D70  lcall [bx + 0xc]                        
  1D73  add sp, 6                               
  1D76  push dx                                 
  1D77  push ax                                 
  1D78  lcall 0, 0xffff                         ; cTOver::Update
  1D7D  add sp, 8                               
  1D80  or ax, ax                               
  1D82  jne 0x1da2                              
  1D84  push word ptr [bp - 4]                  
  1D87  les bx, ptr [bp + 6]                    
  1D8A  push word ptr es:[bx + 0x88]            
  1D8F  push word ptr es:[bx + 0x86]            
  1D94  lcall 0, 0xffff                         ; cList::RemoveAt
  1D99  add sp, 6                               
  1D9C  dec word ptr [bp - 4]                   
  1D9F  dec word ptr [bp - 6]                   
L_1DA2:
  1DA2  inc word ptr [bp - 4]                   
L_1DA5:
  1DA5  mov ax, word ptr [bp - 4]               
  1DA8  cmp ax, word ptr [bp - 6]               
  1DAB  jl 0x1d51                               
  1DAD  les bx, ptr [bp + 6]                    
  1DB0  mov ax, word ptr es:[bx + 0x8e]         
  1DB5  or ax, word ptr es:[bx + 0x90]          
  1DBA  je 0x1e0a                               
  1DBC  push word ptr [bp + 0xc]                
  1DBF  push word ptr [bp + 0xa]                
  1DC2  push word ptr es:[bx + 0x90]            
  1DC7  push word ptr es:[bx + 0x8e]            
  1DCC  lcall 0, 0xffff                         ; cTOver::Update
  1DD1  add sp, 8                               
  1DD4  or ax, ax                               
  1DD6  jne 0x1e0a                              
  1DD8  les bx, ptr [bp + 6]                    
  1DDB  mov ax, word ptr es:[bx + 0x8e]         
  1DE0  or ax, word ptr es:[bx + 0x90]          
  1DE5  je 0x1e0a                               
  1DE7  push word ptr es:[bx + 0x90]            
  1DEC  push word ptr es:[bx + 0x8e]            
  1DF1  lcall 0, 0xffff                         ; operator_delete_far
  1DF6  add sp, 4                               
  1DF9  les bx, ptr [bp + 6]                    
  1DFC  mov word ptr es:[bx + 0x90], 0          
  1E03  mov word ptr es:[bx + 0x8e], 0          
L_1E0A:
  1E0A  les bx, ptr [bp + 6]                    
  1E0D  mov ax, word ptr es:[bx + 0x8a]         
  1E12  or ax, word ptr es:[bx + 0x8c]          
  1E17  je 0x1e6e                               
  1E19  push word ptr [bp + 0xc]                
  1E1C  push word ptr [bp + 0xa]                
  1E1F  push word ptr es:[bx + 0x8c]            
  1E24  push word ptr es:[bx + 0x8a]            
  1E29  les bx, ptr es:[bx + 0x8a]              
  1E2E  mov bx, word ptr es:[bx + 2]            
  1E32  lcall [bx + 0x18]                       
  1E35  add sp, 8                               
  1E38  or ax, ax                               
  1E3A  jne 0x1e6e                              
  1E3C  les bx, ptr [bp + 6]                    
  1E3F  mov ax, word ptr es:[bx + 0x8a]         
  1E44  or ax, word ptr es:[bx + 0x8c]          
  1E49  je 0x1e6e                               
  1E4B  push word ptr es:[bx + 0x8c]            
  1E50  push word ptr es:[bx + 0x8a]            
  1E55  lcall 0, 0xffff                         ; operator_delete_far
  1E5A  add sp, 4                               
  1E5D  les bx, ptr [bp + 6]                    
  1E60  mov word ptr es:[bx + 0x8c], 0          
  1E67  mov word ptr es:[bx + 0x8a], 0          
L_1E6E:
  1E6E  les bx, ptr [bp + 6]                    
  1E71  push word ptr es:[bx + 0x84]            
  1E76  push word ptr es:[bx + 0x82]            
  1E7B  lcall 0, 0xffff                         ; cList::Count
  1E80  add sp, 4                               
  1E83  mov word ptr [bp - 6], ax               
  1E86  mov word ptr [bp - 4], 0                
  1E8B  jmp 0x1ee1                              
L_1E8D:
  1E8D  push word ptr [bp + 0xc]                
  1E90  push word ptr [bp + 0xa]                
  1E93  push word ptr [bp - 4]                  
  1E96  les bx, ptr [bp + 6]                    
  1E99  push word ptr es:[bx + 0x84]            
  1E9E  push word ptr es:[bx + 0x82]            
  1EA3  les bx, ptr es:[bx + 0x82]              
  1EA8  mov bx, word ptr es:[bx + 2]            
  1EAC  lcall [bx + 0xc]                        
  1EAF  add sp, 6                               
  1EB2  push dx                                 
  1EB3  push ax                                 
  1EB4  lcall 0, 0xffff                         ; cCloud::Tick
  1EB9  add sp, 8                               
  1EBC  or ax, ax                               
  1EBE  jne 0x1ede                              
  1EC0  push word ptr [bp - 4]                  
  1EC3  les bx, ptr [bp + 6]                    
  1EC6  push word ptr es:[bx + 0x84]            
  1ECB  push word ptr es:[bx + 0x82]            
  1ED0  lcall 0, 0xffff                         ; cList::RemoveAt
  1ED5  add sp, 6                               
  1ED8  dec word ptr [bp - 4]                   
  1EDB  dec word ptr [bp - 6]                   
L_1EDE:
  1EDE  inc word ptr [bp - 4]                   
L_1EE1:
  1EE1  mov ax, word ptr [bp - 4]               
  1EE4  cmp ax, word ptr [bp - 6]               
  1EE7  jl 0x1e8d                               
  1EE9  les bx, ptr [bp + 6]                    
  1EEC  push word ptr es:[bx + 0x94]            
  1EF1  push word ptr es:[bx + 0x92]            
  1EF6  lcall 0, 0xffff                         ; cList::Count
  1EFB  add sp, 4                               
  1EFE  mov word ptr [bp - 6], ax               
  1F01  mov word ptr [bp - 4], 0                
  1F06  jmp 0x1f56                              
L_1F08:
  1F08  push word ptr [bp - 4]                  
  1F0B  les bx, ptr [bp + 6]                    
  1F0E  push word ptr es:[bx + 0x94]            
  1F13  push word ptr es:[bx + 0x92]            
  1F18  les bx, ptr es:[bx + 0x92]              
  1F1D  mov bx, word ptr es:[bx + 2]            
  1F21  lcall [bx + 0xc]                        
  1F24  add sp, 6                               
  1F27  push dx                                 
  1F28  push ax                                 
  1F29  lcall 0, 0xffff                         ; cFireFly::Update
  1F2E  add sp, 4                               
  1F31  or ax, ax                               
  1F33  jne 0x1f53                              
  1F35  push word ptr [bp - 4]                  
  1F38  les bx, ptr [bp + 6]                    
  1F3B  push word ptr es:[bx + 0x94]            
  1F40  push word ptr es:[bx + 0x92]            
  1F45  lcall 0, 0xffff                         ; cList::RemoveAt
  1F4A  add sp, 6                               
  1F4D  dec word ptr [bp - 4]                   
  1F50  dec word ptr [bp - 6]                   
L_1F53:
  1F53  inc word ptr [bp - 4]                   
L_1F56:
  1F56  mov ax, word ptr [bp - 4]               
  1F59  cmp ax, word ptr [bp - 6]               
  1F5C  jl 0x1f08                               
  1F5E  pop di                                  
  1F5F  pop si                                  
  1F60  pop cx                                  
  1F61  pop cx                                  
  1F62  pop ds                                  
  1F63  pop bp                                  
  1F64  dec bp                                  
  1F65  retf                                    
