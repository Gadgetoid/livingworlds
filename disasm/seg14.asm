; ================ SEGMENT 14 (CODE) len=0x14D2 file=0x1C800 ================

;--- cMay::vf0 (seg14:0000) ------------------------------
  0000  mov ax, ss                              
  0002  nop                                     
  0003  inc bp                                  
  0004  push bp                                 
  0005  mov bp, sp                              
  0007  push ds                                 
  0008  mov ds, ax                              
  000A  push si                                 
  000B  push di                                 
  000C  push word ptr [bp + 8]                  
  000F  push word ptr [bp + 6]                  
  0012  lcall 0, 0xffff                         ; cMonth::Init
  0017  add sp, 4                               
  001A  les bx, ptr [bp + 6]                    
  001D  mov word ptr es:[bx + 0x76], 0          
  0023  mov word ptr es:[bx + 0x74], 0          
  0029  mov word ptr es:[bx + 0x7a], 0          
  002F  mov word ptr es:[bx + 0x78], 0          
  0035  mov word ptr es:[bx + 0x7e], 0          
  003B  mov word ptr es:[bx + 0x7c], 0          
  0041  mov word ptr es:[bx + 0x82], 0          
  0048  mov word ptr es:[bx + 0x80], 0          
  004F  mov word ptr es:[bx + 0x86], 0          
  0056  mov word ptr es:[bx + 0x84], 0          
  005D  mov word ptr es:[bx + 0x8e], 0          
  0064  mov word ptr es:[bx + 0x8c], 0          
  006B  mov word ptr es:[bx + 0x8a], 0          
  0072  mov word ptr es:[bx + 0x88], 0          
  0079  mov word ptr es:[bx + 0x92], 0          
  0080  mov word ptr es:[bx + 0x90], 0          
  0087  pop di                                  
  0088  pop si                                  
  0089  pop ds                                  
  008A  pop bp                                  
  008B  dec bp                                  
  008C  retf                                    

;--- sub_14_008D (seg14:008D) ------------------------------
  008D  db 0xff                                 
  008E  inc word ptr [bx + si]                  
  0090  add byte ptr [bx - 0x5e0], al           
  0094  inc word ptr [bx + si]                  
  0096  add byte ptr [bx + si], al              
  0098  add byte ptr [bx + si], al              
  009A  add bh, bh                              ; seg6:12AA
  009C  inc word ptr [bx + si]                  
  009E  add byte ptr [bx - 0x9e0], al           
  00A2  inc word ptr [bx + si]                  
  00A4  add byte ptr [bx + si], al              
  00A6  add byte ptr [bx + si], al              
  00A8  add bh, bh                              ; seg6:12AA
  00AA  inc word ptr [bx + si]                  
  00AC  add byte ptr [bx - 0xde0], al           
  00B0  inc word ptr [bx + si]                  
  00B2  add byte ptr [bx + si], al              
  00B4  add byte ptr [bx + si], al              
  00B6  add byte ptr [bx + si], al              
  00B8  add byte ptr [bx + si], al              
  00BA  add ah, dl                              
  00BC  inc word ptr [bx + si]                  
  00BE  add byte ptr [di], al                   
  00C0  add byte ptr [bx + si], al              
  00C2  add bh, bh                              
  00C4  inc word ptr [0x500]                    
  00C8  add byte ptr [bx + si], al              
  00CA  add bh, bh                              ; seg14:008D
  00CC  inc word ptr [bx + si]                  
  00CE  add byte ptr [di], al                   
  00D0  add byte ptr [bx + si], al              
  00D2  add bh, bh                              
  00D4  call word ptr [0x500]                   
  00D8  add byte ptr [bx + si], al              
  00DA  add bh, bh                              ; seg14:009B
  00DC  inc word ptr [bx + si]                  
  00DE  add byte ptr [di], al                   
  00E0  add byte ptr [bx + si], al              
  00E2  add bh, bh                              
  00E4  jmp word ptr [0x500]                    
  00E8  add byte ptr [bx + si], al              
  00EA  add bh, bh                              ; seg14:00A9
  00EC  dec word ptr [si - 0x6f30]              
  00F0  inc bp                                  
  00F1  push bp                                 
  00F2  mov bp, sp                              
  00F4  push ds                                 
  00F5  mov ds, ax                              
  00F7  sub sp, 0x2a                            
  00FA  push si                                 
  00FB  push di                                 
  00FC  mov ax, 0xffff                          ; SEG cMay::vf0
  00FF  mov bx, 0xffff                          ; seg14:00B7
  0102  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0107  push word ptr [bp + 8]                  
  010A  push word ptr [bp + 6]                  
  010D  lcall 0, 0xffff                         ; cMonth::CreateMembers
  0112  add sp, 4                               
  0115  les bx, ptr [bp + 6]                    
  0118  mov word ptr es:[bx + 0xe], 0x1388      
  011E  push 0xc                                
  0120  lcall 0, 0xffff                         ; operator_new
  0125  pop cx                                  
  0126  mov word ptr [bp - 4], dx               
  0129  mov word ptr [bp - 6], ax               
  012C  or ax, dx                               
  012E  je 0x16d                                
  0130  mov word ptr [bp - 0x20], 0xe           
  0135  les bx, ptr [bp - 6]                    
  0138  mov word ptr es:[bx + 2], 0x82c9        
  013E  add word ptr ss:[0x10], 1               
  0144  adc word ptr ss:[0x12], 0               
  014A  mov word ptr es:[bx + 2], 0x85a2        
  0150  add word ptr ss:[0x10], 1               
  0156  adc word ptr ss:[0x12], 0               
  015C  sub word ptr ss:[0x10], 2               
  0162  sbb word ptr ss:[0x12], 0               
  0168  mov word ptr [bp - 0x20], 6             
L_016D:
  016D  mov dx, word ptr [bp - 4]               
  0170  mov ax, word ptr [bp - 6]               
  0173  push dx                                 
  0174  push ax                                 
  0175  lcall 0, 0xffff                         ; ConstructObject
  017A  add sp, 4                               
  017D  les bx, ptr [bp + 6]                    
  0180  mov word ptr es:[bx + 0x7e], dx         
  0184  mov word ptr es:[bx + 0x7c], ax         
  0188  push 0xc                                
  018A  lcall 0, 0xffff                         ; operator_new
  018F  pop cx                                  
  0190  mov word ptr [bp - 8], dx               
  0193  mov word ptr [bp - 0xa], ax             
  0196  or ax, dx                               
  0198  je 0x1d7                                
  019A  mov word ptr [bp - 0x20], 0x1e          
  019F  les bx, ptr [bp - 0xa]                  
  01A2  mov word ptr es:[bx + 2], 0x82c9        
  01A8  add word ptr ss:[0x10], 1               
  01AE  adc word ptr ss:[0x12], 0               
  01B4  mov word ptr es:[bx + 2], 0x85a2        
  01BA  add word ptr ss:[0x10], 1               
  01C0  adc word ptr ss:[0x12], 0               
  01C6  sub word ptr ss:[0x10], 2               
  01CC  sbb word ptr ss:[0x12], 0               
  01D2  mov word ptr [bp - 0x20], 0x16          
L_01D7:
  01D7  mov dx, word ptr [bp - 8]               
  01DA  mov ax, word ptr [bp - 0xa]             
  01DD  push dx                                 
  01DE  push ax                                 
  01DF  lcall 0, 0xffff                         ; ConstructObject
  01E4  add sp, 4                               
  01E7  les bx, ptr [bp + 6]                    
  01EA  mov word ptr es:[bx + 0x82], dx         
  01EF  mov word ptr es:[bx + 0x80], ax         
  01F4  push 0xc                                
  01F6  lcall 0, 0xffff                         ; operator_new
  01FB  pop cx                                  
  01FC  mov word ptr [bp - 0xc], dx             
  01FF  mov word ptr [bp - 0xe], ax             
  0202  or ax, dx                               
  0204  je 0x243                                
  0206  mov word ptr [bp - 0x20], 0x2e          
  020B  les bx, ptr [bp - 0xe]                  
  020E  mov word ptr es:[bx + 2], 0x82c9        
  0214  add word ptr ss:[0x10], 1               
  021A  adc word ptr ss:[0x12], 0               
  0220  mov word ptr es:[bx + 2], 0x85a2        
  0226  add word ptr ss:[0x10], 1               
  022C  adc word ptr ss:[0x12], 0               
  0232  sub word ptr ss:[0x10], 2               
  0238  sbb word ptr ss:[0x12], 0               
  023E  mov word ptr [bp - 0x20], 0x26          
L_0243:
  0243  mov dx, word ptr [bp - 0xc]             
  0246  mov ax, word ptr [bp - 0xe]             
  0249  push dx                                 
  024A  push ax                                 
  024B  lcall 0, 0xffff                         ; ConstructObject
  0250  add sp, 4                               
  0253  les bx, ptr [bp + 6]                    
  0256  mov word ptr es:[bx + 0x8a], dx         
  025B  mov word ptr es:[bx + 0x88], ax         
  0260  mov ax, word ptr [bp - 0x2c]            
  0263  mov word ptr ss:[0x14], ax              
  0267  pop di                                  
  0268  pop si                                  
  0269  lea sp, [bp - 2]                        
  026C  pop ds                                  
  026D  pop bp                                  
  026E  dec bp                                  
  026F  retf                                    

;--- cMay::vf2 (seg14:0270) ------------------------------
  0270  mov ax, ss                              
  0272  nop                                     
  0273  inc bp                                  
  0274  push bp                                 
  0275  mov bp, sp                              
  0277  push ds                                 
  0278  mov ds, ax                              
  027A  push si                                 
  027B  push di                                 
  027C  sub word ptr ss:[0x10], 1               
  0282  sbb word ptr ss:[0x12], 0               
  0288  mov ax, word ptr [bp + 6]               
  028B  or ax, word ptr [bp + 8]                
  028E  jne 0x293                               
  0290  jmp 0x43b                               
