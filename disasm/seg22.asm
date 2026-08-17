; ================ SEGMENT 22 (CODE) len=0x1FD6 file=0x2D200 ================

;--- cTOver::Init (seg22:0000) ------------------------------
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
  0012  lcall 0, 0xffff                         ; cGraphic::vf0
  0017  add sp, 4                               
  001A  les bx, ptr [bp + 6]                    
  001D  mov word ptr es:[bx + 0x16], 0          
  0023  mov word ptr es:[bx + 0x14], 0          
  0029  mov word ptr es:[bx + 0x1a], 0          
  002F  mov word ptr es:[bx + 0x18], 0          
  0035  pop di                                  
  0036  pop si                                  
  0037  pop ds                                  
  0038  pop bp                                  
  0039  dec bp                                  
  003A  retf                                    

;--- sub_22_003B (seg22:003B) ------------------------------
  003B  db 0xff                                 
  003C  inc word ptr [bx + si]                  
  003E  add byte ptr [bx - 0x5e0], al           
  0042  inc word ptr [bx + si]                  
  0044  add byte ptr [bx + si], al              
  0046  add byte ptr [bx + si], al              
  0048  add bh, bh                              ; seg3:13C9
  004A  inc word ptr [bx + si]                  
  004C  add byte ptr [bx - 0x9e0], al           
  0050  inc word ptr [bx + si]                  
  0052  add byte ptr [bx + si], al              
  0054  add byte ptr [bx + si], al              
  0056  add byte ptr [bx + si], al              
  0058  add byte ptr [bx + si], al              
  005A  add al, bl                              
  005C  inc word ptr [bx + si]                  
  005E  add byte ptr [di], al                   
  0060  add byte ptr [bx + si], al              
  0062  add bh, bh                              
  0064  inc word ptr [0x500]                    
  0068  add byte ptr [bx + si], al              
  006A  add bh, bh                              ; seg22:003B
  006C  inc word ptr [bx + si]                  
  006E  add byte ptr [di], al                   
  0070  add byte ptr [bx + si], al              
  0072  add bh, bh                              
  0074  call word ptr [0x500]                   
  0078  add byte ptr [bx + si], al              
  007A  add bh, bh                              ; seg22:0049
  007C  dec word ptr [si - 0x6f30]              
  0080  inc bp                                  
  0081  push bp                                 
  0082  mov bp, sp                              
  0084  push ds                                 
  0085  mov ds, ax                              
  0087  sub sp, 0x26                            
  008A  push si                                 
  008B  push di                                 
  008C  mov ax, 0xffff                          ; SEG cTOver::Init
  008F  mov bx, 0xffff                          ; seg22:0057
  0092  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0097  push word ptr [bp + 8]                  
  009A  push word ptr [bp + 6]                  
  009D  lcall 0, 0xffff                         ; cObject::vf1_nop
  00A2  add sp, 4                               
  00A5  push 0x15                               
  00A7  lcall 0, 0xffff                         ; operator_new
  00AC  pop cx                                  
  00AD  mov word ptr [bp - 4], dx               
  00B0  mov word ptr [bp - 6], ax               
  00B3  or ax, dx                               
  00B5  je 0xf4                                 
  00B7  mov word ptr [bp - 0x1c], 0xe           
  00BC  les bx, ptr [bp - 6]                    
  00BF  mov word ptr es:[bx + 2], 0x82c9        
  00C5  add word ptr ss:[0x10], 1               
  00CB  adc word ptr ss:[0x12], 0               
  00D1  mov word ptr es:[bx + 2], 0x82f4        
  00D7  add word ptr ss:[0x10], 1               
  00DD  adc word ptr ss:[0x12], 0               
  00E3  sub word ptr ss:[0x10], 2               
  00E9  sbb word ptr ss:[0x12], 0               
  00EF  mov word ptr [bp - 0x1c], 6             
L_00F4:
  00F4  mov dx, word ptr [bp - 4]               
  00F7  mov ax, word ptr [bp - 6]               
  00FA  push dx                                 
  00FB  push ax                                 
  00FC  lcall 0, 0xffff                         ; ConstructObject
  0101  add sp, 4                               
  0104  les bx, ptr [bp + 6]                    
  0107  mov word ptr es:[bx + 0x16], dx         
  010B  mov word ptr es:[bx + 0x14], ax         
  010F  push 0xc                                
  0111  lcall 0, 0xffff                         ; operator_new
  0116  pop cx                                  
  0117  mov word ptr [bp - 8], dx               
  011A  mov word ptr [bp - 0xa], ax             
  011D  or ax, dx                               
  011F  je 0x15e                                
  0121  mov word ptr [bp - 0x1c], 0x1e          
  0126  les bx, ptr [bp - 0xa]                  
  0129  mov word ptr es:[bx + 2], 0x82c9        
  012F  add word ptr ss:[0x10], 1               
  0135  adc word ptr ss:[0x12], 0               
  013B  mov word ptr es:[bx + 2], 0x8308        
  0141  add word ptr ss:[0x10], 1               
  0147  adc word ptr ss:[0x12], 0               
  014D  sub word ptr ss:[0x10], 2               
  0153  sbb word ptr ss:[0x12], 0               
  0159  mov word ptr [bp - 0x1c], 0x16          
L_015E:
  015E  mov dx, word ptr [bp - 8]               
  0161  mov ax, word ptr [bp - 0xa]             
  0164  push dx                                 
  0165  push ax                                 
  0166  lcall 0, 0xffff                         ; ConstructObject
  016B  add sp, 4                               
  016E  les bx, ptr [bp + 6]                    
  0171  mov word ptr es:[bx + 0x1a], dx         
  0175  mov word ptr es:[bx + 0x18], ax         
  0179  mov ax, word ptr [bp - 0x28]            
  017C  mov word ptr ss:[0x14], ax              
  0180  pop di                                  
  0181  pop si                                  
  0182  lea sp, [bp - 2]                        
  0185  pop ds                                  
  0186  pop bp                                  
  0187  dec bp                                  
  0188  retf                                    

;--- cTOver::vf2 (seg22:0189) ------------------------------
  0189  mov ax, ss                              
  018B  nop                                     
  018C  inc bp                                  
  018D  push bp                                 
  018E  mov bp, sp                              
  0190  push ds                                 
  0191  mov ds, ax                              
  0193  push si                                 
  0194  push di                                 
  0195  sub word ptr ss:[0x10], 1               
  019B  sbb word ptr ss:[0x12], 0               
  01A1  mov ax, word ptr [bp + 6]               
  01A4  or ax, word ptr [bp + 8]                
  01A7  jne 0x1ac                               
  01A9  jmp 0x22e                               
L_01AC:
  01AC  les bx, ptr [bp + 6]                    
  01AF  mov word ptr es:[bx + 2], 0x84f6        
  01B5  mov ax, word ptr es:[bx + 0x14]         
  01B9  or ax, word ptr es:[bx + 0x16]          
  01BD  je 0x1de                                
  01BF  push word ptr es:[bx + 0x16]            
  01C3  push word ptr es:[bx + 0x14]            
  01C7  lcall 0, 0xffff                         ; operator_delete_far
  01CC  add sp, 4                               
  01CF  les bx, ptr [bp + 6]                    
  01D2  mov word ptr es:[bx + 0x16], 0          
  01D8  mov word ptr es:[bx + 0x14], 0          
L_01DE:
  01DE  les bx, ptr [bp + 6]                    
  01E1  mov ax, word ptr es:[bx + 0x18]         
  01E5  or ax, word ptr es:[bx + 0x1a]          
  01E9  je 0x20a                                
  01EB  push word ptr es:[bx + 0x1a]            
  01EF  push word ptr es:[bx + 0x18]            
  01F3  lcall 0, 0xffff                         ; operator_delete_far
  01F8  add sp, 4                               
  01FB  les bx, ptr [bp + 6]                    
  01FE  mov word ptr es:[bx + 0x1a], 0          
  0204  mov word ptr es:[bx + 0x18], 0          
L_020A:
  020A  push 0                                  
  020C  push word ptr [bp + 8]                  
  020F  push word ptr [bp + 6]                  
  0212  lcall 0, 0xffff                         ; cGraphic::vf2
  0217  add sp, 6                               
  021A  test byte ptr [bp + 0xa], 1             
  021E  je 0x22e                                
  0220  push word ptr [bp + 8]                  
  0223  push word ptr [bp + 6]                  
  0226  lcall 0, 0xffff                         ; operator_delete
  022B  add sp, 4                               
L_022E:
  022E  pop di                                  
  022F  pop si                                  
  0230  pop ds                                  
  0231  pop bp                                  
  0232  dec bp                                  
  0233  retf                                    

;--- sub_22_0234 (seg22:0234) ------------------------------
  0234  db 0xff                                 
  0235  inc word ptr [bx + si]                  
  0237  add byte ptr [bx - 0x5e0], al           
  023B  inc word ptr [bx + si]                  
  023D  add byte ptr [bx + si], al              
  023F  add byte ptr [bx + si], al              
  0241  add bh, bh                              ; seg7:09A1
  0243  inc word ptr [bx + si]                  
  0245  add byte ptr [bx - 0x9e0], al           
  0249  inc word ptr [bx + si]                  
  024B  add byte ptr [bx + si], al              
  024D  add byte ptr [bx + si], al              
  024F  add bh, bh                              ; seg7:09A1
  0251  inc word ptr [bx + si]                  
  0253  add byte ptr [bx - 0xde0], al           
  0257  inc word ptr [bx + si]                  
  0259  add byte ptr [bx + si], al              
  025B  add byte ptr [bx + si], al              
  025D  add byte ptr [bx + si], al              
  025F  add byte ptr [bx + si], al              
  0261  add ah, dl                              
  0263  inc word ptr [bx + si]                  
  0265  add byte ptr [di], al                   
  0267  add byte ptr [bx + si], al              
  0269  add bh, bh                              
  026B  inc word ptr [0x500]                    
  026F  add byte ptr [bx + si], al              
  0271  add bh, bh                              ; seg22:0234
  0273  inc word ptr [bx + si]                  
  0275  add byte ptr [di], al                   
  0277  add byte ptr [bx + si], al              
  0279  add bh, bh                              
  027B  call word ptr [0x500]                   
  027F  add byte ptr [bx + si], al              
  0281  add bh, bh                              ; seg22:0242
  0283  inc word ptr [bx + si]                  
  0285  add byte ptr [di], al                   
  0287  add byte ptr [bx + si], al              
  0289  add bh, bh                              
  028B  jmp word ptr [0x500]                    
  028F  add byte ptr [bx + si], al              
  0291  add bh, bh                              ; seg22:0250
  0293  dec word ptr [si - 0x6f30]              
  0297  inc bp                                  
  0298  push bp                                 
  0299  mov bp, sp                              
  029B  push ds                                 
  029C  mov ds, ax                              
  029E  sub sp, 0x4c                            ; "orland C++ - Copyright 1994 Borland Intl."
  02A1  push si                                 
  02A2  push di                                 
  02A3  mov ax, 0xffff                          ; SEG cTOver::Init
  02A6  mov bx, 0xffff                          ; seg22:025E
  02A9  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  02AE  mov word ptr [bp - 0x2e], 0             
  02B3  mov word ptr [bp - 0x30], 0             
  02B8  push ss                                 
  02B9  lea ax, [bp - 0x4e]                     ; "land C++ - Copyright 1994 Borland Intl."
  02BC  push ax                                 
  02BD  lcall 0, 0xffff                         ; PushErrorFrame
  02C2  add sp, 4                               
  02C5  push ss                                 
  02C6  lea ax, [bp - 0x4c]                     ; "orland C++ - Copyright 1994 Borland Intl."
  02C9  push ax                                 
  02CA  lcall 0, 0xffff                         ; rtl_setjmp
  02CF  or ax, ax                               
  02D1  je 0x2d6                                
  02D3  jmp 0x58d                               
L_02D6:
  02D6  les bx, ptr [bp + 6]                    
  02D9  push word ptr es:[bx + 0x16]            
  02DD  push word ptr es:[bx + 0x14]            
  02E1  push word ptr [bp + 0xa]                
  02E4  push word ptr es:[bx + 6]               
  02E8  push word ptr es:[bx + 4]               
  02EC  lcall 0, 0xffff                         ; cArtFile::LoadImage
  02F1  add sp, 0xa                             
  02F4  les bx, ptr [bp + 6]                    
  02F7  push word ptr es:[bx + 0x16]            
  02FB  push word ptr es:[bx + 0x14]            
  02FF  lcall 0, 0xffff                         ; cImage::Rect
  0304  add sp, 4                               
  0307  push dx                                 
  0308  push ax                                 
  0309  les bx, ptr [bp + 6]                    
  030C  push word ptr es:[bx + 0x1a]            
  0310  push word ptr es:[bx + 0x18]            
  0314  lcall 0, 0xffff                         ; cRect::SetExtent
  0319  add sp, 8                               
  031C  cmp word ptr [bp + 0xc], 1              
  0320  je 0x325                                
  0322  jmp 0x3e1                               
L_0325:
  0325  push 8                                  
  0327  lcall 0, 0xffff                         ; operator_new
  032C  pop cx                                  
  032D  mov word ptr [bp - 4], dx               
  0330  mov word ptr [bp - 6], ax               
  0333  or ax, dx                               
  0335  je 0x374                                
  0337  mov word ptr [bp - 0x20], 0xe           
  033C  les bx, ptr [bp - 6]                    
  033F  mov word ptr es:[bx + 2], 0x82c9        
  0345  add word ptr ss:[0x10], 1               
  034B  adc word ptr ss:[0x12], 0               
  0351  mov word ptr es:[bx + 2], 0x85ee        
  0357  add word ptr ss:[0x10], 1               
  035D  adc word ptr ss:[0x12], 0               
  0363  sub word ptr ss:[0x10], 2               
  0369  sbb word ptr ss:[0x12], 0               
  036F  mov word ptr [bp - 0x20], 6             
L_0374:
  0374  mov dx, word ptr [bp - 4]               
  0377  mov ax, word ptr [bp - 6]               
  037A  push dx                                 
  037B  push ax                                 
  037C  lcall 0, 0xffff                         ; ConstructObject
  0381  add sp, 4                               
  0384  mov word ptr [bp - 0x2e], dx            
  0387  mov word ptr [bp - 0x30], ax            
  038A  push dx                                 
  038B  push ax                                 
  038C  push word ptr [bp + 0xa]                
  038F  les bx, ptr [bp + 6]                    
  0392  push word ptr es:[bx + 6]               
  0396  push word ptr es:[bx + 4]               
  039A  lcall 0, 0xffff                         ; cArtFile::LoadPoint
  039F  add sp, 0xa                             
  03A2  push word ptr [bp - 0x2e]               
  03A5  push word ptr [bp - 0x30]               
  03A8  lcall 0, 0xffff                         ; cPoint::Y
  03AD  add sp, 4                               
  03B0  push ax                                 
  03B1  push word ptr [bp - 0x2e]               
  03B4  push word ptr [bp - 0x30]               
  03B7  lcall 0, 0xffff                         ; cPoint::X
  03BC  add sp, 4                               
  03BF  push ax                                 
  03C0  les bx, ptr [bp + 6]                    
  03C3  push word ptr es:[bx + 0x1a]            
  03C7  push word ptr es:[bx + 0x18]            
  03CB  lcall 0, 0xffff                         ; cRect::Offset
  03D0  add sp, 8                               
  03D3  mov ax, word ptr [bp - 0x30]            
  03D6  or ax, word ptr [bp - 0x2e]             
  03D9  jne 0x3de                               
  03DB  jmp 0x56b                               
L_03DE:
  03DE  jmp 0x55d                               
L_03E1:
  03E1  cmp word ptr [bp + 0xc], 2              
  03E5  je 0x3ea                                
  03E7  jmp 0x4ae                               
L_03EA:
  03EA  push 8                                  
  03EC  lcall 0, 0xffff                         ; operator_new
  03F1  pop cx                                  
  03F2  mov word ptr [bp - 8], dx               
  03F5  mov word ptr [bp - 0xa], ax             
  03F8  or ax, dx                               
  03FA  je 0x439                                
  03FC  mov word ptr [bp - 0x20], 0x1e          
  0401  les bx, ptr [bp - 0xa]                  
  0404  mov word ptr es:[bx + 2], 0x82c9        
  040A  add word ptr ss:[0x10], 1               
  0410  adc word ptr ss:[0x12], 0               
  0416  mov word ptr es:[bx + 2], 0x85ee        
  041C  add word ptr ss:[0x10], 1               
  0422  adc word ptr ss:[0x12], 0               
  0428  sub word ptr ss:[0x10], 2               
  042E  sbb word ptr ss:[0x12], 0               
  0434  mov word ptr [bp - 0x20], 0x16          
