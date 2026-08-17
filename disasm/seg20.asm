; ================ SEGMENT 20 (CODE) len=0x180E file=0x29000 ================

;--- cSprite::Init (seg20:0000) ------------------------------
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
  0035  mov word ptr es:[bx + 0x1c], 0          
  003B  pop di                                  
  003C  pop si                                  
  003D  pop ds                                  
  003E  pop bp                                  
  003F  dec bp                                  
  0040  retf                                    

;--- sub_20_0041 (seg20:0041) ------------------------------
  0041  db 0xff                                 
  0042  inc word ptr [bx + si]                  
  0044  add byte ptr [bx - 0x5e0], al           
  0048  inc word ptr [bx + si]                  
  004A  add byte ptr [bx + si], al              
  004C  add byte ptr [bx + si], al              
  004E  add bh, bh                              ; seg3:13C9
  0050  inc word ptr [bx + si]                  
  0052  add byte ptr [bx - 0x9e0], al           
  0056  inc word ptr [bx + si]                  
  0058  add byte ptr [bx + si], al              
  005A  add byte ptr [bx + si], al              
  005C  add byte ptr [bx + si], al              
  005E  add byte ptr [bx + si], al              
  0060  add al, bl                              
  0062  inc word ptr [bx + si]                  
  0064  add byte ptr [di], al                   
  0066  add byte ptr [bx + si], al              
  0068  add bh, bh                              
  006A  inc word ptr [0x500]                    
  006E  add byte ptr [bx + si], al              
  0070  add bh, bh                              ; seg20:0041
  0072  inc word ptr [bx + si]                  
  0074  add byte ptr [di], al                   
  0076  add byte ptr [bx + si], al              
  0078  add bh, bh                              
  007A  call word ptr [0x500]                   
  007E  add byte ptr [bx + si], al              
  0080  add bh, bh                              ; seg20:004F
  0082  dec word ptr [si - 0x6f30]              
  0086  inc bp                                  
  0087  push bp                                 
  0088  mov bp, sp                              
  008A  push ds                                 
  008B  mov ds, ax                              
  008D  sub sp, 0x26                            
  0090  push si                                 
  0091  push di                                 
  0092  mov ax, 0xffff                          ; SEG cSprite::Init
  0095  mov bx, 0xffff                          ; seg20:005D
  0098  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  009D  push word ptr [bp + 8]                  
  00A0  push word ptr [bp + 6]                  
  00A3  lcall 0, 0xffff                         ; cObject::vf1_nop
  00A8  add sp, 4                               
  00AB  push 0x15                               
  00AD  lcall 0, 0xffff                         ; operator_new
  00B2  pop cx                                  
  00B3  mov word ptr [bp - 4], dx               
  00B6  mov word ptr [bp - 6], ax               
  00B9  or ax, dx                               
  00BB  je 0xfa                                 
  00BD  mov word ptr [bp - 0x1c], 0xe           
  00C2  les bx, ptr [bp - 6]                    
  00C5  mov word ptr es:[bx + 2], 0x82c9        
  00CB  add word ptr ss:[0x10], 1               
  00D1  adc word ptr ss:[0x12], 0               
  00D7  mov word ptr es:[bx + 2], 0x82f4        
  00DD  add word ptr ss:[0x10], 1               
  00E3  adc word ptr ss:[0x12], 0               
  00E9  sub word ptr ss:[0x10], 2               
  00EF  sbb word ptr ss:[0x12], 0               
  00F5  mov word ptr [bp - 0x1c], 6             
L_00FA:
  00FA  mov dx, word ptr [bp - 4]               
  00FD  mov ax, word ptr [bp - 6]               
  0100  push dx                                 
  0101  push ax                                 
  0102  lcall 0, 0xffff                         ; ConstructObject
  0107  add sp, 4                               
  010A  les bx, ptr [bp + 6]                    
  010D  mov word ptr es:[bx + 0x16], dx         
  0111  mov word ptr es:[bx + 0x14], ax         
  0115  push 0xc                                
  0117  lcall 0, 0xffff                         ; operator_new
  011C  pop cx                                  
  011D  mov word ptr [bp - 8], dx               
  0120  mov word ptr [bp - 0xa], ax             
  0123  or ax, dx                               
  0125  je 0x164                                
  0127  mov word ptr [bp - 0x1c], 0x1e          
  012C  les bx, ptr [bp - 0xa]                  
  012F  mov word ptr es:[bx + 2], 0x82c9        
  0135  add word ptr ss:[0x10], 1               
  013B  adc word ptr ss:[0x12], 0               
  0141  mov word ptr es:[bx + 2], 0x8308        
  0147  add word ptr ss:[0x10], 1               
  014D  adc word ptr ss:[0x12], 0               
  0153  sub word ptr ss:[0x10], 2               
  0159  sbb word ptr ss:[0x12], 0               
  015F  mov word ptr [bp - 0x1c], 0x16          
L_0164:
  0164  mov dx, word ptr [bp - 8]               
  0167  mov ax, word ptr [bp - 0xa]             
  016A  push dx                                 
  016B  push ax                                 
  016C  lcall 0, 0xffff                         ; ConstructObject
  0171  add sp, 4                               
  0174  les bx, ptr [bp + 6]                    
  0177  mov word ptr es:[bx + 0x1a], dx         
  017B  mov word ptr es:[bx + 0x18], ax         
  017F  mov ax, word ptr [bp - 0x28]            
  0182  mov word ptr ss:[0x14], ax              
  0186  pop di                                  
  0187  pop si                                  
  0188  lea sp, [bp - 2]                        
  018B  pop ds                                  
  018C  pop bp                                  
  018D  dec bp                                  
  018E  retf                                    

;--- cSprite::Destroy (seg20:018F) ------------------------------
  018F  mov ax, ss                              
  0191  nop                                     
  0192  inc bp                                  
  0193  push bp                                 
  0194  mov bp, sp                              
  0196  push ds                                 
  0197  mov ds, ax                              
  0199  push si                                 
  019A  push di                                 
  019B  sub word ptr ss:[0x10], 1               
  01A1  sbb word ptr ss:[0x12], 0               
  01A7  mov ax, word ptr [bp + 6]               
  01AA  or ax, word ptr [bp + 8]                
  01AD  jne 0x1b2                               
  01AF  jmp 0x234                               
L_01B2:
  01B2  les bx, ptr [bp + 6]                    
  01B5  mov word ptr es:[bx + 2], 0x8512        
  01BB  mov ax, word ptr es:[bx + 0x14]         
  01BF  or ax, word ptr es:[bx + 0x16]          
  01C3  je 0x1e4                                
  01C5  push word ptr es:[bx + 0x16]            
  01C9  push word ptr es:[bx + 0x14]            
  01CD  lcall 0, 0xffff                         ; operator_delete_far
  01D2  add sp, 4                               
  01D5  les bx, ptr [bp + 6]                    
  01D8  mov word ptr es:[bx + 0x16], 0          
  01DE  mov word ptr es:[bx + 0x14], 0          
L_01E4:
  01E4  les bx, ptr [bp + 6]                    
  01E7  mov ax, word ptr es:[bx + 0x18]         
  01EB  or ax, word ptr es:[bx + 0x1a]          
  01EF  je 0x210                                
  01F1  push word ptr es:[bx + 0x1a]            
  01F5  push word ptr es:[bx + 0x18]            
  01F9  lcall 0, 0xffff                         ; operator_delete_far
  01FE  add sp, 4                               
  0201  les bx, ptr [bp + 6]                    
  0204  mov word ptr es:[bx + 0x1a], 0          
  020A  mov word ptr es:[bx + 0x18], 0          
L_0210:
  0210  push 0                                  
  0212  push word ptr [bp + 8]                  
  0215  push word ptr [bp + 6]                  
  0218  lcall 0, 0xffff                         ; cGraphic::vf2
  021D  add sp, 6                               
  0220  test byte ptr [bp + 0xa], 1             
  0224  je 0x234                                
  0226  push word ptr [bp + 8]                  
  0229  push word ptr [bp + 6]                  
  022C  lcall 0, 0xffff                         ; operator_delete
  0231  add sp, 4                               
L_0234:
  0234  pop di                                  
  0235  pop si                                  
  0236  pop ds                                  
  0237  pop bp                                  
  0238  dec bp                                  
  0239  retf                                    

;--- cSStar::Init (seg20:023A) ------------------------------
  023A  mov ax, ss                              
  023C  nop                                     
  023D  inc bp                                  
  023E  push bp                                 
  023F  mov bp, sp                              
  0241  push ds                                 
  0242  mov ds, ax                              
  0244  push si                                 
  0245  push di                                 
  0246  push word ptr [bp + 8]                  
  0249  push word ptr [bp + 6]                  
  024C  lcall 0, 0xffff                         ; cCycOver::Init
  0251  add sp, 4                               
  0254  les bx, ptr [bp + 6]                    
  0257  mov word ptr es:[bx + 0x32], 0          
  025D  mov word ptr es:[bx + 0x34], 0          
  0263  mov word ptr es:[bx + 0x3e], 0          
  0269  mov word ptr es:[bx + 0x1e], 0          
  026F  mov word ptr es:[bx + 0x1c], 0          
  0275  pop di                                  
  0276  pop si                                  
  0277  pop ds                                  
  0278  pop bp                                  
  0279  dec bp                                  
  027A  retf                                    

;--- cSStar::Spawn (seg20:027B) ------------------------------
  027B  mov ax, ss                              
  027D  nop                                     
  027E  inc bp                                  
  027F  push bp                                 
  0280  mov bp, sp                              
  0282  push ds                                 
  0283  mov ds, ax                              
  0285  push si                                 
  0286  push di                                 
  0287  les bx, ptr [bp + 6]                    
  028A  mov ax, word ptr [bp + 0xa]             
  028D  mov word ptr es:[bx + 0x24], ax         
  0291  mov ax, word ptr [bp + 0xc]             
  0294  mov word ptr es:[bx + 0x2e], ax         
  0298  mov ax, word ptr [bp + 0xe]             
  029B  mov word ptr es:[bx + 0x30], ax         
  029F  mov ax, word ptr [bp + 0x10]            
  02A2  mov word ptr es:[bx + 0x26], ax         
  02A6  les bx, ptr es:[bx + 0xc]               
  02AA  cmp word ptr es:[bx + 0xc], 0           
  02AF  jl 0x2e2                                
  02B1  jg 0x2ba                                
  02B3  cmp word ptr es:[bx + 0xa], 0           
  02B8  jbe 0x2e2                               
L_02BA:
  02BA  les bx, ptr [bp + 6]                    
  02BD  les bx, ptr es:[bx + 0xc]               
  02C1  mov dx, word ptr es:[bx + 6]            
  02C5  mov ax, word ptr es:[bx + 4]            
  02C9  add ax, word ptr es:[bx + 0xa]          
  02CD  adc dx, word ptr es:[bx + 0xc]          
  02D1  les bx, ptr [bp + 6]                    
  02D4  mov word ptr es:[bx + 0x38], dx         
  02D8  mov word ptr es:[bx + 0x36], ax         
  02DC  mov word ptr es:[bx + 0x34], 1          
L_02E2:
  02E2  push word ptr [bp + 8]                  
  02E5  push word ptr [bp + 6]                  
  02E8  les bx, ptr [bp + 6]                    
  02EB  mov bx, word ptr es:[bx + 2]            
  02EF  lcall [bx + 0x10]                       
  02F2  add sp, 4                               
  02F5  pop di                                  
  02F6  pop si                                  
  02F7  pop ds                                  
  02F8  pop bp                                  
  02F9  dec bp                                  
  02FA  retf                                    

;--- cSStar::Load (seg20:02FB) ------------------------------
  02FB  mov ax, ss                              
  02FD  nop                                     
  02FE  inc bp                                  
  02FF  push bp                                 
  0300  mov bp, sp                              
  0302  push ds                                 
  0303  mov ds, ax                              
  0305  sub sp, 0x28                            
  0308  push si                                 
  0309  push di                                 
  030A  mov word ptr [bp - 4], 0                
  030F  mov word ptr [bp - 6], 0                
  0314  push ss                                 
  0315  lea ax, [bp - 0x2a]                     
  0318  push ax                                 
  0319  lcall 0, 0xffff                         ; PushErrorFrame
  031E  add sp, 4                               
  0321  push ss                                 
  0322  lea ax, [bp - 0x28]                     
  0325  push ax                                 
  0326  lcall 0, 0xffff                         ; rtl_setjmp
  032B  or ax, ax                               
  032D  je 0x332                                
  032F  jmp 0x572                               