L_0293:
  0293  les bx, ptr [bp + 6]                    
  0296  mov word ptr es:[bx + 2], 0x8822        
  029C  mov ax, word ptr es:[bx + 0x74]         
  02A0  or ax, word ptr es:[bx + 0x76]          
  02A4  je 0x2c5                                
  02A6  push word ptr es:[bx + 0x76]            
  02AA  push word ptr es:[bx + 0x74]            
  02AE  lcall 0, 0xffff                         ; operator_delete_far
  02B3  add sp, 4                               
  02B6  les bx, ptr [bp + 6]                    
  02B9  mov word ptr es:[bx + 0x76], 0          
  02BF  mov word ptr es:[bx + 0x74], 0          
L_02C5:
  02C5  les bx, ptr [bp + 6]                    
  02C8  mov ax, word ptr es:[bx + 0x78]         
  02CC  or ax, word ptr es:[bx + 0x7a]          
  02D0  je 0x2f1                                
  02D2  push word ptr es:[bx + 0x7a]            
  02D6  push word ptr es:[bx + 0x78]            
  02DA  lcall 0, 0xffff                         ; operator_delete_far
  02DF  add sp, 4                               
  02E2  les bx, ptr [bp + 6]                    
  02E5  mov word ptr es:[bx + 0x7a], 0          
  02EB  mov word ptr es:[bx + 0x78], 0          
L_02F1:
  02F1  les bx, ptr [bp + 6]                    
  02F4  mov ax, word ptr es:[bx + 0x7c]         
  02F8  or ax, word ptr es:[bx + 0x7e]          
  02FC  je 0x31d                                
  02FE  push word ptr es:[bx + 0x7e]            
  0302  push word ptr es:[bx + 0x7c]            
  0306  lcall 0, 0xffff                         ; operator_delete_far
  030B  add sp, 4                               
  030E  les bx, ptr [bp + 6]                    
  0311  mov word ptr es:[bx + 0x7e], 0          
  0317  mov word ptr es:[bx + 0x7c], 0          
L_031D:
  031D  les bx, ptr [bp + 6]                    
  0320  mov ax, word ptr es:[bx + 0x80]         
  0325  or ax, word ptr es:[bx + 0x82]          
  032A  je 0x34f                                
  032C  push word ptr es:[bx + 0x82]            
  0331  push word ptr es:[bx + 0x80]            
  0336  lcall 0, 0xffff                         ; operator_delete_far
  033B  add sp, 4                               
  033E  les bx, ptr [bp + 6]                    
  0341  mov word ptr es:[bx + 0x82], 0          
  0348  mov word ptr es:[bx + 0x80], 0          
L_034F:
  034F  les bx, ptr [bp + 6]                    
  0352  mov ax, word ptr es:[bx + 0x84]         
  0357  or ax, word ptr es:[bx + 0x86]          
  035C  je 0x381                                
  035E  push word ptr es:[bx + 0x86]            
  0363  push word ptr es:[bx + 0x84]            
  0368  lcall 0, 0xffff                         ; operator_delete_far
  036D  add sp, 4                               
  0370  les bx, ptr [bp + 6]                    
  0373  mov word ptr es:[bx + 0x86], 0          
  037A  mov word ptr es:[bx + 0x84], 0          
L_0381:
  0381  les bx, ptr [bp + 6]                    
  0384  mov ax, word ptr es:[bx + 0x8c]         
  0389  or ax, word ptr es:[bx + 0x8e]          
  038E  je 0x3b3                                
  0390  push word ptr es:[bx + 0x8e]            
  0395  push word ptr es:[bx + 0x8c]            
  039A  lcall 0, 0xffff                         ; operator_delete_far
  039F  add sp, 4                               
  03A2  les bx, ptr [bp + 6]                    
  03A5  mov word ptr es:[bx + 0x8e], 0          
  03AC  mov word ptr es:[bx + 0x8c], 0          
L_03B3:
  03B3  les bx, ptr [bp + 6]                    
  03B6  mov ax, word ptr es:[bx + 0x88]         
  03BB  or ax, word ptr es:[bx + 0x8a]          
  03C0  je 0x3e5                                
  03C2  push word ptr es:[bx + 0x8a]            
  03C7  push word ptr es:[bx + 0x88]            
  03CC  lcall 0, 0xffff                         ; operator_delete_far
  03D1  add sp, 4                               
  03D4  les bx, ptr [bp + 6]                    
  03D7  mov word ptr es:[bx + 0x8a], 0          
  03DE  mov word ptr es:[bx + 0x88], 0          
L_03E5:
  03E5  les bx, ptr [bp + 6]                    
  03E8  mov ax, word ptr es:[bx + 0x90]         
  03ED  or ax, word ptr es:[bx + 0x92]          
  03F2  je 0x417                                
  03F4  push word ptr es:[bx + 0x92]            
  03F9  push word ptr es:[bx + 0x90]            
  03FE  lcall 0, 0xffff                         ; operator_delete_far
  0403  add sp, 4                               
  0406  les bx, ptr [bp + 6]                    
  0409  mov word ptr es:[bx + 0x92], 0          
  0410  mov word ptr es:[bx + 0x90], 0          
L_0417:
  0417  push 0                                  
  0419  push word ptr [bp + 8]                  
  041C  push word ptr [bp + 6]                  
  041F  lcall 0, 0xffff                         ; cMonth::Destroy
  0424  add sp, 6                               
  0427  test byte ptr [bp + 0xa], 1             
  042B  je 0x43b                                
  042D  push word ptr [bp + 8]                  
  0430  push word ptr [bp + 6]                  
  0433  lcall 0, 0xffff                         ; operator_delete
  0438  add sp, 4                               
L_043B:
  043B  pop di                                  
  043C  pop si                                  
  043D  pop ds                                  
  043E  pop bp                                  
  043F  dec bp                                  
  0440  retf                                    

;--- cMay::vf7 (seg14:0441) ------------------------------
  0441  mov ax, ss                              
  0443  nop                                     
  0444  inc bp                                  
  0445  push bp                                 
  0446  mov bp, sp                              
  0448  push ds                                 
  0449  mov ds, ax                              
  044B  push si                                 
  044C  push di                                 
  044D  push word ptr [bp + 0xc]                
  0450  push word ptr [bp + 0xa]                
  0453  push word ptr [bp + 8]                  
  0456  push word ptr [bp + 6]                  
  0459  lcall 0, 0xffff                         ; cMonth::AttachArt
  045E  add sp, 8                               
  0461  les bx, ptr [bp + 6]                    
  0464  push word ptr es:[bx + 0x2e]            
  0468  push word ptr es:[bx + 0x2c]            
  046C  push 0x1388                             
  046F  push word ptr es:[bx + 0x32]            
  0473  push word ptr es:[bx + 0x30]            
  0477  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  047C  add sp, 0xa                             
  047F  les bx, ptr [bp + 6]                    
  0482  push word ptr es:[bx + 0x3e]            
  0486  push word ptr es:[bx + 0x3c]            
  048A  push 0x1388                             
  048D  push word ptr es:[bx + 0x32]            
  0491  push word ptr es:[bx + 0x30]            
  0495  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  049A  add sp, 0xa                             
  049D  pop di                                  
  049E  pop si                                  
  049F  pop ds                                  
  04A0  pop bp                                  
  04A1  dec bp                                  
  04A2  retf                                    

;--- cMay::vf3 (seg14:04A3) ------------------------------
  04A3  mov ax, ss                              
  04A5  nop                                     
  04A6  inc bp                                  
  04A7  push bp                                 
  04A8  mov bp, sp                              
  04AA  push ds                                 
  04AB  mov ds, ax                              
  04AD  push si                                 
  04AE  push di                                 
  04AF  les bx, ptr [bp + 6]                    
  04B2  mov ax, word ptr es:[bx + 0x4e]         ; "land C++ - Copyright 1994 Borland Intl."
  04B6  or ax, ax                               
  04B8  je 0x4c1                                
  04BA  cmp ax, 1                               
  04BD  je 0x4de                                
  04BF  jmp 0x4fe                               
L_04C1:
  04C1  les bx, ptr [bp + 6]                    
  04C4  push word ptr es:[bx + 0x3a]            
  04C8  push word ptr es:[bx + 0x38]            
  04CC  push 0x1388                             
  04CF  push word ptr es:[bx + 0x32]            
  04D3  push word ptr es:[bx + 0x30]            
  04D7  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  04DC  jmp 0x4f9                               
L_04DE:
  04DE  les bx, ptr [bp + 6]                    
  04E1  push word ptr es:[bx + 0x46]            
  04E5  push word ptr es:[bx + 0x44]            
  04E9  push 0x138a                             
  04EC  push word ptr es:[bx + 0x32]            
  04F0  push word ptr es:[bx + 0x30]            
  04F4  lcall 0, 0xffff                         ; cArtFile::LoadImage
L_04F9:
  04F9  add sp, 0xa                             
  04FC  jmp 0x50c                               
L_04FE:
  04FE  push word ptr [bp + 8]                  
  0501  push word ptr [bp + 6]                  
  0504  lcall 0, 0xffff                         ; cMonth::Start
  0509  add sp, 4                               
L_050C:
  050C  les bx, ptr [bp + 6]                    
  050F  inc word ptr es:[bx + 0x4e]             ; "land C++ - Copyright 1994 Borland Intl."
  0513  pop di                                  
  0514  pop si                                  
  0515  pop ds                                  
  0516  pop bp                                  
  0517  dec bp                                  
  0518  retf                                    