L_0439:
  0439  mov dx, word ptr [bp - 8]               
  043C  mov ax, word ptr [bp - 0xa]             
  043F  push dx                                 
  0440  push ax                                 
  0441  lcall 0, 0xffff                         ; ConstructObject
  0446  add sp, 4                               
  0449  mov word ptr [bp - 0x2e], dx            
  044C  mov word ptr [bp - 0x30], ax            
  044F  push dx                                 
  0450  push ax                                 
  0451  les bx, ptr [bp + 6]                    
  0454  les bx, ptr es:[bx + 0xc]               
  0458  push word ptr es:[bx + 0x10]            
  045C  les bx, ptr [bp + 6]                    
  045F  push word ptr es:[bx + 6]               
  0463  push word ptr es:[bx + 4]               
  0467  lcall 0, 0xffff                         ; cArtFile::LoadPoint
  046C  add sp, 0xa                             
  046F  push word ptr [bp - 0x2e]               
  0472  push word ptr [bp - 0x30]               
  0475  lcall 0, 0xffff                         ; cPoint::Y
  047A  add sp, 4                               
  047D  push ax                                 
  047E  push word ptr [bp - 0x2e]               
  0481  push word ptr [bp - 0x30]               
  0484  lcall 0, 0xffff                         ; cPoint::X
  0489  add sp, 4                               
  048C  push ax                                 
  048D  les bx, ptr [bp + 6]                    
  0490  push word ptr es:[bx + 0x1a]            
  0494  push word ptr es:[bx + 0x18]            
  0498  lcall 0, 0xffff                         ; cRect::Offset
  049D  add sp, 8                               
  04A0  mov ax, word ptr [bp - 0x30]            
  04A3  or ax, word ptr [bp - 0x2e]             
  04A6  jne 0x4ab                               
  04A8  jmp 0x56b                               
L_04AB:
  04AB  jmp 0x55d                               
L_04AE:
  04AE  cmp word ptr [bp + 0xc], 3              
  04B2  je 0x4b7                                
  04B4  jmp 0x56b                               
L_04B7:
  04B7  push 8                                  
  04B9  lcall 0, 0xffff                         ; operator_new
  04BE  pop cx                                  
  04BF  mov word ptr [bp - 0xc], dx             
  04C2  mov word ptr [bp - 0xe], ax             
  04C5  or ax, dx                               
  04C7  je 0x506                                
  04C9  mov word ptr [bp - 0x20], 0x2e          
  04CE  les bx, ptr [bp - 0xe]                  
  04D1  mov word ptr es:[bx + 2], 0x82c9        
  04D7  add word ptr ss:[0x10], 1               
  04DD  adc word ptr ss:[0x12], 0               
  04E3  mov word ptr es:[bx + 2], 0x85ee        
  04E9  add word ptr ss:[0x10], 1               
  04EF  adc word ptr ss:[0x12], 0               
  04F5  sub word ptr ss:[0x10], 2               
  04FB  sbb word ptr ss:[0x12], 0               
  0501  mov word ptr [bp - 0x20], 0x26          
L_0506:
  0506  mov dx, word ptr [bp - 0xc]             
  0509  mov ax, word ptr [bp - 0xe]             
  050C  push dx                                 
  050D  push ax                                 
  050E  lcall 0, 0xffff                         ; ConstructObject
  0513  add sp, 4                               
  0516  mov word ptr [bp - 0x2e], dx            
  0519  mov word ptr [bp - 0x30], ax            
  051C  push dx                                 
  051D  push ax                                 
  051E  les bx, ptr [bp + 6]                    
  0521  les bx, ptr es:[bx + 0xc]               
  0525  push word ptr es:[bx + 0x10]            
  0529  les bx, ptr [bp + 6]                    
  052C  push word ptr es:[bx + 6]               
  0530  push word ptr es:[bx + 4]               
  0534  lcall 0, 0xffff                         ; cArtFile::LoadRandomPointInto
  0539  add sp, 0xa                             
  053C  les bx, ptr [bp + 6]                    
  053F  push word ptr es:[bx + 0x1a]            
  0543  push word ptr es:[bx + 0x18]            
  0547  push word ptr [bp - 0x2e]               
  054A  push word ptr [bp - 0x30]               
  054D  lcall 0, 0xffff                         ; cRect::CentreOnPoint
  0552  add sp, 8                               
  0555  mov ax, word ptr [bp - 0x30]            
  0558  or ax, word ptr [bp - 0x2e]             
  055B  je 0x56b                                
L_055D:
  055D  push word ptr [bp - 0x2e]               
  0560  push word ptr [bp - 0x30]               
  0563  lcall 0, 0xffff                         ; operator_delete_far
  0568  add sp, 4                               
L_056B:
  056B  les bx, ptr [bp + 6]                    
  056E  push word ptr es:[bx + 0x1a]            
  0572  push word ptr es:[bx + 0x18]            
  0576  push word ptr es:[bx + 0xa]             
  057A  push word ptr es:[bx + 8]               
  057E  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  0583  add sp, 8                               
  0586  lcall 0, 0xffff                         ; PopErrorFrame
  058B  jmp 0x5c2                               
L_058D:
  058D  mov ax, word ptr [bp - 0x30]            
  0590  or ax, word ptr [bp - 0x2e]             
  0593  je 0x5a3                                
  0595  push word ptr [bp - 0x2e]               
  0598  push word ptr [bp - 0x30]               
  059B  lcall 0, 0xffff                         ; operator_delete_far
  05A0  add sp, 4                               
L_05A3:
  05A3  cmp byte ptr [bp - 0x4d], 0             ; "rland C++ - Copyright 1994 Borland Intl."
  05A7  je 0x5c2                                
  05A9  lcall 0, 0xffff                         ; PopErrorFrame
  05AE  push word ptr [0x9860]                  
  05B2  push word ptr [0x985e]                  
  05B6  push word ptr [0x985c]                  
  05BA  lcall 0, 0xffff                         ; rtl_throw_helper
  05BF  add sp, 6                               
L_05C2:
  05C2  mov ax, word ptr [bp - 0x2c]            
  05C5  mov word ptr ss:[0x14], ax              
  05C9  pop di                                  
  05CA  pop si                                  
  05CB  lea sp, [bp - 2]                        
  05CE  pop ds                                  
  05CF  pop bp                                  
  05D0  dec bp                                  
  05D1  retf                                    

;--- cTOver::Draw (seg22:05D2) ------------------------------
  05D2  mov ax, ss                              
  05D4  nop                                     
  05D5  inc bp                                  
  05D6  push bp                                 
  05D7  mov bp, sp                              
  05D9  push ds                                 
  05DA  mov ds, ax                              
  05DC  push si                                 
  05DD  push di                                 
  05DE  les bx, ptr [bp + 6]                    
  05E1  push word ptr es:[bx + 0x1a]            
  05E5  push word ptr es:[bx + 0x18]            
  05E9  push word ptr es:[bx + 0x16]            
  05ED  push word ptr es:[bx + 0x14]            
  05F1  lcall 0, 0xffff                         ; cImage::Rect
  05F6  add sp, 4                               
  05F9  push dx                                 
  05FA  push ax                                 
  05FB  les bx, ptr [bp + 6]                    
  05FE  les bx, ptr es:[bx + 8]                 
  0602  push word ptr es:[bx + 0x18]            
  0606  push word ptr es:[bx + 0x16]            
  060A  les bx, ptr [bp + 6]                    
  060D  push word ptr es:[bx + 0x16]            
  0611  push word ptr es:[bx + 0x14]            
  0615  lcall 0, 0xffff                         ; DrawMasked
  061A  add sp, 0x10                            
  061D  pop di                                  
  061E  pop si                                  
  061F  pop ds                                  
  0620  pop bp                                  
  0621  dec bp                                  
  0622  retf                                    

;--- cTOver::Update (seg22:0623) ------------------------------
  0623  mov ax, ss                              
  0625  nop                                     
  0626  inc bp                                  
  0627  push bp                                 
  0628  mov bp, sp                              
  062A  push ds                                 
  062B  mov ds, ax                              
  062D  push si                                 
  062E  push di                                 
  062F  les bx, ptr [bp + 6]                    
  0632  mov dx, word ptr es:[bx + 0x12]         
  0636  mov ax, word ptr es:[bx + 0x10]         
  063A  cmp dx, word ptr [bp + 0xc]             
  063D  jg 0x665                                
  063F  jl 0x646                                
  0641  cmp ax, word ptr [bp + 0xa]             
  0644  jae 0x665                               
L_0646:
  0646  les bx, ptr [bp + 6]                    
  0649  push word ptr es:[bx + 0x1a]            
  064D  push word ptr es:[bx + 0x18]            
  0651  push word ptr es:[bx + 0xa]             
  0655  push word ptr es:[bx + 8]               
  0659  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  065E  add sp, 8                               
  0661  xor ax, ax                              
  0663  jmp 0x668                               
L_0665:
  0665  mov ax, 1                               
L_0668:
  0668  pop di                                  
  0669  pop si                                  
  066A  pop ds                                  
  066B  pop bp                                  
  066C  dec bp                                  
  066D  retf                                    

;--- cWorkList::Init (seg22:066E) ------------------------------
  066E  mov ax, ss                              
  0670  nop                                     
  0671  inc bp                                  
  0672  push bp                                 
  0673  mov bp, sp                              
  0675  push ds                                 
  0676  mov ds, ax                              
  0678  push si                                 
  0679  push di                                 
  067A  push word ptr [bp + 8]                  
  067D  push word ptr [bp + 6]                  
  0680  lcall 0, 0xffff                         ; cObject::vf0_nop
  0685  add sp, 4                               
  0688  les bx, ptr [bp + 6]                    
  068B  mov word ptr es:[bx + 6], 0             
  0691  mov word ptr es:[bx + 4], 0             
  0697  mov word ptr es:[bx + 8], 0             
  069D  push word ptr [bp + 8]                  
  06A0  push bx                                 
  06A1  mov bx, word ptr es:[bx + 2]            
  06A5  lcall [bx + 0x10]                       
  06A8  add sp, 4                               
  06AB  les bx, ptr [bp + 6]                    
  06AE  mov word ptr es:[bx + 0xc], dx          
  06B2  mov word ptr es:[bx + 0xa], ax          
  06B6  pop di                                  
  06B7  pop si                                  
  06B8  pop ds                                  
  06B9  pop bp                                  
  06BA  dec bp                                  
  06BB  retf                                    

;--- sub_22_06BC (seg22:06BC) ------------------------------
  06BC  db 0xff                                 
  06BD  inc word ptr [bx + si]                  
  06BF  add byte ptr [bx - 0x5e0], al           
  06C3  inc word ptr [bx + si]                  
  06C5  add byte ptr [bx + si], al              
  06C7  add byte ptr [bx + si], al              
  06C9  add byte ptr [bx + si], al              
  06CB  add byte ptr [bx + si], al              
  06CD  add ah, bl                              
  06CF  inc word ptr [bx + si]                  
  06D1  add byte ptr [di], al                   
  06D3  add byte ptr [bx + si], al              
  06D5  add bh, bh                              
  06D7  inc word ptr [0x500]                    
  06DB  add byte ptr [bx + si], al              
  06DD  add bh, bh                              ; seg22:06BC
  06DF  dec word ptr [si - 0x6f30]              
  06E3  inc bp                                  
  06E4  push bp                                 
  06E5  mov bp, sp                              
  06E7  push ds                                 
  06E8  mov ds, ax                              
  06EA  sub sp, 0x22                            
  06ED  push si                                 
  06EE  push di                                 
  06EF  mov ax, 0xffff                          ; SEG cWorkList::Init
  06F2  mov bx, 0xffff                          ; seg22:06CA
  06F5  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  06FA  push word ptr [bp + 8]                  
  06FD  push word ptr [bp + 6]                  
  0700  lcall 0, 0xffff                         ; cObject::vf1_nop
  0705  add sp, 4                               
  0708  push 0x10                               
  070A  lcall 0, 0xffff                         ; operator_new
  070F  pop cx                                  
  0710  mov word ptr [bp - 4], dx               
  0713  mov word ptr [bp - 6], ax               
  0716  or ax, dx                               
  0718  je 0x769                                
  071A  mov word ptr [bp - 0x18], 0xe           
  071F  les bx, ptr [bp - 6]                    
  0722  mov word ptr es:[bx + 2], 0x82c9        
  0728  add word ptr ss:[0x10], 1               
  072E  adc word ptr ss:[0x12], 0               
  0734  mov word ptr es:[bx + 2], 0x8225        
  073A  add word ptr ss:[0x10], 1               
  0740  adc word ptr ss:[0x12], 0               
  0746  mov word ptr es:[bx + 2], 0x8482        
  074C  add word ptr ss:[0x10], 1               
  0752  adc word ptr ss:[0x12], 0               
  0758  sub word ptr ss:[0x10], 3               
  075E  sbb word ptr ss:[0x12], 0               
  0764  mov word ptr [bp - 0x18], 6             
L_0769:
  0769  mov dx, word ptr [bp - 4]               
  076C  mov ax, word ptr [bp - 6]               
  076F  push dx                                 
  0770  push ax                                 
  0771  lcall 0, 0xffff                         ; ConstructObject
  0776  add sp, 4                               
  0779  les bx, ptr [bp + 6]                    
  077C  mov word ptr es:[bx + 6], dx            
  0780  mov word ptr es:[bx + 4], ax            
  0784  mov ax, word ptr [bp - 0x24]            
  0787  mov word ptr ss:[0x14], ax              
  078B  pop di                                  
  078C  pop si                                  
  078D  lea sp, [bp - 2]                        
  0790  pop ds                                  
  0791  pop bp                                  
  0792  dec bp                                  
  0793  retf                                    

;--- cWorkList::vf2 (seg22:0794) ------------------------------
  0794  mov ax, ss                              
  0796  nop                                     
  0797  inc bp                                  
  0798  push bp                                 
  0799  mov bp, sp                              
  079B  push ds                                 
  079C  mov ds, ax                              
  079E  push si                                 
  079F  push di                                 
  07A0  sub word ptr ss:[0x10], 1               
  07A6  sbb word ptr ss:[0x12], 0               
  07AC  mov ax, word ptr [bp + 6]               
  07AF  or ax, word ptr [bp + 8]                
  07B2  je 0x80a                                
  07B4  les bx, ptr [bp + 6]                    
  07B7  mov word ptr es:[bx + 2], 0x8966        
  07BD  mov ax, word ptr es:[bx + 4]            
  07C1  or ax, word ptr es:[bx + 6]             
  07C5  je 0x7e6                                
  07C7  push word ptr es:[bx + 6]               
  07CB  push word ptr es:[bx + 4]               
  07CF  lcall 0, 0xffff                         ; operator_delete_far
  07D4  add sp, 4                               
  07D7  les bx, ptr [bp + 6]                    
  07DA  mov word ptr es:[bx + 6], 0             
  07E0  mov word ptr es:[bx + 4], 0             
L_07E6:
  07E6  push 0                                  
  07E8  push word ptr [bp + 8]                  
  07EB  push word ptr [bp + 6]                  
  07EE  lcall 0, 0xffff                         ; cObject::~cObject
  07F3  add sp, 6                               
  07F6  test byte ptr [bp + 0xa], 1             
  07FA  je 0x80a                                
  07FC  push word ptr [bp + 8]                  
  07FF  push word ptr [bp + 6]                  
  0802  lcall 0, 0xffff                         ; operator_delete
  0807  add sp, 4                               
L_080A:
  080A  pop di                                  
  080B  pop si                                  
  080C  pop ds                                  
  080D  pop bp                                  
  080E  dec bp                                  
  080F  retf                                    

;--- cWorkList::LoadFromStream (seg22:0810) ------------------------------
  0810  mov ax, ss                              
  0812  nop                                     
  0813  inc bp                                  
  0814  push bp                                 
  0815  mov bp, sp                              
  0817  push ds                                 
  0818  mov ds, ax                              
  081A  sub sp, 8                               
  081D  push si                                 
  081E  push di                                 
  081F  push word ptr [bp + 0xc]                
  0822  push word ptr [bp + 0xa]                
  0825  lcall 0, 0xffff                         ; cStream::ReadU16
  082A  add sp, 4                               
  082D  les bx, ptr [bp + 6]                    
  0830  mov word ptr es:[bx + 8], ax            
  0834  mov ax, word ptr es:[bx + 8]            
  0838  cdq                                     
  0839  push ax                                 
  083A  push dx                                 
  083B  mov dx, word ptr es:[bx + 0xc]          
  083F  mov ax, word ptr es:[bx + 0xa]          
  0843  pop cx                                  
  0844  pop bx                                  
  0845  lcall 0, 0xffff                         ; rtl_lmul
  084A  mov word ptr [bp - 4], dx               
  084D  mov word ptr [bp - 6], ax               
  0850  push dx                                 
  0851  push ax                                 
  0852  les bx, ptr [bp + 6]                    
  0855  push word ptr es:[bx + 6]               
  0859  push word ptr es:[bx + 4]               
  085D  les bx, ptr es:[bx + 4]                 
  0861  mov bx, word ptr es:[bx + 2]            
  0865  lcall [bx + 0x2c]                       
  0868  add sp, 8                               
  086B  les bx, ptr [bp + 6]                    
  086E  push word ptr es:[bx + 6]               
  0872  push word ptr es:[bx + 4]               
  0876  lcall 0, 0xffff                         ; cHandle::Lock
  087B  add sp, 4                               
  087E  mov word ptr [bp - 8], dx               
  0881  mov word ptr [bp - 0xa], ax             
  0884  push dx                                 
  0885  push ax                                 
  0886  push word ptr [bp - 4]                  
  0889  push word ptr [bp - 6]                  
  088C  push word ptr [bp + 0xc]                
  088F  push word ptr [bp + 0xa]                
  0892  les bx, ptr [bp + 0xa]                  
  0895  mov bx, word ptr es:[bx + 2]            
  0899  lcall [bx + 0xc]                        
  089C  add sp, 0xc                             
  089F  les bx, ptr [bp + 6]                    
  08A2  push word ptr es:[bx + 6]               
  08A6  push word ptr es:[bx + 4]               
  08AA  lcall 0, 0xffff                         ; cHandle::Unlock
  08AF  add sp, 4                               
  08B2  les bx, ptr [bp + 0xa]                  
  08B5  push word ptr es:[bx + 0xc]             
  08B9  les bx, ptr [bp + 6]                    
  08BC  push word ptr es:[bx + 6]               
  08C0  push word ptr es:[bx + 4]               
  08C4  lcall 0, 0xffff                         ; cStream::SetByteOrder
  08C9  add sp, 6                               
  08CC  pop di                                  
  08CD  pop si                                  
  08CE  lea sp, [bp - 2]                        
  08D1  pop ds                                  
  08D2  pop bp                                  
  08D3  dec bp                                  
  08D4  retf                                    