L_0332:
  0332  les bx, ptr [bp + 6]                    
  0335  mov ax, word ptr es:[bx + 0x28]         
  0339  or ax, word ptr es:[bx + 0x2a]          
  033D  je 0x35e                                
  033F  push word ptr es:[bx + 0x2a]            
  0343  push word ptr es:[bx + 0x28]            
  0347  lcall 0, 0xffff                         ; operator_delete_far
  034C  add sp, 4                               
  034F  les bx, ptr [bp + 6]                    
  0352  mov word ptr es:[bx + 0x2a], 0          
  0358  mov word ptr es:[bx + 0x28], 0          
L_035E:
  035E  les bx, ptr [bp + 6]                    
  0361  cmp word ptr es:[bx + 0x34], 0          
  0366  jne 0x36b                               
  0368  jmp 0x407                               
L_036B:
  036B  mov ax, word ptr es:[bx + 0x2e]         
  036F  dec ax                                  
  0370  cdq                                     
  0371  push dx                                 
  0372  push ax                                 
  0373  les bx, ptr es:[bx + 0xc]               
  0377  push word ptr es:[bx + 0xc]             
  037B  push word ptr es:[bx + 0xa]             
  037F  lcall 0, 0xffff                         ; rtl_ldiv
  0384  mov word ptr [bp - 0xc], ax             
  0387  les bx, ptr [bp + 6]                    
  038A  les bx, ptr es:[bx + 8]                 
  038E  push word ptr es:[bx + 0x26]            
  0392  push word ptr es:[bx + 0x24]            
  0396  lcall 0, 0xffff                         ; SceneTimeOfMonth
  039B  add sp, 4                               
  039E  mov word ptr [bp - 8], dx               
  03A1  mov word ptr [bp - 0xa], ax             
  03A4  les bx, ptr [bp + 6]                    
  03A7  les bx, ptr es:[bx + 0xc]               
  03AB  mov dx, word ptr es:[bx + 6]            
  03AF  mov ax, word ptr es:[bx + 4]            
  03B3  les bx, ptr [bp + 6]                    
  03B6  mov word ptr es:[bx + 0x3c], dx         
  03BA  mov word ptr es:[bx + 0x3a], ax         
  03BE  xor cx, cx                              
  03C0  jmp 0x3e9                               
L_03C2:
  03C2  les bx, ptr [bp + 6]                    
  03C5  mov dx, word ptr es:[bx + 0x3c]         
  03C9  mov ax, word ptr es:[bx + 0x3a]         
  03CD  cmp dx, word ptr [bp - 8]               
  03D0  jl 0x3d9                                
  03D2  jne 0x3f2                               
  03D4  cmp ax, word ptr [bp - 0xa]             
  03D7  jae 0x3f2                               
L_03D9:
  03D9  mov ax, word ptr [bp - 0xc]             
  03DC  cdq                                     
  03DD  les bx, ptr [bp + 6]                    
  03E0  add word ptr es:[bx + 0x3a], ax         
  03E4  adc word ptr es:[bx + 0x3c], dx         
  03E8  inc cx                                  
L_03E9:
  03E9  les bx, ptr [bp + 6]                    
  03EC  cmp word ptr es:[bx + 0x2e], cx         
  03F0  jg 0x3c2                                
L_03F2:
  03F2  les bx, ptr [bp + 6]                    
  03F5  push word ptr es:[bx + 0x16]            
  03F9  push word ptr es:[bx + 0x14]            
  03FD  mov ax, word ptr es:[bx + 0x24]         
  0401  add ax, word ptr es:[bx + 0x32]         
  0405  jmp 0x423                               
L_0407:
  0407  les bx, ptr [bp + 6]                    
  040A  push word ptr es:[bx + 0x16]            
  040E  push word ptr es:[bx + 0x14]            
  0412  push word ptr es:[bx + 0x2e]            
  0416  lcall 0, 0xffff                         ; RandomBelow
  041B  pop cx                                  
  041C  les bx, ptr [bp + 6]                    
  041F  add ax, word ptr es:[bx + 0x24]         
L_0423:
  0423  push ax                                 
  0424  les bx, ptr [bp + 6]                    
  0427  push word ptr es:[bx + 6]               
  042B  push word ptr es:[bx + 4]               
  042F  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0434  add sp, 0xa                             
  0437  les bx, ptr [bp + 6]                    
  043A  push word ptr es:[bx + 0x16]            
  043E  push word ptr es:[bx + 0x14]            
  0442  lcall 0, 0xffff                         ; BuildMask
  0447  add sp, 4                               
  044A  les bx, ptr [bp + 6]                    
  044D  mov word ptr es:[bx + 0x2a], dx         
  0451  mov word ptr es:[bx + 0x28], ax         
  0455  push word ptr es:[bx + 0x30]            
  0459  push word ptr es:[bx + 6]               
  045D  push word ptr es:[bx + 4]               
  0461  lcall 0, 0xffff                         ; cArtFile::LoadRandomPoint
  0466  add sp, 6                               
  0469  mov word ptr [bp - 4], dx               
  046C  mov word ptr [bp - 6], ax               
  046F  les bx, ptr [bp + 6]                    
  0472  push word ptr es:[bx + 0x22]            
  0476  push word ptr es:[bx + 0x20]            
  047A  push word ptr es:[bx + 0x16]            
  047E  push word ptr es:[bx + 0x14]            
  0482  lcall 0, 0xffff                         ; cImage::Rect
  0487  add sp, 4                               
  048A  push dx                                 
  048B  push ax                                 
  048C  lcall 0, 0xffff                         ; cRect::Copy
  0491  add sp, 8                               
  0494  les bx, ptr [bp + 6]                    
  0497  push word ptr es:[bx + 0x22]            
  049B  push word ptr es:[bx + 0x20]            
  049F  push word ptr [bp - 4]                  
  04A2  push word ptr [bp - 6]                  
  04A5  lcall 0, 0xffff                         ; cRect::CentreOnPoint
  04AA  add sp, 8                               
  04AD  les bx, ptr [bp + 6]                    
  04B0  push word ptr es:[bx + 0x22]            
  04B4  push word ptr es:[bx + 0x20]            
  04B8  les bx, ptr es:[bx + 8]                 
  04BC  push word ptr es:[bx + 0x18]            
  04C0  push word ptr es:[bx + 0x16]            
  04C4  lcall 0, 0xffff                         ; cImage::Rect
  04C9  add sp, 4                               
  04CC  push dx                                 
  04CD  push ax                                 
  04CE  les bx, ptr [bp + 6]                    
  04D1  push word ptr es:[bx + 0x22]            
  04D5  push word ptr es:[bx + 0x20]            
  04D9  lcall 0, 0xffff                         ; cRect::Intersect
  04DE  add sp, 0xc                             
  04E1  les bx, ptr [bp + 6]                    
  04E4  mov ax, word ptr es:[bx + 0x1c]         
  04E8  or ax, word ptr es:[bx + 0x1e]          
  04EC  je 0x502                                
  04EE  push word ptr [bp + 8]                  
  04F1  push bx                                 
  04F2  push word ptr es:[bx + 0x1e]            
  04F6  push word ptr es:[bx + 0x1c]            
  04FA  lcall 0, 0xffff                         ; cColorCycleInfo::RemoveListener
  04FF  add sp, 8                               
L_0502:
  0502  les bx, ptr [bp + 6]                    
  0505  push word ptr es:[bx + 0x26]            
  0509  les bx, ptr es:[bx + 8]                 
  050D  push word ptr es:[bx + 0xa]             
  0511  push word ptr es:[bx + 8]               
  0515  lcall 0, 0xffff                         ; cColorCycleList::FindBandByEndpoint
  051A  add sp, 6                               
  051D  les bx, ptr [bp + 6]                    
  0520  mov word ptr es:[bx + 0x1e], dx         
  0524  mov word ptr es:[bx + 0x1c], ax         
  0528  mov ax, word ptr es:[bx + 0x1c]         
  052C  or ax, word ptr es:[bx + 0x1e]          
  0530  je 0x546                                
  0532  push word ptr [bp + 8]                  
  0535  push bx                                 
  0536  push word ptr es:[bx + 0x1e]            
  053A  push word ptr es:[bx + 0x1c]            
  053E  lcall 0, 0xffff                         ; cColorCycleInfo::AddListener
  0543  add sp, 8                               
L_0546:
  0546  les bx, ptr [bp + 6]                    
  0549  mov word ptr es:[bx + 0x1a], 1          
  054F  mov word ptr es:[bx + 0x18], 0          
  0555  mov ax, word ptr [bp - 6]               
  0558  or ax, word ptr [bp - 4]                
  055B  je 0x56b                                
  055D  push word ptr [bp - 4]                  
  0560  push word ptr [bp - 6]                  
  0563  lcall 0, 0xffff                         ; operator_delete_far
  0568  add sp, 4                               
L_056B:
  056B  lcall 0, 0xffff                         ; PopErrorFrame
  0570  jmp 0x5a7                               
L_0572:
  0572  mov ax, word ptr [bp - 6]               
  0575  or ax, word ptr [bp - 4]                
  0578  je 0x588                                
  057A  push word ptr [bp - 4]                  
  057D  push word ptr [bp - 6]                  
  0580  lcall 0, 0xffff                         ; operator_delete_far
  0585  add sp, 4                               
L_0588:
  0588  cmp byte ptr [bp - 0x29], 0             
  058C  je 0x5a7                                
  058E  lcall 0, 0xffff                         ; PopErrorFrame
  0593  push word ptr [0x9860]                  
  0597  push word ptr [0x985e]                  
  059B  push word ptr [0x985c]                  
  059F  lcall 0, 0xffff                         ; rtl_throw_helper
  05A4  add sp, 6                               
L_05A7:
  05A7  pop di                                  
  05A8  pop si                                  
  05A9  lea sp, [bp - 2]                        
  05AC  pop ds                                  
  05AD  pop bp                                  
  05AE  dec bp                                  
  05AF  retf                                    

;--- cSStar::Step (seg20:05B0) ------------------------------
  05B0  mov ax, ss                              
  05B2  nop                                     
  05B3  inc bp                                  
  05B4  push bp                                 
  05B5  mov bp, sp                              
  05B7  push ds                                 
  05B8  mov ds, ax                              
  05BA  push si                                 
  05BB  push di                                 
  05BC  xor dx, dx                              
  05BE  les bx, ptr [bp + 6]                    
  05C1  les bx, ptr es:[bx + 0x1c]              
  05C5  cmp word ptr es:[bx + 0xc], dx          
  05C9  jne 0x5f9                               
  05CB  les bx, ptr [bp + 6]                    
  05CE  cmp word ptr es:[bx + 0x18], 0          
  05D3  jne 0x5f9                               
  05D5  push word ptr es:[bx + 0x22]            
  05D9  push word ptr es:[bx + 0x20]            
  05DD  push word ptr es:[bx + 0xa]             
  05E1  push word ptr es:[bx + 8]               
  05E5  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  05EA  add sp, 8                               
  05ED  les bx, ptr [bp + 6]                    
  05F0  mov word ptr es:[bx + 0x18], 1          
  05F6  jmp 0x687                               
L_05F9:
  05F9  les bx, ptr [bp + 6]                    
  05FC  cmp word ptr es:[bx + 0x18], 1          
  0601  jne 0x618                               
  0603  les bx, ptr es:[bx + 0x1c]              
  0607  cmp word ptr es:[bx + 0xc], dx          
  060B  je 0x618                                
  060D  les bx, ptr [bp + 6]                    
  0610  mov word ptr es:[bx + 0x18], 2          
  0616  jmp 0x687                               