;--- sub_14_0519 (seg14:0519) ------------------------------
  0519  db 0xff                                 
  051A  inc word ptr [bx + si]                  
  051C  add byte ptr [bx - 0x5e0], al           
  0520  inc word ptr [bx + si]                  
  0522  add byte ptr [bx + si], al              
  0524  add byte ptr [bx + si], al              
  0526  add bh, bh                              ; seg8:1B48
  0528  inc word ptr [bx + si]                  
  052A  add byte ptr [bx - 0x9e0], al           
  052E  inc word ptr [bx + si]                  
  0530  add byte ptr [bx + si], al              
  0532  add byte ptr [bx + si], al              
  0534  add bh, bh                              ; seg8:1B5B
  0536  inc word ptr [bx + si]                  
  0538  add byte ptr [bx - 0xde0], al           
  053C  inc word ptr [bx + si]                  
  053E  add byte ptr [bx + si], al              
  0540  add byte ptr [bx + si], al              
  0542  add bh, bh                              ; seg6:12CF
  0544  inc word ptr [bx + si]                  
  0546  add byte ptr [bx - 0x11e0], al          
  054A  inc word ptr [bx + si]                  
  054C  add byte ptr [bx + si], al              
  054E  add byte ptr [bx + si], al              
  0550  add bh, bh                              ; seg6:12E4
  0552  inc word ptr [bx + si]                  
  0554  add byte ptr [bx - 0x15e0], al          
  0558  inc word ptr [bx + si]                  
  055A  add byte ptr [bx + si], al              
  055C  add byte ptr [bx + si], al              
  055E  add bh, bh                              ; seg6:12E4
  0560  inc word ptr [bx + si]                  
  0562  add byte ptr [bx - 0x19e0], al          
  0566  inc word ptr [bx + si]                  
  0568  add byte ptr [bx + si], al              
  056A  add byte ptr [bx + si], al              
  056C  add bh, bh                              ; seg6:12E4
  056E  inc word ptr [bx + si]                  
  0570  add byte ptr [bx - 0x1de0], al          
  0574  inc word ptr [bx + si]                  
  0576  add byte ptr [bx + si], al              
  0578  add byte ptr [bx + si], al              
  057A  add bh, bh                              ; seg6:12BC
  057C  inc word ptr [bx + si]                  
  057E  add byte ptr [bx - 0x21e0], al          
  0582  inc word ptr [bx + si]                  
  0584  add byte ptr [bx + si], al              
  0586  add byte ptr [bx + si], al              
  0588  add byte ptr [bx + si], al              
  058A  add byte ptr [bx + si], al              
  058C  add al, al                              
  058E  inc word ptr [bx + si]                  
  0590  add byte ptr [di], al                   
  0592  add byte ptr [bx + si], al              
  0594  add bh, bh                              
  0596  inc word ptr [0x500]                    
  059A  add byte ptr [bx + si], al              
  059C  add bh, bh                              ; seg14:0519
  059E  inc word ptr [bx + si]                  
  05A0  add byte ptr [di], al                   
  05A2  add byte ptr [bx + si], al              
  05A4  add bh, bh                              
  05A6  call word ptr [0x500]                   
  05AA  add byte ptr [bx + si], al              
  05AC  add bh, bh                              ; seg14:0527
  05AE  inc word ptr [bx + si]                  
  05B0  add byte ptr [di], al                   
  05B2  add byte ptr [bx + si], al              
  05B4  add bh, bh                              
  05B6  jmp word ptr [0x500]                    
  05BA  add byte ptr [bx + si], al              
  05BC  add bh, bh                              ; seg14:0535
  05BE  inc word ptr [bx + si]                  
  05C0  add byte ptr [di], al                   
  05C2  add byte ptr [bx + si], al              
  05C4  add bh, bh                              
  05C6  push word ptr [0x500]                   
  05CA  add byte ptr [bx + si], al              
  05CC  add bh, bh                              ; seg14:0543
  05CE  inc word ptr [bx + si]                  
  05D0  add byte ptr [di], al                   
  05D2  add byte ptr [bx + si], al              
  05D4  add bh, bh                              
  05D6  inc word ptr [bp]                       
  05D9  add ax, 0                               
  05DC  add bh, bh                              ; seg14:0551
  05DE  inc word ptr [bx + si]                  
  05E0  add byte ptr [di], al                   
  05E2  add byte ptr [bx + si], al              
  05E4  add bh, bh                              
  05E6  call word ptr [bp]                      
  05E9  add ax, 0                               
  05EC  add bh, bh                              ; seg14:055F
  05EE  inc word ptr [bx + si]                  
  05F0  add byte ptr [di], al                   
  05F2  add byte ptr [bx + si], al              
  05F4  add bh, bh                              
  05F6  jmp word ptr [bp]                       
  05F9  add ax, 0                               
  05FC  add bh, bh                              ; seg14:056D
  05FE  inc word ptr [bx + si]                  
  0600  add byte ptr [di], al                   
  0602  add byte ptr [bx + si], al              
  0604  add bh, bh                              
  0606  push word ptr [bp]                      
  0609  add ax, 0                               
  060C  add bh, bh                              ; seg14:057B
  060E  dec word ptr [si - 0x6f30]              
  0612  inc bp                                  
  0613  push bp                                 
  0614  mov bp, sp                              
  0616  push ds                                 
  0617  mov ds, ax                              
  0619  sub sp, 0x68                            ; "Borland Intl."
  061C  push si                                 
  061D  push di                                 
  061E  mov ax, 0xffff                          ; SEG cMay::vf0
  0621  mov bx, 0xffff                          ; seg14:0589
  0624  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0629  mov word ptr [bp - 0x42], 0             
  062E  mov word ptr [bp - 0x44], 0             
  0633  mov word ptr [bp - 0x46], 0             
  0638  mov word ptr [bp - 0x48], 0             
  063D  mov word ptr [bp - 0x4a], 0             
  0642  mov word ptr [bp - 0x4c], 0             ; "orland C++ - Copyright 1994 Borland Intl."
  0647  push ss                                 
  0648  lea ax, [bp - 0x6a]                     ; "rland Intl."
  064B  push ax                                 
  064C  lcall 0, 0xffff                         ; PushErrorFrame
  0651  add sp, 4                               
  0654  push ss                                 
  0655  lea ax, [bp - 0x68]                     ; "Borland Intl."
  0658  push ax                                 
  0659  lcall 0, 0xffff                         ; rtl_setjmp
  065E  or ax, ax                               
  0660  je 0x665                                
  0662  jmp 0xcf1                               
L_0665:
  0665  push word ptr [bp + 0xc]                
  0668  push word ptr [bp + 0xa]                
  066B  lcall 0, 0xffff                         ; cArtEvent::Kind
  0670  add sp, 4                               
  0673  dec ax                                  
  0674  mov bx, ax                              
  0676  cmp bx, 0x17                            
  0679  jbe 0x67e                               
  067B  jmp 0xcd3                               
L_067E:
  067E  add bx, bx                              
  0680  jmp word ptr cs:[bx + 0xe1e]            
  0685  push 0x38                               
  0687  lcall 0, 0xffff                         ; operator_new
  068C  pop cx                                  
  068D  mov word ptr [bp - 4], dx               
  0690  mov word ptr [bp - 6], ax               
  0693  or ax, dx                               
  0695  je 0x6e6                                
  0697  mov word ptr [bp - 0x34], 0xe           
  069C  les bx, ptr [bp - 6]                    
  069F  mov word ptr es:[bx + 2], 0x82c9        
  06A5  add word ptr ss:[0x10], 1               
  06AB  adc word ptr ss:[0x12], 0               
  06B1  mov word ptr es:[bx + 2], 0x853a        
  06B7  add word ptr ss:[0x10], 1               
  06BD  adc word ptr ss:[0x12], 0               
  06C3  mov word ptr es:[bx + 2], 0x854e        
  06C9  add word ptr ss:[0x10], 1               
  06CF  adc word ptr ss:[0x12], 0               
  06D5  sub word ptr ss:[0x10], 3               
  06DB  sbb word ptr ss:[0x12], 0               
  06E1  mov word ptr [bp - 0x34], 6             
L_06E6:
  06E6  mov dx, word ptr [bp - 4]               
  06E9  mov ax, word ptr [bp - 6]               
  06EC  push dx                                 
  06ED  push ax                                 
  06EE  lcall 0, 0xffff                         ; ConstructObject
  06F3  add sp, 4                               
  06F6  les bx, ptr [bp + 6]                    
  06F9  mov word ptr es:[bx + 0x76], dx         
  06FD  mov word ptr es:[bx + 0x74], ax         
  0701  push word ptr [bp + 0xc]                
  0704  push word ptr [bp + 0xa]                
  0707  push word ptr es:[bx + 0x32]            
  070B  push word ptr es:[bx + 0x30]            
  070F  push word ptr [bp + 8]                  
  0712  push bx                                 
  0713  push word ptr es:[bx + 0x76]            
  0717  push word ptr es:[bx + 0x74]            
  071B  lcall 0, 0xffff                         ; cGraphic::Attach
  0720  add sp, 0x10                            
  0723  push 3                                  
  0725  push 0xa                                
  0727  push word ptr [bp + 0x10]               
  072A  push word ptr [bp + 0xe]                
  072D  push 0x1389                             
  0730  les bx, ptr [bp + 6]                    
  0733  push word ptr es:[bx + 0x76]            
  0737  push word ptr es:[bx + 0x74]            
  073B  jmp 0xcc8                               
  073E  push 0x38                               
  0740  lcall 0, 0xffff                         ; operator_new
  0745  pop cx                                  
  0746  mov word ptr [bp - 8], dx               
  0749  mov word ptr [bp - 0xa], ax             
  074C  or ax, dx                               
  074E  je 0x7b1                                
  0750  mov word ptr [bp - 0x34], 0x1e          
  0755  les bx, ptr [bp - 0xa]                  
  0758  mov word ptr es:[bx + 2], 0x82c9        
  075E  add word ptr ss:[0x10], 1               
  0764  adc word ptr ss:[0x12], 0               
  076A  mov word ptr es:[bx + 2], 0x853a        
  0770  add word ptr ss:[0x10], 1               
  0776  adc word ptr ss:[0x12], 0               
  077C  mov word ptr es:[bx + 2], 0x854e        
  0782  add word ptr ss:[0x10], 1               
  0788  adc word ptr ss:[0x12], 0               
  078E  mov word ptr es:[bx + 2], 0x8656        
  0794  add word ptr ss:[0x10], 1               
  079A  adc word ptr ss:[0x12], 0               
  07A0  sub word ptr ss:[0x10], 4               
  07A6  sbb word ptr ss:[0x12], 0               
  07AC  mov word ptr [bp - 0x34], 0x16          