;--- cWorkList::At (seg22:08D5) ------------------------------
  08D5  mov ax, ss                              
  08D7  nop                                     
  08D8  inc bp                                  
  08D9  push bp                                 
  08DA  mov bp, sp                              
  08DC  push ds                                 
  08DD  mov ds, ax                              
  08DF  push si                                 
  08E0  push di                                 
  08E1  mov ax, word ptr [bp + 0xa]             
  08E4  cdq                                     
  08E5  les bx, ptr [bp + 6]                    
  08E8  push ax                                 
  08E9  push dx                                 
  08EA  mov dx, word ptr es:[bx + 0xc]          
  08EE  mov ax, word ptr es:[bx + 0xa]          
  08F2  pop cx                                  
  08F3  pop bx                                  
  08F4  lcall 0, 0xffff                         ; rtl_lmul
  08F9  push dx                                 
  08FA  push ax                                 
  08FB  les bx, ptr [bp + 6]                    
  08FE  push word ptr es:[bx + 6]               
  0902  push word ptr es:[bx + 4]               
  0906  les bx, ptr es:[bx + 4]                 
  090A  mov bx, word ptr es:[bx + 2]            
  090E  lcall [bx + 0x1c]                       
  0911  add sp, 8                               
  0914  push word ptr [bp + 8]                  
  0917  push word ptr [bp + 6]                  
  091A  les bx, ptr [bp + 6]                    
  091D  mov bx, word ptr es:[bx + 2]            
  0921  lcall [bx + 0xc]                        
  0924  add sp, 4                               
  0927  pop di                                  
  0928  pop si                                  
  0929  pop ds                                  
  092A  pop bp                                  
  092B  dec bp                                  
  092C  retf                                    

;--- cWorkList::Count (seg22:092D) ------------------------------
  092D  mov ax, ss                              
  092F  nop                                     
  0930  inc bp                                  
  0931  push bp                                 
  0932  mov bp, sp                              
  0934  push ds                                 
  0935  mov ds, ax                              
  0937  push si                                 
  0938  push di                                 
  0939  les bx, ptr [bp + 6]                    
  093C  mov ax, word ptr es:[bx + 8]            
  0940  pop di                                  
  0941  pop si                                  
  0942  pop ds                                  
  0943  pop bp                                  
  0944  dec bp                                  
  0945  retf                                    

;--- cWorkList::NewElement (seg22:0946) ------------------------------
  0946  mov ax, ss                              
  0948  nop                                     
  0949  push ds                                 
  094A  mov ds, ax                              
  094C  push si                                 
  094D  push di                                 
  094E  push 0xd                                
  0950  lcall 0, 0xffff                         ; ThrowCode
  0955  pop cx                                  
  0956  xor dx, dx                              
  0958  xor ax, ax                              
  095A  pop di                                  
  095B  pop si                                  
  095C  pop ds                                  
  095D  retf                                    

;--- cWorkList::RecordSize (seg22:095E) ------------------------------
  095E  mov ax, ss                              
  0960  nop                                     
  0961  push ds                                 
  0962  mov ds, ax                              
  0964  push si                                 
  0965  push di                                 
  0966  push 0xd                                
  0968  lcall 0, 0xffff                         ; ThrowCode
  096D  pop cx                                  
  096E  xor dx, dx                              
  0970  xor ax, ax                              
  0972  pop di                                  
  0973  pop si                                  
  0974  pop ds                                  
  0975  retf                                    

;--- dead_cCycleEventList_SaveToStream (seg22:0976) ------------------------------
  0976  mov ax, ss                              
  0978  nop                                     
  0979  inc bp                                  
  097A  push bp                                 
  097B  mov bp, sp                              
  097D  push ds                                 
  097E  mov ds, ax                              
  0980  sub sp, 8                               
  0983  push si                                 
  0984  push di                                 
  0985  push word ptr [bp + 8]                  
  0988  push word ptr [bp + 6]                  
  098B  lcall 0, 0xffff                         ; cList::Count
  0990  add sp, 4                               
  0993  mov word ptr [bp - 6], ax               
  0996  push ax                                 
  0997  push word ptr [bp + 0xc]                
  099A  push word ptr [bp + 0xa]                
  099D  lcall 0, 0xffff                         ; cStream::WriteU16
  09A2  add sp, 6                               
  09A5  mov word ptr [bp - 4], 0                
  09AA  jmp 0x9db                               
L_09AC:
  09AC  push word ptr [bp - 4]                  
  09AF  push word ptr [bp + 8]                  
  09B2  push word ptr [bp + 6]                  
  09B5  les bx, ptr [bp + 6]                    
  09B8  mov bx, word ptr es:[bx + 2]            
  09BC  lcall [bx + 0xc]                        
  09BF  add sp, 6                               
  09C2  mov word ptr [bp - 8], dx               
  09C5  mov word ptr [bp - 0xa], ax             
  09C8  push word ptr [bp + 0xc]                
  09CB  push word ptr [bp + 0xa]                
  09CE  push dx                                 
  09CF  push ax                                 
  09D0  lcall 0, 0xffff                         ; dead_cCycleEvent_SaveToStream
  09D5  add sp, 8                               
  09D8  inc word ptr [bp - 4]                   
L_09DB:
  09DB  mov ax, word ptr [bp - 4]               
  09DE  cmp ax, word ptr [bp - 6]               
  09E1  jl 0x9ac                                
  09E3  pop di                                  
  09E4  pop si                                  
  09E5  lea sp, [bp - 2]                        
  09E8  pop ds                                  
  09E9  pop bp                                  
  09EA  dec bp                                  
  09EB  retf                                    

;--- sub_22_09EC (seg22:09EC) ------------------------------
  09EC  db 0xff                                 
  09ED  inc word ptr [bx + si]                  
  09EF  add byte ptr [bx - 0x5e0], al           
  09F3  inc word ptr [bx + si]                  
  09F5  add byte ptr [bx + si], al              
  09F7  add byte ptr [bx + si], al              
  09F9  add byte ptr [bx + si], al              
  09FB  add byte ptr [bx + si], al              
  09FD  add ah, bl                              
  09FF  inc word ptr [bx + si]                  
  0A01  add byte ptr [di], al                   
  0A03  add byte ptr [bx + si], al              
  0A05  add bh, bh                              
  0A07  inc word ptr [0x500]                    
  0A0B  add byte ptr [bx + si], al              
  0A0D  add bh, bh                              ; seg22:09EC
  0A0F  dec word ptr [si - 0x6f30]              
  0A13  inc bp                                  
  0A14  push bp                                 
  0A15  mov bp, sp                              
  0A17  push ds                                 
  0A18  mov ds, ax                              
  0A1A  sub sp, 0x2a                            
  0A1D  push si                                 
  0A1E  push di                                 
  0A1F  mov ax, 0xffff                          ; SEG dead_cCycleEventList_SaveToStream
  0A22  mov bx, 0xffff                          ; seg22:09FA
  0A25  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0A2A  push word ptr [bp + 8]                  
  0A2D  push word ptr [bp + 6]                  
  0A30  lcall 0, 0xffff                         ; cList::Clear
  0A35  add sp, 4                               
  0A38  push word ptr [bp + 0xc]                
  0A3B  push word ptr [bp + 0xa]                
  0A3E  lcall 0, 0xffff                         ; cStream::ReadU16
  0A43  add sp, 4                               
  0A46  mov word ptr [bp - 0x28], ax            
  0A49  mov word ptr [bp - 0x26], 0             
  0A4E  jmp 0xad9                               
L_0A51:
  0A51  push 0xa                                
  0A53  lcall 0, 0xffff                         ; operator_new
  0A58  pop cx                                  
  0A59  mov word ptr [bp - 4], dx               
  0A5C  mov word ptr [bp - 6], ax               
  0A5F  or ax, dx                               
  0A61  je 0xaa0                                
  0A63  mov word ptr [bp - 0x18], 0xe           
  0A68  les bx, ptr [bp - 6]                    
  0A6B  mov word ptr es:[bx + 2], 0x82c9        
  0A71  add word ptr ss:[0x10], 1               
  0A77  adc word ptr ss:[0x12], 0               
  0A7D  mov word ptr es:[bx + 2], 0x8a62        
  0A83  add word ptr ss:[0x10], 1               
  0A89  adc word ptr ss:[0x12], 0               
  0A8F  sub word ptr ss:[0x10], 2               
  0A95  sbb word ptr ss:[0x12], 0               
  0A9B  mov word ptr [bp - 0x18], 6             
L_0AA0:
  0AA0  mov dx, word ptr [bp - 4]               
  0AA3  mov ax, word ptr [bp - 6]               
  0AA6  push dx                                 
  0AA7  push ax                                 
  0AA8  lcall 0, 0xffff                         ; ConstructObject
  0AAD  add sp, 4                               
  0AB0  push dx                                 
  0AB1  push ax                                 
  0AB2  push word ptr [bp + 8]                  
  0AB5  push word ptr [bp + 6]                  
  0AB8  lcall 0, 0xffff                         ; cList::Add
  0ABD  add sp, 8                               
  0AC0  mov word ptr [bp - 0x2a], dx            
  0AC3  mov word ptr [bp - 0x2c], ax            
  0AC6  push word ptr [bp + 0xc]                
  0AC9  push word ptr [bp + 0xa]                
  0ACC  push dx                                 
  0ACD  push ax                                 
  0ACE  lcall 0, 0xffff                         ; cCycleEvent::LoadFromStream
  0AD3  add sp, 8                               
  0AD6  inc word ptr [bp - 0x26]                
L_0AD9:
  0AD9  mov ax, word ptr [bp - 0x26]            
  0ADC  cmp ax, word ptr [bp - 0x28]            
  0ADF  jge 0xae4                               
  0AE1  jmp 0xa51                               
L_0AE4:
  0AE4  mov ax, word ptr [bp - 0x24]            
  0AE7  mov word ptr ss:[0x14], ax              
  0AEB  pop di                                  
  0AEC  pop si                                  
  0AED  lea sp, [bp - 2]                        
  0AF0  pop ds                                  
  0AF1  pop bp                                  
  0AF2  dec bp                                  
  0AF3  retf                                    

;--- cCycleEventList::SetAt (seg22:0AF4) ------------------------------
  0AF4  mov ax, ss                              
  0AF6  nop                                     
  0AF7  inc bp                                  
  0AF8  push bp                                 
  0AF9  mov bp, sp                              
  0AFB  push ds                                 
  0AFC  mov ds, ax                              
  0AFE  sub sp, 0xc                             
  0B01  push si                                 
  0B02  push di                                 
  0B03  mov word ptr [bp - 4], 0                
  0B08  mov word ptr [bp - 6], 0                
  0B0D  mov word ptr [bp - 8], 0                
  0B12  mov word ptr [bp - 0xa], 0              
  0B17  push word ptr [bp + 8]                  
  0B1A  push word ptr [bp + 6]                  
  0B1D  lcall 0, 0xffff                         ; cList::Count
  0B22  add sp, 4                               
  0B25  mov word ptr [bp - 0xe], ax             
  0B28  mov word ptr [bp - 0xc], 0              
  0B2D  jmp 0xb7e                               
L_0B2F:
  0B2F  push word ptr [bp - 0xc]                
  0B32  push word ptr [bp + 8]                  
  0B35  push word ptr [bp + 6]                  
  0B38  les bx, ptr [bp + 6]                    
  0B3B  mov bx, word ptr es:[bx + 2]            
  0B3F  lcall [bx + 0xc]                        
  0B42  add sp, 6                               
  0B45  mov word ptr [bp - 4], dx               
  0B48  mov word ptr [bp - 6], ax               
  0B4B  les bx, ptr [bp - 6]                    
  0B4E  mov dx, word ptr es:[bx + 8]            
  0B52  mov ax, word ptr es:[bx + 6]            
  0B56  cmp dx, word ptr [bp + 0xc]             
  0B59  jl 0xb6f                                
  0B5B  jg 0xb62                                
  0B5D  cmp ax, word ptr [bp + 0xa]             
  0B60  jbe 0xb6f                               
L_0B62:
  0B62  mov ax, word ptr [bp - 0xa]             
  0B65  or ax, word ptr [bp - 8]                
  0B68  je 0xb8e                                
  0B6A  les bx, ptr [bp - 0xa]                  
  0B6D  jmp 0xb91                               
L_0B6F:
  0B6F  mov dx, word ptr [bp - 4]               
  0B72  mov ax, word ptr [bp - 6]               
  0B75  mov word ptr [bp - 8], dx               
  0B78  mov word ptr [bp - 0xa], ax             
  0B7B  inc word ptr [bp - 0xc]                 
L_0B7E:
  0B7E  mov ax, word ptr [bp - 0xc]             
  0B81  cmp ax, word ptr [bp - 0xe]             
  0B84  jl 0xb2f                                
  0B86  mov ax, word ptr [bp - 6]               
  0B89  or ax, word ptr [bp - 4]                
  0B8C  je 0xb97                                
L_0B8E:
  0B8E  les bx, ptr [bp - 6]                    
L_0B91:
  0B91  mov ax, word ptr es:[bx + 4]            
  0B95  jmp 0xb9a                               
L_0B97:
  0B97  mov ax, 0xffff                          
L_0B9A:
  0B9A  pop di                                  
  0B9B  pop si                                  
  0B9C  lea sp, [bp - 2]                        
  0B9F  pop ds                                  
  0BA0  pop bp                                  
  0BA1  dec bp                                  
  0BA2  retf                                    

;--- cCycleEventList::NextTimeAfter (seg22:0BA3) ------------------------------
  0BA3  mov ax, ss                              
  0BA5  nop                                     
  0BA6  inc bp                                  
  0BA7  push bp                                 
  0BA8  mov bp, sp                              
  0BAA  push ds                                 
  0BAB  mov ds, ax                              
  0BAD  sub sp, 8                               
  0BB0  push si                                 
  0BB1  push di                                 
  0BB2  push word ptr [bp + 8]                  
  0BB5  push word ptr [bp + 6]                  
  0BB8  lcall 0, 0xffff                         ; cList::Count
  0BBD  add sp, 4                               
  0BC0  mov word ptr [bp - 0xa], ax             
  0BC3  mov word ptr [bp - 8], 0                
  0BC8  jmp 0xc0d                               
L_0BCA:
  0BCA  push word ptr [bp - 8]                  
  0BCD  push word ptr [bp + 8]                  
  0BD0  push word ptr [bp + 6]                  
  0BD3  les bx, ptr [bp + 6]                    
  0BD6  mov bx, word ptr es:[bx + 2]            
  0BDA  lcall [bx + 0xc]                        
  0BDD  add sp, 6                               
  0BE0  mov word ptr [bp - 4], dx               
  0BE3  mov word ptr [bp - 6], ax               
  0BE6  les bx, ptr [bp - 6]                    
  0BE9  mov dx, word ptr es:[bx + 8]            
  0BED  mov ax, word ptr es:[bx + 6]            
  0BF1  cmp dx, word ptr [bp + 0xc]             
  0BF4  jl 0xc0a                                
  0BF6  jg 0xbfd                                
  0BF8  cmp ax, word ptr [bp + 0xa]             
  0BFB  jbe 0xc0a                               
L_0BFD:
  0BFD  les bx, ptr [bp - 6]                    
  0C00  mov dx, word ptr es:[bx + 8]            
  0C04  mov ax, word ptr es:[bx + 6]            
  0C08  jmp 0xc1b                               
L_0C0A:
  0C0A  inc word ptr [bp - 8]                   
L_0C0D:
  0C0D  mov ax, word ptr [bp - 8]               
  0C10  cmp ax, word ptr [bp - 0xa]             
  0C13  jl 0xbca                                
  0C15  mov dx, 0x7fff                          ; "ow Creation Failed"
  0C18  mov ax, 0xffff                          
L_0C1B:
  0C1B  pop di                                  
  0C1C  pop si                                  
  0C1D  lea sp, [bp - 2]                        
  0C20  pop ds                                  
  0C21  pop bp                                  
  0C22  dec bp                                  
  0C23  retf                                    

;--- sub_22_0C24 (seg22:0C24) ------------------------------
  0C24  add al, 0                               
  0C26  nop                                     
  0C27  and byte ptr [bp + si], cl              
  0C29  add bh, bh                              ; seg22:0C3C
  0C2B  inc word ptr [bx + si]                  
  0C2D  add byte ptr [bp + di + 0x43], ah       
  0C30  jns 0xc95                               
  0C32  insb byte ptr es:[di], dx               
  0C33  inc bp                                  
  0C35  jbe 0xc9c                               
  0C37  outsb dx, byte ptr [si]                 
  0C38  je 0xc5a                                
  0C3A  sub al, byte ptr [bx + si]              