L_0618:
  0618  les bx, ptr [bp + 6]                    
  061B  les bx, ptr es:[bx + 0x1c]              
  061F  cmp word ptr es:[bx + 0xc], dx          
  0623  jne 0x687                               
  0625  les bx, ptr [bp + 6]                    
  0628  cmp word ptr es:[bx + 0x18], 2          
  062D  jne 0x687                               
  062F  push word ptr es:[bx + 0x22]            
  0633  push word ptr es:[bx + 0x20]            
  0637  push word ptr es:[bx + 0xa]             
  063B  push word ptr es:[bx + 8]               
  063F  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  0644  add sp, 8                               
  0647  les bx, ptr [bp + 6]                    
  064A  mov word ptr es:[bx + 0x18], 0          
  0650  cmp word ptr es:[bx + 0x34], 0          
  0655  je 0x67e                                
  0657  inc word ptr es:[bx + 0x32]             
  065B  mov ax, word ptr es:[bx + 0x32]         
  065F  cmp ax, word ptr es:[bx + 0x2e]         
  0663  jge 0x67e                               
  0665  les bx, ptr [bp + 6]                    
  0668  mov word ptr es:[bx + 0x3e], 0          
  066E  push word ptr [bp + 8]                  
  0671  push bx                                 
  0672  mov bx, word ptr es:[bx + 2]            
  0676  lcall [bx + 0x10]                       
  0679  add sp, 4                               
  067C  jmp 0x687                               
L_067E:
  067E  les bx, ptr [bp + 6]                    
  0681  mov word ptr es:[bx + 0x1a], 0          
L_0687:
  0687  les bx, ptr [bp + 6]                    
  068A  cmp word ptr es:[bx + 0x1a], 0          
  068F  je 0x696                                
  0691  mov ax, 1                               
  0694  jmp 0x698                               
L_0696:
  0696  xor ax, ax                              
L_0698:
  0698  pop di                                  
  0699  pop si                                  
  069A  pop ds                                  
  069B  pop bp                                  
  069C  dec bp                                  
  069D  retf                                    

;--- cSStar::Update (seg20:069E) ------------------------------
  069E  mov ax, ss                              
  06A0  nop                                     
  06A1  inc bp                                  
  06A2  push bp                                 
  06A3  mov bp, sp                              
  06A5  push ds                                 
  06A6  mov ds, ax                              
  06A8  push si                                 
  06A9  push di                                 
  06AA  les bx, ptr [bp + 6]                    
  06AD  mov ax, word ptr es:[bx + 0x1c]         
  06B1  or ax, word ptr es:[bx + 0x1e]          
  06B5  je 0x727                                
  06B7  les bx, ptr [bp + 6]                    
  06BA  cmp word ptr es:[bx + 0x34], 0          
  06BF  je 0x710                                
  06C1  mov dx, word ptr es:[bx + 0x3c]         
  06C5  mov ax, word ptr es:[bx + 0x3a]         
  06C9  cmp dx, word ptr [bp + 0xc]             
  06CC  jne 0x6d9                               
  06CE  cmp ax, word ptr [bp + 0xa]             
  06D1  jne 0x6d9                               
  06D3  mov word ptr es:[bx + 0x3e], 1          
L_06D9:
  06D9  les bx, ptr [bp + 6]                    
  06DC  cmp word ptr es:[bx + 0x3e], 0          
  06E1  je 0x6f7                                
  06E3  push word ptr [bp + 8]                  
  06E6  push bx                                 
  06E7  mov bx, word ptr es:[bx + 2]            
  06EB  lcall [bx + 0x14]                       
  06EE  add sp, 4                               
  06F1  or ax, ax                               
  06F3  jne 0x72b                               
  06F5  jmp 0x727                               
L_06F7:
  06F7  les bx, ptr [bp + 6]                    
  06FA  mov dx, word ptr es:[bx + 0x38]         
  06FE  mov ax, word ptr es:[bx + 0x36]         
  0702  cmp dx, word ptr [bp + 0xc]             
  0705  jg 0x72b                                
  0707  jl 0x727                                
  0709  cmp ax, word ptr [bp + 0xa]             
  070C  jae 0x72b                               
  070E  jmp 0x727                               
L_0710:
  0710  push word ptr [bp + 8]                  
  0713  push word ptr [bp + 6]                  
  0716  les bx, ptr [bp + 6]                    
  0719  mov bx, word ptr es:[bx + 2]            
  071D  lcall [bx + 0x14]                       
  0720  add sp, 4                               
  0723  or ax, ax                               
  0725  jne 0x72b                               
L_0727:
  0727  xor ax, ax                              
  0729  jmp 0x72e                               
L_072B:
  072B  mov ax, 1                               
L_072E:
  072E  pop di                                  
  072F  pop si                                  
  0730  pop ds                                  
  0731  pop bp                                  
  0732  dec bp                                  
  0733  retf                                    

;--- sub_20_0734 (seg20:0734) ------------------------------
  0734  db 0xff                                 
  0735  inc word ptr [bx + si]                  
  0737  add byte ptr [bx - 0x5e0], al           
  073B  inc word ptr [bx + si]                  
  073D  add byte ptr [bx + si], al              
  073F  add byte ptr [bx + si], al              
  0741  add bh, bh                              ; seg3:141B
  0743  inc word ptr [bx + si]                  
  0745  add byte ptr [bx - 0x9e0], al           
  0749  inc word ptr [bx + si]                  
  074B  add byte ptr [bx + si], al              
  074D  add byte ptr [bx + si], al              
  074F  add byte ptr [bx + si], al              
  0751  add byte ptr [bx + si], al              
  0753  add al, bl                              
  0755  inc word ptr [bx + si]                  
  0757  add byte ptr [di], al                   
  0759  add byte ptr [bx + si], al              
  075B  add bh, bh                              
  075D  inc word ptr [0x500]                    
  0761  add byte ptr [bx + si], al              
  0763  add bh, bh                              ; seg20:0734
  0765  inc word ptr [bx + si]                  
  0767  add byte ptr [di], al                   
  0769  add byte ptr [bx + si], al              
  076B  add bh, bh                              
  076D  call word ptr [0x500]                   
  0771  add byte ptr [bx + si], al              
  0773  add bh, bh                              ; seg20:0742
  0775  dec word ptr [si - 0x6f30]              
  0779  inc bp                                  
  077A  push bp                                 
  077B  mov bp, sp                              
  077D  push ds                                 
  077E  mov ds, ax                              
  0780  sub sp, 0x50                            ; "nd C++ - Copyright 1994 Borland Intl."
  0783  push si                                 
  0784  push di                                 
  0785  mov ax, 0xffff                          ; SEG seg20:0734
  0788  mov bx, 0xffff                          ; seg20:0750
  078B  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0790  mov word ptr [bp - 0x2a], 0             
  0795  mov word ptr [bp - 0x2c], 0             
  079A  mov word ptr [bp - 0x2e], 0             
  079F  mov word ptr [bp - 0x30], 0             
  07A4  push ss                                 
  07A5  lea ax, [bp - 0x52]                     ; " C++ - Copyright 1994 Borland Intl."
  07A8  push ax                                 
  07A9  lcall 0, 0xffff                         ; PushErrorFrame
  07AE  add sp, 4                               
  07B1  push ss                                 
  07B2  lea ax, [bp - 0x50]                     ; "nd C++ - Copyright 1994 Borland Intl."
  07B5  push ax                                 
  07B6  lcall 0, 0xffff                         ; rtl_setjmp
  07BB  or ax, ax                               
  07BD  je 0x7c2                                
  07BF  jmp 0xcdd                               
L_07C2:
  07C2  les bx, ptr [bp + 6]                    
  07C5  les bx, ptr es:[bx + 8]                 
  07C9  push word ptr es:[bx + 0x26]            
  07CD  push word ptr es:[bx + 0x24]            
  07D1  lcall 0, 0xffff                         ; SceneDayOfMonth
  07D6  add sp, 4                               
  07D9  imul ax, ax, 0x127                      
  07DD  mov bx, 0x1f                            
  07E0  cdq                                     
  07E1  idiv bx                                 
  07E3  mov word ptr [bp - 0x32], ax            
  07E6  les bx, ptr [bp + 6]                    
  07E9  les bx, ptr es:[bx + 8]                 
  07ED  push word ptr es:[bx + 0x26]            
  07F1  push word ptr es:[bx + 0x24]            
  07F5  lcall 0, 0xffff                         ; SceneMonth
  07FA  add sp, 4                               
  07FD  imul ax, ax, 0x1a                       
  0800  mov bx, 0xc                             
  0803  cdq                                     
  0804  idiv bx                                 
  0806  mov word ptr [bp - 0x34], ax            
  0809  push bx                                 
  080A  lcall 0, 0xffff                         ; operator_new
  080F  pop cx                                  
  0810  mov word ptr [bp - 4], dx               
  0813  mov word ptr [bp - 6], ax               
  0816  or ax, dx                               
  0818  je 0x857                                
  081A  mov word ptr [bp - 0x1c], 0xe           
  081F  les bx, ptr [bp - 6]                    
  0822  mov word ptr es:[bx + 2], 0x82c9        
  0828  add word ptr ss:[0x10], 1               
  082E  adc word ptr ss:[0x12], 0               
  0834  mov word ptr es:[bx + 2], 0x8308        
  083A  add word ptr ss:[0x10], 1               
  0840  adc word ptr ss:[0x12], 0               
  0846  sub word ptr ss:[0x10], 2               
  084C  sbb word ptr ss:[0x12], 0               
  0852  mov word ptr [bp - 0x1c], 6             
L_0857:
  0857  mov dx, word ptr [bp - 4]               
  085A  mov ax, word ptr [bp - 6]               
  085D  push dx                                 
  085E  push ax                                 
  085F  lcall 0, 0xffff                         ; ConstructObject
  0864  add sp, 4                               
  0867  mov word ptr [bp - 0x2e], dx            
  086A  mov word ptr [bp - 0x30], ax            
  086D  push 0x15                               
  086F  lcall 0, 0xffff                         ; operator_new
  0874  pop cx                                  
  0875  mov word ptr [bp - 8], dx               
  0878  mov word ptr [bp - 0xa], ax             
  087B  or ax, dx                               
  087D  je 0x8bc                                
  087F  mov word ptr [bp - 0x1c], 0x1e          
  0884  les bx, ptr [bp - 0xa]                  
  0887  mov word ptr es:[bx + 2], 0x82c9        
  088D  add word ptr ss:[0x10], 1               
  0893  adc word ptr ss:[0x12], 0               
  0899  mov word ptr es:[bx + 2], 0x82f4        
  089F  add word ptr ss:[0x10], 1               
  08A5  adc word ptr ss:[0x12], 0               
  08AB  sub word ptr ss:[0x10], 2               
  08B1  sbb word ptr ss:[0x12], 0               
  08B7  mov word ptr [bp - 0x1c], 0x16          