L_07B1:
  07B1  mov dx, word ptr [bp - 8]               
  07B4  mov ax, word ptr [bp - 0xa]             
  07B7  push dx                                 
  07B8  push ax                                 
  07B9  lcall 0, 0xffff                         ; ConstructObject
  07BE  add sp, 4                               
  07C1  les bx, ptr [bp + 6]                    
  07C4  mov word ptr es:[bx + 0x7a], dx         
  07C8  mov word ptr es:[bx + 0x78], ax         
  07CC  push word ptr [bp + 0xc]                
  07CF  push word ptr [bp + 0xa]                
  07D2  push word ptr es:[bx + 0x32]            
  07D6  push word ptr es:[bx + 0x30]            
  07DA  push word ptr [bp + 8]                  
  07DD  push bx                                 
  07DE  push word ptr es:[bx + 0x7a]            
  07E2  push word ptr es:[bx + 0x78]            
  07E6  lcall 0, 0xffff                         ; cGraphic::Attach
  07EB  add sp, 0x10                            
  07EE  push 3                                  
  07F0  push 3                                  
  07F2  push word ptr [bp + 0x10]               
  07F5  push word ptr [bp + 0xe]                
  07F8  push 0x9a                               
  07FB  les bx, ptr [bp + 6]                    
  07FE  push word ptr es:[bx + 0x7a]            
  0802  push word ptr es:[bx + 0x78]            
  0806  jmp 0xcc8                               
  0809  push 0x32                               
  080B  lcall 0, 0xffff                         ; operator_new
  0810  pop cx                                  
  0811  mov word ptr [bp - 0xc], dx             
  0814  mov word ptr [bp - 0xe], ax             
  0817  or ax, dx                               
  0819  je 0x86a                                
  081B  mov word ptr [bp - 0x34], 0x2e          
  0820  les bx, ptr [bp - 0xe]                  
  0823  mov word ptr es:[bx + 2], 0x82c9        
  0829  add word ptr ss:[0x10], 1               
  082F  adc word ptr ss:[0x12], 0               
  0835  mov word ptr es:[bx + 2], 0x853a        
  083B  add word ptr ss:[0x10], 1               
  0841  adc word ptr ss:[0x12], 0               
  0847  mov word ptr es:[bx + 2], 0x8602        
  084D  add word ptr ss:[0x10], 1               
  0853  adc word ptr ss:[0x12], 0               
  0859  sub word ptr ss:[0x10], 3               
  085F  sbb word ptr ss:[0x12], 0               
  0865  mov word ptr [bp - 0x34], 0x26          
L_086A:
  086A  mov dx, word ptr [bp - 0xc]             
  086D  mov ax, word ptr [bp - 0xe]             
  0870  push dx                                 
  0871  push ax                                 
  0872  lcall 0, 0xffff                         ; ConstructObject
  0877  add sp, 4                               
  087A  mov word ptr [bp - 0x42], dx            
  087D  mov word ptr [bp - 0x44], ax            
  0880  push word ptr [bp + 0xc]                
  0883  push word ptr [bp + 0xa]                
  0886  les bx, ptr [bp + 6]                    
  0889  push word ptr es:[bx + 0x32]            
  088D  push word ptr es:[bx + 0x30]            
  0891  push word ptr [bp + 8]                  
  0894  push bx                                 
  0895  push dx                                 
  0896  push ax                                 
  0897  lcall 0, 0xffff                         ; cGraphic::Attach
  089C  add sp, 0x10                            
  089F  push word ptr [bp + 0x10]               
  08A2  push word ptr [bp + 0xe]                
  08A5  push word ptr [bp - 0x42]               
  08A8  push word ptr [bp - 0x44]               
  08AB  lcall 0, 0xffff                         ; cCloud::Load
  08B0  add sp, 8                               
  08B3  push word ptr [bp - 0x42]               
  08B6  push word ptr [bp - 0x44]               
  08B9  les bx, ptr [bp + 6]                    
  08BC  push word ptr es:[bx + 0x7e]            
  08C0  push word ptr es:[bx + 0x7c]            
  08C4  lcall 0, 0xffff                         ; cList::Append
  08C9  add sp, 8                               
L_08CC:
  08CC  push word ptr [bp + 8]                  
  08CF  push word ptr [bp + 6]                  
  08D2  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  08D7  add sp, 4                               
  08DA  jmp 0xce9                               
  08DD  push 0x30                               
  08DF  lcall 0, 0xffff                         ; operator_new
  08E4  pop cx                                  
  08E5  mov word ptr [bp - 0x10], dx            
  08E8  mov word ptr [bp - 0x12], ax            
  08EB  or ax, dx                               
  08ED  je 0x950                                
  08EF  mov word ptr [bp - 0x34], 0x3e          
  08F4  les bx, ptr [bp - 0x12]                 
  08F7  mov word ptr es:[bx + 2], 0x82c9        
  08FD  add word ptr ss:[0x10], 1               
  0903  adc word ptr ss:[0x12], 0               
  0909  mov word ptr es:[bx + 2], 0x853a        
  090F  add word ptr ss:[0x10], 1               
  0915  adc word ptr ss:[0x12], 0               
  091B  mov word ptr es:[bx + 2], 0x8512        
  0921  add word ptr ss:[0x10], 1               
  0927  adc word ptr ss:[0x12], 0               
  092D  mov word ptr es:[bx + 2], 0x8526        
  0933  add word ptr ss:[0x10], 1               
  0939  adc word ptr ss:[0x12], 0               
  093F  sub word ptr ss:[0x10], 4               
  0945  sbb word ptr ss:[0x12], 0               
  094B  mov word ptr [bp - 0x34], 0x36          
L_0950:
  0950  mov dx, word ptr [bp - 0x10]            
  0953  mov ax, word ptr [bp - 0x12]            
  0956  push dx                                 
  0957  push ax                                 
  0958  lcall 0, 0xffff                         ; ConstructObject
  095D  add sp, 4                               
  0960  mov word ptr [bp - 0x46], dx            
  0963  mov word ptr [bp - 0x48], ax            
  0966  push word ptr [bp + 0xc]                
  0969  push word ptr [bp + 0xa]                
  096C  les bx, ptr [bp + 6]                    
  096F  push word ptr es:[bx + 0x32]            
  0973  push word ptr es:[bx + 0x30]            
  0977  push word ptr [bp + 8]                  
  097A  push bx                                 
  097B  push dx                                 
  097C  push ax                                 
  097D  lcall 0, 0xffff                         ; cGraphic::Attach
  0982  add sp, 0x10                            
  0985  push 5                                  
  0987  push 2                                  
  0989  push 1                                  
  098B  push 0x98                               
  098E  push word ptr [bp - 0x46]               
  0991  push word ptr [bp - 0x48]               
  0994  lcall 0, 0xffff                         ; cFireFly::Load
  0999  add sp, 0xc                             
  099C  push word ptr [bp - 0x46]               
  099F  push word ptr [bp - 0x48]               
  09A2  les bx, ptr [bp + 6]                    
  09A5  push word ptr es:[bx + 0x82]            
  09AA  push word ptr es:[bx + 0x80]            
  09AF  lcall 0, 0xffff                         ; cList::Append
  09B4  add sp, 8                               
  09B7  jmp 0xce9                               
  09BA  push 0x1c                               
  09BC  lcall 0, 0xffff                         ; operator_new
  09C1  pop cx                                  
  09C2  mov word ptr [bp - 0x14], dx            
  09C5  mov word ptr [bp - 0x16], ax            
  09C8  or ax, dx                               
  09CA  je 0xa1b                                
  09CC  mov word ptr [bp - 0x34], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  09D1  les bx, ptr [bp - 0x16]                 
  09D4  mov word ptr es:[bx + 2], 0x82c9        
  09DA  add word ptr ss:[0x10], 1               
  09E0  adc word ptr ss:[0x12], 0               
  09E6  mov word ptr es:[bx + 2], 0x853a        
  09EC  add word ptr ss:[0x10], 1               
  09F2  adc word ptr ss:[0x12], 0               
  09F8  mov word ptr es:[bx + 2], 0x84f6        
  09FE  add word ptr ss:[0x10], 1               
  0A04  adc word ptr ss:[0x12], 0               
  0A0A  sub word ptr ss:[0x10], 3               
  0A10  sbb word ptr ss:[0x12], 0               
  0A16  mov word ptr [bp - 0x34], 0x46          