;--- sub_22_0C3C (seg22:0C3C) ------------------------------
  0C3C  or al, byte ptr [bx + si]               
  0C3E  add ax, word ptr [bx + si]              
  0C40  add byte ptr es:[bp + si], al           
  0C43  add byte ptr [bx], dh                   
  0C46  xor al, byte ptr [bx + si]              
  0C48  add byte ptr ds:[bx + si], al           
  0C4B  add byte ptr [bx + si], al              
  0C4D  add byte ptr [bx + si], al              
  0C4F  add byte ptr [bx + si], al              
  0C51  add byte ptr [bx + si], al              
  0C53  add byte ptr [bx + si], al              
  0C55  add byte ptr [bp + si], al              
  0C57  add byte ptr [bp + si], al              
  0C59  add bh, bh                              ; cCycleEvent::vf2
  0C5B  inc word ptr [bx + si]                  
  0C5D  add byte ptr [di], al                   
  0C5F  add byte ptr [bp + si], al              
  0C62  arpl word ptr [bp + di + 0x79], ax      
  0C65  arpl word ptr [si + 0x65], bp           ; "94 Borland Intl."
  0C68  inc bp                                  
  0C69  jbe 0xcd0                               
  0C6B  outsb dx, byte ptr [si]                 
  0C6C  je 0xc6e                                
L_0C6E:
  0C6E  db 0xff                                 
  0C6F  inc word ptr [bx + si]                  
  0C71  add byte ptr [bx + si], al              
  0C73  add byte ptr [bp + di], al              
  0C75  add byte ptr [bx + si], al              
  0C77  add byte ptr [bx + si], al              
  0C79  add byte ptr [bx + si], al              
  0C7B  add byte ptr [bx + si], al              
  0C7D  add byte ptr [bx + si], al              
  0C7F  add byte ptr [bx + si], al              
  0C81  add byte ptr [si - 0x6f30], cl          
  0C85  inc bp                                  
  0C86  push bp                                 
  0C87  mov bp, sp                              
  0C89  push ds                                 
  0C8A  mov ds, ax                              
  0C8C  push si                                 
  0C8D  push di                                 
  0C8E  mov ax, word ptr [bp + 6]               
  0C91  or ax, word ptr [bp + 8]                
  0C94  je 0xcca                                
  0C96  sub word ptr ss:[0x10], 1               
L_0C9C:
  0C9C  sbb word ptr ss:[0x12], 0               
  0CA2  push 0                                  
  0CA4  push word ptr [bp + 8]                  
  0CA7  push word ptr [bp + 6]                  
  0CAA  lcall 0, 0xffff                         ; cObject::~cObject
  0CAF  add sp, 6                               
  0CB2  test byte ptr [bp + 0xa], 1             
  0CB6  je 0xcc8                                
  0CB8  push word ptr [bp + 8]                  
  0CBB  push word ptr [bp + 6]                  
  0CBE  lcall 0, 0xffff                         ; operator_delete
  0CC3  add sp, 4                               
  0CC6  jmp 0xccc                               
L_0CC8:
  0CC8  jmp 0xccc                               
L_0CCA:
  0CCA  xor ax, ax                              
L_0CCC:
  0CCC  pop di                                  
  0CCD  pop si                                  
  0CCE  pop ds                                  
  0CCF  pop bp                                  
L_0CD0:
  0CD0  dec bp                                  
  0CD1  retf                                    

;--- dead_cCycleEvent_SaveToStream (seg22:0CD2) ------------------------------
  0CD2  mov ax, ss                              
  0CD4  nop                                     
  0CD5  inc bp                                  
  0CD6  push bp                                 
  0CD7  mov bp, sp                              
  0CD9  push ds                                 
  0CDA  mov ds, ax                              
  0CDC  push si                                 
  0CDD  push di                                 
  0CDE  les bx, ptr [bp + 6]                    
  0CE1  push word ptr es:[bx + 4]               
  0CE5  push word ptr [bp + 0xc]                
  0CE8  push word ptr [bp + 0xa]                
  0CEB  lcall 0, 0xffff                         ; cStream::WriteU16
  0CF0  add sp, 6                               
  0CF3  les bx, ptr [bp + 6]                    
  0CF6  push word ptr es:[bx + 8]               
  0CFA  push word ptr es:[bx + 6]               
  0CFE  push word ptr [bp + 0xc]                
  0D01  push word ptr [bp + 0xa]                
  0D04  lcall 0, 0xffff                         ; cStream::WriteU32
  0D09  add sp, 8                               
  0D0C  pop di                                  
  0D0D  pop si                                  
  0D0E  pop ds                                  
  0D0F  pop bp                                  
  0D10  dec bp                                  
  0D11  retf                                    

;--- cCycleEvent::LoadFromStream (seg22:0D12) ------------------------------
  0D12  mov ax, ss                              
  0D14  nop                                     
  0D15  inc bp                                  
  0D16  push bp                                 
  0D17  mov bp, sp                              
  0D19  push ds                                 
  0D1A  mov ds, ax                              
  0D1C  push si                                 
  0D1D  push di                                 
  0D1E  push word ptr [bp + 0xc]                
  0D21  push word ptr [bp + 0xa]                
  0D24  lcall 0, 0xffff                         ; cStream::ReadU16
  0D29  add sp, 4                               
  0D2C  les bx, ptr [bp + 6]                    
  0D2F  mov word ptr es:[bx + 4], ax            
  0D33  push word ptr [bp + 0xc]                
  0D36  push word ptr [bp + 0xa]                
  0D39  lcall 0, 0xffff                         ; cStream::ReadU32
  0D3E  add sp, 4                               
  0D41  les bx, ptr [bp + 6]                    
  0D44  mov word ptr es:[bx + 8], dx            
  0D48  mov word ptr es:[bx + 6], ax            
  0D4C  pop di                                  
  0D4D  pop si                                  
  0D4E  pop ds                                  
  0D4F  pop bp                                  
  0D50  dec bp                                  
  0D51  retf                                    

;--- cColorCycleInfo::vf0 (seg22:0D52) ------------------------------
  0D52  mov ax, ss                              
  0D54  nop                                     
  0D55  inc bp                                  
  0D56  push bp                                 
  0D57  mov bp, sp                              
  0D59  push ds                                 
  0D5A  mov ds, ax                              
  0D5C  push si                                 
  0D5D  push di                                 
  0D5E  push word ptr [bp + 8]                  
  0D61  push word ptr [bp + 6]                  
  0D64  lcall 0, 0xffff                         ; cObject::vf0_nop
  0D69  add sp, 4                               
  0D6C  les bx, ptr [bp + 6]                    
  0D6F  mov word ptr es:[bx + 4], 0             
  0D75  mov word ptr es:[bx + 6], 0             
  0D7B  mov word ptr es:[bx + 8], 0             
  0D81  mov word ptr es:[bx + 0xa], 0           
  0D87  mov word ptr es:[bx + 0xc], 0           
  0D8D  mov word ptr es:[bx + 0xe], 0           
  0D93  mov word ptr es:[bx + 0x10], 0          
  0D99  mov word ptr es:[bx + 0x14], 0          
  0D9F  mov word ptr es:[bx + 0x12], 0          
  0DA5  pop di                                  
  0DA6  pop si                                  
  0DA7  pop ds                                  
  0DA8  pop bp                                  
  0DA9  dec bp                                  
  0DAA  retf                                    

;--- sub_22_0DAB (seg22:0DAB) ------------------------------
  0DAB  db 0xff                                 
  0DAC  inc word ptr [bx + si]                  
  0DAE  add byte ptr [bx - 0x5e0], al           
  0DB2  inc word ptr [bx + si]                  
  0DB4  add byte ptr [bx + si], al              
  0DB6  add byte ptr [bx + si], al              
  0DB8  add byte ptr [bx + si], al              
  0DBA  add byte ptr [bx + si], al              
  0DBC  add ah, bl                              
  0DBE  inc word ptr [bx + si]                  
  0DC0  add byte ptr [di], al                   
  0DC2  add byte ptr [bx + si], al              
  0DC4  add bh, bh                              
  0DC6  inc word ptr [0x500]                    
  0DCA  add byte ptr [bx + si], al              
  0DCC  add bh, bh                              ; seg22:0DAB
  0DCE  dec word ptr [si - 0x6f30]              
  0DD2  inc bp                                  
  0DD3  push bp                                 
  0DD4  mov bp, sp                              
  0DD6  push ds                                 
  0DD7  mov ds, ax                              
  0DD9  sub sp, 0x22                            
  0DDC  push si                                 
  0DDD  push di                                 
  0DDE  mov ax, 0xffff                          ; SEG cColorCycleInfo::vf0
  0DE1  mov bx, 0xffff                          ; seg22:0DB9
  0DE4  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0DE9  push word ptr [bp + 8]                  
  0DEC  push word ptr [bp + 6]                  
  0DEF  lcall 0, 0xffff                         ; cObject::vf1_nop
  0DF4  add sp, 4                               
  0DF7  push 0xc                                
  0DF9  lcall 0, 0xffff                         ; operator_new
  0DFE  pop cx                                  
  0DFF  mov word ptr [bp - 4], dx               
  0E02  mov word ptr [bp - 6], ax               
  0E05  or ax, dx                               
  0E07  je 0xe46                                
  0E09  mov word ptr [bp - 0x18], 0xe           
  0E0E  les bx, ptr [bp - 6]                    
  0E11  mov word ptr es:[bx + 2], 0x82c9        
  0E17  add word ptr ss:[0x10], 1               
  0E1D  adc word ptr ss:[0x12], 0               
  0E23  mov word ptr es:[bx + 2], 0x85a2        
  0E29  add word ptr ss:[0x10], 1               
  0E2F  adc word ptr ss:[0x12], 0               
  0E35  sub word ptr ss:[0x10], 2               
  0E3B  sbb word ptr ss:[0x12], 0               
  0E41  mov word ptr [bp - 0x18], 6             
L_0E46:
  0E46  mov dx, word ptr [bp - 4]               
  0E49  mov ax, word ptr [bp - 6]               
  0E4C  push dx                                 
  0E4D  push ax                                 
  0E4E  lcall 0, 0xffff                         ; ConstructObject
  0E53  add sp, 4                               
  0E56  les bx, ptr [bp + 6]                    
  0E59  mov word ptr es:[bx + 0x14], dx         
  0E5D  mov word ptr es:[bx + 0x12], ax         
  0E61  mov ax, word ptr [bp - 0x24]            
  0E64  mov word ptr ss:[0x14], ax              
  0E68  pop di                                  
  0E69  pop si                                  
  0E6A  lea sp, [bp - 2]                        
  0E6D  pop ds                                  
  0E6E  pop bp                                  
  0E6F  dec bp                                  
  0E70  retf                                    

;--- cColorCycleInfo::vf2 (seg22:0E71) ------------------------------
  0E71  mov ax, ss                              
  0E73  nop                                     
  0E74  inc bp                                  
  0E75  push bp                                 
  0E76  mov bp, sp                              
  0E78  push ds                                 
  0E79  mov ds, ax                              
  0E7B  sub sp, 8                               
  0E7E  push si                                 
  0E7F  push di                                 
  0E80  sub word ptr ss:[0x10], 1               
  0E86  sbb word ptr ss:[0x12], 0               
  0E8C  mov ax, word ptr [bp + 6]               
  0E8F  or ax, word ptr [bp + 8]                
  0E92  jne 0xe97                               
  0E94  jmp 0xf6c                               
L_0E97:
  0E97  les bx, ptr [bp + 6]                    
  0E9A  mov word ptr es:[bx + 2], 0x8a76        
  0EA0  mov ax, word ptr es:[bx + 0x12]         
  0EA4  or ax, word ptr es:[bx + 0x14]          
  0EA8  jne 0xead                               
  0EAA  jmp 0xf48                               
L_0EAD:
  0EAD  push word ptr es:[bx + 0x14]            
  0EB1  push word ptr es:[bx + 0x12]            
  0EB5  lcall 0, 0xffff                         ; cList::Count
  0EBA  add sp, 4                               
  0EBD  mov word ptr [bp - 4], ax               
  0EC0  mov word ptr [bp - 6], 0                
  0EC5  jmp 0xf01                               
L_0EC7:
  0EC7  push word ptr [bp - 6]                  
  0ECA  les bx, ptr [bp + 6]                    
  0ECD  push word ptr es:[bx + 0x14]            
  0ED1  push word ptr es:[bx + 0x12]            
  0ED5  les bx, ptr es:[bx + 0x12]              
  0ED9  mov bx, word ptr es:[bx + 2]            
  0EDD  lcall [bx + 0xc]                        
  0EE0  add sp, 6                               
  0EE3  mov word ptr [bp - 8], dx               
  0EE6  mov word ptr [bp - 0xa], ax             
  0EE9  push word ptr [bp + 8]                  
  0EEC  push word ptr [bp + 6]                  
  0EEF  push dx                                 
  0EF0  push ax                                 
  0EF1  les bx, ptr [bp - 0xa]                  
  0EF4  mov bx, word ptr es:[bx + 2]            
  0EF8  lcall [bx + 0x20]                       
  0EFB  add sp, 8                               
  0EFE  inc word ptr [bp - 6]                   
L_0F01:
  0F01  mov ax, word ptr [bp - 6]               
  0F04  cmp ax, word ptr [bp - 4]               
  0F07  jl 0xec7                                
  0F09  les bx, ptr [bp + 6]                    
  0F0C  push word ptr es:[bx + 0x14]            
  0F10  push word ptr es:[bx + 0x12]            
  0F14  lcall 0, 0xffff                         ; cList::Reset
  0F19  add sp, 4                               
  0F1C  les bx, ptr [bp + 6]                    
  0F1F  mov ax, word ptr es:[bx + 0x12]         
  0F23  or ax, word ptr es:[bx + 0x14]          
  0F27  je 0xf48                                
  0F29  push word ptr es:[bx + 0x14]            
  0F2D  push word ptr es:[bx + 0x12]            
  0F31  lcall 0, 0xffff                         ; operator_delete_far
  0F36  add sp, 4                               
  0F39  les bx, ptr [bp + 6]                    
  0F3C  mov word ptr es:[bx + 0x14], 0          
  0F42  mov word ptr es:[bx + 0x12], 0          
L_0F48:
  0F48  push 0                                  
  0F4A  push word ptr [bp + 8]                  
  0F4D  push word ptr [bp + 6]                  
  0F50  lcall 0, 0xffff                         ; cObject::~cObject
  0F55  add sp, 6                               
  0F58  test byte ptr [bp + 0xa], 1             
  0F5C  je 0xf6c                                
  0F5E  push word ptr [bp + 8]                  
  0F61  push word ptr [bp + 6]                  
  0F64  lcall 0, 0xffff                         ; operator_delete
  0F69  add sp, 4                               
L_0F6C:
  0F6C  pop di                                  
  0F6D  pop si                                  
  0F6E  lea sp, [bp - 2]                        
  0F71  pop ds                                  
  0F72  pop bp                                  
  0F73  dec bp                                  
  0F74  retf                                    

;--- cColorCycleInfo::Advance (seg22:0F75) ------------------------------
  0F75  mov ax, ss                              
  0F77  nop                                     
  0F78  inc bp                                  
  0F79  push bp                                 
  0F7A  mov bp, sp                              
  0F7C  push ds                                 
  0F7D  mov ds, ax                              
  0F7F  push si                                 
  0F80  push di                                 
  0F81  les bx, ptr [bp + 6]                    
  0F84  cmp word ptr es:[bx + 0x10], 0          
  0F89  jne 0xfd8                               
  0F8B  les bx, ptr [bp + 6]                    
  0F8E  mov ax, word ptr es:[bx + 8]            
  0F92  add word ptr es:[bx + 0xa], ax          
  0F96  cmp word ptr es:[bx + 0xa], 0x1333      
  0F9C  jl 0xfd8                                
  0F9E  sub word ptr es:[bx + 0xa], 0x1333      
  0FA4  inc word ptr es:[bx + 0xc]              
  0FA8  mov ax, word ptr es:[bx + 4]            
  0FAC  sub ax, word ptr es:[bx + 6]            
  0FB0  push ax                                 
  0FB1  lcall 0, 0xffff                         ; rtl_abs
  0FB6  pop cx                                  
  0FB7  les bx, ptr [bp + 6]                    
  0FBA  cmp ax, word ptr es:[bx + 0xc]          
  0FBE  jge 0xfd3                               
  0FC0  mov word ptr es:[bx + 0xc], 0           
  0FC6  cmp word ptr es:[bx + 0xe], 0           
  0FCB  je 0xfd3                                
  0FCD  mov word ptr es:[bx + 0x10], 1          
L_0FD3:
  0FD3  mov ax, 1                               
  0FD6  jmp 0xfda                               
L_0FD8:
  0FD8  xor ax, ax                              
L_0FDA:
  0FDA  pop di                                  
  0FDB  pop si                                  
  0FDC  pop ds                                  
  0FDD  pop bp                                  
  0FDE  dec bp                                  
  0FDF  retf                                    

;--- cColorCycleInfo::WatchForWrap (seg22:0FE0) ------------------------------
  0FE0  mov ax, ss                              
  0FE2  nop                                     
  0FE3  inc bp                                  
  0FE4  push bp                                 
  0FE5  mov bp, sp                              
  0FE7  push ds                                 
  0FE8  mov ds, ax                              
  0FEA  push si                                 
  0FEB  push di                                 
  0FEC  les bx, ptr [bp + 6]                    
  0FEF  mov word ptr es:[bx + 0xe], 1           
  0FF5  pop di                                  
  0FF6  pop si                                  
  0FF7  pop ds                                  
  0FF8  pop bp                                  
  0FF9  dec bp                                  
  0FFA  retf                                    