L_08BC:
  08BC  mov dx, word ptr [bp - 8]               
  08BF  mov ax, word ptr [bp - 0xa]             
  08C2  push dx                                 
  08C3  push ax                                 
  08C4  lcall 0, 0xffff                         ; ConstructObject
  08C9  add sp, 4                               
  08CC  mov word ptr [bp - 0x2a], dx            
  08CF  mov word ptr [bp - 0x2c], ax            
  08D2  push 8                                  
  08D4  les bx, ptr [bp + 6]                    
  08D7  les bx, ptr es:[bx + 8]                 
  08DB  push word ptr es:[bx + 0x1c]            
  08DF  push word ptr es:[bx + 0x1a]            
  08E3  lcall 0, 0xffff                         ; cImage::Rect
  08E8  add sp, 4                               
  08EB  push dx                                 
  08EC  push ax                                 
  08ED  push word ptr [bp - 0x2a]               
  08F0  push word ptr [bp - 0x2c]               
  08F3  lcall 0, 0xffff                         ; cImage::CreateFromRect
  08F8  add sp, 0xa                             
  08FB  les bx, ptr [bp + 6]                    
  08FE  push word ptr es:[bx + 0x18]            
  0902  push word ptr es:[bx + 0x16]            
  0906  push word ptr es:[bx + 0x14]            
  090A  push word ptr es:[bx + 6]               
  090E  push word ptr es:[bx + 4]               
  0912  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0917  add sp, 0xa                             
  091A  push word ptr [bp - 0x2e]               
  091D  push word ptr [bp - 0x30]               
  0920  push word ptr [bp - 0x2a]               
  0923  push word ptr [bp - 0x2c]               
  0926  lcall 0, 0xffff                         ; cImage::Rect
  092B  add sp, 4                               
  092E  push dx                                 
  092F  push ax                                 
  0930  lcall 0, 0xffff                         ; cRect::Copy
  0935  add sp, 8                               
  0938  les bx, ptr [bp + 6]                    
  093B  push word ptr es:[bx + 0x30]            
  093F  push word ptr es:[bx + 0x2e]            
  0943  push word ptr [bp - 0x2e]               
  0946  push word ptr [bp - 0x30]               
  0949  lcall 0, 0xffff                         ; cRect::Copy
  094E  add sp, 8                               
  0951  push word ptr [bp - 0x34]               
  0954  push word ptr [bp - 0x32]               
  0957  push word ptr [bp - 0x2e]               
  095A  push word ptr [bp - 0x30]               
  095D  lcall 0, 0xffff                         ; cRect::Offset
  0962  add sp, 8                               
  0965  push 0                                  
  0967  push word ptr [bp - 0x2a]               
  096A  push word ptr [bp - 0x2c]               
  096D  lcall 0, 0xffff                         ; cImage::Rect
  0972  add sp, 4                               
  0975  push dx                                 
  0976  push ax                                 
  0977  push word ptr [bp - 0x2e]               
  097A  push word ptr [bp - 0x30]               
  097D  push word ptr [bp - 0x2a]               
  0980  push word ptr [bp - 0x2c]               
  0983  les bx, ptr [bp + 6]                    
  0986  push word ptr es:[bx + 0x18]            
  098A  push word ptr es:[bx + 0x16]            
  098E  lcall 0, 0xffff                         ; BlitClipped
  0993  add sp, 0x12                            
  0996  push 8                                  
  0998  les bx, ptr [bp + 6]                    
  099B  les bx, ptr es:[bx + 8]                 
  099F  push word ptr es:[bx + 0x1c]            
  09A3  push word ptr es:[bx + 0x1a]            
  09A7  lcall 0, 0xffff                         ; cImage::Rect
  09AC  add sp, 4                               
  09AF  push dx                                 
  09B0  push ax                                 
  09B1  les bx, ptr [bp + 6]                    
  09B4  push word ptr es:[bx + 0x18]            
  09B8  push word ptr es:[bx + 0x16]            
  09BC  lcall 0, 0xffff                         ; cImage::CreateFromRect
  09C1  add sp, 0xa                             
  09C4  les bx, ptr [bp + 6]                    
  09C7  cmp word ptr es:[bx + 0x28], 3          
  09CC  jne 0xa0e                               
  09CE  push 0                                  
  09D0  push word ptr es:[bx + 0x18]            
  09D4  push word ptr es:[bx + 0x16]            
  09D8  lcall 0, 0xffff                         ; cImage::Rect
  09DD  add sp, 4                               
  09E0  push dx                                 
  09E1  push ax                                 
  09E2  push word ptr [bp - 0x2a]               
  09E5  push word ptr [bp - 0x2c]               
  09E8  lcall 0, 0xffff                         ; cImage::Rect
  09ED  add sp, 4                               
  09F0  push dx                                 
  09F1  push ax                                 
  09F2  les bx, ptr [bp + 6]                    
  09F5  push word ptr es:[bx + 0x18]            
  09F9  push word ptr es:[bx + 0x16]            
  09FD  push word ptr [bp - 0x2a]               
  0A00  push word ptr [bp - 0x2c]               
  0A03  lcall 0, 0xffff                         ; BlitClipped
  0A08  add sp, 0x12                            
  0A0B  jmp 0xca1                               
L_0A0E:
  0A0E  les bx, ptr [bp + 6]                    
  0A11  cmp word ptr es:[bx + 0x28], 1          
  0A16  je 0xa1b                                
  0A18  jmp 0xb08                               
L_0A1B:
  0A1B  push 0                                  
  0A1D  push 0                                  
  0A1F  push word ptr es:[bx + 0xa]             
  0A23  push word ptr es:[bx + 8]               
  0A27  lcall 0, 0xffff                         ; cMonth::RestoreBackdrop
  0A2C  add sp, 8                               
  0A2F  les bx, ptr [bp + 6]                    
  0A32  push word ptr es:[bx + 0xa]             
  0A36  push word ptr es:[bx + 8]               
  0A3A  les bx, ptr es:[bx + 8]                 
  0A3E  mov bx, word ptr es:[bx + 2]            
  0A42  lcall [bx + 0x18]                       
  0A45  add sp, 4                               
  0A48  push 0                                  
  0A4A  les bx, ptr [bp + 6]                    
  0A4D  push word ptr es:[bx + 0x18]            
  0A51  push word ptr es:[bx + 0x16]            
  0A55  lcall 0, 0xffff                         ; cImage::Rect
  0A5A  add sp, 4                               
  0A5D  push dx                                 
  0A5E  push ax                                 
  0A5F  les bx, ptr [bp + 6]                    
  0A62  les bx, ptr es:[bx + 8]                 
  0A66  push word ptr es:[bx + 0x18]            
  0A6A  push word ptr es:[bx + 0x16]            
  0A6E  lcall 0, 0xffff                         ; cImage::Rect
  0A73  add sp, 4                               
  0A76  push dx                                 
  0A77  push ax                                 
  0A78  les bx, ptr [bp + 6]                    
  0A7B  push word ptr es:[bx + 0x18]            
  0A7F  push word ptr es:[bx + 0x16]            
  0A83  les bx, ptr es:[bx + 8]                 
  0A87  push word ptr es:[bx + 0x18]            
  0A8B  push word ptr es:[bx + 0x16]            
  0A8F  lcall 0, 0xffff                         ; BlitClipped
  0A94  add sp, 0x12                            
  0A97  push word ptr [bp - 0x2a]               
  0A9A  push word ptr [bp - 0x2c]               
  0A9D  lcall 0, 0xffff                         ; cImage::Rect
  0AA2  add sp, 4                               
  0AA5  push dx                                 
  0AA6  push ax                                 
  0AA7  les bx, ptr [bp + 6]                    
  0AAA  les bx, ptr es:[bx + 8]                 
  0AAE  push word ptr es:[bx + 0x46]            
  0AB2  push word ptr es:[bx + 0x44]            
  0AB6  lcall 0, 0xffff                         ; cImage::Rect
  0ABB  add sp, 4                               
  0ABE  push dx                                 
  0ABF  push ax                                 
  0AC0  push word ptr [bp - 0x2a]               
  0AC3  push word ptr [bp - 0x2c]               
  0AC6  les bx, ptr [bp + 6]                    
  0AC9  les bx, ptr es:[bx + 8]                 
  0ACD  push word ptr es:[bx + 0x46]            
  0AD1  push word ptr es:[bx + 0x44]            
  0AD5  lcall 0, 0xffff                         ; BlitBackdrop
  0ADA  add sp, 0x10                            
  0ADD  les bx, ptr [bp + 6]                    
  0AE0  push word ptr es:[bx + 0x18]            
  0AE4  push word ptr es:[bx + 0x16]            
  0AE8  lcall 0, 0xffff                         ; cImage::Rect
  0AED  add sp, 4                               
  0AF0  push dx                                 
  0AF1  push ax                                 
  0AF2  push word ptr [bp - 0x2a]               
  0AF5  push word ptr [bp - 0x2c]               
  0AF8  lcall 0, 0xffff                         ; cImage::Rect
  0AFD  add sp, 4                               
  0B00  push dx                                 
  0B01  push ax                                 
  0B02  les bx, ptr [bp + 6]                    
  0B05  jmp 0xc03                               
L_0B08:
  0B08  les bx, ptr [bp + 6]                    
  0B0B  cmp word ptr es:[bx + 0x28], 2          
  0B10  je 0xb15                                
  0B12  jmp 0xca1                               
L_0B15:
  0B15  push 0                                  
  0B17  push 0                                  
  0B19  push word ptr es:[bx + 0xa]             
  0B1D  push word ptr es:[bx + 8]               
  0B21  lcall 0, 0xffff                         ; cMonth::RestoreBackdrop
  0B26  add sp, 8                               
  0B29  les bx, ptr [bp + 6]                    
  0B2C  push word ptr es:[bx + 0xa]             
  0B30  push word ptr es:[bx + 8]               
  0B34  les bx, ptr es:[bx + 8]                 
  0B38  mov bx, word ptr es:[bx + 2]            
  0B3C  lcall [bx + 0x18]                       
  0B3F  add sp, 4                               
  0B42  push 0                                  
  0B44  les bx, ptr [bp + 6]                    
  0B47  push word ptr es:[bx + 0x18]            
  0B4B  push word ptr es:[bx + 0x16]            
  0B4F  lcall 0, 0xffff                         ; cImage::Rect
  0B54  add sp, 4                               
  0B57  push dx                                 
  0B58  push ax                                 
  0B59  les bx, ptr [bp + 6]                    
  0B5C  les bx, ptr es:[bx + 8]                 
  0B60  push word ptr es:[bx + 0x18]            
  0B64  push word ptr es:[bx + 0x16]            
  0B68  lcall 0, 0xffff                         ; cImage::Rect
  0B6D  add sp, 4                               
  0B70  push dx                                 
  0B71  push ax                                 
  0B72  les bx, ptr [bp + 6]                    
  0B75  push word ptr es:[bx + 0x18]            
  0B79  push word ptr es:[bx + 0x16]            
  0B7D  les bx, ptr es:[bx + 8]                 
  0B81  push word ptr es:[bx + 0x18]            
  0B85  push word ptr es:[bx + 0x16]            
  0B89  lcall 0, 0xffff                         ; BlitClipped
  0B8E  add sp, 0x12                            
  0B91  push word ptr [bp - 0x2a]               
  0B94  push word ptr [bp - 0x2c]               
  0B97  lcall 0, 0xffff                         ; cImage::Rect
  0B9C  add sp, 4                               
  0B9F  push dx                                 
  0BA0  push ax                                 
  0BA1  les bx, ptr [bp + 6]                    
  0BA4  les bx, ptr es:[bx + 8]                 
  0BA8  push word ptr es:[bx + 0x46]            
  0BAC  push word ptr es:[bx + 0x44]            
  0BB0  lcall 0, 0xffff                         ; cImage::Rect
  0BB5  add sp, 4                               
  0BB8  push dx                                 
  0BB9  push ax                                 
  0BBA  push word ptr [bp - 0x2a]               
  0BBD  push word ptr [bp - 0x2c]               
  0BC0  les bx, ptr [bp + 6]                    
  0BC3  les bx, ptr es:[bx + 8]                 
  0BC7  push word ptr es:[bx + 0x46]            
  0BCB  push word ptr es:[bx + 0x44]            
  0BCF  lcall 0, 0xffff                         ; BlitBackdrop
  0BD4  add sp, 0x10                            
  0BD7  les bx, ptr [bp + 6]                    
  0BDA  push word ptr es:[bx + 0x18]            
  0BDE  push word ptr es:[bx + 0x16]            
  0BE2  lcall 0, 0xffff                         ; cImage::Rect
  0BE7  add sp, 4                               
  0BEA  push dx                                 
  0BEB  push ax                                 
  0BEC  push word ptr [bp - 0x2a]               
  0BEF  push word ptr [bp - 0x2c]               
  0BF2  lcall 0, 0xffff                         ; cImage::Rect
  0BF7  add sp, 4                               
  0BFA  push dx                                 
  0BFB  push ax                                 
  0BFC  les bx, ptr [bp + 6]                    
  0BFF  les bx, ptr es:[bx + 8]                 