L_0A1B:
  0A1B  mov dx, word ptr [bp - 0x14]            
  0A1E  mov ax, word ptr [bp - 0x16]            
  0A21  push dx                                 
  0A22  push ax                                 
  0A23  lcall 0, 0xffff                         ; ConstructObject
  0A28  add sp, 4                               
  0A2B  mov word ptr [bp - 0x4a], dx            
  0A2E  mov word ptr [bp - 0x4c], ax            ; "orland C++ - Copyright 1994 Borland Intl."
  0A31  push word ptr [bp + 0xc]                
  0A34  push word ptr [bp + 0xa]                
  0A37  les bx, ptr [bp + 6]                    
  0A3A  push word ptr es:[bx + 0x32]            
  0A3E  push word ptr es:[bx + 0x30]            
  0A42  push word ptr [bp + 8]                  
  0A45  push bx                                 
  0A46  push dx                                 
  0A47  push ax                                 
  0A48  lcall 0, 0xffff                         ; cGraphic::Attach
  0A4D  add sp, 0x10                            
  0A50  push 1                                  
  0A52  les bx, ptr [bp + 0xa]                  
  0A55  push word ptr es:[bx + 0xe]             
  0A59  push word ptr [bp - 0x4a]               
  0A5C  push word ptr [bp - 0x4c]               ; "orland C++ - Copyright 1994 Borland Intl."
  0A5F  les bx, ptr [bp - 0x4c]                 ; "orland C++ - Copyright 1994 Borland Intl."
  0A62  mov bx, word ptr es:[bx + 2]            
  0A66  lcall [bx + 0xc]                        
  0A69  add sp, 8                               
  0A6C  push word ptr [bp - 0x4a]               
  0A6F  push word ptr [bp - 0x4c]               ; "orland C++ - Copyright 1994 Borland Intl."
  0A72  les bx, ptr [bp + 6]                    
  0A75  push word ptr es:[bx + 0x8a]            
  0A7A  push word ptr es:[bx + 0x88]            
  0A7F  lcall 0, 0xffff                         ; cList::Append
  0A84  add sp, 8                               
  0A87  jmp 0xce9                               
  0A8A  push 0x1c                               
  0A8C  lcall 0, 0xffff                         ; operator_new
  0A91  pop cx                                  
  0A92  mov word ptr [bp - 0x18], dx            
  0A95  mov word ptr [bp - 0x1a], ax            
  0A98  or ax, dx                               
  0A9A  je 0xaeb                                
  0A9C  mov word ptr [bp - 0x34], 0x5e          ; "ight 1994 Borland Intl."
  0AA1  les bx, ptr [bp - 0x1a]                 
  0AA4  mov word ptr es:[bx + 2], 0x82c9        
  0AAA  add word ptr ss:[0x10], 1               
  0AB0  adc word ptr ss:[0x12], 0               
  0AB6  mov word ptr es:[bx + 2], 0x853a        
  0ABC  add word ptr ss:[0x10], 1               
  0AC2  adc word ptr ss:[0x12], 0               
  0AC8  mov word ptr es:[bx + 2], 0x84f6        
  0ACE  add word ptr ss:[0x10], 1               
  0AD4  adc word ptr ss:[0x12], 0               
  0ADA  sub word ptr ss:[0x10], 3               
  0AE0  sbb word ptr ss:[0x12], 0               
  0AE6  mov word ptr [bp - 0x34], 0x56          ; " - Copyright 1994 Borland Intl."
L_0AEB:
  0AEB  mov dx, word ptr [bp - 0x18]            
  0AEE  mov ax, word ptr [bp - 0x1a]            
  0AF1  push dx                                 
  0AF2  push ax                                 
  0AF3  lcall 0, 0xffff                         ; ConstructObject
  0AF8  add sp, 4                               
  0AFB  les bx, ptr [bp + 6]                    
  0AFE  mov word ptr es:[bx + 0x86], dx         
  0B03  mov word ptr es:[bx + 0x84], ax         
  0B08  push word ptr [bp + 0xc]                
  0B0B  push word ptr [bp + 0xa]                
  0B0E  push word ptr es:[bx + 0x32]            
  0B12  push word ptr es:[bx + 0x30]            
  0B16  push word ptr [bp + 8]                  
  0B19  push bx                                 
  0B1A  push word ptr es:[bx + 0x86]            
  0B1F  push word ptr es:[bx + 0x84]            
  0B24  lcall 0, 0xffff                         ; cGraphic::Attach
  0B29  add sp, 0x10                            
  0B2C  push 1                                  
  0B2E  push 0x13b8                             
  0B31  les bx, ptr [bp + 6]                    
  0B34  push word ptr es:[bx + 0x86]            
  0B39  push word ptr es:[bx + 0x84]            
  0B3E  les bx, ptr es:[bx + 0x84]              
  0B43  jmp 0xbff                               
  0B46  push 0x1c                               
  0B48  lcall 0, 0xffff                         ; operator_new
  0B4D  pop cx                                  
  0B4E  mov word ptr [bp - 0x1c], dx            
  0B51  mov word ptr [bp - 0x1e], ax            
  0B54  or ax, dx                               
  0B56  je 0xba7                                
  0B58  mov word ptr [bp - 0x34], 0x6e          ; "d Intl."
  0B5D  les bx, ptr [bp - 0x1e]                 
  0B60  mov word ptr es:[bx + 2], 0x82c9        
  0B66  add word ptr ss:[0x10], 1               
  0B6C  adc word ptr ss:[0x12], 0               
  0B72  mov word ptr es:[bx + 2], 0x853a        
  0B78  add word ptr ss:[0x10], 1               
  0B7E  adc word ptr ss:[0x12], 0               
  0B84  mov word ptr es:[bx + 2], 0x84f6        
  0B8A  add word ptr ss:[0x10], 1               
  0B90  adc word ptr ss:[0x12], 0               
  0B96  sub word ptr ss:[0x10], 3               
  0B9C  sbb word ptr ss:[0x12], 0               
  0BA2  mov word ptr [bp - 0x34], 0x66          ; "4 Borland Intl."
L_0BA7:
  0BA7  mov dx, word ptr [bp - 0x1c]            
  0BAA  mov ax, word ptr [bp - 0x1e]            
  0BAD  push dx                                 
  0BAE  push ax                                 
  0BAF  lcall 0, 0xffff                         ; ConstructObject
  0BB4  add sp, 4                               
  0BB7  les bx, ptr [bp + 6]                    
  0BBA  mov word ptr es:[bx + 0x8e], dx         
  0BBF  mov word ptr es:[bx + 0x8c], ax         
  0BC4  push word ptr [bp + 0xc]                
  0BC7  push word ptr [bp + 0xa]                
  0BCA  push word ptr es:[bx + 0x32]            
  0BCE  push word ptr es:[bx + 0x30]            
  0BD2  push word ptr [bp + 8]                  
  0BD5  push bx                                 
  0BD6  push word ptr es:[bx + 0x8e]            
  0BDB  push word ptr es:[bx + 0x8c]            
  0BE0  lcall 0, 0xffff                         ; cGraphic::Attach
  0BE5  add sp, 0x10                            
  0BE8  push 1                                  
  0BEA  push 0x13b9                             
  0BED  les bx, ptr [bp + 6]                    
  0BF0  push word ptr es:[bx + 0x8e]            
  0BF5  push word ptr es:[bx + 0x8c]            
  0BFA  les bx, ptr es:[bx + 0x8c]              
L_0BFF:
  0BFF  mov bx, word ptr es:[bx + 2]            
  0C03  lcall [bx + 0xc]                        
  0C06  add sp, 8                               
  0C09  jmp 0xce9                               
  0C0C  push 0x38                               
  0C0E  lcall 0, 0xffff                         ; operator_new
  0C13  pop cx                                  
  0C14  mov word ptr [bp - 0x20], dx            
  0C17  mov word ptr [bp - 0x22], ax            
  0C1A  or ax, dx                               
  0C1C  je 0xc6d                                
  0C1E  mov word ptr [bp - 0x34], 0x7e          
  0C23  les bx, ptr [bp - 0x22]                 
  0C26  mov word ptr es:[bx + 2], 0x82c9        
  0C2C  add word ptr ss:[0x10], 1               
  0C32  adc word ptr ss:[0x12], 0               
  0C38  mov word ptr es:[bx + 2], 0x853a        
  0C3E  add word ptr ss:[0x10], 1               
  0C44  adc word ptr ss:[0x12], 0               
  0C4A  mov word ptr es:[bx + 2], 0x854e        
  0C50  add word ptr ss:[0x10], 1               
  0C56  adc word ptr ss:[0x12], 0               
  0C5C  sub word ptr ss:[0x10], 3               
  0C62  sbb word ptr ss:[0x12], 0               
  0C68  mov word ptr [bp - 0x34], 0x76          
L_0C6D:
  0C6D  mov dx, word ptr [bp - 0x20]            
  0C70  mov ax, word ptr [bp - 0x22]            
  0C73  push dx                                 
  0C74  push ax                                 
  0C75  lcall 0, 0xffff                         ; ConstructObject
  0C7A  add sp, 4                               
  0C7D  les bx, ptr [bp + 6]                    
  0C80  mov word ptr es:[bx + 0x92], dx         
  0C85  mov word ptr es:[bx + 0x90], ax         
  0C8A  push word ptr [bp + 0xc]                
  0C8D  push word ptr [bp + 0xa]                
  0C90  push word ptr es:[bx + 0x32]            
  0C94  push word ptr es:[bx + 0x30]            
  0C98  push word ptr [bp + 8]                  
  0C9B  push bx                                 
  0C9C  push word ptr es:[bx + 0x92]            
  0CA1  push word ptr es:[bx + 0x90]            
  0CA6  lcall 0, 0xffff                         ; cGraphic::Attach
  0CAB  add sp, 0x10                            
  0CAE  push 1                                  
  0CB0  push 2                                  
  0CB2  push word ptr [bp + 0x10]               
  0CB5  push word ptr [bp + 0xe]                
  0CB8  push 0x138d                             
  0CBB  les bx, ptr [bp + 6]                    
  0CBE  push word ptr es:[bx + 0x92]            
  0CC3  push word ptr es:[bx + 0x90]            
L_0CC8:
  0CC8  lcall 0, 0xffff                         ; cTDiss::Spawn
  0CCD  add sp, 0xe                             
  0CD0  jmp 0x8cc                               
L_0CD3:
  0CD3  mov ax, word ptr [bp + 0xa]             
  0CD6  or ax, word ptr [bp + 0xc]              
  0CD9  je 0xce9                                
  0CDB  push word ptr [bp + 0xc]                
  0CDE  push word ptr [bp + 0xa]                
  0CE1  lcall 0, 0xffff                         ; operator_delete_far
  0CE6  add sp, 4                               
L_0CE9:
  0CE9  lcall 0, 0xffff                         ; PopErrorFrame
  0CEE  jmp 0xe0e                               
L_0CF1:
  0CF1  mov ax, word ptr [bp - 0x44]            
  0CF4  or ax, word ptr [bp - 0x42]             
  0CF7  je 0xd07                                
  0CF9  push word ptr [bp - 0x42]               
  0CFC  push word ptr [bp - 0x44]               
  0CFF  lcall 0, 0xffff                         ; operator_delete_far
  0D04  add sp, 4                               
L_0D07:
  0D07  mov ax, word ptr [bp - 0x48]            
  0D0A  or ax, word ptr [bp - 0x46]             
  0D0D  je 0xd1d                                
  0D0F  push word ptr [bp - 0x46]               
  0D12  push word ptr [bp - 0x48]               
  0D15  lcall 0, 0xffff                         ; operator_delete_far
  0D1A  add sp, 4                               