;--- cColorCycleInfo::SameBand (seg22:0FFB) ------------------------------
  0FFB  mov ax, ss                              
  0FFD  nop                                     
  0FFE  inc bp                                  
  0FFF  push bp                                 
  1000  mov bp, sp                              
  1002  push ds                                 
  1003  mov ds, ax                              
  1005  push si                                 
  1006  push di                                 
  1007  les bx, ptr [bp + 6]                    
  100A  mov ax, word ptr es:[bx + 4]            
  100E  les bx, ptr [bp + 0xa]                  
  1011  cmp ax, word ptr es:[bx + 4]            
  1015  jne 0x103c                              
  1017  les bx, ptr [bp + 6]                    
  101A  mov ax, word ptr es:[bx + 6]            
  101E  les bx, ptr [bp + 0xa]                  
  1021  cmp ax, word ptr es:[bx + 6]            
  1025  jne 0x103c                              
  1027  les bx, ptr [bp + 6]                    
  102A  mov ax, word ptr es:[bx + 8]            
  102E  les bx, ptr [bp + 0xa]                  
  1031  cmp ax, word ptr es:[bx + 8]            
  1035  jne 0x103c                              
  1037  mov ax, 1                               
  103A  jmp 0x103e                              
L_103C:
  103C  xor ax, ax                              
L_103E:
  103E  pop di                                  
  103F  pop si                                  
  1040  pop ds                                  
  1041  pop bp                                  
  1042  dec bp                                  
  1043  retf                                    

;--- cColorCycleInfo::CopyBand (seg22:1044) ------------------------------
  1044  mov ax, ss                              
  1046  nop                                     
  1047  inc bp                                  
  1048  push bp                                 
  1049  mov bp, sp                              
  104B  push ds                                 
  104C  mov ds, ax                              
  104E  push si                                 
  104F  push di                                 
  1050  les bx, ptr [bp + 6]                    
  1053  mov ax, word ptr es:[bx + 4]            
  1057  les bx, ptr [bp + 0xa]                  
  105A  mov word ptr es:[bx + 4], ax            
  105E  les bx, ptr [bp + 6]                    
  1061  mov ax, word ptr es:[bx + 6]            
  1065  les bx, ptr [bp + 0xa]                  
  1068  mov word ptr es:[bx + 6], ax            
  106C  les bx, ptr [bp + 6]                    
  106F  mov ax, word ptr es:[bx + 8]            
  1073  les bx, ptr [bp + 0xa]                  
  1076  mov word ptr es:[bx + 8], ax            
  107A  pop di                                  
  107B  pop si                                  
  107C  pop ds                                  
  107D  pop bp                                  
  107E  dec bp                                  
  107F  retf                                    

;--- cColorCycleInfo::AddListener (seg22:1080) ------------------------------
  1080  mov ax, ss                              
  1082  nop                                     
  1083  inc bp                                  
  1084  push bp                                 
  1085  mov bp, sp                              
  1087  push ds                                 
  1088  mov ds, ax                              
  108A  push si                                 
  108B  push di                                 
  108C  push word ptr [bp + 0xc]                
  108F  push word ptr [bp + 0xa]                
  1092  les bx, ptr [bp + 6]                    
  1095  push word ptr es:[bx + 0x14]            
  1099  push word ptr es:[bx + 0x12]            
  109D  lcall 0, 0xffff                         ; cList::Append
  10A2  add sp, 8                               
  10A5  pop di                                  
  10A6  pop si                                  
  10A7  pop ds                                  
  10A8  pop bp                                  
  10A9  dec bp                                  
  10AA  retf                                    

;--- cColorCycleInfo::RemoveListener (seg22:10AB) ------------------------------
  10AB  mov ax, ss                              
  10AD  nop                                     
  10AE  inc bp                                  
  10AF  push bp                                 
  10B0  mov bp, sp                              
  10B2  push ds                                 
  10B3  mov ds, ax                              
  10B5  push si                                 
  10B6  push di                                 
  10B7  push word ptr [bp + 0xc]                
  10BA  push word ptr [bp + 0xa]                
  10BD  les bx, ptr [bp + 6]                    
  10C0  push word ptr es:[bx + 0x14]            
  10C4  push word ptr es:[bx + 0x12]            
  10C8  lcall 0, 0xffff                         ; cList::RemovePtr
  10CD  add sp, 8                               
  10D0  pop di                                  
  10D1  pop si                                  
  10D2  pop ds                                  
  10D3  pop bp                                  
  10D4  dec bp                                  
  10D5  retf                                    

;--- sub_22_10D6 (seg22:10D6) ------------------------------
  10D6  push ss                                 
  10D7  add byte ptr [bp + di], al              
  10D9  add byte ptr [0x200], ah                
  10DD  add byte ptr [bx], dh                   
  10E0  add byte ptr ss:[bp + si], al           
  10E4  add byte ptr [bx + si], al              
  10E6  add byte ptr [bx + si], al              
  10E8  add byte ptr [bx + si], al              
  10EA  add byte ptr [bx + si], al              
  10EC  add byte ptr [bx + si], al              
  10EE  add byte ptr [bx + si], al              
  10F0  add al, byte ptr [bx + si]              
  10F2  add al, byte ptr [bx + si]              
  10F4  db 0xff                                 
  10F5  inc word ptr [bx + si]                  
  10F7  add byte ptr [di], al                   
  10F9  add byte ptr [bp], al                   
  10FC  arpl word ptr [bp + di + 0x6f], ax      ; " Intl."
  10FF  insb byte ptr es:[di], dx               
  1100  outsw dx, word ptr [si]                 
  1101  jb 0x1146                               
  1103  jns 0x1168                              
  1105  insb byte ptr es:[di], dx               
  1106  dec cx                                  
  1108  outsb dx, byte ptr [si]                 
  1109  outsd dx, dword ptr [si]                
  110B  add bh, bh                              ; seg2:22DD
  110D  inc word ptr [bx + si]                  
  110F  add byte ptr [bx + si], al              
  1111  add byte ptr [bp + di], al              
  1113  add byte ptr [bx + si], al              
  1115  add byte ptr [bx + si], al              
  1117  add byte ptr [bx + si], al              
  1119  add byte ptr [bx + si], al              
  111B  add byte ptr [bx + si], al              
  111D  add byte ptr [bx + si], al              
  111F  add byte ptr [si - 0x6f30], cl          
  1123  inc bp                                  
  1124  push bp                                 
  1125  mov bp, sp                              
  1127  push ds                                 
  1128  mov ds, ax                              
  112A  push si                                 
  112B  push di                                 
  112C  push word ptr [bp + 8]                  
  112F  push word ptr [bp + 6]                  
  1132  lcall 0, 0xffff                         ; cObject::vf0_nop
  1137  add sp, 4                               
  113A  les bx, ptr [bp + 6]                    
  113D  mov word ptr es:[bx + 6], 0             
  1143  mov word ptr es:[bx + 4], 0             
  1149  mov word ptr es:[bx + 0xa], 0           
  114F  mov word ptr es:[bx + 8], 0             
  1155  mov word ptr es:[bx + 0xe], 0           
  115B  mov word ptr es:[bx + 0xc], 0           
  1161  pop di                                  
  1162  pop si                                  
  1163  pop ds                                  
  1164  pop bp                                  
  1165  dec bp                                  
  1166  retf                                    

;--- sub_22_1167 (seg22:1167) ------------------------------
  1167  db 0xff                                 
L_1168:
  1168  inc word ptr [bx + si]                  
  116A  add byte ptr [bx - 0x5e0], al           
  116E  inc word ptr [bx + si]                  
  1170  add byte ptr [bx + si], al              
  1172  add byte ptr [bx + si], al              
  1174  add byte ptr [bx + si], al              
  1176  add byte ptr [bx + si], al              
  1178  add ah, bl                              
  117A  inc word ptr [bx + si]                  
  117C  add byte ptr [di], al                   
  117E  add byte ptr [bx + si], al              
  1180  add bh, bh                              
  1182  inc word ptr [0x500]                    
  1186  add byte ptr [bx + si], al              
  1188  add bh, bh                              ; seg22:1167
  118A  dec word ptr [si - 0x6f30]              
  118E  inc bp                                  
  118F  push bp                                 
  1190  mov bp, sp                              
  1192  push ds                                 
  1193  mov ds, ax                              
  1195  sub sp, 0x22                            
  1198  push si                                 
  1199  push di                                 
  119A  mov ax, 0xffff                          ; SEG cColorCycleList::Init
  119D  mov bx, 0xffff                          ; seg22:1175
  11A0  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  11A5  push word ptr [bp + 8]                  
  11A8  push word ptr [bp + 6]                  
  11AB  lcall 0, 0xffff                         ; cObject::vf1_nop
  11B0  add sp, 4                               
  11B3  push 0xc                                
  11B5  lcall 0, 0xffff                         ; operator_new
  11BA  pop cx                                  
  11BB  mov word ptr [bp - 4], dx               
  11BE  mov word ptr [bp - 6], ax               
  11C1  or ax, dx                               
  11C3  je 0x1202                               
  11C5  mov word ptr [bp - 0x18], 0xe           
  11CA  les bx, ptr [bp - 6]                    
  11CD  mov word ptr es:[bx + 2], 0x82c9        
  11D3  add word ptr ss:[0x10], 1               
  11D9  adc word ptr ss:[0x12], 0               
  11DF  mov word ptr es:[bx + 2], 0x85a2        
  11E5  add word ptr ss:[0x10], 1               
  11EB  adc word ptr ss:[0x12], 0               
  11F1  sub word ptr ss:[0x10], 2               
  11F7  sbb word ptr ss:[0x12], 0               
  11FD  mov word ptr [bp - 0x18], 6             
L_1202:
  1202  mov dx, word ptr [bp - 4]               
  1205  mov ax, word ptr [bp - 6]               
  1208  push dx                                 
  1209  push ax                                 
  120A  lcall 0, 0xffff                         ; ConstructObject
  120F  add sp, 4                               
  1212  les bx, ptr [bp + 6]                    
  1215  mov word ptr es:[bx + 6], dx            
  1219  mov word ptr es:[bx + 4], ax            
  121D  mov ax, word ptr [bp - 0x24]            
  1220  mov word ptr ss:[0x14], ax              
  1224  pop di                                  
  1225  pop si                                  
  1226  lea sp, [bp - 2]                        
  1229  pop ds                                  
  122A  pop bp                                  
  122B  dec bp                                  
  122C  retf                                    

;--- cColorCycleList::vf2 (seg22:122D) ------------------------------
  122D  mov ax, ss                              
  122F  nop                                     
  1230  inc bp                                  
  1231  push bp                                 
  1232  mov bp, sp                              
  1234  push ds                                 
  1235  mov ds, ax                              
  1237  push si                                 
  1238  push di                                 
  1239  sub word ptr ss:[0x10], 1               
  123F  sbb word ptr ss:[0x12], 0               
  1245  mov ax, word ptr [bp + 6]               
  1248  or ax, word ptr [bp + 8]                
  124B  jne 0x1250                              
  124D  jmp 0x12d2                              
L_1250:
  1250  les bx, ptr [bp + 6]                    
  1253  mov word ptr es:[bx + 2], 0x89b2        
  1259  mov ax, word ptr es:[bx + 4]            
  125D  or ax, word ptr es:[bx + 6]             
  1261  je 0x1282                               
  1263  push word ptr es:[bx + 6]               
  1267  push word ptr es:[bx + 4]               
  126B  lcall 0, 0xffff                         ; operator_delete_far
  1270  add sp, 4                               
  1273  les bx, ptr [bp + 6]                    
  1276  mov word ptr es:[bx + 6], 0             
  127C  mov word ptr es:[bx + 4], 0             
L_1282:
  1282  les bx, ptr [bp + 6]                    
  1285  mov ax, word ptr es:[bx + 0xc]          
  1289  or ax, word ptr es:[bx + 0xe]           
  128D  je 0x12ae                               
  128F  push word ptr es:[bx + 0xe]             
  1293  push word ptr es:[bx + 0xc]             
  1297  lcall 0, 0xffff                         ; operator_delete_far
  129C  add sp, 4                               
  129F  les bx, ptr [bp + 6]                    
  12A2  mov word ptr es:[bx + 0xe], 0           
  12A8  mov word ptr es:[bx + 0xc], 0           
L_12AE:
  12AE  push 0                                  
  12B0  push word ptr [bp + 8]                  
  12B3  push word ptr [bp + 6]                  
  12B6  lcall 0, 0xffff                         ; cObject::~cObject
  12BB  add sp, 6                               
  12BE  test byte ptr [bp + 0xa], 1             
  12C2  je 0x12d2                               
  12C4  push word ptr [bp + 8]                  
  12C7  push word ptr [bp + 6]                  
  12CA  lcall 0, 0xffff                         ; operator_delete
  12CF  add sp, 4                               
L_12D2:
  12D2  pop di                                  
  12D3  pop si                                  
  12D4  pop ds                                  
  12D5  pop bp                                  
  12D6  dec bp                                  
  12D7  retf                                    

;--- cColorCycleList::Tick (seg22:12D8) ------------------------------
  12D8  mov ax, ss                              
  12DA  nop                                     
  12DB  inc bp                                  
  12DC  push bp                                 
  12DD  mov bp, sp                              
  12DF  push ds                                 
  12E0  mov ds, ax                              
  12E2  sub sp, 0xa                             
  12E5  push si                                 
  12E6  push di                                 
  12E7  mov word ptr [bp - 8], 0                
  12EC  lcall 0, 0xffff                         ; EngineTick
  12F1  les bx, ptr [bp + 6]                    
  12F4  cmp dx, word ptr es:[bx + 0xa]          
  12F8  jge 0x12fd                              
  12FA  jmp 0x139c                              
L_12FD:
  12FD  jne 0x1308                              
  12FF  cmp ax, word ptr es:[bx + 8]            
  1303  jae 0x1308                              
  1305  jmp 0x139c                              
L_1308:
  1308  les bx, ptr [bp + 6]                    
  130B  push word ptr es:[bx + 6]               
  130F  push word ptr es:[bx + 4]               
  1313  lcall 0, 0xffff                         ; cList::Count
  1318  add sp, 4                               
  131B  mov word ptr [bp - 4], ax               
  131E  mov word ptr [bp - 6], 0                
  1323  jmp 0x137e                              
L_1325:
  1325  push word ptr [bp - 6]                  
  1328  les bx, ptr [bp + 6]                    
  132B  push word ptr es:[bx + 6]               
  132F  push word ptr es:[bx + 4]               
  1333  les bx, ptr es:[bx + 4]                 
  1337  mov bx, word ptr es:[bx + 2]            
  133B  lcall [bx + 0xc]                        
  133E  add sp, 6                               
  1341  mov word ptr [bp - 0xa], dx             
  1344  mov word ptr [bp - 0xc], ax             
  1347  push dx                                 
  1348  push ax                                 
  1349  lcall 0, 0xffff                         ; cColorCycleInfo::Advance
  134E  add sp, 4                               
  1351  or ax, ax                               
  1353  je 0x137b                               
  1355  mov word ptr [bp - 8], 1                
  135A  mov ax, word ptr [bp + 0xa]             
  135D  or ax, word ptr [bp + 0xc]              
  1360  je 0x137b                               
  1362  les bx, ptr [bp - 0xc]                  
  1365  push word ptr es:[bx + 6]               
  1369  push word ptr es:[bx + 4]               
  136D  push word ptr [bp + 0xc]                
  1370  push word ptr [bp + 0xa]                
  1373  lcall 0, 0xffff                         ; cColorTable::RotateBandByOne
  1378  add sp, 8                               
L_137B:
  137B  inc word ptr [bp - 6]                   
L_137E:
  137E  mov ax, word ptr [bp - 6]               
  1381  cmp ax, word ptr [bp - 4]               
  1384  jl 0x1325                               
  1386  lcall 0, 0xffff                         ; EngineTick
  138B  add ax, 1                               
  138E  adc dx, 0                               
  1391  les bx, ptr [bp + 6]                    
  1394  mov word ptr es:[bx + 0xa], dx          
  1398  mov word ptr es:[bx + 8], ax            
L_139C:
  139C  les bx, ptr [bp + 6]                    
  139F  mov ax, word ptr es:[bx + 0xc]          
  13A3  or ax, word ptr es:[bx + 0xe]           
  13A7  je 0x13b5                               
  13A9  push word ptr [bp + 8]                  
  13AC  push bx                                 
  13AD  lcall 0, 0xffff                         ; cColorCycleList::StepInstall
  13B2  add sp, 4                               
L_13B5:
  13B5  mov ax, word ptr [bp - 8]               
  13B8  pop di                                  
  13B9  pop si                                  
  13BA  lea sp, [bp - 2]                        
  13BD  pop ds                                  
  13BE  pop bp                                  
  13BF  dec bp                                  
  13C0  retf                                    

;--- cColorCycleList::ApplyTo (seg22:13C1) ------------------------------
  13C1  mov ax, ss                              
  13C3  nop                                     
  13C4  inc bp                                  
  13C5  push bp                                 
  13C6  mov bp, sp                              
  13C8  push ds                                 
  13C9  mov ds, ax                              
  13CB  sub sp, 0xa                             
  13CE  push si                                 
  13CF  push di                                 
  13D0  lcall 0, 0xffff                         ; EngineTick
  13D5  les bx, ptr [bp + 6]                    
  13D8  cmp dx, word ptr es:[bx + 0xa]          
  13DC  jl 0x13eb                               
  13DE  jne 0x13e6                              
  13E0  cmp ax, word ptr es:[bx + 8]            
  13E4  jb 0x13eb                               
L_13E6:
  13E6  mov ax, 1                               
  13E9  jmp 0x13ed                              
L_13EB:
  13EB  xor ax, ax                              
L_13ED:
  13ED  mov word ptr [bp - 8], ax               
  13F0  les bx, ptr [bp + 6]                    
  13F3  push word ptr es:[bx + 6]               
  13F7  push word ptr es:[bx + 4]               
  13FB  lcall 0, 0xffff                         ; cList::Count
  1400  add sp, 4                               
  1403  mov word ptr [bp - 4], ax               
  1406  mov word ptr [bp - 6], 0                
  140B  jmp 0x145f                              