L_0C03:
  0C03  push word ptr es:[bx + 0x18]            
  0C07  push word ptr es:[bx + 0x16]            
  0C0B  push word ptr [bp - 0x2a]               
  0C0E  push word ptr [bp - 0x2c]               
  0C11  lcall 0, 0xffff                         ; DrawMasked
  0C16  add sp, 0x10                            
  0C19  les bx, ptr [bp + 6]                    
  0C1C  push word ptr es:[bx + 0x34]            
  0C20  push word ptr es:[bx + 0x32]            
  0C24  push word ptr es:[bx + 0x30]            
  0C28  push word ptr es:[bx + 0x2e]            
  0C2C  lcall 0, 0xffff                         ; cRect::Copy
  0C31  add sp, 8                               
  0C34  les bx, ptr [bp + 6]                    
  0C37  les bx, ptr es:[bx + 8]                 
  0C3B  push word ptr es:[bx + 0x14]            
  0C3F  push word ptr es:[bx + 0x12]            
  0C43  lcall 0, 0xffff                         ; cRect::Top
  0C48  add sp, 4                               
  0C4B  push ax                                 
  0C4C  les bx, ptr [bp + 6]                    
  0C4F  les bx, ptr es:[bx + 8]                 
  0C53  push word ptr es:[bx + 0x14]            
  0C57  push word ptr es:[bx + 0x12]            
  0C5B  lcall 0, 0xffff                         ; cRect::Left
  0C60  add sp, 4                               
  0C63  push ax                                 
  0C64  les bx, ptr [bp + 6]                    
  0C67  push word ptr es:[bx + 0x30]            
  0C6B  push word ptr es:[bx + 0x2e]            
  0C6F  lcall 0, 0xffff                         ; cRect::Offset
  0C74  add sp, 8                               
  0C77  les bx, ptr [bp + 6]                    
  0C7A  les bx, ptr es:[bx + 8]                 
  0C7E  push word ptr es:[bx + 0x18]            
  0C82  push word ptr es:[bx + 0x16]            
  0C86  les bx, ptr [bp + 6]                    
  0C89  push word ptr es:[bx + 0x18]            
  0C8D  push word ptr es:[bx + 0x16]            
  0C91  push word ptr es:[bx + 0x1c]            
  0C95  push word ptr es:[bx + 0x1a]            
  0C99  lcall 0, 0xffff                         ; cDissolve::Attach
  0C9E  add sp, 0xc                             
L_0CA1:
  0CA1  mov ax, word ptr [bp - 0x30]            
  0CA4  or ax, word ptr [bp - 0x2e]             
  0CA7  je 0xcb7                                
  0CA9  push word ptr [bp - 0x2e]               
  0CAC  push word ptr [bp - 0x30]               
  0CAF  lcall 0, 0xffff                         ; operator_delete_far
  0CB4  add sp, 4                               
L_0CB7:
  0CB7  mov ax, word ptr [bp - 0x2c]            
  0CBA  or ax, word ptr [bp - 0x2a]             
  0CBD  je 0xccd                                
  0CBF  push word ptr [bp - 0x2a]               
  0CC2  push word ptr [bp - 0x2c]               
  0CC5  lcall 0, 0xffff                         ; operator_delete_far
  0CCA  add sp, 4                               
L_0CCD:
  0CCD  les bx, ptr [bp + 6]                    
  0CD0  mov word ptr es:[bx + 0x1e], 0          
  0CD6  lcall 0, 0xffff                         ; PopErrorFrame
  0CDB  jmp 0xd28                               
L_0CDD:
  0CDD  mov ax, word ptr [bp - 0x30]            
  0CE0  or ax, word ptr [bp - 0x2e]             
  0CE3  je 0xcf3                                
  0CE5  push word ptr [bp - 0x2e]               
  0CE8  push word ptr [bp - 0x30]               
  0CEB  lcall 0, 0xffff                         ; operator_delete_far
  0CF0  add sp, 4                               
L_0CF3:
  0CF3  mov ax, word ptr [bp - 0x2c]            
  0CF6  or ax, word ptr [bp - 0x2a]             
  0CF9  je 0xd09                                
  0CFB  push word ptr [bp - 0x2a]               
  0CFE  push word ptr [bp - 0x2c]               
  0D01  lcall 0, 0xffff                         ; operator_delete_far
  0D06  add sp, 4                               
L_0D09:
  0D09  cmp byte ptr [bp - 0x51], 0             ; "d C++ - Copyright 1994 Borland Intl."
  0D0D  je 0xd28                                
  0D0F  lcall 0, 0xffff                         ; PopErrorFrame
  0D14  push word ptr [0x9860]                  
  0D18  push word ptr [0x985e]                  
  0D1C  push word ptr [0x985c]                  
  0D20  lcall 0, 0xffff                         ; rtl_throw_helper
  0D25  add sp, 6                               
L_0D28:
  0D28  mov ax, word ptr [bp - 0x28]            
  0D2B  mov word ptr ss:[0x14], ax              
  0D2F  pop di                                  
  0D30  pop si                                  
  0D31  lea sp, [bp - 2]                        
  0D34  pop ds                                  
  0D35  pop bp                                  
  0D36  dec bp                                  
  0D37  retf                                    

;--- cStars::Draw (seg20:0D38) ------------------------------
  0D38  mov ax, ss                              
  0D3A  nop                                     
  0D3B  inc bp                                  
  0D3C  push bp                                 
  0D3D  mov bp, sp                              
  0D3F  push ds                                 
  0D40  mov ds, ax                              
  0D42  push si                                 
  0D43  push di                                 
  0D44  les bx, ptr [bp + 6]                    
  0D47  cmp word ptr es:[bx + 0x28], 3          
  0D4C  je 0xd51                                
  0D4E  jmp 0xdda                               
L_0D51:
  0D51  push word ptr es:[bx + 0x18]            
  0D55  push word ptr es:[bx + 0x16]            
  0D59  lcall 0, 0xffff                         ; cImage::Rect
  0D5E  add sp, 4                               
  0D61  push dx                                 
  0D62  push ax                                 
  0D63  les bx, ptr [bp + 6]                    
  0D66  les bx, ptr es:[bx + 8]                 
  0D6A  push word ptr es:[bx + 0x46]            
  0D6E  push word ptr es:[bx + 0x44]            
  0D72  lcall 0, 0xffff                         ; cImage::Rect
  0D77  add sp, 4                               
  0D7A  push dx                                 
  0D7B  push ax                                 
  0D7C  les bx, ptr [bp + 6]                    
  0D7F  push word ptr es:[bx + 0x18]            
  0D83  push word ptr es:[bx + 0x16]            
  0D87  les bx, ptr es:[bx + 8]                 
  0D8B  push word ptr es:[bx + 0x46]            
  0D8F  push word ptr es:[bx + 0x44]            
  0D93  lcall 0, 0xffff                         ; BlitBackdrop
  0D98  add sp, 0x10                            
  0D9B  les bx, ptr [bp + 6]                    
  0D9E  push word ptr es:[bx + 0x30]            
  0DA2  push word ptr es:[bx + 0x2e]            
  0DA6  push word ptr es:[bx + 0x18]            
  0DAA  push word ptr es:[bx + 0x16]            
  0DAE  lcall 0, 0xffff                         ; cImage::Rect
  0DB3  add sp, 4                               
  0DB6  push dx                                 
  0DB7  push ax                                 
  0DB8  les bx, ptr [bp + 6]                    
  0DBB  les bx, ptr es:[bx + 8]                 
  0DBF  push word ptr es:[bx + 0x18]            
  0DC3  push word ptr es:[bx + 0x16]            
  0DC7  les bx, ptr [bp + 6]                    
  0DCA  push word ptr es:[bx + 0x18]            
  0DCE  push word ptr es:[bx + 0x16]            
  0DD2  lcall 0, 0xffff                         ; DrawMasked
  0DD7  add sp, 0x10                            
L_0DDA:
  0DDA  pop di                                  
  0DDB  pop si                                  
  0DDC  pop ds                                  
  0DDD  pop bp                                  
  0DDE  dec bp                                  
  0DDF  retf                                    

;--- sub_20_0DE0 (seg20:0DE0) ------------------------------
  0DE0  db 0xff                                 
  0DE1  inc word ptr [bx + si]                  
  0DE3  add byte ptr [bx - 0x5e0], al           
  0DE7  inc word ptr [bx + si]                  
  0DE9  add byte ptr [bx + si], al              
  0DEB  add byte ptr [bx + si], al              
  0DED  add bh, bh                              ; seg3:141B
  0DEF  inc word ptr [bx + si]                  
  0DF1  add byte ptr [bx - 0x9e0], al           
  0DF5  inc word ptr [bx + si]                  
  0DF7  add byte ptr [bx + si], al              
  0DF9  add byte ptr [bx + si], al              
  0DFB  add byte ptr [bx + si], al              
  0DFD  add byte ptr [bx + si], al              
  0DFF  add al, bl                              
  0E01  inc word ptr [bx + si]                  
  0E03  add byte ptr [di], al                   
  0E05  add byte ptr [bx + si], al              
  0E07  add bh, bh                              
  0E09  inc word ptr [0x500]                    
  0E0D  add byte ptr [bx + si], al              
  0E0F  add bh, bh                              ; seg20:0DE0
  0E11  inc word ptr [bx + si]                  
  0E13  add byte ptr [di], al                   
  0E15  add byte ptr [bx + si], al              
  0E17  add bh, bh                              
  0E19  call word ptr [0x500]                   
  0E1D  add byte ptr [bx + si], al              
  0E1F  add bh, bh                              ; seg20:0DEE
  0E21  dec word ptr [si - 0x6f30]              
  0E25  inc bp                                  
  0E26  push bp                                 
  0E27  mov bp, sp                              
  0E29  push ds                                 
  0E2A  mov ds, ax                              
  0E2C  sub sp, 0x50                            ; "nd C++ - Copyright 1994 Borland Intl."
  0E2F  push si                                 
  0E30  push di                                 
  0E31  mov ax, 0xffff                          ; SEG seg20:0734
  0E34  mov bx, 0xffff                          ; seg20:0DFC
  0E37  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0E3C  mov word ptr [bp - 0x2a], 0             
  0E41  mov word ptr [bp - 0x2c], 0             
  0E46  mov word ptr [bp - 0x2e], 0             
  0E4B  mov word ptr [bp - 0x30], 0             
  0E50  les bx, ptr [bp + 6]                    
  0E53  cmp word ptr es:[bx + 0x36], 0          
  0E58  je 0xe64                                
  0E5A  mov ax, word ptr [bp - 0x28]            
  0E5D  mov word ptr ss:[0x14], ax              
  0E61  jmp 0x1399                              
L_0E64:
  0E64  push ss                                 
  0E65  lea ax, [bp - 0x52]                     ; " C++ - Copyright 1994 Borland Intl."
  0E68  push ax                                 
  0E69  lcall 0, 0xffff                         ; PushErrorFrame
  0E6E  add sp, 4                               
  0E71  push ss                                 
  0E72  lea ax, [bp - 0x50]                     ; "nd C++ - Copyright 1994 Borland Intl."
  0E75  push ax                                 
  0E76  lcall 0, 0xffff                         ; rtl_setjmp
  0E7B  or ax, ax                               
  0E7D  je 0xe82                                
  0E7F  jmp 0x1347                              
L_0E82:
  0E82  les bx, ptr [bp + 6]                    
  0E85  cmp word ptr es:[bx + 0x28], 1          
  0E8A  je 0xe96                                
  0E8C  cmp word ptr es:[bx + 0x28], 2          
  0E91  je 0xe96                                
  0E93  jmp 0x1340                              
L_0E96:
  0E96  les bx, ptr [bp + 6]                    
  0E99  les bx, ptr es:[bx + 8]                 
  0E9D  push word ptr es:[bx + 0x26]            
  0EA1  push word ptr es:[bx + 0x24]            
  0EA5  lcall 0, 0xffff                         ; SceneDayOfMonth
  0EAA  add sp, 4                               
  0EAD  imul ax, ax, 0x127                      
  0EB1  mov bx, 0x1f                            
  0EB4  cdq                                     
  0EB5  idiv bx                                 
  0EB7  mov word ptr [bp - 0x32], ax            
  0EBA  les bx, ptr [bp + 6]                    
  0EBD  les bx, ptr es:[bx + 8]                 
  0EC1  push word ptr es:[bx + 0x26]            
  0EC5  push word ptr es:[bx + 0x24]            
  0EC9  lcall 0, 0xffff                         ; SceneMonth
  0ECE  add sp, 4                               
  0ED1  imul ax, ax, 0x1a                       
  0ED4  mov bx, 0xc                             
  0ED7  cdq                                     
  0ED8  idiv bx                                 
  0EDA  mov word ptr [bp - 0x34], ax            
  0EDD  push bx                                 
  0EDE  lcall 0, 0xffff                         ; operator_new
  0EE3  pop cx                                  
  0EE4  mov word ptr [bp - 4], dx               
  0EE7  mov word ptr [bp - 6], ax               
  0EEA  or ax, dx                               
  0EEC  je 0xf2b                                
  0EEE  mov word ptr [bp - 0x1c], 0xe           
  0EF3  les bx, ptr [bp - 6]                    
  0EF6  mov word ptr es:[bx + 2], 0x82c9        
  0EFC  add word ptr ss:[0x10], 1               
  0F02  adc word ptr ss:[0x12], 0               
  0F08  mov word ptr es:[bx + 2], 0x8308        
  0F0E  add word ptr ss:[0x10], 1               
  0F14  adc word ptr ss:[0x12], 0               
  0F1A  sub word ptr ss:[0x10], 2               
  0F20  sbb word ptr ss:[0x12], 0               
  0F26  mov word ptr [bp - 0x1c], 6             