L_0D1D:
  0D1D  mov ax, word ptr [bp - 0x4c]            ; "orland C++ - Copyright 1994 Borland Intl."
  0D20  or ax, word ptr [bp - 0x4a]             
  0D23  je 0xd33                                
  0D25  push word ptr [bp - 0x4a]               
  0D28  push word ptr [bp - 0x4c]               ; "orland C++ - Copyright 1994 Borland Intl."
  0D2B  lcall 0, 0xffff                         ; operator_delete_far
  0D30  add sp, 4                               
L_0D33:
  0D33  les bx, ptr [bp + 6]                    
  0D36  mov ax, word ptr es:[bx + 0x74]         
  0D3A  or ax, word ptr es:[bx + 0x76]          
  0D3E  je 0xd5f                                
  0D40  push word ptr es:[bx + 0x76]            
  0D44  push word ptr es:[bx + 0x74]            
  0D48  lcall 0, 0xffff                         ; operator_delete_far
  0D4D  add sp, 4                               
  0D50  les bx, ptr [bp + 6]                    
  0D53  mov word ptr es:[bx + 0x76], 0          
  0D59  mov word ptr es:[bx + 0x74], 0          
L_0D5F:
  0D5F  les bx, ptr [bp + 6]                    
  0D62  mov ax, word ptr es:[bx + 0x78]         
  0D66  or ax, word ptr es:[bx + 0x7a]          
  0D6A  je 0xd8b                                
  0D6C  push word ptr es:[bx + 0x7a]            
  0D70  push word ptr es:[bx + 0x78]            
  0D74  lcall 0, 0xffff                         ; operator_delete_far
  0D79  add sp, 4                               
  0D7C  les bx, ptr [bp + 6]                    
  0D7F  mov word ptr es:[bx + 0x7a], 0          
  0D85  mov word ptr es:[bx + 0x78], 0          
L_0D8B:
  0D8B  les bx, ptr [bp + 6]                    
  0D8E  mov ax, word ptr es:[bx + 0x84]         
  0D93  or ax, word ptr es:[bx + 0x86]          
  0D98  je 0xdbd                                
  0D9A  push word ptr es:[bx + 0x86]            
  0D9F  push word ptr es:[bx + 0x84]            
  0DA4  lcall 0, 0xffff                         ; operator_delete_far
  0DA9  add sp, 4                               
  0DAC  les bx, ptr [bp + 6]                    
  0DAF  mov word ptr es:[bx + 0x86], 0          
  0DB6  mov word ptr es:[bx + 0x84], 0          
L_0DBD:
  0DBD  les bx, ptr [bp + 6]                    
  0DC0  mov ax, word ptr es:[bx + 0x90]         
  0DC5  or ax, word ptr es:[bx + 0x92]          
  0DCA  je 0xdef                                
  0DCC  push word ptr es:[bx + 0x92]            
  0DD1  push word ptr es:[bx + 0x90]            
  0DD6  lcall 0, 0xffff                         ; operator_delete_far
  0DDB  add sp, 4                               
  0DDE  les bx, ptr [bp + 6]                    
  0DE1  mov word ptr es:[bx + 0x92], 0          
  0DE8  mov word ptr es:[bx + 0x90], 0          
L_0DEF:
  0DEF  cmp byte ptr [bp - 0x69], 0             ; "orland Intl."
  0DF3  je 0xe0e                                
  0DF5  lcall 0, 0xffff                         ; PopErrorFrame
  0DFA  push word ptr [0x9860]                  
  0DFE  push word ptr [0x985e]                  
  0E02  push word ptr [0x985c]                  
  0E06  lcall 0, 0xffff                         ; rtl_throw_helper
  0E0B  add sp, 6                               
L_0E0E:
  0E0E  mov ax, word ptr [bp - 0x40]            
  0E11  mov word ptr ss:[0x14], ax              
  0E15  pop di                                  
  0E16  pop si                                  
  0E17  lea sp, [bp - 2]                        
  0E1A  pop ds                                  
  0E1B  pop bp                                  
  0E1C  dec bp                                  
  0E1D  retf                                    
  0E1E  fisttp qword ptr [bx + si]              
  0E20  ror word ptr [si], cl                   
  0E22  ror word ptr [si], cl                   
  0E24  test word ptr [0x73e], ax               
  0E28  ror word ptr [si], cl                   
  0E2A  ror word ptr [si], cl                   
  0E2C  ror word ptr [si], cl                   
  0E2E  ror word ptr [si], cl                   
  0E30  ror word ptr [si], cl                   
  0E32  or word ptr [bx + si], cx               
  0E34  ror word ptr [si], cl                   
  0E36  ror word ptr [si], cl                   
  0E38  ror word ptr [si], cl                   
  0E3A  ror word ptr [si], cl                   
  0E3C  ror word ptr [si], cl                   
  0E3E  ror word ptr [si], cl                   
  0E40  ror word ptr [si], cl                   
  0E42  ror word ptr [si], cl                   
  0E44  ror word ptr [si], cl                   
  0E46  or al, 0xc                              
  0E48  inc si                                  
  0E49  or di, word ptr [bp + si - 0x75f7]      
  0E4D  or cl, byte ptr [si - 0x6f30]           
  0E51  inc bp                                  
  0E52  push bp                                 
  0E53  mov bp, sp                              
  0E55  push ds                                 
  0E56  mov ds, ax                              
  0E58  sub sp, 8                               
  0E5B  push si                                 
  0E5C  push di                                 
  0E5D  les bx, ptr [bp + 6]                    
  0E60  mov ax, word ptr es:[bx + 0x74]         
  0E64  or ax, word ptr es:[bx + 0x76]          
  0E68  je 0xe78                                
  0E6A  push word ptr es:[bx + 0x76]            
  0E6E  push word ptr es:[bx + 0x74]            
  0E72  les bx, ptr es:[bx + 0x74]              
  0E76  jmp 0xe91                               
L_0E78:
  0E78  les bx, ptr [bp + 6]                    
  0E7B  mov ax, word ptr es:[bx + 0x78]         
  0E7F  or ax, word ptr es:[bx + 0x7a]          
  0E83  je 0xe9b                                
  0E85  push word ptr es:[bx + 0x7a]            
  0E89  push word ptr es:[bx + 0x78]            
  0E8D  les bx, ptr es:[bx + 0x78]              
L_0E91:
  0E91  mov bx, word ptr es:[bx + 2]            
  0E95  lcall [bx + 0x10]                       
  0E98  add sp, 4                               
L_0E9B:
  0E9B  les bx, ptr [bp + 6]                    
  0E9E  push word ptr es:[bx + 0x7e]            
  0EA2  push word ptr es:[bx + 0x7c]            
  0EA6  lcall 0, 0xffff                         ; cList::Count
  0EAB  add sp, 4                               
  0EAE  mov word ptr [bp - 4], ax               
  0EB1  mov word ptr [bp - 6], 0                
  0EB6  jmp 0xee1                               
L_0EB8:
  0EB8  push word ptr [bp - 6]                  
  0EBB  les bx, ptr [bp + 6]                    
  0EBE  push word ptr es:[bx + 0x7e]            
  0EC2  push word ptr es:[bx + 0x7c]            
  0EC6  les bx, ptr es:[bx + 0x7c]              
  0ECA  mov bx, word ptr es:[bx + 2]            
  0ECE  lcall [bx + 0xc]                        
  0ED1  add sp, 6                               
  0ED4  push dx                                 
  0ED5  push ax                                 
  0ED6  lcall 0, 0xffff                         ; cCloud::Draw
  0EDB  add sp, 4                               
  0EDE  inc word ptr [bp - 6]                   
L_0EE1:
  0EE1  mov ax, word ptr [bp - 6]               
  0EE4  cmp ax, word ptr [bp - 4]               
  0EE7  jl 0xeb8                                
  0EE9  les bx, ptr [bp + 6]                    
  0EEC  mov ax, word ptr es:[bx + 0x84]         
  0EF1  or ax, word ptr es:[bx + 0x86]          
  0EF6  je 0xf09                                
  0EF8  push word ptr es:[bx + 0x86]            
  0EFD  push word ptr es:[bx + 0x84]            
  0F02  les bx, ptr es:[bx + 0x84]              
  0F07  jmp 0xf27                               
L_0F09:
  0F09  les bx, ptr [bp + 6]                    
  0F0C  mov ax, word ptr es:[bx + 0x8c]         
  0F11  or ax, word ptr es:[bx + 0x8e]          
  0F16  je 0xf31                                
  0F18  push word ptr es:[bx + 0x8e]            
  0F1D  push word ptr es:[bx + 0x8c]            
  0F22  les bx, ptr es:[bx + 0x8c]              
L_0F27:
  0F27  mov bx, word ptr es:[bx + 2]            
  0F2B  lcall [bx + 0x10]                       
  0F2E  add sp, 4                               
L_0F31:
  0F31  les bx, ptr [bp + 6]                    
  0F34  push word ptr es:[bx + 0x8a]            
  0F39  push word ptr es:[bx + 0x88]            
  0F3E  lcall 0, 0xffff                         ; cList::Count
  0F43  add sp, 4                               
  0F46  mov word ptr [bp - 4], ax               
  0F49  mov word ptr [bp - 6], 0                
  0F4E  jmp 0xf87                               
L_0F50:
  0F50  push word ptr [bp - 6]                  
  0F53  les bx, ptr [bp + 6]                    
  0F56  push word ptr es:[bx + 0x8a]            
  0F5B  push word ptr es:[bx + 0x88]            
  0F60  les bx, ptr es:[bx + 0x88]              
  0F65  mov bx, word ptr es:[bx + 2]            
  0F69  lcall [bx + 0xc]                        
  0F6C  add sp, 6                               
  0F6F  mov word ptr [bp - 8], dx               
  0F72  mov word ptr [bp - 0xa], ax             
  0F75  push dx                                 
  0F76  push ax                                 
  0F77  les bx, ptr [bp - 0xa]                  
  0F7A  mov bx, word ptr es:[bx + 2]            
  0F7E  lcall [bx + 0x10]                       
  0F81  add sp, 4                               
  0F84  inc word ptr [bp - 6]                   