L_140D:
  140D  push word ptr [bp - 6]                  
  1410  les bx, ptr [bp + 6]                    
  1413  push word ptr es:[bx + 6]               
  1417  push word ptr es:[bx + 4]               
  141B  les bx, ptr es:[bx + 4]                 
  141F  mov bx, word ptr es:[bx + 2]            
  1423  lcall [bx + 0xc]                        
  1426  add sp, 6                               
  1429  mov word ptr [bp - 0xa], dx             
  142C  mov word ptr [bp - 0xc], ax             
  142F  cmp word ptr [bp - 8], 0                
  1433  je 0x143f                               
  1435  push dx                                 
  1436  push ax                                 
  1437  lcall 0, 0xffff                         ; cColorCycleInfo::Advance
  143C  add sp, 4                               
L_143F:
  143F  les bx, ptr [bp - 0xc]                  
  1442  push word ptr es:[bx + 0xc]             
  1446  push word ptr es:[bx + 6]               
  144A  push word ptr es:[bx + 4]               
  144E  push word ptr [bp + 0xc]                
  1451  push word ptr [bp + 0xa]                
  1454  lcall 0, 0xffff                         ; cColorTable::RotateBand
  1459  add sp, 0xa                             
  145C  inc word ptr [bp - 6]                   
L_145F:
  145F  mov ax, word ptr [bp - 6]               
  1462  cmp ax, word ptr [bp - 4]               
  1465  jl 0x140d                               
  1467  cmp word ptr [bp - 8], 0                
  146B  je 0x1483                               
  146D  lcall 0, 0xffff                         ; EngineTick
  1472  add ax, 1                               
  1475  adc dx, 0                               
  1478  les bx, ptr [bp + 6]                    
  147B  mov word ptr es:[bx + 0xa], dx          
  147F  mov word ptr es:[bx + 8], ax            
L_1483:
  1483  pop di                                  
  1484  pop si                                  
  1485  lea sp, [bp - 2]                        
  1488  pop ds                                  
  1489  pop bp                                  
  148A  dec bp                                  
  148B  retf                                    

;--- sub_22_148C (seg22:148C) ------------------------------
  148C  db 0xff                                 
  148D  inc word ptr [bx + si]                  
  148F  add byte ptr [bx - 0x5e0], al           
  1493  inc word ptr [bx + si]                  
  1495  add byte ptr [bx + si], al              
  1497  add byte ptr [bx + si], al              
  1499  add byte ptr [bx + si], al              
  149B  add byte ptr [bx + si], al              
  149D  add ah, bl                              
  149F  inc word ptr [bx + si]                  
  14A1  add byte ptr [di], al                   
  14A3  add byte ptr [bx + si], al              
  14A5  add bh, bh                              
  14A7  inc word ptr [0x500]                    
  14AB  add byte ptr [bx + si], al              
  14AD  add bh, bh                              ; seg22:148C
  14AF  dec word ptr [si - 0x6f30]              
  14B3  inc bp                                  
  14B4  push bp                                 
  14B5  mov bp, sp                              
  14B7  push ds                                 
  14B8  mov ds, ax                              
  14BA  sub sp, 0x26                            
  14BD  push si                                 
  14BE  push di                                 
  14BF  mov ax, 0xffff                          ; SEG cColorCycleList::Init
  14C2  mov bx, 0xffff                          ; seg22:149A
  14C5  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  14CA  push 0x16                               
  14CC  lcall 0, 0xffff                         ; operator_new
  14D1  pop cx                                  
  14D2  mov word ptr [bp - 4], dx               
  14D5  mov word ptr [bp - 6], ax               
  14D8  or ax, dx                               
  14DA  je 0x1519                               
  14DC  mov word ptr [bp - 0x18], 0xe           
  14E1  les bx, ptr [bp - 6]                    
  14E4  mov word ptr es:[bx + 2], 0x82c9        
  14EA  add word ptr ss:[0x10], 1               
  14F0  adc word ptr ss:[0x12], 0               
  14F6  mov word ptr es:[bx + 2], 0x8a76        
  14FC  add word ptr ss:[0x10], 1               
  1502  adc word ptr ss:[0x12], 0               
  1508  sub word ptr ss:[0x10], 2               
  150E  sbb word ptr ss:[0x12], 0               
  1514  mov word ptr [bp - 0x18], 6             
L_1519:
  1519  mov dx, word ptr [bp - 4]               
  151C  mov ax, word ptr [bp - 6]               
  151F  push dx                                 
  1520  push ax                                 
  1521  lcall 0, 0xffff                         ; ConstructObject
  1526  add sp, 4                               
  1529  push dx                                 
  152A  push ax                                 
  152B  les bx, ptr [bp + 6]                    
  152E  push word ptr es:[bx + 6]               
  1532  push word ptr es:[bx + 4]               
  1536  lcall 0, 0xffff                         ; cList::Add
  153B  add sp, 8                               
  153E  mov word ptr [bp - 0x26], dx            
  1541  mov word ptr [bp - 0x28], ax            
  1544  les bx, ptr [bp - 0x28]                 
  1547  mov ax, word ptr [bp + 0xa]             
  154A  mov word ptr es:[bx + 4], ax            
  154E  mov ax, word ptr [bp + 0xc]             
  1551  mov word ptr es:[bx + 6], ax            
  1555  mov ax, word ptr [bp + 0xe]             
  1558  mov word ptr es:[bx + 8], ax            
  155C  mov ax, word ptr [bp - 0x28]            
  155F  mov bx, word ptr [bp - 0x24]            
  1562  mov word ptr ss:[0x14], bx              
  1567  pop di                                  
  1568  pop si                                  
  1569  lea sp, [bp - 2]                        
  156C  pop ds                                  
  156D  pop bp                                  
  156E  dec bp                                  
  156F  retf                                    

;--- dead_cColorCycleList_RotateBy (seg22:1570) ------------------------------
  1570  mov ax, ss                              
  1572  nop                                     
  1573  inc bp                                  
  1574  push bp                                 
  1575  mov bp, sp                              
  1577  push ds                                 
  1578  mov ds, ax                              
  157A  sub sp, 0x10                            
  157D  push si                                 
  157E  push di                                 
  157F  cmp word ptr [bp + 0xe], 0              
  1583  jne 0x1588                              
  1585  jmp 0x1636                              
L_1588:
  1588  push word ptr [bp + 0xe]                
  158B  lcall 0, 0xffff                         ; IntAbs
  1590  pop cx                                  
  1591  mov word ptr [bp - 8], ax               
  1594  les bx, ptr [bp + 6]                    
  1597  push word ptr es:[bx + 6]               
  159B  push word ptr es:[bx + 4]               
  159F  lcall 0, 0xffff                         ; cList::Count
  15A4  add sp, 4                               
  15A7  mov word ptr [bp - 4], ax               
  15AA  mov word ptr [bp - 6], 0                
  15AF  jmp 0x162b                              
L_15B1:
  15B1  push word ptr [bp - 6]                  
  15B4  les bx, ptr [bp + 6]                    
  15B7  push word ptr es:[bx + 6]               
  15BB  push word ptr es:[bx + 4]               
  15BF  les bx, ptr es:[bx + 4]                 
  15C3  mov bx, word ptr es:[bx + 2]            
  15C7  lcall [bx + 0xc]                        
  15CA  add sp, 6                               
  15CD  mov word ptr [bp - 0x10], dx            
  15D0  mov word ptr [bp - 0x12], ax            
  15D3  or ax, word ptr [bp - 0x10]             
  15D6  je 0x1628                               
  15D8  cmp word ptr [bp + 0xe], 0              
  15DC  jge 0x15f1                              
  15DE  les bx, ptr [bp - 0x12]                 
  15E1  mov ax, word ptr es:[bx + 6]            
  15E5  mov word ptr [bp - 0xc], ax             
  15E8  mov ax, word ptr es:[bx + 4]            
  15EC  mov word ptr [bp - 0xe], ax             
  15EF  jmp 0x1602                              
L_15F1:
  15F1  les bx, ptr [bp - 0x12]                 
  15F4  mov ax, word ptr es:[bx + 6]            
  15F8  mov word ptr [bp - 0xe], ax             
  15FB  mov ax, word ptr es:[bx + 4]            
  15FF  mov word ptr [bp - 0xc], ax             
L_1602:
  1602  mov word ptr [bp - 0xa], 0              
  1607  jmp 0x1620                              
L_1609:
  1609  push word ptr [bp - 0xe]                
  160C  push word ptr [bp - 0xc]                
  160F  push word ptr [bp + 0xc]                
  1612  push word ptr [bp + 0xa]                
  1615  lcall 0, 0xffff                         ; cColorTable::RotateBandByOne
  161A  add sp, 8                               
  161D  inc word ptr [bp - 0xa]                 
L_1620:
  1620  mov ax, word ptr [bp - 0xa]             
  1623  cmp ax, word ptr [bp - 8]               
  1626  jl 0x1609                               
L_1628:
  1628  inc word ptr [bp - 6]                   
L_162B:
  162B  mov ax, word ptr [bp - 6]               
  162E  cmp ax, word ptr [bp - 4]               
  1631  jge 0x1636                              
  1633  jmp 0x15b1                              
L_1636:
  1636  pop di                                  
  1637  pop si                                  
  1638  lea sp, [bp - 2]                        
  163B  pop ds                                  
  163C  pop bp                                  
  163D  dec bp                                  
  163E  retf                                    

;--- dead_cColorCycleList_At (seg22:163F) ------------------------------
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
  164E  les bx, ptr [bp + 6]                    
  1651  push word ptr es:[bx + 6]               
  1655  push word ptr es:[bx + 4]               
  1659  les bx, ptr es:[bx + 4]                 
  165D  mov bx, word ptr es:[bx + 2]            
  1661  lcall [bx + 0xc]                        
  1664  add sp, 6                               
  1667  pop di                                  
  1668  pop si                                  
  1669  pop ds                                  
  166A  pop bp                                  
  166B  dec bp                                  
  166C  retf                                    

;--- dead_cColorCycleList_Count (seg22:166D) ------------------------------
  166D  mov ax, ss                              
  166F  nop                                     
  1670  inc bp                                  
  1671  push bp                                 
  1672  mov bp, sp                              
  1674  push ds                                 
  1675  mov ds, ax                              
  1677  push si                                 
  1678  push di                                 
  1679  les bx, ptr [bp + 6]                    
  167C  push word ptr es:[bx + 6]               
  1680  push word ptr es:[bx + 4]               
  1684  lcall 0, 0xffff                         ; cList::Count
  1689  add sp, 4                               
  168C  pop di                                  
  168D  pop si                                  
  168E  pop ds                                  
  168F  pop bp                                  
  1690  dec bp                                  
  1691  retf                                    

;--- dead_cColorCycleList_IndexOf (seg22:1692) ------------------------------
  1692  mov ax, ss                              
  1694  nop                                     
  1695  inc bp                                  
  1696  push bp                                 
  1697  mov bp, sp                              
  1699  push ds                                 
  169A  mov ds, ax                              
  169C  push si                                 
  169D  push di                                 
  169E  push word ptr [bp + 0xc]                
  16A1  push word ptr [bp + 0xa]                
  16A4  les bx, ptr [bp + 6]                    
  16A7  push word ptr es:[bx + 6]               
  16AB  push word ptr es:[bx + 4]               
  16AF  lcall 0, 0xffff                         ; cList::IndexOf
  16B4  add sp, 8                               
  16B7  pop di                                  
  16B8  pop si                                  
  16B9  pop ds                                  
  16BA  pop bp                                  
  16BB  dec bp                                  
  16BC  retf                                    

;--- dead_cColorCycleList_SaveToStream (seg22:16BD) ------------------------------
  16BD  mov ax, ss                              
  16BF  nop                                     
  16C0  inc bp                                  
  16C1  push bp                                 
  16C2  mov bp, sp                              
  16C4  push ds                                 
  16C5  mov ds, ax                              
  16C7  sub sp, 8                               
  16CA  push si                                 
  16CB  push di                                 
  16CC  push 0                                  
  16CE  push word ptr [bp + 0xc]                
  16D1  push word ptr [bp + 0xa]                
  16D4  lcall 0, 0xffff                         ; cStream::WriteU16
  16D9  add sp, 6                               
  16DC  les bx, ptr [bp + 6]                    
  16DF  push word ptr es:[bx + 6]               
  16E3  push word ptr es:[bx + 4]               
  16E7  lcall 0, 0xffff                         ; cList::Count
  16EC  add sp, 4                               
  16EF  mov word ptr [bp - 4], ax               
  16F2  push ax                                 
  16F3  push word ptr [bp + 0xc]                
  16F6  push word ptr [bp + 0xa]                
  16F9  lcall 0, 0xffff                         ; cStream::WriteU16
  16FE  add sp, 6                               
  1701  mov word ptr [bp - 6], 0                
  1706  jmp 0x176c                              
L_1708:
  1708  push word ptr [bp - 6]                  
  170B  les bx, ptr [bp + 6]                    
  170E  push word ptr es:[bx + 6]               
  1712  push word ptr es:[bx + 4]               
  1716  les bx, ptr es:[bx + 4]                 
  171A  mov bx, word ptr es:[bx + 2]            
  171E  lcall [bx + 0xc]                        
  1721  add sp, 6                               
  1724  mov word ptr [bp - 8], dx               
  1727  mov word ptr [bp - 0xa], ax             
  172A  les bx, ptr [bp - 0xa]                  
  172D  push word ptr es:[bx + 4]               
  1731  push word ptr [bp + 0xc]                
  1734  push word ptr [bp + 0xa]                
  1737  lcall 0, 0xffff                         ; cStream::WriteU16
  173C  add sp, 6                               
  173F  les bx, ptr [bp - 0xa]                  
  1742  push word ptr es:[bx + 6]               
  1746  push word ptr [bp + 0xc]                
  1749  push word ptr [bp + 0xa]                
  174C  lcall 0, 0xffff                         ; cStream::WriteU16
  1751  add sp, 6                               
  1754  les bx, ptr [bp - 0xa]                  
  1757  push word ptr es:[bx + 8]               
  175B  push word ptr [bp + 0xc]                
  175E  push word ptr [bp + 0xa]                
  1761  lcall 0, 0xffff                         ; cStream::WriteU16
  1766  add sp, 6                               
  1769  inc word ptr [bp - 6]                   
L_176C:
  176C  mov ax, word ptr [bp - 6]               
  176F  cmp ax, word ptr [bp - 4]               
  1772  jl 0x1708                               
  1774  pop di                                  
  1775  pop si                                  
  1776  lea sp, [bp - 2]                        
  1779  pop ds                                  
  177A  pop bp                                  
  177B  dec bp                                  
  177C  retf                                    

;--- sub_22_177D (seg22:177D) ------------------------------
  177D  db 0xff                                 
  177E  inc word ptr [bx + si]                  
  1780  add byte ptr [bx - 0x5e0], al           
  1784  inc word ptr [bx + si]                  
  1786  add byte ptr [bx + si], al              
  1788  add byte ptr [bx + si], al              
  178A  add byte ptr [bx + si], al              
  178C  add byte ptr [bx + si], al              
  178E  add ah, bl                              
  1790  inc word ptr [bx + si]                  
  1792  add byte ptr [di], al                   
  1794  add byte ptr [bx + si], al              
  1796  add bh, bh                              
  1798  inc word ptr [0x500]                    
  179C  add byte ptr [bx + si], al              
  179E  add bh, bh                              ; seg22:177D
  17A0  dec word ptr [si - 0x6f30]              
  17A4  inc bp                                  
  17A5  push bp                                 
  17A6  mov bp, sp                              
  17A8  push ds                                 
  17A9  mov ds, ax                              
  17AB  sub sp, 0x2a                            
  17AE  push si                                 
  17AF  push di                                 
  17B0  mov ax, 0xffff                          ; SEG cColorCycleList::Init
  17B3  mov bx, 0xffff                          ; seg22:178B
  17B6  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  17BB  les bx, ptr [bp + 6]                    
  17BE  push word ptr es:[bx + 6]               
  17C2  push word ptr es:[bx + 4]               
  17C6  lcall 0, 0xffff                         ; cList::Clear
  17CB  add sp, 4                               
  17CE  push word ptr [bp + 0xc]                
  17D1  push word ptr [bp + 0xa]                
  17D4  lcall 0, 0xffff                         ; cStream::ReadU16
  17D9  add sp, 4                               
  17DC  push word ptr [bp + 0xc]                
  17DF  push word ptr [bp + 0xa]                
  17E2  lcall 0, 0xffff                         ; cStream::ReadU16
  17E7  add sp, 4                               
  17EA  mov word ptr [bp - 0x26], ax            
  17ED  mov word ptr [bp - 0x28], 0             
  17F2  jmp 0x18b1                              
L_17F5:
  17F5  push 0x16                               
  17F7  lcall 0, 0xffff                         ; operator_new
  17FC  pop cx                                  
  17FD  mov word ptr [bp - 4], dx               
  1800  mov word ptr [bp - 6], ax               
  1803  or ax, dx                               
  1805  je 0x1844                               
  1807  mov word ptr [bp - 0x18], 0xe           
  180C  les bx, ptr [bp - 6]                    
  180F  mov word ptr es:[bx + 2], 0x82c9        
  1815  add word ptr ss:[0x10], 1               
  181B  adc word ptr ss:[0x12], 0               
  1821  mov word ptr es:[bx + 2], 0x8a76        
  1827  add word ptr ss:[0x10], 1               
  182D  adc word ptr ss:[0x12], 0               
  1833  sub word ptr ss:[0x10], 2               
  1839  sbb word ptr ss:[0x12], 0               
  183F  mov word ptr [bp - 0x18], 6             