L_0F2B:
  0F2B  mov dx, word ptr [bp - 4]               
  0F2E  mov ax, word ptr [bp - 6]               
  0F31  push dx                                 
  0F32  push ax                                 
  0F33  lcall 0, 0xffff                         ; ConstructObject
  0F38  add sp, 4                               
  0F3B  mov word ptr [bp - 0x2e], dx            
  0F3E  mov word ptr [bp - 0x30], ax            
  0F41  push 0x15                               
  0F43  lcall 0, 0xffff                         ; operator_new
  0F48  pop cx                                  
  0F49  mov word ptr [bp - 8], dx               
  0F4C  mov word ptr [bp - 0xa], ax             
  0F4F  or ax, dx                               
  0F51  je 0xf90                                
  0F53  mov word ptr [bp - 0x1c], 0x1e          
  0F58  les bx, ptr [bp - 0xa]                  
  0F5B  mov word ptr es:[bx + 2], 0x82c9        
  0F61  add word ptr ss:[0x10], 1               
  0F67  adc word ptr ss:[0x12], 0               
  0F6D  mov word ptr es:[bx + 2], 0x82f4        
  0F73  add word ptr ss:[0x10], 1               
  0F79  adc word ptr ss:[0x12], 0               
  0F7F  sub word ptr ss:[0x10], 2               
  0F85  sbb word ptr ss:[0x12], 0               
  0F8B  mov word ptr [bp - 0x1c], 0x16          
L_0F90:
  0F90  mov dx, word ptr [bp - 8]               
  0F93  mov ax, word ptr [bp - 0xa]             
  0F96  push dx                                 
  0F97  push ax                                 
  0F98  lcall 0, 0xffff                         ; ConstructObject
  0F9D  add sp, 4                               
  0FA0  mov word ptr [bp - 0x2a], dx            
  0FA3  mov word ptr [bp - 0x2c], ax            
  0FA6  push 8                                  
  0FA8  les bx, ptr [bp + 6]                    
  0FAB  les bx, ptr es:[bx + 8]                 
  0FAF  push word ptr es:[bx + 0x1c]            
  0FB3  push word ptr es:[bx + 0x1a]            
  0FB7  lcall 0, 0xffff                         ; cImage::Rect
  0FBC  add sp, 4                               
  0FBF  push dx                                 
  0FC0  push ax                                 
  0FC1  push word ptr [bp - 0x2a]               
  0FC4  push word ptr [bp - 0x2c]               
  0FC7  lcall 0, 0xffff                         ; cImage::CreateFromRect
  0FCC  add sp, 0xa                             
  0FCF  les bx, ptr [bp + 6]                    
  0FD2  push word ptr es:[bx + 0x18]            
  0FD6  push word ptr es:[bx + 0x16]            
  0FDA  push 0x9a                               
  0FDD  push word ptr es:[bx + 6]               
  0FE1  push word ptr es:[bx + 4]               
  0FE5  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0FEA  add sp, 0xa                             
  0FED  push word ptr [bp - 0x2e]               
  0FF0  push word ptr [bp - 0x30]               
  0FF3  push word ptr [bp - 0x2a]               
  0FF6  push word ptr [bp - 0x2c]               
  0FF9  lcall 0, 0xffff                         ; cImage::Rect
  0FFE  add sp, 4                               
  1001  push dx                                 
  1002  push ax                                 
  1003  lcall 0, 0xffff                         ; cRect::Copy
  1008  add sp, 8                               
  100B  les bx, ptr [bp + 6]                    
  100E  push word ptr es:[bx + 0x30]            
  1012  push word ptr es:[bx + 0x2e]            
  1016  push word ptr [bp - 0x2e]               
  1019  push word ptr [bp - 0x30]               
  101C  lcall 0, 0xffff                         ; cRect::Copy
  1021  add sp, 8                               
  1024  push word ptr [bp - 0x34]               
  1027  push word ptr [bp - 0x32]               
  102A  push word ptr [bp - 0x2e]               
  102D  push word ptr [bp - 0x30]               
  1030  lcall 0, 0xffff                         ; cRect::Offset
  1035  add sp, 8                               
  1038  push 0                                  
  103A  push word ptr [bp - 0x2a]               
  103D  push word ptr [bp - 0x2c]               
  1040  lcall 0, 0xffff                         ; cImage::Rect
  1045  add sp, 4                               
  1048  push dx                                 
  1049  push ax                                 
  104A  push word ptr [bp - 0x2e]               
  104D  push word ptr [bp - 0x30]               
  1050  push word ptr [bp - 0x2a]               
  1053  push word ptr [bp - 0x2c]               
  1056  les bx, ptr [bp + 6]                    
  1059  push word ptr es:[bx + 0x18]            
  105D  push word ptr es:[bx + 0x16]            
  1061  lcall 0, 0xffff                         ; BlitClipped
  1066  add sp, 0x12                            
  1069  push 8                                  
  106B  les bx, ptr [bp + 6]                    
  106E  les bx, ptr es:[bx + 8]                 
  1072  push word ptr es:[bx + 0x1c]            
  1076  push word ptr es:[bx + 0x1a]            
  107A  lcall 0, 0xffff                         ; cImage::Rect
  107F  add sp, 4                               
  1082  push dx                                 
  1083  push ax                                 
  1084  les bx, ptr [bp + 6]                    
  1087  push word ptr es:[bx + 0x18]            
  108B  push word ptr es:[bx + 0x16]            
  108F  lcall 0, 0xffff                         ; cImage::CreateFromRect
  1094  add sp, 0xa                             
  1097  les bx, ptr [bp + 6]                    
  109A  cmp word ptr es:[bx + 0x28], 3          
  109F  jne 0x10e1                              
  10A1  push 0                                  
  10A3  push word ptr es:[bx + 0x18]            
  10A7  push word ptr es:[bx + 0x16]            
  10AB  lcall 0, 0xffff                         ; cImage::Rect
  10B0  add sp, 4                               
  10B3  push dx                                 
  10B4  push ax                                 
  10B5  push word ptr [bp - 0x2a]               
  10B8  push word ptr [bp - 0x2c]               
  10BB  lcall 0, 0xffff                         ; cImage::Rect
  10C0  add sp, 4                               
  10C3  push dx                                 
  10C4  push ax                                 
  10C5  les bx, ptr [bp + 6]                    
  10C8  push word ptr es:[bx + 0x18]            
  10CC  push word ptr es:[bx + 0x16]            
  10D0  push word ptr [bp - 0x2a]               
  10D3  push word ptr [bp - 0x2c]               
  10D6  lcall 0, 0xffff                         ; BlitClipped
  10DB  add sp, 0x12                            
  10DE  jmp 0x1314                              
L_10E1:
  10E1  les bx, ptr [bp + 6]                    
  10E4  cmp word ptr es:[bx + 0x28], 1          
  10E9  je 0x10ee                               
  10EB  jmp 0x11ab                              
L_10EE:
  10EE  push 0                                  
  10F0  push word ptr es:[bx + 0x18]            
  10F4  push word ptr es:[bx + 0x16]            
  10F8  lcall 0, 0xffff                         ; cImage::Rect
  10FD  add sp, 4                               
  1100  push dx                                 
  1101  push ax                                 
  1102  les bx, ptr [bp + 6]                    
  1105  les bx, ptr es:[bx + 8]                 
  1109  push word ptr es:[bx + 0x18]            
  110D  push word ptr es:[bx + 0x16]            
  1111  lcall 0, 0xffff                         ; cImage::Rect
  1116  add sp, 4                               
  1119  push dx                                 
  111A  push ax                                 
  111B  les bx, ptr [bp + 6]                    
  111E  push word ptr es:[bx + 0x18]            
  1122  push word ptr es:[bx + 0x16]            
  1126  les bx, ptr es:[bx + 8]                 
  112A  push word ptr es:[bx + 0x18]            
  112E  push word ptr es:[bx + 0x16]            
  1132  lcall 0, 0xffff                         ; BlitClipped
  1137  add sp, 0x12                            
  113A  push word ptr [bp - 0x2a]               
  113D  push word ptr [bp - 0x2c]               
  1140  lcall 0, 0xffff                         ; cImage::Rect
  1145  add sp, 4                               
  1148  push dx                                 
  1149  push ax                                 
  114A  les bx, ptr [bp + 6]                    
  114D  les bx, ptr es:[bx + 8]                 
  1151  push word ptr es:[bx + 0x46]            
  1155  push word ptr es:[bx + 0x44]            
  1159  lcall 0, 0xffff                         ; cImage::Rect
  115E  add sp, 4                               
  1161  push dx                                 
  1162  push ax                                 
  1163  push word ptr [bp - 0x2a]               
  1166  push word ptr [bp - 0x2c]               
  1169  les bx, ptr [bp + 6]                    
  116C  les bx, ptr es:[bx + 8]                 
  1170  push word ptr es:[bx + 0x46]            
  1174  push word ptr es:[bx + 0x44]            
  1178  lcall 0, 0xffff                         ; BlitBackdrop
  117D  add sp, 0x10                            
  1180  les bx, ptr [bp + 6]                    
  1183  push word ptr es:[bx + 0x18]            
  1187  push word ptr es:[bx + 0x16]            
  118B  lcall 0, 0xffff                         ; cImage::Rect
  1190  add sp, 4                               
  1193  push dx                                 
  1194  push ax                                 
  1195  push word ptr [bp - 0x2a]               
  1198  push word ptr [bp - 0x2c]               
  119B  lcall 0, 0xffff                         ; cImage::Rect
  11A0  add sp, 4                               
  11A3  push dx                                 
  11A4  push ax                                 
  11A5  les bx, ptr [bp + 6]                    
  11A8  jmp 0x1276                              
L_11AB:
  11AB  les bx, ptr [bp + 6]                    
  11AE  cmp word ptr es:[bx + 0x28], 2          
  11B3  je 0x11b8                               
  11B5  jmp 0x1314                              
L_11B8:
  11B8  push 0                                  
  11BA  push word ptr es:[bx + 0x18]            
  11BE  push word ptr es:[bx + 0x16]            
  11C2  lcall 0, 0xffff                         ; cImage::Rect
  11C7  add sp, 4                               
  11CA  push dx                                 
  11CB  push ax                                 
  11CC  les bx, ptr [bp + 6]                    
  11CF  les bx, ptr es:[bx + 8]                 
  11D3  push word ptr es:[bx + 0x18]            
  11D7  push word ptr es:[bx + 0x16]            
  11DB  lcall 0, 0xffff                         ; cImage::Rect
  11E0  add sp, 4                               
  11E3  push dx                                 
  11E4  push ax                                 
  11E5  les bx, ptr [bp + 6]                    
  11E8  push word ptr es:[bx + 0x18]            
  11EC  push word ptr es:[bx + 0x16]            
  11F0  les bx, ptr es:[bx + 8]                 
  11F4  push word ptr es:[bx + 0x18]            
  11F8  push word ptr es:[bx + 0x16]            
  11FC  lcall 0, 0xffff                         ; BlitClipped
  1201  add sp, 0x12                            
  1204  push word ptr [bp - 0x2a]               
  1207  push word ptr [bp - 0x2c]               
  120A  lcall 0, 0xffff                         ; cImage::Rect
  120F  add sp, 4                               
  1212  push dx                                 
  1213  push ax                                 
  1214  les bx, ptr [bp + 6]                    
  1217  les bx, ptr es:[bx + 8]                 
  121B  push word ptr es:[bx + 0x46]            
  121F  push word ptr es:[bx + 0x44]            
  1223  lcall 0, 0xffff                         ; cImage::Rect
  1228  add sp, 4                               
  122B  push dx                                 
  122C  push ax                                 
  122D  push word ptr [bp - 0x2a]               
  1230  push word ptr [bp - 0x2c]               
  1233  les bx, ptr [bp + 6]                    
  1236  les bx, ptr es:[bx + 8]                 
  123A  push word ptr es:[bx + 0x46]            
  123E  push word ptr es:[bx + 0x44]            
  1242  lcall 0, 0xffff                         ; BlitBackdrop
  1247  add sp, 0x10                            
  124A  les bx, ptr [bp + 6]                    
  124D  push word ptr es:[bx + 0x18]            
  1251  push word ptr es:[bx + 0x16]            
  1255  lcall 0, 0xffff                         ; cImage::Rect
  125A  add sp, 4                               
  125D  push dx                                 
  125E  push ax                                 
  125F  push word ptr [bp - 0x2a]               
  1262  push word ptr [bp - 0x2c]               
  1265  lcall 0, 0xffff                         ; cImage::Rect
  126A  add sp, 4                               
  126D  push dx                                 
  126E  push ax                                 
  126F  les bx, ptr [bp + 6]                    
  1272  les bx, ptr es:[bx + 8]                 