L_0F87:
  0F87  mov ax, word ptr [bp - 6]               
  0F8A  cmp ax, word ptr [bp - 4]               
  0F8D  jl 0xf50                                
  0F8F  les bx, ptr [bp + 6]                    
  0F92  mov ax, word ptr es:[bx + 0x90]         
  0F97  or ax, word ptr es:[bx + 0x92]          
  0F9C  je 0xfb7                                
  0F9E  push word ptr es:[bx + 0x92]            
  0FA3  push word ptr es:[bx + 0x90]            
  0FA8  les bx, ptr es:[bx + 0x90]              
  0FAD  mov bx, word ptr es:[bx + 2]            
  0FB1  lcall [bx + 0x10]                       
  0FB4  add sp, 4                               
L_0FB7:
  0FB7  les bx, ptr [bp + 6]                    
  0FBA  mov ax, word ptr es:[bx + 0x74]         
  0FBE  or ax, word ptr es:[bx + 0x76]          
  0FC2  je 0xfd2                                
  0FC4  push word ptr es:[bx + 0x76]            
  0FC8  push word ptr es:[bx + 0x74]            
  0FCC  les bx, ptr es:[bx + 0x74]              
  0FD0  jmp 0xfeb                               
L_0FD2:
  0FD2  les bx, ptr [bp + 6]                    
  0FD5  mov ax, word ptr es:[bx + 0x78]         
  0FD9  or ax, word ptr es:[bx + 0x7a]          
  0FDD  je 0xff5                                
  0FDF  push word ptr es:[bx + 0x7a]            
  0FE3  push word ptr es:[bx + 0x78]            
  0FE7  les bx, ptr es:[bx + 0x78]              
L_0FEB:
  0FEB  mov bx, word ptr es:[bx + 2]            
  0FEF  lcall [bx + 0x14]                       
  0FF2  add sp, 4                               
L_0FF5:
  0FF5  les bx, ptr [bp + 6]                    
  0FF8  mov ax, word ptr es:[bx + 0x90]         
  0FFD  or ax, word ptr es:[bx + 0x92]          
  1002  je 0x101d                               
  1004  push word ptr es:[bx + 0x92]            
  1009  push word ptr es:[bx + 0x90]            
  100E  les bx, ptr es:[bx + 0x90]              
  1013  mov bx, word ptr es:[bx + 2]            
  1017  lcall [bx + 0x14]                       
  101A  add sp, 4                               
L_101D:
  101D  pop di                                  
  101E  pop si                                  
  101F  lea sp, [bp - 2]                        
  1022  pop ds                                  
  1023  pop bp                                  
  1024  dec bp                                  
  1025  retf                                    

;--- cMay::vf9 (seg14:1026) ------------------------------
  1026  mov ax, ss                              
  1028  nop                                     
  1029  inc bp                                  
  102A  push bp                                 
  102B  mov bp, sp                              
  102D  push ds                                 
  102E  mov ds, ax                              
  1030  push si                                 
  1031  push di                                 
  1032  les bx, ptr [bp + 6]                    
  1035  mov ax, word ptr es:[bx + 0x74]         
  1039  or ax, word ptr es:[bx + 0x76]          
  103D  je 0x105e                               
  103F  push word ptr es:[bx + 0x76]            
  1043  push word ptr es:[bx + 0x74]            
  1047  lcall 0, 0xffff                         ; operator_delete_far
  104C  add sp, 4                               
  104F  les bx, ptr [bp + 6]                    
  1052  mov word ptr es:[bx + 0x76], 0          
  1058  mov word ptr es:[bx + 0x74], 0          
L_105E:
  105E  les bx, ptr [bp + 6]                    
  1061  mov ax, word ptr es:[bx + 0x78]         
  1065  or ax, word ptr es:[bx + 0x7a]          
  1069  je 0x108a                               
  106B  push word ptr es:[bx + 0x7a]            
  106F  push word ptr es:[bx + 0x78]            
  1073  lcall 0, 0xffff                         ; operator_delete_far
  1078  add sp, 4                               
  107B  les bx, ptr [bp + 6]                    
  107E  mov word ptr es:[bx + 0x7a], 0          
  1084  mov word ptr es:[bx + 0x78], 0          
L_108A:
  108A  les bx, ptr [bp + 6]                    
  108D  push word ptr es:[bx + 0x7e]            
  1091  push word ptr es:[bx + 0x7c]            
  1095  lcall 0, 0xffff                         ; cList::Clear
  109A  add sp, 4                               
  109D  les bx, ptr [bp + 6]                    
  10A0  push word ptr es:[bx + 0x82]            
  10A5  push word ptr es:[bx + 0x80]            
  10AA  lcall 0, 0xffff                         ; cList::Clear
  10AF  add sp, 4                               
  10B2  les bx, ptr [bp + 6]                    
  10B5  mov ax, word ptr es:[bx + 0x84]         
  10BA  or ax, word ptr es:[bx + 0x86]          
  10BF  je 0x10e4                               
  10C1  push word ptr es:[bx + 0x86]            
  10C6  push word ptr es:[bx + 0x84]            
  10CB  lcall 0, 0xffff                         ; operator_delete_far
  10D0  add sp, 4                               
  10D3  les bx, ptr [bp + 6]                    
  10D6  mov word ptr es:[bx + 0x86], 0          
  10DD  mov word ptr es:[bx + 0x84], 0          
L_10E4:
  10E4  les bx, ptr [bp + 6]                    
  10E7  push word ptr es:[bx + 0x8a]            
  10EC  push word ptr es:[bx + 0x88]            
  10F1  lcall 0, 0xffff                         ; cList::Clear
  10F6  add sp, 4                               
  10F9  les bx, ptr [bp + 6]                    
  10FC  mov ax, word ptr es:[bx + 0x8c]         
  1101  or ax, word ptr es:[bx + 0x8e]          
  1106  je 0x112b                               
  1108  push word ptr es:[bx + 0x8e]            
  110D  push word ptr es:[bx + 0x8c]            
  1112  lcall 0, 0xffff                         ; operator_delete_far
  1117  add sp, 4                               
  111A  les bx, ptr [bp + 6]                    
  111D  mov word ptr es:[bx + 0x8e], 0          
  1124  mov word ptr es:[bx + 0x8c], 0          
L_112B:
  112B  les bx, ptr [bp + 6]                    
  112E  mov ax, word ptr es:[bx + 0x90]         
  1133  or ax, word ptr es:[bx + 0x92]          
  1138  je 0x115d                               
  113A  push word ptr es:[bx + 0x92]            
  113F  push word ptr es:[bx + 0x90]            
  1144  lcall 0, 0xffff                         ; operator_delete_far
  1149  add sp, 4                               
  114C  les bx, ptr [bp + 6]                    
  114F  mov word ptr es:[bx + 0x92], 0          
  1156  mov word ptr es:[bx + 0x90], 0          
L_115D:
  115D  push word ptr [bp + 8]                  
  1160  push word ptr [bp + 6]                  
  1163  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1168  add sp, 4                               
  116B  pop di                                  
  116C  pop si                                  
  116D  pop ds                                  
  116E  pop bp                                  
  116F  dec bp                                  
  1170  retf                                    

;--- cMay::vf10 (seg14:1171) ------------------------------
  1171  mov ax, ss                              
  1173  nop                                     
  1174  inc bp                                  
  1175  push bp                                 
  1176  mov bp, sp                              
  1178  push ds                                 
  1179  mov ds, ax                              
  117B  sub sp, 4                               
  117E  push si                                 
  117F  push di                                 
  1180  les bx, ptr [bp + 6]                    
  1183  mov ax, word ptr es:[bx + 0x74]         
  1187  or ax, word ptr es:[bx + 0x76]          
  118B  je 0x11d8                               
  118D  push word ptr [bp + 0xc]                
  1190  push word ptr [bp + 0xa]                
  1193  push word ptr es:[bx + 0x76]            
  1197  push word ptr es:[bx + 0x74]            
  119B  lcall 0, 0xffff                         ; cTDiss::Update
  11A0  add sp, 8                               
  11A3  or ax, ax                               
  11A5  je 0x11aa                               
  11A7  jmp 0x1239                              
L_11AA:
  11AA  les bx, ptr [bp + 6]                    
  11AD  mov ax, word ptr es:[bx + 0x74]         
  11B1  or ax, word ptr es:[bx + 0x76]          
  11B5  je 0x122b                               
  11B7  push word ptr es:[bx + 0x76]            
  11BB  push word ptr es:[bx + 0x74]            
  11BF  lcall 0, 0xffff                         ; operator_delete_far
  11C4  add sp, 4                               
  11C7  les bx, ptr [bp + 6]                    
  11CA  mov word ptr es:[bx + 0x76], 0          
  11D0  mov word ptr es:[bx + 0x74], 0          
  11D6  jmp 0x122b                              
L_11D8:
  11D8  les bx, ptr [bp + 6]                    
  11DB  mov ax, word ptr es:[bx + 0x78]         
  11DF  or ax, word ptr es:[bx + 0x7a]          
  11E3  je 0x1239                               
  11E5  push word ptr [bp + 0xc]                
  11E8  push word ptr [bp + 0xa]                
  11EB  push word ptr es:[bx + 0x7a]            
  11EF  push word ptr es:[bx + 0x78]            
  11F3  lcall 0, 0xffff                         ; cTDiss::Update
  11F8  add sp, 8                               
  11FB  or ax, ax                               
  11FD  jne 0x1239                              
  11FF  les bx, ptr [bp + 6]                    
  1202  mov ax, word ptr es:[bx + 0x78]         
  1206  or ax, word ptr es:[bx + 0x7a]          
  120A  je 0x122b                               
  120C  push word ptr es:[bx + 0x7a]            
  1210  push word ptr es:[bx + 0x78]            
  1214  lcall 0, 0xffff                         ; operator_delete_far
  1219  add sp, 4                               
  121C  les bx, ptr [bp + 6]                    
  121F  mov word ptr es:[bx + 0x7a], 0          
  1225  mov word ptr es:[bx + 0x78], 0          