L_1844:
  1844  mov dx, word ptr [bp - 4]               
  1847  mov ax, word ptr [bp - 6]               
  184A  push dx                                 
  184B  push ax                                 
  184C  lcall 0, 0xffff                         ; ConstructObject
  1851  add sp, 4                               
  1854  push dx                                 
  1855  push ax                                 
  1856  les bx, ptr [bp + 6]                    
  1859  push word ptr es:[bx + 6]               
  185D  push word ptr es:[bx + 4]               
  1861  lcall 0, 0xffff                         ; cList::Add
  1866  add sp, 8                               
  1869  mov word ptr [bp - 0x2a], dx            
  186C  mov word ptr [bp - 0x2c], ax            
  186F  push word ptr [bp + 0xc]                
  1872  push word ptr [bp + 0xa]                
  1875  lcall 0, 0xffff                         ; cStream::ReadU16
  187A  add sp, 4                               
  187D  les bx, ptr [bp - 0x2c]                 
  1880  mov word ptr es:[bx + 4], ax            
  1884  push word ptr [bp + 0xc]                
  1887  push word ptr [bp + 0xa]                
  188A  lcall 0, 0xffff                         ; cStream::ReadU16
  188F  add sp, 4                               
  1892  les bx, ptr [bp - 0x2c]                 
  1895  mov word ptr es:[bx + 6], ax            
  1899  push word ptr [bp + 0xc]                
  189C  push word ptr [bp + 0xa]                
  189F  lcall 0, 0xffff                         ; cStream::ReadU16
  18A4  add sp, 4                               
  18A7  les bx, ptr [bp - 0x2c]                 
  18AA  mov word ptr es:[bx + 8], ax            
  18AE  inc word ptr [bp - 0x28]                
L_18B1:
  18B1  mov ax, word ptr [bp - 0x28]            
  18B4  cmp ax, word ptr [bp - 0x26]            
  18B7  jge 0x18bc                              
  18B9  jmp 0x17f5                              
L_18BC:
  18BC  mov ax, word ptr [bp - 0x24]            
  18BF  mov word ptr ss:[0x14], ax              
  18C3  pop di                                  
  18C4  pop si                                  
  18C5  lea sp, [bp - 2]                        
  18C8  pop ds                                  
  18C9  pop bp                                  
  18CA  dec bp                                  
  18CB  retf                                    

;--- cColorCycleList::Install (seg22:18CC) ------------------------------
  18CC  mov ax, ss                              
  18CE  nop                                     
  18CF  inc bp                                  
  18D0  push bp                                 
  18D1  mov bp, sp                              
  18D3  push ds                                 
  18D4  mov ds, ax                              
  18D6  sub sp, 0x1e                            
  18D9  push si                                 
  18DA  push di                                 
  18DB  les bx, ptr [bp + 6]                    
  18DE  mov ax, word ptr es:[bx + 0xc]          
  18E2  or ax, word ptr es:[bx + 0xe]           
  18E6  je 0x1907                               
  18E8  push word ptr es:[bx + 0xe]             
  18EC  push word ptr es:[bx + 0xc]             
  18F0  lcall 0, 0xffff                         ; operator_delete_far
  18F5  add sp, 4                               
  18F8  les bx, ptr [bp + 6]                    
  18FB  mov word ptr es:[bx + 0xe], 0           
  1901  mov word ptr es:[bx + 0xc], 0           
L_1907:
  1907  push ss                                 
  1908  lea ax, [bp - 0x20]                     
  190B  push ax                                 
  190C  lcall 0, 0xffff                         ; PushErrorFrame
  1911  add sp, 4                               
  1914  push ss                                 
  1915  lea ax, [bp - 0x1e]                     
  1918  push ax                                 
  1919  lcall 0, 0xffff                         ; rtl_setjmp
  191E  or ax, ax                               
  1920  jne 0x195d                              
  1922  les bx, ptr [bp + 6]                    
  1925  mov dx, word ptr [bp + 0xc]             
  1928  mov ax, word ptr [bp + 0xa]             
  192B  mov word ptr es:[bx + 0xe], dx          
  192F  mov word ptr es:[bx + 0xc], ax          
  1933  mov word ptr es:[bx + 0x10], 0          
  1939  push word ptr es:[bx + 6]               
  193D  push word ptr es:[bx + 4]               
  1941  lcall 0, 0xffff                         ; cList::Count
  1946  add sp, 4                               
  1949  les bx, ptr [bp + 6]                    
  194C  mov word ptr es:[bx + 0x12], ax         
  1950  mov word ptr es:[bx + 0x14], 0          
  1956  lcall 0, 0xffff                         ; PopErrorFrame
  195B  jmp 0x19a1                              
L_195D:
  195D  mov ax, word ptr [bp + 0xa]             
  1960  or ax, word ptr [bp + 0xc]              
  1963  je 0x1973                               
  1965  push word ptr [bp + 0xc]                
  1968  push word ptr [bp + 0xa]                
  196B  lcall 0, 0xffff                         ; operator_delete_far
  1970  add sp, 4                               
L_1973:
  1973  les bx, ptr [bp + 6]                    
  1976  mov word ptr es:[bx + 0xe], 0           
  197C  mov word ptr es:[bx + 0xc], 0           
  1982  cmp byte ptr [bp - 0x1f], 0             
  1986  je 0x19a1                               
  1988  lcall 0, 0xffff                         ; PopErrorFrame
  198D  push word ptr [0x9860]                  
  1991  push word ptr [0x985e]                  
  1995  push word ptr [0x985c]                  
  1999  lcall 0, 0xffff                         ; rtl_throw_helper
  199E  add sp, 6                               
L_19A1:
  19A1  pop di                                  
  19A2  pop si                                  
  19A3  lea sp, [bp - 2]                        
  19A6  pop ds                                  
  19A7  pop bp                                  
  19A8  dec bp                                  
  19A9  retf                                    

;--- sub_22_19AA (seg22:19AA) ------------------------------
  19AA  db 0xff                                 
  19AB  inc word ptr [bx + si]                  
  19AD  add byte ptr [bx - 0x5e0], al           
  19B1  inc word ptr [bx + si]                  
  19B3  add byte ptr [bx + si], al              
  19B5  add byte ptr [bx + si], al              
  19B7  add byte ptr [bx + si], al              
  19B9  add byte ptr [bx + si], al              
  19BB  add ah, bl                              
  19BD  inc word ptr [bx + si]                  
  19BF  add byte ptr [di], al                   
  19C1  add byte ptr [bx + si], al              
  19C3  add bh, bh                              
  19C5  inc word ptr [0x500]                    
  19C9  add byte ptr [bx + si], al              
  19CB  add bh, bh                              ; seg22:19AA
  19CD  dec word ptr [si - 0x6f30]              
  19D1  inc bp                                  
  19D2  push bp                                 
  19D3  mov bp, sp                              
  19D5  push ds                                 
  19D6  mov ds, ax                              
  19D8  sub sp, 0x52                            ; " C++ - Copyright 1994 Borland Intl."
  19DB  push si                                 
  19DC  push di                                 
  19DD  mov ax, 0xffff                          ; SEG cColorCycleList::Init
  19E0  mov bx, 0xffff                          ; seg22:19B8
  19E3  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  19E8  mov word ptr [bp - 0x26], 0             
  19ED  mov word ptr [bp - 0x28], 0             
  19F2  push ss                                 
  19F3  lea ax, [bp - 0x54]                     ; "++ - Copyright 1994 Borland Intl."
  19F6  push ax                                 
  19F7  lcall 0, 0xffff                         ; PushErrorFrame
  19FC  add sp, 4                               
  19FF  push ss                                 
  1A00  lea ax, [bp - 0x52]                     ; " C++ - Copyright 1994 Borland Intl."
  1A03  push ax                                 
  1A04  lcall 0, 0xffff                         ; rtl_setjmp
  1A09  or ax, ax                               
  1A0B  je 0x1a10                               
  1A0D  jmp 0x1d18                              
L_1A10:
  1A10  les bx, ptr [bp + 6]                    
  1A13  cmp word ptr es:[bx + 0x14], 0          
  1A18  je 0x1a1d                               
  1A1A  jmp 0x1add                              
L_1A1D:
  1A1D  mov ax, word ptr es:[bx + 0x10]         
  1A21  cmp ax, word ptr es:[bx + 0x12]         
  1A25  jl 0x1a2e                               
  1A27  inc word ptr es:[bx + 0x14]             
  1A2B  jmp 0x1d11                              
L_1A2E:
  1A2E  les bx, ptr [bp + 6]                    
  1A31  push word ptr es:[bx + 0x10]            
  1A35  push word ptr es:[bx + 6]               
  1A39  push word ptr es:[bx + 4]               
  1A3D  les bx, ptr es:[bx + 4]                 
  1A41  mov bx, word ptr es:[bx + 2]            
  1A45  lcall [bx + 0xc]                        
  1A48  add sp, 6                               
  1A4B  mov word ptr [bp - 0x2a], dx            
  1A4E  mov word ptr [bp - 0x2c], ax            
  1A51  mov word ptr [bp - 0x34], 0             
  1A56  les bx, ptr [bp + 6]                    
  1A59  les bx, ptr es:[bx + 0xc]               
  1A5D  push word ptr es:[bx + 6]               
  1A61  push word ptr es:[bx + 4]               
  1A65  lcall 0, 0xffff                         ; cList::Count
  1A6A  add sp, 4                               
  1A6D  mov word ptr [bp - 0x36], ax            
  1A70  mov word ptr [bp - 0x32], 0             
  1A75  jmp 0x1abb                              
L_1A77:
  1A77  push word ptr [bp - 0x32]               
  1A7A  les bx, ptr [bp + 6]                    
  1A7D  les bx, ptr es:[bx + 0xc]               
  1A81  push word ptr es:[bx + 6]               
  1A85  push word ptr es:[bx + 4]               
  1A89  les bx, ptr es:[bx + 4]                 
  1A8D  mov bx, word ptr es:[bx + 2]            
  1A91  lcall [bx + 0xc]                        
  1A94  add sp, 6                               
  1A97  mov word ptr [bp - 0x2e], dx            
  1A9A  mov word ptr [bp - 0x30], ax            
  1A9D  push dx                                 
  1A9E  push ax                                 
  1A9F  push word ptr [bp - 0x2a]               
  1AA2  push word ptr [bp - 0x2c]               
  1AA5  lcall 0, 0xffff                         ; cColorCycleInfo::SameBand
  1AAA  add sp, 8                               
  1AAD  or ax, ax                               
  1AAF  je 0x1ab8                               
  1AB1  mov word ptr [bp - 0x34], 1             
  1AB6  jmp 0x1ac3                              
L_1AB8:
  1AB8  inc word ptr [bp - 0x32]                
L_1ABB:
  1ABB  mov ax, word ptr [bp - 0x32]            
  1ABE  cmp ax, word ptr [bp - 0x36]            
  1AC1  jl 0x1a77                               
L_1AC3:
  1AC3  cmp word ptr [bp - 0x34], 0             
  1AC7  je 0x1acc                               
  1AC9  jmp 0x1d0a                              
L_1ACC:
  1ACC  push word ptr [bp - 0x2a]               
  1ACF  push word ptr [bp - 0x2c]               
  1AD2  lcall 0, 0xffff                         ; cColorCycleInfo::WatchForWrap
  1AD7  add sp, 4                               
  1ADA  jmp 0x1d0a                              
L_1ADD:
  1ADD  les bx, ptr [bp + 6]                    
  1AE0  cmp word ptr es:[bx + 0x14], 1          
  1AE5  je 0x1aea                               
  1AE7  jmp 0x1b9c                              
L_1AEA:
  1AEA  mov word ptr [bp - 0x34], 0             
  1AEF  push word ptr es:[bx + 6]               
  1AF3  push word ptr es:[bx + 4]               
  1AF7  lcall 0, 0xffff                         ; cList::Count
  1AFC  add sp, 4                               
  1AFF  mov word ptr [bp - 0x36], ax            
  1B02  mov word ptr [bp - 0x32], 0             
  1B07  jmp 0x1b60                              
L_1B09:
  1B09  push word ptr [bp - 0x32]               
  1B0C  les bx, ptr [bp + 6]                    
  1B0F  push word ptr es:[bx + 6]               
  1B13  push word ptr es:[bx + 4]               
  1B17  les bx, ptr es:[bx + 4]                 
  1B1B  mov bx, word ptr es:[bx + 2]            
  1B1F  lcall [bx + 0xc]                        
  1B22  add sp, 6                               
  1B25  mov word ptr [bp - 0x2a], dx            
  1B28  mov word ptr [bp - 0x2c], ax            
  1B2B  les bx, ptr [bp - 0x2c]                 
  1B2E  cmp word ptr es:[bx + 0xe], 0           
  1B33  je 0x1b5d                               
  1B35  mov word ptr [bp - 0x34], 1             
  1B3A  cmp word ptr es:[bx + 0x10], 0          
  1B3F  je 0x1b5d                               
  1B41  push word ptr [bp - 0x32]               
  1B44  les bx, ptr [bp + 6]                    
  1B47  push word ptr es:[bx + 6]               
  1B4B  push word ptr es:[bx + 4]               
  1B4F  lcall 0, 0xffff                         ; cList::RemoveAt
  1B54  add sp, 6                               
  1B57  dec word ptr [bp - 0x32]                
  1B5A  dec word ptr [bp - 0x36]                
L_1B5D:
  1B5D  inc word ptr [bp - 0x32]                
L_1B60:
  1B60  mov ax, word ptr [bp - 0x32]            
  1B63  cmp ax, word ptr [bp - 0x36]            
  1B66  jl 0x1b09                               
  1B68  cmp word ptr [bp - 0x34], 0             
  1B6C  je 0x1b71                               
  1B6E  jmp 0x1d11                              
L_1B71:
  1B71  les bx, ptr [bp + 6]                    
  1B74  inc word ptr es:[bx + 0x14]             
  1B78  mov word ptr es:[bx + 0x10], 0          
  1B7E  les bx, ptr es:[bx + 0xc]               
  1B82  push word ptr es:[bx + 6]               
  1B86  push word ptr es:[bx + 4]               
  1B8A  lcall 0, 0xffff                         ; cList::Count
  1B8F  add sp, 4                               
  1B92  les bx, ptr [bp + 6]                    
  1B95  mov word ptr es:[bx + 0x12], ax         
  1B99  jmp 0x1d11                              
L_1B9C:
  1B9C  les bx, ptr [bp + 6]                    
  1B9F  cmp word ptr es:[bx + 0x14], 2          
  1BA4  je 0x1ba9                               
  1BA6  jmp 0x1d11                              
L_1BA9:
  1BA9  mov ax, word ptr es:[bx + 0x10]         
  1BAD  cmp ax, word ptr es:[bx + 0x12]         
  1BB1  jl 0x1be2                               
  1BB3  mov ax, word ptr es:[bx + 0xc]          
  1BB7  or ax, word ptr es:[bx + 0xe]           
  1BBB  jne 0x1bc0                              
  1BBD  jmp 0x1d11                              
L_1BC0:
  1BC0  push word ptr es:[bx + 0xe]             
  1BC4  push word ptr es:[bx + 0xc]             
  1BC8  lcall 0, 0xffff                         ; operator_delete_far
  1BCD  add sp, 4                               
  1BD0  les bx, ptr [bp + 6]                    
  1BD3  mov word ptr es:[bx + 0xe], 0           
  1BD9  mov word ptr es:[bx + 0xc], 0           
  1BDF  jmp 0x1d11                              
L_1BE2:
  1BE2  les bx, ptr [bp + 6]                    
  1BE5  push word ptr es:[bx + 0x10]            
  1BE9  les bx, ptr es:[bx + 0xc]               
  1BED  push word ptr es:[bx + 6]               
  1BF1  push word ptr es:[bx + 4]               
  1BF5  les bx, ptr es:[bx + 4]                 
  1BF9  mov bx, word ptr es:[bx + 2]            
  1BFD  lcall [bx + 0xc]                        
  1C00  add sp, 6                               
  1C03  mov word ptr [bp - 0x2a], dx            
  1C06  mov word ptr [bp - 0x2c], ax            
  1C09  mov word ptr [bp - 0x34], 0             
  1C0E  les bx, ptr [bp + 6]                    
  1C11  push word ptr es:[bx + 6]               
  1C15  push word ptr es:[bx + 4]               
  1C19  lcall 0, 0xffff                         ; cList::Count
  1C1E  add sp, 4                               
  1C21  mov word ptr [bp - 0x36], ax            
  1C24  mov word ptr [bp - 0x32], 0             
  1C29  jmp 0x1c6b                              
L_1C2B:
  1C2B  push word ptr [bp - 0x32]               
  1C2E  les bx, ptr [bp + 6]                    
  1C31  push word ptr es:[bx + 6]               
  1C35  push word ptr es:[bx + 4]               
  1C39  les bx, ptr es:[bx + 4]                 
  1C3D  mov bx, word ptr es:[bx + 2]            
  1C41  lcall [bx + 0xc]                        
  1C44  add sp, 6                               
  1C47  mov word ptr [bp - 0x2e], dx            
  1C4A  mov word ptr [bp - 0x30], ax            
  1C4D  push dx                                 
  1C4E  push ax                                 
  1C4F  push word ptr [bp - 0x2a]               
  1C52  push word ptr [bp - 0x2c]               
  1C55  lcall 0, 0xffff                         ; cColorCycleInfo::SameBand
  1C5A  add sp, 8                               
  1C5D  or ax, ax                               
  1C5F  je 0x1c68                               
  1C61  mov word ptr [bp - 0x34], 1             
  1C66  jmp 0x1c73                              