L_1276:
  1276  push word ptr es:[bx + 0x18]            
  127A  push word ptr es:[bx + 0x16]            
  127E  push word ptr [bp - 0x2a]               
  1281  push word ptr [bp - 0x2c]               
  1284  lcall 0, 0xffff                         ; DrawMasked
  1289  add sp, 0x10                            
  128C  les bx, ptr [bp + 6]                    
  128F  push word ptr es:[bx + 0x34]            
  1293  push word ptr es:[bx + 0x32]            
  1297  push word ptr es:[bx + 0x30]            
  129B  push word ptr es:[bx + 0x2e]            
  129F  lcall 0, 0xffff                         ; cRect::Copy
  12A4  add sp, 8                               
  12A7  les bx, ptr [bp + 6]                    
  12AA  les bx, ptr es:[bx + 8]                 
  12AE  push word ptr es:[bx + 0x14]            
  12B2  push word ptr es:[bx + 0x12]            
  12B6  lcall 0, 0xffff                         ; cRect::Top
  12BB  add sp, 4                               
  12BE  push ax                                 
  12BF  les bx, ptr [bp + 6]                    
  12C2  les bx, ptr es:[bx + 8]                 
  12C6  push word ptr es:[bx + 0x14]            
  12CA  push word ptr es:[bx + 0x12]            
  12CE  lcall 0, 0xffff                         ; cRect::Left
  12D3  add sp, 4                               
  12D6  push ax                                 
  12D7  les bx, ptr [bp + 6]                    
  12DA  push word ptr es:[bx + 0x30]            
  12DE  push word ptr es:[bx + 0x2e]            
  12E2  lcall 0, 0xffff                         ; cRect::Offset
  12E7  add sp, 8                               
  12EA  les bx, ptr [bp + 6]                    
  12ED  les bx, ptr es:[bx + 8]                 
  12F1  push word ptr es:[bx + 0x18]            
  12F5  push word ptr es:[bx + 0x16]            
  12F9  les bx, ptr [bp + 6]                    
  12FC  push word ptr es:[bx + 0x18]            
  1300  push word ptr es:[bx + 0x16]            
  1304  push word ptr es:[bx + 0x1c]            
  1308  push word ptr es:[bx + 0x1a]            
  130C  lcall 0, 0xffff                         ; cDissolve::Attach
  1311  add sp, 0xc                             
L_1314:
  1314  mov ax, word ptr [bp - 0x30]            
  1317  or ax, word ptr [bp - 0x2e]             
  131A  je 0x132a                               
  131C  push word ptr [bp - 0x2e]               
  131F  push word ptr [bp - 0x30]               
  1322  lcall 0, 0xffff                         ; operator_delete_far
  1327  add sp, 4                               
L_132A:
  132A  mov ax, word ptr [bp - 0x2c]            
  132D  or ax, word ptr [bp - 0x2a]             
  1330  je 0x1340                               
  1332  push word ptr [bp - 0x2a]               
  1335  push word ptr [bp - 0x2c]               
  1338  lcall 0, 0xffff                         ; operator_delete_far
  133D  add sp, 4                               
L_1340:
  1340  lcall 0, 0xffff                         ; PopErrorFrame
  1345  jmp 0x1392                              
L_1347:
  1347  mov ax, word ptr [bp - 0x30]            
  134A  or ax, word ptr [bp - 0x2e]             
  134D  je 0x135d                               
  134F  push word ptr [bp - 0x2e]               
  1352  push word ptr [bp - 0x30]               
  1355  lcall 0, 0xffff                         ; operator_delete_far
  135A  add sp, 4                               
L_135D:
  135D  mov ax, word ptr [bp - 0x2c]            
  1360  or ax, word ptr [bp - 0x2a]             
  1363  je 0x1373                               
  1365  push word ptr [bp - 0x2a]               
  1368  push word ptr [bp - 0x2c]               
  136B  lcall 0, 0xffff                         ; operator_delete_far
  1370  add sp, 4                               
L_1373:
  1373  cmp byte ptr [bp - 0x51], 0             ; "d C++ - Copyright 1994 Borland Intl."
  1377  je 0x1392                               
  1379  lcall 0, 0xffff                         ; PopErrorFrame
  137E  push word ptr [0x9860]                  
  1382  push word ptr [0x985e]                  
  1386  push word ptr [0x985c]                  
  138A  lcall 0, 0xffff                         ; rtl_throw_helper
  138F  add sp, 6                               
L_1392:
  1392  mov ax, word ptr [bp - 0x28]            
  1395  mov word ptr ss:[0x14], ax              
L_1399:
  1399  pop di                                  
  139A  pop si                                  
  139B  lea sp, [bp - 2]                        
  139E  pop ds                                  
  139F  pop bp                                  
  13A0  dec bp                                  
  13A1  retf                                    

;--- cStaticArt::Init (seg20:13A2) ------------------------------
  13A2  mov ax, ss                              
  13A4  nop                                     
  13A5  inc bp                                  
  13A6  push bp                                 
  13A7  mov bp, sp                              
  13A9  push ds                                 
  13AA  mov ds, ax                              
  13AC  push si                                 
  13AD  push di                                 
  13AE  push word ptr [bp + 8]                  
  13B1  push word ptr [bp + 6]                  
  13B4  lcall 0, 0xffff                         ; cArt::vf0
  13B9  add sp, 4                               
  13BC  les bx, ptr [bp + 6]                    
  13BF  mov word ptr es:[bx + 0x1c], 0          
  13C5  mov word ptr es:[bx + 0x1a], 0          
  13CB  mov word ptr es:[bx + 0x20], 0          
  13D1  mov word ptr es:[bx + 0x1e], 0          
  13D7  pop di                                  
  13D8  pop si                                  
  13D9  pop ds                                  
  13DA  pop bp                                  
  13DB  dec bp                                  
  13DC  retf                                    

;--- sub_20_13DD (seg20:13DD) ------------------------------
  13DD  db 0xff                                 
  13DE  inc word ptr [bx + si]                  
  13E0  add byte ptr [bx - 0x5e0], al           
  13E4  inc word ptr [bx + si]                  
  13E6  add byte ptr [bx + si], al              
  13E8  add byte ptr [bx + si], al              
  13EA  add bh, bh                              ; seg15:2133
  13EC  inc word ptr [bx + si]                  
  13EE  add byte ptr [bx - 0x9e0], al           
  13F2  inc word ptr [bx + si]                  
  13F4  add byte ptr [bx + si], al              
  13F6  add byte ptr [bx + si], al              
  13F8  add byte ptr [bx + si], al              
  13FA  add byte ptr [bx + si], al              
  13FC  add al, bl                              
  13FE  inc word ptr [bx + si]                  
  1400  add byte ptr [di], al                   
  1402  add byte ptr [bx + si], al              
  1404  add bh, bh                              
  1406  inc word ptr [0x500]                    
  140A  add byte ptr [bx + si], al              
  140C  add bh, bh                              ; seg20:13DD
  140E  inc word ptr [bx + si]                  
  1410  add byte ptr [di], al                   
  1412  add byte ptr [bx + si], al              
  1414  add bh, bh                              
  1416  call word ptr [0x500]                   
  141A  add byte ptr [bx + si], al              
  141C  add bh, bh                              ; seg20:13EB
  141E  dec word ptr [si - 0x6f30]              
  1422  inc bp                                  
  1423  push bp                                 
  1424  mov bp, sp                              
  1426  push ds                                 
  1427  mov ds, ax                              
  1429  sub sp, 0x26                            
  142C  push si                                 
  142D  push di                                 
  142E  mov ax, 0xffff                          ; SEG cStaticArt::Init
  1431  mov bx, 0xffff                          ; seg20:13F9
  1434  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1439  push word ptr [bp + 8]                  
  143C  push word ptr [bp + 6]                  
  143F  lcall 0, 0xffff                         ; cArt::vf1
  1444  add sp, 4                               
  1447  push 0x15                               
  1449  lcall 0, 0xffff                         ; operator_new
  144E  pop cx                                  
  144F  mov word ptr [bp - 4], dx               
  1452  mov word ptr [bp - 6], ax               
  1455  or ax, dx                               
  1457  je 0x1496                               
  1459  mov word ptr [bp - 0x1c], 0xe           
  145E  les bx, ptr [bp - 6]                    
  1461  mov word ptr es:[bx + 2], 0x82c9        
  1467  add word ptr ss:[0x10], 1               
  146D  adc word ptr ss:[0x12], 0               
  1473  mov word ptr es:[bx + 2], 0x82f4        
  1479  add word ptr ss:[0x10], 1               
  147F  adc word ptr ss:[0x12], 0               
  1485  sub word ptr ss:[0x10], 2               
  148B  sbb word ptr ss:[0x12], 0               
  1491  mov word ptr [bp - 0x1c], 6             
L_1496:
  1496  mov dx, word ptr [bp - 4]               
  1499  mov ax, word ptr [bp - 6]               
  149C  push dx                                 
  149D  push ax                                 
  149E  lcall 0, 0xffff                         ; ConstructObject
  14A3  add sp, 4                               
  14A6  les bx, ptr [bp + 6]                    
  14A9  mov word ptr es:[bx + 0x1c], dx         
  14AD  mov word ptr es:[bx + 0x1a], ax         
  14B1  push 8                                  
  14B3  lcall 0, 0xffff                         ; operator_new
  14B8  pop cx                                  
  14B9  mov word ptr [bp - 8], dx               
  14BC  mov word ptr [bp - 0xa], ax             
  14BF  or ax, dx                               
  14C1  je 0x1500                               
  14C3  mov word ptr [bp - 0x1c], 0x1e          
  14C8  les bx, ptr [bp - 0xa]                  
  14CB  mov word ptr es:[bx + 2], 0x82c9        
  14D1  add word ptr ss:[0x10], 1               
  14D7  adc word ptr ss:[0x12], 0               
  14DD  mov word ptr es:[bx + 2], 0x89c6        
  14E3  add word ptr ss:[0x10], 1               
  14E9  adc word ptr ss:[0x12], 0               
  14EF  sub word ptr ss:[0x10], 2               
  14F5  sbb word ptr ss:[0x12], 0               
  14FB  mov word ptr [bp - 0x1c], 0x16          
L_1500:
  1500  mov dx, word ptr [bp - 8]               
  1503  mov ax, word ptr [bp - 0xa]             
  1506  push dx                                 
  1507  push ax                                 
  1508  lcall 0, 0xffff                         ; ConstructObject
  150D  add sp, 4                               
  1510  les bx, ptr [bp + 6]                    
  1513  mov word ptr es:[bx + 0x20], dx         
  1517  mov word ptr es:[bx + 0x1e], ax         
  151B  mov ax, word ptr [bp - 0x28]            
  151E  mov word ptr ss:[0x14], ax              
  1522  pop di                                  
  1523  pop si                                  
  1524  lea sp, [bp - 2]                        
  1527  pop ds                                  
  1528  pop bp                                  
  1529  dec bp                                  
  152A  retf                                    

;--- cStaticArt::vf2 (seg20:152B) ------------------------------
  152B  mov ax, ss                              
  152D  nop                                     
  152E  inc bp                                  
  152F  push bp                                 
  1530  mov bp, sp                              
  1532  push ds                                 
  1533  mov ds, ax                              
  1535  push si                                 
  1536  push di                                 
  1537  sub word ptr ss:[0x10], 1               
  153D  sbb word ptr ss:[0x12], 0               
  1543  mov ax, word ptr [bp + 6]               
  1546  or ax, word ptr [bp + 8]                
  1549  jne 0x154e                              
  154B  jmp 0x15d0                              