L_122B:
  122B  push word ptr [bp + 8]                  
  122E  push word ptr [bp + 6]                  
  1231  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1236  add sp, 4                               
L_1239:
  1239  les bx, ptr [bp + 6]                    
  123C  push word ptr es:[bx + 0x7e]            
  1240  push word ptr es:[bx + 0x7c]            
  1244  lcall 0, 0xffff                         ; cList::Count
  1249  add sp, 4                               
  124C  mov word ptr [bp - 6], ax               
  124F  mov word ptr [bp - 4], 0                
  1254  jmp 0x12a5                              
L_1256:
  1256  push word ptr [bp + 0xc]                
  1259  push word ptr [bp + 0xa]                
  125C  push word ptr [bp - 4]                  
  125F  les bx, ptr [bp + 6]                    
  1262  push word ptr es:[bx + 0x7e]            
  1266  push word ptr es:[bx + 0x7c]            
  126A  les bx, ptr es:[bx + 0x7c]              
  126E  mov bx, word ptr es:[bx + 2]            
  1272  lcall [bx + 0xc]                        
  1275  add sp, 6                               
  1278  push dx                                 
  1279  push ax                                 
  127A  lcall 0, 0xffff                         ; cCloud::Tick
  127F  add sp, 8                               
  1282  or ax, ax                               
  1284  jne 0x12a2                              
  1286  push word ptr [bp - 4]                  
  1289  les bx, ptr [bp + 6]                    
  128C  push word ptr es:[bx + 0x7e]            
  1290  push word ptr es:[bx + 0x7c]            
  1294  lcall 0, 0xffff                         ; cList::RemoveAt
  1299  add sp, 6                               
  129C  dec word ptr [bp - 4]                   
  129F  dec word ptr [bp - 6]                   
L_12A2:
  12A2  inc word ptr [bp - 4]                   
L_12A5:
  12A5  mov ax, word ptr [bp - 4]               
  12A8  cmp ax, word ptr [bp - 6]               
  12AB  jl 0x1256                               
  12AD  les bx, ptr [bp + 6]                    
  12B0  mov ax, word ptr es:[bx + 0x84]         
  12B5  or ax, word ptr es:[bx + 0x86]          
  12BA  je 0x1312                               
  12BC  push word ptr [bp + 0xc]                
  12BF  push word ptr [bp + 0xa]                
  12C2  push word ptr es:[bx + 0x86]            
  12C7  push word ptr es:[bx + 0x84]            
  12CC  lcall 0, 0xffff                         ; cTOver::Update
  12D1  add sp, 8                               
  12D4  or ax, ax                               
  12D6  je 0x12db                               
  12D8  jmp 0x136f                              
L_12DB:
  12DB  les bx, ptr [bp + 6]                    
  12DE  mov ax, word ptr es:[bx + 0x84]         
  12E3  or ax, word ptr es:[bx + 0x86]          
  12E8  jne 0x12ed                              
  12EA  jmp 0x136f                              
L_12ED:
  12ED  push word ptr es:[bx + 0x86]            
  12F2  push word ptr es:[bx + 0x84]            
  12F7  lcall 0, 0xffff                         ; operator_delete_far
  12FC  add sp, 4                               
  12FF  les bx, ptr [bp + 6]                    
  1302  mov word ptr es:[bx + 0x86], 0          
  1309  mov word ptr es:[bx + 0x84], 0          
  1310  jmp 0x136f                              
L_1312:
  1312  les bx, ptr [bp + 6]                    
  1315  mov ax, word ptr es:[bx + 0x8c]         
  131A  or ax, word ptr es:[bx + 0x8e]          
  131F  je 0x136f                               
  1321  push word ptr [bp + 0xc]                
  1324  push word ptr [bp + 0xa]                
  1327  push word ptr es:[bx + 0x8e]            
  132C  push word ptr es:[bx + 0x8c]            
  1331  lcall 0, 0xffff                         ; cTOver::Update
  1336  add sp, 8                               
  1339  or ax, ax                               
  133B  jne 0x136f                              
  133D  les bx, ptr [bp + 6]                    
  1340  mov ax, word ptr es:[bx + 0x8c]         
  1345  or ax, word ptr es:[bx + 0x8e]          
  134A  je 0x136f                               
  134C  push word ptr es:[bx + 0x8e]            
  1351  push word ptr es:[bx + 0x8c]            
  1356  lcall 0, 0xffff                         ; operator_delete_far
  135B  add sp, 4                               
  135E  les bx, ptr [bp + 6]                    
  1361  mov word ptr es:[bx + 0x8e], 0          
  1368  mov word ptr es:[bx + 0x8c], 0          
L_136F:
  136F  les bx, ptr [bp + 6]                    
  1372  push word ptr es:[bx + 0x82]            
  1377  push word ptr es:[bx + 0x80]            
  137C  lcall 0, 0xffff                         ; cList::Count
  1381  add sp, 4                               
  1384  mov word ptr [bp - 6], ax               
  1387  mov word ptr [bp - 4], 0                
  138C  jmp 0x13dc                              
L_138E:
  138E  push word ptr [bp - 4]                  
  1391  les bx, ptr [bp + 6]                    
  1394  push word ptr es:[bx + 0x82]            
  1399  push word ptr es:[bx + 0x80]            
  139E  les bx, ptr es:[bx + 0x80]              
  13A3  mov bx, word ptr es:[bx + 2]            
  13A7  lcall [bx + 0xc]                        
  13AA  add sp, 6                               
  13AD  push dx                                 
  13AE  push ax                                 
  13AF  lcall 0, 0xffff                         ; cFireFly::Update
  13B4  add sp, 4                               
  13B7  or ax, ax                               
  13B9  jne 0x13d9                              
  13BB  push word ptr [bp - 4]                  
  13BE  les bx, ptr [bp + 6]                    
  13C1  push word ptr es:[bx + 0x82]            
  13C6  push word ptr es:[bx + 0x80]            
  13CB  lcall 0, 0xffff                         ; cList::RemoveAt
  13D0  add sp, 6                               
  13D3  dec word ptr [bp - 4]                   
  13D6  dec word ptr [bp - 6]                   
L_13D9:
  13D9  inc word ptr [bp - 4]                   
L_13DC:
  13DC  mov ax, word ptr [bp - 4]               
  13DF  cmp ax, word ptr [bp - 6]               
  13E2  jl 0x138e                               
  13E4  les bx, ptr [bp + 6]                    
  13E7  push word ptr es:[bx + 0x8a]            
  13EC  push word ptr es:[bx + 0x88]            
  13F1  lcall 0, 0xffff                         ; cList::Count
  13F6  add sp, 4                               
  13F9  mov word ptr [bp - 6], ax               
  13FC  mov word ptr [bp - 4], 0                
  1401  jmp 0x1457                              
L_1403:
  1403  push word ptr [bp + 0xc]                
  1406  push word ptr [bp + 0xa]                
  1409  push word ptr [bp - 4]                  
  140C  les bx, ptr [bp + 6]                    
  140F  push word ptr es:[bx + 0x8a]            
  1414  push word ptr es:[bx + 0x88]            
  1419  les bx, ptr es:[bx + 0x88]              
  141E  mov bx, word ptr es:[bx + 2]            
  1422  lcall [bx + 0xc]                        
  1425  add sp, 6                               
  1428  push dx                                 
  1429  push ax                                 
  142A  lcall 0, 0xffff                         ; cTOver::Update
  142F  add sp, 8                               
  1432  or ax, ax                               
  1434  jne 0x1454                              
  1436  push word ptr [bp - 4]                  
  1439  les bx, ptr [bp + 6]                    
  143C  push word ptr es:[bx + 0x8a]            
  1441  push word ptr es:[bx + 0x88]            
  1446  lcall 0, 0xffff                         ; cList::RemoveAt
  144B  add sp, 6                               
  144E  dec word ptr [bp - 4]                   
  1451  dec word ptr [bp - 6]                   
L_1454:
  1454  inc word ptr [bp - 4]                   
L_1457:
  1457  mov ax, word ptr [bp - 4]               
  145A  cmp ax, word ptr [bp - 6]               
  145D  jl 0x1403                               
  145F  les bx, ptr [bp + 6]                    
  1462  mov ax, word ptr es:[bx + 0x90]         
  1467  or ax, word ptr es:[bx + 0x92]          
  146C  je 0x14ca                               
  146E  push word ptr [bp + 0xc]                
  1471  push word ptr [bp + 0xa]                
  1474  push word ptr es:[bx + 0x92]            
  1479  push word ptr es:[bx + 0x90]            
  147E  lcall 0, 0xffff                         ; cTDiss::Update
  1483  add sp, 8                               
  1486  or ax, ax                               
  1488  jne 0x14ca                              
  148A  les bx, ptr [bp + 6]                    
  148D  mov ax, word ptr es:[bx + 0x90]         
  1492  or ax, word ptr es:[bx + 0x92]          
  1497  je 0x14bc                               
  1499  push word ptr es:[bx + 0x92]            
  149E  push word ptr es:[bx + 0x90]            
  14A3  lcall 0, 0xffff                         ; operator_delete_far
  14A8  add sp, 4                               
  14AB  les bx, ptr [bp + 6]                    
  14AE  mov word ptr es:[bx + 0x92], 0          
  14B5  mov word ptr es:[bx + 0x90], 0          
L_14BC:
  14BC  push word ptr [bp + 8]                  
  14BF  push word ptr [bp + 6]                  
  14C2  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  14C7  add sp, 4                               
L_14CA:
  14CA  pop di                                  
  14CB  pop si                                  
  14CC  pop cx                                  
  14CD  pop cx                                  
  14CE  pop ds                                  
  14CF  pop bp                                  
  14D0  dec bp                                  
  14D1  retf                                    