L_1C68:
  1C68  inc word ptr [bp - 0x32]                
L_1C6B:
  1C6B  mov ax, word ptr [bp - 0x32]            
  1C6E  cmp ax, word ptr [bp - 0x36]            
  1C71  jl 0x1c2b                               
L_1C73:
  1C73  cmp word ptr [bp - 0x34], 0             
  1C77  je 0x1c7c                               
  1C79  jmp 0x1d0a                              
L_1C7C:
  1C7C  push 0x16                               
  1C7E  lcall 0, 0xffff                         ; operator_new
  1C83  pop cx                                  
  1C84  mov word ptr [bp - 4], dx               
  1C87  mov word ptr [bp - 6], ax               
  1C8A  or ax, dx                               
  1C8C  je 0x1ccb                               
  1C8E  mov word ptr [bp - 0x18], 0xe           
  1C93  les bx, ptr [bp - 6]                    
  1C96  mov word ptr es:[bx + 2], 0x82c9        
  1C9C  add word ptr ss:[0x10], 1               
  1CA2  adc word ptr ss:[0x12], 0               
  1CA8  mov word ptr es:[bx + 2], 0x8a76        
  1CAE  add word ptr ss:[0x10], 1               
  1CB4  adc word ptr ss:[0x12], 0               
  1CBA  sub word ptr ss:[0x10], 2               
  1CC0  sbb word ptr ss:[0x12], 0               
  1CC6  mov word ptr [bp - 0x18], 6             
L_1CCB:
  1CCB  mov dx, word ptr [bp - 4]               
  1CCE  mov ax, word ptr [bp - 6]               
  1CD1  push dx                                 
  1CD2  push ax                                 
  1CD3  lcall 0, 0xffff                         ; ConstructObject
  1CD8  add sp, 4                               
  1CDB  mov word ptr [bp - 0x26], dx            
  1CDE  mov word ptr [bp - 0x28], ax            
  1CE1  push dx                                 
  1CE2  push ax                                 
  1CE3  push word ptr [bp - 0x2a]               
  1CE6  push word ptr [bp - 0x2c]               
  1CE9  lcall 0, 0xffff                         ; cColorCycleInfo::CopyBand
  1CEE  add sp, 8                               
  1CF1  push word ptr [bp - 0x26]               
  1CF4  push word ptr [bp - 0x28]               
  1CF7  les bx, ptr [bp + 6]                    
  1CFA  push word ptr es:[bx + 6]               
  1CFE  push word ptr es:[bx + 4]               
  1D02  lcall 0, 0xffff                         ; cList::Append
  1D07  add sp, 8                               
L_1D0A:
  1D0A  les bx, ptr [bp + 6]                    
  1D0D  inc word ptr es:[bx + 0x10]             
L_1D11:
  1D11  lcall 0, 0xffff                         ; PopErrorFrame
  1D16  jmp 0x1d4d                              
L_1D18:
  1D18  mov ax, word ptr [bp - 0x28]            
  1D1B  or ax, word ptr [bp - 0x26]             
  1D1E  je 0x1d2e                               
  1D20  push word ptr [bp - 0x26]               
  1D23  push word ptr [bp - 0x28]               
  1D26  lcall 0, 0xffff                         ; operator_delete_far
  1D2B  add sp, 4                               
L_1D2E:
  1D2E  cmp byte ptr [bp - 0x53], 0             ; "C++ - Copyright 1994 Borland Intl."
  1D32  je 0x1d4d                               
  1D34  lcall 0, 0xffff                         ; PopErrorFrame
  1D39  push word ptr [0x9860]                  
  1D3D  push word ptr [0x985e]                  
  1D41  push word ptr [0x985c]                  
  1D45  lcall 0, 0xffff                         ; rtl_throw_helper
  1D4A  add sp, 6                               
L_1D4D:
  1D4D  mov ax, word ptr [bp - 0x24]            
  1D50  mov word ptr ss:[0x14], ax              
  1D54  pop di                                  
  1D55  pop si                                  
  1D56  lea sp, [bp - 2]                        
  1D59  pop ds                                  
  1D5A  pop bp                                  
  1D5B  dec bp                                  
  1D5C  retf                                    

;--- dead_cColorCycleList_SameBands (seg22:1D5D) ------------------------------
  1D5D  mov ax, ss                              
  1D5F  nop                                     
  1D60  inc bp                                  
  1D61  push bp                                 
  1D62  mov bp, sp                              
  1D64  push ds                                 
  1D65  mov ds, ax                              
  1D67  sub sp, 0x12                            
  1D6A  push si                                 
  1D6B  push di                                 
  1D6C  les bx, ptr [bp + 6]                    
  1D6F  push word ptr es:[bx + 6]               
  1D73  push word ptr es:[bx + 4]               
  1D77  lcall 0, 0xffff                         ; cList::Count
  1D7C  add sp, 4                               
  1D7F  mov word ptr [bp - 6], ax               
  1D82  les bx, ptr [bp + 0xa]                  
  1D85  push word ptr es:[bx + 6]               
  1D89  push word ptr es:[bx + 4]               
  1D8D  lcall 0, 0xffff                         ; cList::Count
  1D92  add sp, 4                               
  1D95  mov word ptr [bp - 8], ax               
  1D98  mov ax, word ptr [bp - 6]               
  1D9B  cmp ax, word ptr [bp - 8]               
  1D9E  je 0x1da3                               
  1DA0  jmp 0x1e27                              
L_1DA3:
  1DA3  mov word ptr [bp - 4], 0                
  1DA8  jmp 0x1e2e                              
L_1DAB:
  1DAB  push word ptr [bp - 4]                  
  1DAE  les bx, ptr [bp + 6]                    
  1DB1  push word ptr es:[bx + 6]               
  1DB5  push word ptr es:[bx + 4]               
  1DB9  les bx, ptr es:[bx + 4]                 
  1DBD  mov bx, word ptr es:[bx + 2]            
  1DC1  lcall [bx + 0xc]                        
  1DC4  add sp, 6                               
  1DC7  mov word ptr [bp - 0xe], dx             
  1DCA  mov word ptr [bp - 0x10], ax            
  1DCD  mov word ptr [bp - 0xc], 0              
  1DD2  mov word ptr [bp - 0xa], 0              
  1DD7  jmp 0x1e19                              
L_1DD9:
  1DD9  push word ptr [bp - 0xa]                
  1DDC  les bx, ptr [bp + 0xa]                  
  1DDF  push word ptr es:[bx + 6]               
  1DE3  push word ptr es:[bx + 4]               
  1DE7  les bx, ptr es:[bx + 4]                 
  1DEB  mov bx, word ptr es:[bx + 2]            
  1DEF  lcall [bx + 0xc]                        
  1DF2  add sp, 6                               
  1DF5  mov word ptr [bp - 0x12], dx            
  1DF8  mov word ptr [bp - 0x14], ax            
  1DFB  push dx                                 
  1DFC  push ax                                 
  1DFD  push word ptr [bp - 0xe]                
  1E00  push word ptr [bp - 0x10]               
  1E03  lcall 0, 0xffff                         ; cColorCycleInfo::SameBand
  1E08  add sp, 8                               
  1E0B  or ax, ax                               
  1E0D  je 0x1e16                               
  1E0F  mov word ptr [bp - 0xc], 1              
  1E14  jmp 0x1e21                              
L_1E16:
  1E16  inc word ptr [bp - 0xa]                 
L_1E19:
  1E19  mov ax, word ptr [bp - 0xa]             
  1E1C  cmp ax, word ptr [bp - 8]               
  1E1F  jl 0x1dd9                               
L_1E21:
  1E21  cmp word ptr [bp - 0xc], 0              
  1E25  jne 0x1e2b                              
L_1E27:
  1E27  xor ax, ax                              
  1E29  jmp 0x1e3c                              
L_1E2B:
  1E2B  inc word ptr [bp - 4]                   
L_1E2E:
  1E2E  mov ax, word ptr [bp - 4]               
  1E31  cmp ax, word ptr [bp - 6]               
  1E34  jge 0x1e39                              
  1E36  jmp 0x1dab                              
L_1E39:
  1E39  mov ax, 1                               
L_1E3C:
  1E3C  pop di                                  
  1E3D  pop si                                  
  1E3E  lea sp, [bp - 2]                        
  1E41  pop ds                                  
  1E42  pop bp                                  
  1E43  dec bp                                  
  1E44  retf                                    

;--- cColorCycleList::FindBandByEndpoint (seg22:1E45) ------------------------------
  1E45  mov ax, ss                              
  1E47  nop                                     
  1E48  inc bp                                  
  1E49  push bp                                 
  1E4A  mov bp, sp                              
  1E4C  push ds                                 
  1E4D  mov ds, ax                              
  1E4F  sub sp, 8                               
  1E52  push si                                 
  1E53  push di                                 
  1E54  les bx, ptr [bp + 6]                    
  1E57  push word ptr es:[bx + 6]               
  1E5B  push word ptr es:[bx + 4]               
  1E5F  lcall 0, 0xffff                         ; cList::Count
  1E64  add sp, 4                               
  1E67  mov word ptr [bp - 4], ax               
  1E6A  mov word ptr [bp - 6], 0                
  1E6F  jmp 0x1eb3                              
L_1E71:
  1E71  push word ptr [bp - 6]                  
  1E74  les bx, ptr [bp + 6]                    
  1E77  push word ptr es:[bx + 6]               
  1E7B  push word ptr es:[bx + 4]               
  1E7F  les bx, ptr es:[bx + 4]                 
  1E83  mov bx, word ptr es:[bx + 2]            
  1E87  lcall [bx + 0xc]                        
  1E8A  add sp, 6                               
  1E8D  mov word ptr [bp - 8], dx               
  1E90  mov word ptr [bp - 0xa], ax             
  1E93  les bx, ptr [bp - 0xa]                  
  1E96  mov ax, word ptr es:[bx + 4]            
  1E9A  cmp ax, word ptr [bp + 0xa]             
  1E9D  je 0x1ea8                               
  1E9F  mov ax, word ptr es:[bx + 6]            
  1EA3  cmp ax, word ptr [bp + 0xa]             
  1EA6  jne 0x1eb0                              
L_1EA8:
  1EA8  mov dx, word ptr [bp - 8]               
  1EAB  mov ax, word ptr [bp - 0xa]             
  1EAE  jmp 0x1ebf                              
L_1EB0:
  1EB0  inc word ptr [bp - 6]                   
L_1EB3:
  1EB3  mov ax, word ptr [bp - 6]               
  1EB6  cmp ax, word ptr [bp - 4]               
  1EB9  jl 0x1e71                               
  1EBB  xor dx, dx                              
  1EBD  xor ax, ax                              
L_1EBF:
  1EBF  pop di                                  
  1EC0  pop si                                  
  1EC1  lea sp, [bp - 2]                        
  1EC4  pop ds                                  
  1EC5  pop bp                                  
  1EC6  dec bp                                  
  1EC7  retf                                    

;--- sub_22_1EC8 (seg22:1EC8) ------------------------------
  1EC8  add al, 0                               
  1ECA  nop                                     
  1ECB  and byte ptr [bp + si], cl              
  1ECD  add bh, bh                              ; seg22:10D6
  1ECF  inc word ptr [bx + si]                  
  1ED1  add byte ptr [bp + di + 0x43], ah       
  1ED4  outsw dx, word ptr [si]                 
  1ED5  insb byte ptr es:[di], dx               
  1ED6  outsw dx, word ptr [si]                 
  1ED7  jb 0x1f1c                               
  1ED9  jns 0x1f3e                              
  1EDB  insb byte ptr es:[di], dx               
  1EDC  dec cx                                  
  1EDE  outsb dx, byte ptr [si]                 
  1EDF  outsd dx, dword ptr [si]                
  1EE1  and byte ptr [bp + si], ch              
  1EE3  add byte ptr [si - 0x6f30], cl          
  1EE7  inc bp                                  
  1EE8  push bp                                 
  1EE9  mov bp, sp                              
  1EEB  push ds                                 
  1EEC  mov ds, ax                              
  1EEE  push si                                 
  1EEF  push di                                 
  1EF0  mov dx, word ptr [bp + 6]               
  1EF3  or dx, dx                               
  1EF5  jge 0x1efe                              
  1EF7  mov ax, dx                              
  1EF9  imul ax, ax, -1                         
  1EFC  jmp 0x1f00                              
L_1EFE:
  1EFE  mov ax, dx                              
L_1F00:
  1F00  pop di                                  
  1F01  pop si                                  
  1F02  pop ds                                  
  1F03  pop bp                                  
  1F04  dec bp                                  
  1F05  retf                                    

;--- cDissolve::Init (seg22:1F06) ------------------------------
  1F06  mov ax, ss                              
  1F08  nop                                     
  1F09  inc bp                                  
  1F0A  push bp                                 
  1F0B  mov bp, sp                              
  1F0D  push ds                                 
  1F0E  mov ds, ax                              
  1F10  push si                                 
  1F11  push di                                 
  1F12  push word ptr [bp + 8]                  
  1F15  push word ptr [bp + 6]                  
  1F18  lcall 0, 0xffff                         ; cObject::vf0_nop
  1F1D  add sp, 4                               
  1F20  pop di                                  
  1F21  pop si                                  
  1F22  pop ds                                  
  1F23  pop bp                                  
  1F24  dec bp                                  
  1F25  retf                                    

;--- cDissolve::Construct (seg22:1F26) ------------------------------
  1F26  mov ax, ss                              
  1F28  nop                                     
  1F29  inc bp                                  
  1F2A  push bp                                 
  1F2B  mov bp, sp                              
  1F2D  push ds                                 
  1F2E  mov ds, ax                              
  1F30  push si                                 
  1F31  push di                                 
  1F32  push word ptr [bp + 8]                  
  1F35  push word ptr [bp + 6]                  
  1F38  lcall 0, 0xffff                         ; cObject::vf1_nop
  1F3D  add sp, 4                               
  1F40  pop di                                  
  1F41  pop si                                  
  1F42  pop ds                                  
  1F43  pop bp                                  
  1F44  dec bp                                  
  1F45  retf                                    

;--- cDissolve::~cDissolve (seg22:1F46) ------------------------------
  1F46  mov ax, ss                              
  1F48  nop                                     
  1F49  inc bp                                  
  1F4A  push bp                                 
  1F4B  mov bp, sp                              
  1F4D  push ds                                 
  1F4E  mov ds, ax                              
  1F50  push si                                 
  1F51  push di                                 
  1F52  sub word ptr ss:[0x10], 1               
  1F58  sbb word ptr ss:[0x12], 0               
  1F5E  mov ax, word ptr [bp + 6]               
  1F61  or ax, word ptr [bp + 8]                
  1F64  je 0x1f91                               
  1F66  les bx, ptr [bp + 6]                    
  1F69  mov word ptr es:[bx + 2], 0x8a4e        
  1F6F  push 0                                  
  1F71  push word ptr [bp + 8]                  
  1F74  push bx                                 
  1F75  lcall 0, 0xffff                         ; cObject::~cObject
  1F7A  add sp, 6                               
  1F7D  test byte ptr [bp + 0xa], 1             
  1F81  je 0x1f91                               
  1F83  push word ptr [bp + 8]                  
  1F86  push word ptr [bp + 6]                  
  1F89  lcall 0, 0xffff                         ; operator_delete
  1F8E  add sp, 4                               
L_1F91:
  1F91  pop di                                  
  1F92  pop si                                  
  1F93  pop ds                                  
  1F94  pop bp                                  
  1F95  dec bp                                  
  1F96  retf                                    

;--- cDissolve::Attach (seg22:1F97) ------------------------------
  1F97  mov ax, ss                              
  1F99  nop                                     
  1F9A  push ds                                 
  1F9B  mov ds, ax                              
  1F9D  push si                                 
  1F9E  push di                                 
  1F9F  pop di                                  
  1FA0  pop si                                  
  1FA1  pop ds                                  
  1FA2  retf                                    

;--- cDissolve::Begin (seg22:1FA3) ------------------------------
  1FA3  mov ax, ss                              
  1FA5  nop                                     
  1FA6  push ds                                 
  1FA7  mov ds, ax                              
  1FA9  push si                                 
  1FAA  push di                                 
  1FAB  pop di                                  
  1FAC  pop si                                  
  1FAD  pop ds                                  
  1FAE  retf                                    

;--- cDissolve::Retarget (seg22:1FAF) ------------------------------
  1FAF  mov ax, ss                              
  1FB1  nop                                     
  1FB2  push ds                                 
  1FB3  mov ds, ax                              
  1FB5  push si                                 
  1FB6  push di                                 
  1FB7  pop di                                  
  1FB8  pop si                                  
  1FB9  pop ds                                  
  1FBA  retf                                    

;--- cDissolve::Step (seg22:1FBB) ------------------------------
  1FBB  mov ax, ss                              
  1FBD  nop                                     
  1FBE  push ds                                 
  1FBF  mov ds, ax                              
  1FC1  push si                                 
  1FC2  push di                                 
  1FC3  mov ax, 1                               
  1FC6  pop di                                  
  1FC7  pop si                                  
  1FC8  pop ds                                  
  1FC9  retf                                    

;--- sub_22_1FCA (seg22:1FCA) ------------------------------
  1FCA  mov ax, ss                              
  1FCC  nop                                     
  1FCD  push ds                                 
  1FCE  mov ds, ax                              
  1FD0  push si                                 
  1FD1  push di                                 
  1FD2  pop di                                  
  1FD3  pop si                                  
  1FD4  pop ds                                  
  1FD5  retf                                    