L_154E:
  154E  les bx, ptr [bp + 6]                    
  1551  mov word ptr es:[bx + 2], 0x817d        
  1557  mov ax, word ptr es:[bx + 0x1a]         
  155B  or ax, word ptr es:[bx + 0x1c]          
  155F  je 0x1580                               
  1561  push word ptr es:[bx + 0x1c]            
  1565  push word ptr es:[bx + 0x1a]            
  1569  lcall 0, 0xffff                         ; operator_delete_far
  156E  add sp, 4                               
  1571  les bx, ptr [bp + 6]                    
  1574  mov word ptr es:[bx + 0x1c], 0          
  157A  mov word ptr es:[bx + 0x1a], 0          
L_1580:
  1580  les bx, ptr [bp + 6]                    
  1583  mov ax, word ptr es:[bx + 0x1e]         
  1587  or ax, word ptr es:[bx + 0x20]          
  158B  je 0x15ac                               
  158D  push word ptr es:[bx + 0x20]            
  1591  push word ptr es:[bx + 0x1e]            
  1595  lcall 0, 0xffff                         ; operator_delete_far
  159A  add sp, 4                               
  159D  les bx, ptr [bp + 6]                    
  15A0  mov word ptr es:[bx + 0x20], 0          
  15A6  mov word ptr es:[bx + 0x1e], 0          
L_15AC:
  15AC  push 0                                  
  15AE  push word ptr [bp + 8]                  
  15B1  push word ptr [bp + 6]                  
  15B4  lcall 0, 0xffff                         ; cArt::vf2
  15B9  add sp, 6                               
  15BC  test byte ptr [bp + 0xa], 1             
  15C0  je 0x15d0                               
  15C2  push word ptr [bp + 8]                  
  15C5  push word ptr [bp + 6]                  
  15C8  lcall 0, 0xffff                         ; operator_delete
  15CD  add sp, 4                               
L_15D0:
  15D0  pop di                                  
  15D1  pop si                                  
  15D2  pop ds                                  
  15D3  pop bp                                  
  15D4  dec bp                                  
  15D5  retf                                    

;--- cStaticArt::SetScene (seg20:15D6) ------------------------------
  15D6  mov ax, ss                              
  15D8  nop                                     
  15D9  inc bp                                  
  15DA  push bp                                 
  15DB  mov bp, sp                              
  15DD  push ds                                 
  15DE  mov ds, ax                              
  15E0  sub sp, 2                               
  15E3  push si                                 
  15E4  push di                                 
  15E5  push word ptr [bp + 8]                  
  15E8  push word ptr [bp + 6]                  
  15EB  lcall 0, 0xffff                         ; cArt::vf4
  15F0  add sp, 4                               
  15F3  les bx, ptr [bp + 6]                    
  15F6  push word ptr es:[bx + 0xa]             
  15FA  push word ptr [bp + 8]                  
  15FD  push bx                                 
  15FE  mov bx, word ptr es:[bx + 2]            
  1602  lcall [bx + 0x20]                       
  1605  add sp, 6                               
  1608  mov word ptr [bp - 4], ax               
  160B  les bx, ptr [bp + 6]                    
  160E  push word ptr es:[bx + 0x1c]            
  1612  push word ptr es:[bx + 0x1a]            
  1616  push ax                                 
  1617  push word ptr es:[bx + 0x12]            
  161B  push word ptr es:[bx + 0x10]            
  161F  lcall 0, 0xffff                         ; cArtFile::LoadImage
  1624  add sp, 0xa                             
  1627  les bx, ptr [bp + 6]                    
  162A  push word ptr es:[bx + 0x20]            
  162E  push word ptr es:[bx + 0x1e]            
  1632  push word ptr [bp - 4]                  
  1635  push word ptr es:[bx + 0x12]            
  1639  push word ptr es:[bx + 0x10]            
  163D  lcall 0, 0xffff                         ; cArtFile::LoadPalette
  1642  add sp, 0xa                             
  1645  les bx, ptr [bp + 6]                    
  1648  push word ptr es:[bx + 0x20]            
  164C  push word ptr es:[bx + 0x1e]            
  1650  push word ptr es:[bx + 0x1c]            
  1654  push word ptr es:[bx + 0x1a]            
  1658  lcall 0, 0xffff                         ; seg3:13BD
  165D  add sp, 8                               
  1660  les bx, ptr [bp + 6]                    
  1663  push word ptr es:[bx + 0x16]            
  1667  push word ptr es:[bx + 0x14]            
  166B  push word ptr es:[bx + 0xe]             
  166F  push word ptr es:[bx + 0xc]             
  1673  lcall 0, 0xffff                         ; FillScreenBlack
  1678  add sp, 8                               
  167B  push 0x100                              
  167E  push ds                                 
  167F  les bx, ptr [bp + 6]                    
  1682  les bx, ptr es:[bx + 0x1e]              
  1686  push word ptr es:[bx + 4]               
  168A  lcall 0, 0xffff                         ; DisplayPalette::SetAll
  168F  add sp, 6                               
  1692  les bx, ptr [bp + 6]                    
  1695  push word ptr es:[bx + 0x20]            
  1699  push word ptr es:[bx + 0x1e]            
  169D  lcall 0, 0xffff                         ; cColorTable::Commit
  16A2  add sp, 4                               
  16A5  push word ptr [bp + 8]                  
  16A8  push word ptr [bp + 6]                  
  16AB  lcall 0, 0xffff                         ; cStaticArt::vf6
  16B0  add sp, 4                               
  16B3  les bx, ptr [bp + 6]                    
  16B6  push word ptr es:[bx + 0xe]             
  16BA  push word ptr es:[bx + 0xc]             
  16BE  lcall 0, 0xffff                         ; cWindow::InvalidateAll
  16C3  add sp, 4                               
  16C6  lcall 0, 0xffff                         ; DisplayFlush
  16CB  pop di                                  
  16CC  pop si                                  
  16CD  pop cx                                  
  16CE  pop ds                                  
  16CF  pop bp                                  
  16D0  dec bp                                  
  16D1  retf                                    

;--- cStaticArt::vf6 (seg20:16D2) ------------------------------
  16D2  mov ax, ss                              
  16D4  nop                                     
  16D5  inc bp                                  
  16D6  push bp                                 
  16D7  mov bp, sp                              
  16D9  push ds                                 
  16DA  mov ds, ax                              
  16DC  sub sp, 0x400                           
  16E0  push si                                 
  16E1  push di                                 
  16E2  les bx, ptr [bp + 6]                    
  16E5  les bx, ptr es:[bx + 0x1e]              
  16E9  mov si, word ptr es:[bx + 4]            
  16ED  push ss                                 
  16EE  pop es                                  
  16EF  lea di, [bp - 0x402]                    
  16F3  cld                                     
  16F4  mov cx, 0x200                           
  16F7  rep movsw word ptr es:[di], word ptr [si]
  16F9  push 0x100                              
  16FC  push ds                                 
  16FD  les bx, ptr [bp + 6]                    
  1700  les bx, ptr es:[bx + 0x1e]              
  1704  push word ptr es:[bx + 4]               
  1708  lcall 0, 0xffff                         ; DisplayPalette::SetAll
  170D  add sp, 6                               
  1710  les bx, ptr [bp + 6]                    
  1713  push word ptr es:[bx + 0x20]            
  1717  push word ptr es:[bx + 0x1e]            
  171B  lcall 0, 0xffff                         ; cColorTable::Commit
  1720  add sp, 4                               
  1723  push ds                                 
  1724  pop es                                  
  1725  push es                                 
  1726  les bx, ptr [bp + 6]                    
  1729  les bx, ptr es:[bx + 0x1e]              
  172D  mov di, word ptr es:[bx + 4]            
  1731  mov ax, ss                              
  1733  lea si, [bp - 0x402]                    
  1737  cld                                     
  1738  mov cx, 0x200                           
  173B  pop es                                  
  173C  push ds                                 
  173D  mov ds, ax                              
  173F  rep movsw word ptr es:[di], word ptr [si]
  1741  pop ds                                  
  1742  push 0                                  
  1744  les bx, ptr [bp + 6]                    
  1747  push word ptr es:[bx + 0x16]            
  174B  push word ptr es:[bx + 0x14]            
  174F  push word ptr es:[bx + 0x1c]            
  1753  push word ptr es:[bx + 0x1a]            
  1757  lcall 0, 0xffff                         ; cImage::Rect
  175C  add sp, 4                               
  175F  push dx                                 
  1760  push ax                                 
  1761  les bx, ptr [bp + 6]                    
  1764  push word ptr es:[bx + 0xe]             
  1768  push word ptr es:[bx + 0xc]             
  176C  push word ptr es:[bx + 0x1c]            
  1770  push word ptr es:[bx + 0x1a]            
  1774  lcall 0, 0xffff                         ; MarkBlitDirty
  1779  add sp, 0x12                            
  177C  pop di                                  
  177D  pop si                                  
  177E  lea sp, [bp - 2]                        
  1781  pop ds                                  
  1782  pop bp                                  
  1783  dec bp                                  
  1784  retf                                    

;--- cStaticArt::CommitPalette (seg20:1785) ------------------------------
  1785  mov ax, ss                              
  1787  nop                                     
  1788  inc bp                                  
  1789  push bp                                 
  178A  mov bp, sp                              
  178C  push ds                                 
  178D  mov ds, ax                              
  178F  push si                                 
  1790  push di                                 
  1791  les bx, ptr [bp + 6]                    
  1794  push word ptr es:[bx + 0x20]            
  1798  push word ptr es:[bx + 0x1e]            
  179C  lcall 0, 0xffff                         ; cColorTable::Commit
  17A1  add sp, 4                               
  17A4  pop di                                  
  17A5  pop si                                  
  17A6  pop ds                                  
  17A7  pop bp                                  
  17A8  dec bp                                  
  17A9  retf                                    

;--- cStaticArt::vf8_AlmanacId (seg20:17AA) ------------------------------
  17AA  mov ax, ss                              
  17AC  nop                                     
  17AD  inc bp                                  
  17AE  push bp                                 
  17AF  mov bp, sp                              
  17B1  push ds                                 
  17B2  mov ds, ax                              
  17B4  push si                                 
  17B5  push di                                 
  17B6  push word ptr [bp + 0xa]                
  17B9  lcall 0, 0xffff                         ; cStaticArt::AlmanacIdFor
  17BE  pop cx                                  
  17BF  pop di                                  
  17C0  pop si                                  
  17C1  pop ds                                  
  17C2  pop bp                                  
  17C3  dec bp                                  
  17C4  retf                                    

;--- cStaticArt::AlmanacIdFor (seg20:17C5) ------------------------------
  17C5  mov ax, ss                              
  17C7  nop                                     
  17C8  inc bp                                  
  17C9  push bp                                 
  17CA  mov bp, sp                              
  17CC  push ds                                 
  17CD  mov ds, ax                              
  17CF  push si                                 
  17D0  push di                                 
  17D1  mov ax, word ptr [bp + 6]               
  17D4  imul ax, ax, 0xa                        
  17D7  add ax, 0xc8                            
  17DA  pop di                                  
  17DB  pop si                                  
  17DC  pop ds                                  
  17DD  pop bp                                  
  17DE  dec bp                                  
  17DF  retf                                    

;--- cStaticArt::vf9_SetAlmanacIndex (seg20:17E0) ------------------------------
  17E0  mov ax, ss                              
  17E2  nop                                     
  17E3  inc bp                                  
  17E4  push bp                                 
  17E5  mov bp, sp                              
  17E7  push ds                                 
  17E8  mov ds, ax                              
  17EA  push si                                 
  17EB  push di                                 
  17EC  les bx, ptr [bp + 6]                    
  17EF  mov ax, word ptr [bp + 0xa]             
  17F2  sub ax, word ptr es:[bx + 0xa]          
  17F6  add word ptr es:[bx + 0x18], ax         
  17FA  push word ptr [bp + 8]                  
  17FD  push bx                                 
  17FE  mov bx, word ptr es:[bx + 2]            
  1802  lcall [bx + 0x10]                       
  1805  add sp, 4                               
  1808  pop di                                  
  1809  pop si                                  
  180A  pop ds                                  
  180B  pop bp                                  
  180C  dec bp                                  
  180D  retf                                    
