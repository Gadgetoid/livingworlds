; ================ SEGMENT 12 (CODE) len=0x1FC1 file=0x18800 ================

;--- cJul::vf0 (seg12:0000) ------------------------------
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
  005D  mov word ptr es:[bx + 0x8a], 0          
  0064  mov word ptr es:[bx + 0x88], 0          
  006B  pop di                                  
  006C  pop si                                  
  006D  pop ds                                  
  006E  pop bp                                  
  006F  dec bp                                  
  0070  retf                                    

;--- sub_12_0071 (seg12:0071) ------------------------------
  0071  db 0xff                                 
  0072  inc word ptr [bx + si]                  
  0074  add byte ptr [bx - 0x5e0], al           
  0078  inc word ptr [bx + si]                  
  007A  add byte ptr [bx + si], al              
  007C  add byte ptr [bx + si], al              
  007E  add bh, bh                              ; seg6:12AA
  0080  inc word ptr [bx + si]                  
  0082  add byte ptr [bx - 0x9e0], al           
  0086  inc word ptr [bx + si]                  
  0088  add byte ptr [bx + si], al              
  008A  add byte ptr [bx + si], al              
  008C  add bh, bh                              ; seg6:12AA
  008E  inc word ptr [bx + si]                  
  0090  add byte ptr [bx - 0xde0], al           
  0094  inc word ptr [bx + si]                  
  0096  add byte ptr [bx + si], al              
  0098  add byte ptr [bx + si], al              
  009A  add byte ptr [bx + si], al              
  009C  add byte ptr [bx + si], al              
  009E  add ah, dl                              
  00A0  inc word ptr [bx + si]                  
  00A2  add byte ptr [di], al                   
  00A4  add byte ptr [bx + si], al              
  00A6  add bh, bh                              
  00A8  inc word ptr [0x500]                    
  00AC  add byte ptr [bx + si], al              
  00AE  add bh, bh                              ; seg12:0071
  00B0  inc word ptr [bx + si]                  
  00B2  add byte ptr [di], al                   
  00B4  add byte ptr [bx + si], al              
  00B6  add bh, bh                              
  00B8  call word ptr [0x500]                   
  00BC  add byte ptr [bx + si], al              
  00BE  add bh, bh                              ; seg12:007F
  00C0  inc word ptr [bx + si]                  
  00C2  add byte ptr [di], al                   
  00C4  add byte ptr [bx + si], al              
  00C6  add bh, bh                              
  00C8  jmp word ptr [0x500]                    
  00CC  add byte ptr [bx + si], al              
  00CE  add bh, bh                              ; seg12:008D
  00D0  dec word ptr [si - 0x6f30]              
  00D4  inc bp                                  
  00D5  push bp                                 
  00D6  mov bp, sp                              
  00D8  push ds                                 
  00D9  mov ds, ax                              
  00DB  sub sp, 0x2a                            
  00DE  push si                                 
  00DF  push di                                 
  00E0  mov ax, 0xffff                          ; SEG cJul::vf0
  00E3  mov bx, 0xffff                          ; seg12:009B
  00E6  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  00EB  push word ptr [bp + 8]                  
  00EE  push word ptr [bp + 6]                  
  00F1  lcall 0, 0xffff                         ; cMonth::CreateMembers
  00F6  add sp, 4                               
  00F9  les bx, ptr [bp + 6]                    
  00FC  mov word ptr es:[bx + 0xe], 0x1b58      
  0102  push 0xc                                
  0104  lcall 0, 0xffff                         ; operator_new
  0109  pop cx                                  
  010A  mov word ptr [bp - 4], dx               
  010D  mov word ptr [bp - 6], ax               
  0110  or ax, dx                               
  0112  je 0x151                                
  0114  mov word ptr [bp - 0x20], 0xe           
  0119  les bx, ptr [bp - 6]                    
  011C  mov word ptr es:[bx + 2], 0x82c9        
  0122  add word ptr ss:[0x10], 1               
  0128  adc word ptr ss:[0x12], 0               
  012E  mov word ptr es:[bx + 2], 0x85a2        
  0134  add word ptr ss:[0x10], 1               
  013A  adc word ptr ss:[0x12], 0               
  0140  sub word ptr ss:[0x10], 2               
  0146  sbb word ptr ss:[0x12], 0               
  014C  mov word ptr [bp - 0x20], 6             
L_0151:
  0151  mov dx, word ptr [bp - 4]               
  0154  mov ax, word ptr [bp - 6]               
  0157  push dx                                 
  0158  push ax                                 
  0159  lcall 0, 0xffff                         ; ConstructObject
  015E  add sp, 4                               
  0161  les bx, ptr [bp + 6]                    
  0164  mov word ptr es:[bx + 0x7e], dx         
  0168  mov word ptr es:[bx + 0x7c], ax         
  016C  push 0xc                                
  016E  lcall 0, 0xffff                         ; operator_new
  0173  pop cx                                  
  0174  mov word ptr [bp - 8], dx               
  0177  mov word ptr [bp - 0xa], ax             
  017A  or ax, dx                               
  017C  je 0x1bb                                
  017E  mov word ptr [bp - 0x20], 0x1e          
  0183  les bx, ptr [bp - 0xa]                  
  0186  mov word ptr es:[bx + 2], 0x82c9        
  018C  add word ptr ss:[0x10], 1               
  0192  adc word ptr ss:[0x12], 0               
  0198  mov word ptr es:[bx + 2], 0x85a2        
  019E  add word ptr ss:[0x10], 1               
  01A4  adc word ptr ss:[0x12], 0               
  01AA  sub word ptr ss:[0x10], 2               
  01B0  sbb word ptr ss:[0x12], 0               
  01B6  mov word ptr [bp - 0x20], 0x16          
L_01BB:
  01BB  mov dx, word ptr [bp - 8]               
  01BE  mov ax, word ptr [bp - 0xa]             
  01C1  push dx                                 
  01C2  push ax                                 
  01C3  lcall 0, 0xffff                         ; ConstructObject
  01C8  add sp, 4                               
  01CB  les bx, ptr [bp + 6]                    
  01CE  mov word ptr es:[bx + 0x82], dx         
  01D3  mov word ptr es:[bx + 0x80], ax         
  01D8  push 0xc                                
  01DA  lcall 0, 0xffff                         ; operator_new
  01DF  pop cx                                  
  01E0  mov word ptr [bp - 0xc], dx             
  01E3  mov word ptr [bp - 0xe], ax             
  01E6  or ax, dx                               
  01E8  je 0x227                                
  01EA  mov word ptr [bp - 0x20], 0x2e          
  01EF  les bx, ptr [bp - 0xe]                  
  01F2  mov word ptr es:[bx + 2], 0x82c9        
  01F8  add word ptr ss:[0x10], 1               
  01FE  adc word ptr ss:[0x12], 0               
  0204  mov word ptr es:[bx + 2], 0x85a2        
  020A  add word ptr ss:[0x10], 1               
  0210  adc word ptr ss:[0x12], 0               
  0216  sub word ptr ss:[0x10], 2               
  021C  sbb word ptr ss:[0x12], 0               
  0222  mov word ptr [bp - 0x20], 0x26          
L_0227:
  0227  mov dx, word ptr [bp - 0xc]             
  022A  mov ax, word ptr [bp - 0xe]             
  022D  push dx                                 
  022E  push ax                                 
  022F  lcall 0, 0xffff                         ; ConstructObject
  0234  add sp, 4                               
  0237  les bx, ptr [bp + 6]                    
  023A  mov word ptr es:[bx + 0x8a], dx         
  023F  mov word ptr es:[bx + 0x88], ax         
  0244  mov ax, word ptr [bp - 0x2c]            
  0247  mov word ptr ss:[0x14], ax              
  024B  pop di                                  
  024C  pop si                                  
  024D  lea sp, [bp - 2]                        
  0250  pop ds                                  
  0251  pop bp                                  
  0252  dec bp                                  
  0253  retf                                    

;--- cJul::vf2 (seg12:0254) ------------------------------
  0254  mov ax, ss                              
  0256  nop                                     
  0257  inc bp                                  
  0258  push bp                                 
  0259  mov bp, sp                              
  025B  push ds                                 
  025C  mov ds, ax                              
  025E  push si                                 
  025F  push di                                 
  0260  sub word ptr ss:[0x10], 1               
  0266  sbb word ptr ss:[0x12], 0               
  026C  mov ax, word ptr [bp + 6]               
  026F  or ax, word ptr [bp + 8]                
  0272  jne 0x277                               
  0274  jmp 0x3bb                               
L_0277:
  0277  les bx, ptr [bp + 6]                    
  027A  mov word ptr es:[bx + 2], 0x87ba        
  0280  mov ax, word ptr es:[bx + 0x74]         
  0284  or ax, word ptr es:[bx + 0x76]          
  0288  je 0x2a9                                
  028A  push word ptr es:[bx + 0x76]            
  028E  push word ptr es:[bx + 0x74]            
  0292  lcall 0, 0xffff                         ; operator_delete_far
  0297  add sp, 4                               
  029A  les bx, ptr [bp + 6]                    
  029D  mov word ptr es:[bx + 0x76], 0          
  02A3  mov word ptr es:[bx + 0x74], 0          
L_02A9:
  02A9  les bx, ptr [bp + 6]                    
  02AC  mov ax, word ptr es:[bx + 0x78]         
  02B0  or ax, word ptr es:[bx + 0x7a]          
  02B4  je 0x2d5                                
  02B6  push word ptr es:[bx + 0x7a]            
  02BA  push word ptr es:[bx + 0x78]            
  02BE  lcall 0, 0xffff                         ; operator_delete_far
  02C3  add sp, 4                               
  02C6  les bx, ptr [bp + 6]                    
  02C9  mov word ptr es:[bx + 0x7a], 0          
  02CF  mov word ptr es:[bx + 0x78], 0          
L_02D5:
  02D5  les bx, ptr [bp + 6]                    
  02D8  mov ax, word ptr es:[bx + 0x7c]         
  02DC  or ax, word ptr es:[bx + 0x7e]          
  02E0  je 0x301                                
  02E2  push word ptr es:[bx + 0x7e]            
  02E6  push word ptr es:[bx + 0x7c]            
  02EA  lcall 0, 0xffff                         ; operator_delete_far
  02EF  add sp, 4                               
  02F2  les bx, ptr [bp + 6]                    
  02F5  mov word ptr es:[bx + 0x7e], 0          
  02FB  mov word ptr es:[bx + 0x7c], 0          
L_0301:
  0301  les bx, ptr [bp + 6]                    
  0304  mov ax, word ptr es:[bx + 0x80]         
  0309  or ax, word ptr es:[bx + 0x82]          
  030E  je 0x333                                
  0310  push word ptr es:[bx + 0x82]            
  0315  push word ptr es:[bx + 0x80]            
  031A  lcall 0, 0xffff                         ; operator_delete_far
  031F  add sp, 4                               
  0322  les bx, ptr [bp + 6]                    
  0325  mov word ptr es:[bx + 0x82], 0          
  032C  mov word ptr es:[bx + 0x80], 0          
L_0333:
  0333  les bx, ptr [bp + 6]                    
  0336  mov ax, word ptr es:[bx + 0x84]         
  033B  or ax, word ptr es:[bx + 0x86]          
  0340  je 0x365                                
  0342  push word ptr es:[bx + 0x86]            
  0347  push word ptr es:[bx + 0x84]            
  034C  lcall 0, 0xffff                         ; operator_delete_far
  0351  add sp, 4                               
  0354  les bx, ptr [bp + 6]                    
  0357  mov word ptr es:[bx + 0x86], 0          
  035E  mov word ptr es:[bx + 0x84], 0          
L_0365:
  0365  les bx, ptr [bp + 6]                    
  0368  mov ax, word ptr es:[bx + 0x88]         
  036D  or ax, word ptr es:[bx + 0x8a]          
  0372  je 0x397                                
  0374  push word ptr es:[bx + 0x8a]            
  0379  push word ptr es:[bx + 0x88]            
  037E  lcall 0, 0xffff                         ; operator_delete_far
  0383  add sp, 4                               
  0386  les bx, ptr [bp + 6]                    
  0389  mov word ptr es:[bx + 0x8a], 0          
  0390  mov word ptr es:[bx + 0x88], 0          
L_0397:
  0397  push 0                                  
  0399  push word ptr [bp + 8]                  
  039C  push word ptr [bp + 6]                  
  039F  lcall 0, 0xffff                         ; cMonth::Destroy
  03A4  add sp, 6                               
  03A7  test byte ptr [bp + 0xa], 1             
  03AB  je 0x3bb                                
  03AD  push word ptr [bp + 8]                  
  03B0  push word ptr [bp + 6]                  
  03B3  lcall 0, 0xffff                         ; operator_delete
  03B8  add sp, 4                               
L_03BB:
  03BB  pop di                                  
  03BC  pop si                                  
  03BD  pop ds                                  
  03BE  pop bp                                  
  03BF  dec bp                                  
  03C0  retf                                    

;--- cJul::vf7 (seg12:03C1) ------------------------------
  03C1  mov ax, ss                              
  03C3  nop                                     
  03C4  inc bp                                  
  03C5  push bp                                 
  03C6  mov bp, sp                              
  03C8  push ds                                 
  03C9  mov ds, ax                              
  03CB  push si                                 
  03CC  push di                                 
  03CD  push word ptr [bp + 0xc]                
  03D0  push word ptr [bp + 0xa]                
  03D3  push word ptr [bp + 8]                  
  03D6  push word ptr [bp + 6]                  
  03D9  lcall 0, 0xffff                         ; cMonth::AttachArt
  03DE  add sp, 8                               
  03E1  les bx, ptr [bp + 6]                    
  03E4  push word ptr es:[bx + 0x2e]            
  03E8  push word ptr es:[bx + 0x2c]            
  03EC  push 0x1b58                             
  03EF  push word ptr es:[bx + 0x32]            
  03F3  push word ptr es:[bx + 0x30]            
  03F7  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  03FC  add sp, 0xa                             
  03FF  les bx, ptr [bp + 6]                    
  0402  push word ptr es:[bx + 0x3e]            
  0406  push word ptr es:[bx + 0x3c]            
  040A  push 0x1b58                             
  040D  push word ptr es:[bx + 0x32]            
  0411  push word ptr es:[bx + 0x30]            
  0415  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  041A  add sp, 0xa                             
  041D  les bx, ptr [bp + 6]                    
  0420  push word ptr es:[bx + 0x3a]            
  0424  push word ptr es:[bx + 0x38]            
  0428  push 0x1b58                             
  042B  push word ptr es:[bx + 0x32]            
  042F  push word ptr es:[bx + 0x30]            
  0433  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  0438  add sp, 0xa                             
  043B  les bx, ptr [bp + 6]                    
  043E  push word ptr es:[bx + 0x46]            
  0442  push word ptr es:[bx + 0x44]            
  0446  push 0x1b5a                             
  0449  push word ptr es:[bx + 0x32]            
  044D  push word ptr es:[bx + 0x30]            
  0451  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0456  add sp, 0xa                             
  0459  pop di                                  
  045A  pop si                                  
  045B  pop ds                                  
  045C  pop bp                                  
  045D  dec bp                                  
  045E  retf                                    

;--- sub_12_045F (seg12:045F) ------------------------------
  045F  db 0xff                                 
  0460  inc word ptr [bx + si]                  
  0462  add byte ptr [bx - 0x5e0], al           
  0466  inc word ptr [bx + si]                  
  0468  add byte ptr [bx + si], al              
  046A  add byte ptr [bx + si], al              
  046C  add bh, bh                              ; seg8:1B48
  046E  inc word ptr [bx + si]                  
  0470  add byte ptr [bx - 0x9e0], al           
  0474  inc word ptr [bx + si]                  
  0476  add byte ptr [bx + si], al              
  0478  add byte ptr [bx + si], al              
  047A  add bh, bh                              ; seg8:1B5B
  047C  inc word ptr [bx + si]                  
  047E  add byte ptr [bx - 0xde0], al           
  0482  inc word ptr [bx + si]                  
  0484  add byte ptr [bx + si], al              
  0486  add byte ptr [bx + si], al              
  0488  add bh, bh                              ; seg6:12E4
  048A  inc word ptr [bx + si]                  
  048C  add byte ptr [bx - 0x11e0], al          
  0490  inc word ptr [bx + si]                  
  0492  add byte ptr [bx + si], al              
  0494  add byte ptr [bx + si], al              
  0496  add bh, bh                              ; seg9:1A1A
  0498  inc word ptr [bx + si]                  
  049A  add byte ptr [bx - 0x15e0], al          
  049E  inc word ptr [bx + si]                  
  04A0  add byte ptr [bx + si], al              
  04A2  add byte ptr [bx + si], al              
  04A4  add bh, bh                              ; seg12:112D
  04A6  inc word ptr [bx + si]                  
  04A8  add byte ptr [bx - 0x19e0], al          
  04AC  inc word ptr [bx + si]                  
  04AE  add byte ptr [bx + si], al              
  04B0  add byte ptr [bx + si], al              
  04B2  add byte ptr [bx + si], al              
  04B4  add byte ptr [bx + si], al              
  04B6  add al, cl                              
  04B8  inc word ptr [bx + si]                  
  04BA  add byte ptr [di], al                   
  04BC  add byte ptr [bx + si], al              
  04BE  add bh, bh                              
  04C0  inc word ptr [0x500]                    
  04C4  add byte ptr [bx + si], al              
  04C6  add bh, bh                              ; seg12:045F
  04C8  inc word ptr [bx + si]                  
  04CA  add byte ptr [di], al                   
  04CC  add byte ptr [bx + si], al              
  04CE  add bh, bh                              
  04D0  call word ptr [0x500]                   
  04D4  add byte ptr [bx + si], al              
  04D6  add bh, bh                              ; seg12:046D
  04D8  inc word ptr [bx + si]                  
  04DA  add byte ptr [di], al                   
  04DC  add byte ptr [bx + si], al              
  04DE  add bh, bh                              
  04E0  jmp word ptr [0x500]                    
  04E4  add byte ptr [bx + si], al              
  04E6  add bh, bh                              ; seg12:047B
  04E8  inc word ptr [bx + si]                  
  04EA  add byte ptr [di], al                   
  04EC  add byte ptr [bx + si], al              
  04EE  add bh, bh                              
  04F0  push word ptr [0x500]                   
  04F4  add byte ptr [bx + si], al              
  04F6  add bh, bh                              ; seg12:0489
  04F8  inc word ptr [bx + si]                  
  04FA  add byte ptr [di], al                   
  04FC  add byte ptr [bx + si], al              
  04FE  add bh, bh                              
  0500  inc word ptr [bp]                       
  0503  add ax, 0                               
  0506  add bh, bh                              ; seg12:0497
  0508  inc word ptr [bx + si]                  
  050A  add byte ptr [di], al                   
  050C  add byte ptr [bx + si], al              
  050E  add bh, bh                              
  0510  call word ptr [bp]                      
  0513  add ax, 0                               
  0516  add bh, bh                              ; seg12:04A5
  0518  dec word ptr [si - 0x6f30]              
  051C  inc bp                                  
  051D  push bp                                 
  051E  mov bp, sp                              
  0520  push ds                                 
  0521  mov ds, ax                              
  0523  sub sp, 0x62                            ; " 1994 Borland Intl."
  0526  push si                                 
  0527  push di                                 
  0528  mov ax, 0xffff                          ; SEG cJul::vf0
  052B  mov bx, 0xffff                          ; seg12:04B3
  052E  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0533  mov word ptr [bp - 0x3a], 0             
  0538  mov word ptr [bp - 0x3c], 0             
  053D  mov word ptr [bp - 0x3e], 0             
  0542  mov word ptr [bp - 0x40], 0             
  0547  mov word ptr [bp - 0x42], 0             
  054C  mov word ptr [bp - 0x44], 0             
  0551  push ss                                 
  0552  lea ax, [bp - 0x64]                     ; "994 Borland Intl."
  0555  push ax                                 
  0556  lcall 0, 0xffff                         ; PushErrorFrame
  055B  add sp, 4                               
  055E  push ss                                 
  055F  lea ax, [bp - 0x62]                     ; " 1994 Borland Intl."
  0562  push ax                                 
  0563  lcall 0, 0xffff                         ; rtl_setjmp
  0568  or ax, ax                               
  056A  je 0x56f                                
  056C  jmp 0xaaa                               
L_056F:
  056F  push word ptr [bp + 0xc]                
  0572  push word ptr [bp + 0xa]                
  0575  lcall 0, 0xffff                         ; cArtEvent::Kind
  057A  add sp, 4                               
  057D  mov word ptr [bp - 0x46], ax            
  0580  mov cx, 6                               
  0583  mov bx, 0xba5                           
L_0586:
  0586  mov ax, word ptr cs:[bx]                
  0589  cmp ax, word ptr [bp - 0x46]            
  058C  je 0x596                                
  058E  add bx, 2                               
  0591  loop 0x586                              
  0593  jmp 0xa8c                               
L_0596:
  0596  jmp word ptr cs:[bx + 0xc]              
  059A  push 0x38                               
  059C  lcall 0, 0xffff                         ; operator_new
  05A1  pop cx                                  
  05A2  mov word ptr [bp - 4], dx               
  05A5  mov word ptr [bp - 6], ax               
  05A8  or ax, dx                               
  05AA  je 0x5fb                                
  05AC  mov word ptr [bp - 0x2c], 0xe           
  05B1  les bx, ptr [bp - 6]                    
  05B4  mov word ptr es:[bx + 2], 0x82c9        
  05BA  add word ptr ss:[0x10], 1               
  05C0  adc word ptr ss:[0x12], 0               
  05C6  mov word ptr es:[bx + 2], 0x853a        
  05CC  add word ptr ss:[0x10], 1               
  05D2  adc word ptr ss:[0x12], 0               
  05D8  mov word ptr es:[bx + 2], 0x854e        
  05DE  add word ptr ss:[0x10], 1               
  05E4  adc word ptr ss:[0x12], 0               
  05EA  sub word ptr ss:[0x10], 3               
  05F0  sbb word ptr ss:[0x12], 0               
  05F6  mov word ptr [bp - 0x2c], 6             
L_05FB:
  05FB  mov dx, word ptr [bp - 4]               
  05FE  mov ax, word ptr [bp - 6]               
  0601  push dx                                 
  0602  push ax                                 
  0603  lcall 0, 0xffff                         ; ConstructObject
  0608  add sp, 4                               
  060B  les bx, ptr [bp + 6]                    
  060E  mov word ptr es:[bx + 0x76], dx         
  0612  mov word ptr es:[bx + 0x74], ax         
  0616  push word ptr [bp + 0xc]                
  0619  push word ptr [bp + 0xa]                
  061C  push word ptr es:[bx + 0x32]            
  0620  push word ptr es:[bx + 0x30]            
  0624  push word ptr [bp + 8]                  
  0627  push bx                                 
  0628  push word ptr es:[bx + 0x76]            
  062C  push word ptr es:[bx + 0x74]            
  0630  lcall 0, 0xffff                         ; cGraphic::Attach
  0635  add sp, 0x10                            
  0638  push 3                                  
  063A  push 4                                  
  063C  push word ptr [bp + 0x10]               
  063F  push word ptr [bp + 0xe]                
  0642  les bx, ptr [bp + 0xa]                  
  0645  push word ptr es:[bx + 0xe]             
  0649  les bx, ptr [bp + 6]                    
  064C  push word ptr es:[bx + 0x76]            
  0650  push word ptr es:[bx + 0x74]            
L_0654:
  0654  lcall 0, 0xffff                         ; cTDiss::Spawn
  0659  add sp, 0xe                             
  065C  jmp 0x7ed                               
  065F  push 0x38                               
  0661  lcall 0, 0xffff                         ; operator_new
  0666  pop cx                                  
  0667  mov word ptr [bp - 8], dx               
  066A  mov word ptr [bp - 0xa], ax             
  066D  or ax, dx                               
  066F  je 0x6d2                                
  0671  mov word ptr [bp - 0x2c], 0x1e          
  0676  les bx, ptr [bp - 0xa]                  
  0679  mov word ptr es:[bx + 2], 0x82c9        
  067F  add word ptr ss:[0x10], 1               
  0685  adc word ptr ss:[0x12], 0               
  068B  mov word ptr es:[bx + 2], 0x853a        
  0691  add word ptr ss:[0x10], 1               
  0697  adc word ptr ss:[0x12], 0               
  069D  mov word ptr es:[bx + 2], 0x854e        
  06A3  add word ptr ss:[0x10], 1               
  06A9  adc word ptr ss:[0x12], 0               
  06AF  mov word ptr es:[bx + 2], 0x8656        
  06B5  add word ptr ss:[0x10], 1               
  06BB  adc word ptr ss:[0x12], 0               
  06C1  sub word ptr ss:[0x10], 4               
  06C7  sbb word ptr ss:[0x12], 0               
  06CD  mov word ptr [bp - 0x2c], 0x16          
L_06D2:
  06D2  mov dx, word ptr [bp - 8]               
  06D5  mov ax, word ptr [bp - 0xa]             
  06D8  push dx                                 
  06D9  push ax                                 
  06DA  lcall 0, 0xffff                         ; ConstructObject
  06DF  add sp, 4                               
  06E2  les bx, ptr [bp + 6]                    
  06E5  mov word ptr es:[bx + 0x7a], dx         
  06E9  mov word ptr es:[bx + 0x78], ax         
  06ED  push word ptr [bp + 0xc]                
  06F0  push word ptr [bp + 0xa]                
  06F3  push word ptr es:[bx + 0x32]            
  06F7  push word ptr es:[bx + 0x30]            
  06FB  push word ptr [bp + 8]                  
  06FE  push bx                                 
  06FF  push word ptr es:[bx + 0x7a]            
  0703  push word ptr es:[bx + 0x78]            
  0707  lcall 0, 0xffff                         ; cGraphic::Attach
  070C  add sp, 0x10                            
  070F  push 3                                  
  0711  push 3                                  
  0713  push word ptr [bp + 0x10]               
  0716  push word ptr [bp + 0xe]                
  0719  push 0x9a                               
  071C  les bx, ptr [bp + 6]                    
  071F  push word ptr es:[bx + 0x7a]            
  0723  push word ptr es:[bx + 0x78]            
  0727  jmp 0x654                               
  072A  push 0x32                               
  072C  lcall 0, 0xffff                         ; operator_new
  0731  pop cx                                  
  0732  mov word ptr [bp - 0xc], dx             
  0735  mov word ptr [bp - 0xe], ax             
  0738  or ax, dx                               
  073A  je 0x78b                                
  073C  mov word ptr [bp - 0x2c], 0x2e          
  0741  les bx, ptr [bp - 0xe]                  
  0744  mov word ptr es:[bx + 2], 0x82c9        
  074A  add word ptr ss:[0x10], 1               
  0750  adc word ptr ss:[0x12], 0               
  0756  mov word ptr es:[bx + 2], 0x853a        
  075C  add word ptr ss:[0x10], 1               
  0762  adc word ptr ss:[0x12], 0               
  0768  mov word ptr es:[bx + 2], 0x8602        
  076E  add word ptr ss:[0x10], 1               
  0774  adc word ptr ss:[0x12], 0               
  077A  sub word ptr ss:[0x10], 3               
  0780  sbb word ptr ss:[0x12], 0               
  0786  mov word ptr [bp - 0x2c], 0x26          
L_078B:
  078B  mov dx, word ptr [bp - 0xc]             
  078E  mov ax, word ptr [bp - 0xe]             
  0791  push dx                                 
  0792  push ax                                 
  0793  lcall 0, 0xffff                         ; ConstructObject
  0798  add sp, 4                               
  079B  mov word ptr [bp - 0x3a], dx            
  079E  mov word ptr [bp - 0x3c], ax            
  07A1  push word ptr [bp + 0xc]                
  07A4  push word ptr [bp + 0xa]                
  07A7  les bx, ptr [bp + 6]                    
  07AA  push word ptr es:[bx + 0x32]            
  07AE  push word ptr es:[bx + 0x30]            
  07B2  push word ptr [bp + 8]                  
  07B5  push bx                                 
  07B6  push dx                                 
  07B7  push ax                                 
  07B8  lcall 0, 0xffff                         ; cGraphic::Attach
  07BD  add sp, 0x10                            
  07C0  push word ptr [bp + 0x10]               
  07C3  push word ptr [bp + 0xe]                
  07C6  push word ptr [bp - 0x3a]               
  07C9  push word ptr [bp - 0x3c]               
  07CC  lcall 0, 0xffff                         ; cCloud::Load
  07D1  add sp, 8                               
  07D4  push word ptr [bp - 0x3a]               
  07D7  push word ptr [bp - 0x3c]               
  07DA  les bx, ptr [bp + 6]                    
  07DD  push word ptr es:[bx + 0x7e]            
  07E1  push word ptr es:[bx + 0x7c]            
  07E5  lcall 0, 0xffff                         ; cList::Append
  07EA  add sp, 8                               
L_07ED:
  07ED  push word ptr [bp + 8]                  
  07F0  push word ptr [bp + 6]                  
  07F3  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  07F8  add sp, 4                               
  07FB  jmp 0xaa2                               
  07FE  push 0x1c                               
  0800  lcall 0, 0xffff                         ; operator_new
  0805  pop cx                                  
  0806  mov word ptr [bp - 0x10], dx            
  0809  mov word ptr [bp - 0x12], ax            
  080C  or ax, dx                               
  080E  je 0x85f                                
  0810  mov word ptr [bp - 0x2c], 0x3e          
  0815  les bx, ptr [bp - 0x12]                 
  0818  mov word ptr es:[bx + 2], 0x82c9        
  081E  add word ptr ss:[0x10], 1               
  0824  adc word ptr ss:[0x12], 0               
  082A  mov word ptr es:[bx + 2], 0x853a        
  0830  add word ptr ss:[0x10], 1               
  0836  adc word ptr ss:[0x12], 0               
  083C  mov word ptr es:[bx + 2], 0x84f6        
  0842  add word ptr ss:[0x10], 1               
  0848  adc word ptr ss:[0x12], 0               
  084E  sub word ptr ss:[0x10], 3               
  0854  sbb word ptr ss:[0x12], 0               
  085A  mov word ptr [bp - 0x2c], 0x36          
L_085F:
  085F  mov dx, word ptr [bp - 0x10]            
  0862  mov ax, word ptr [bp - 0x12]            
  0865  push dx                                 
  0866  push ax                                 
  0867  lcall 0, 0xffff                         ; ConstructObject
  086C  add sp, 4                               
  086F  mov word ptr [bp - 0x3e], dx            
  0872  mov word ptr [bp - 0x40], ax            
  0875  push word ptr [bp + 0xc]                
  0878  push word ptr [bp + 0xa]                
  087B  les bx, ptr [bp + 6]                    
  087E  push word ptr es:[bx + 0x32]            
  0882  push word ptr es:[bx + 0x30]            
  0886  push word ptr [bp + 8]                  
  0889  push bx                                 
  088A  push dx                                 
  088B  push ax                                 
  088C  lcall 0, 0xffff                         ; cGraphic::Attach
  0891  add sp, 0x10                            
  0894  push 1                                  
  0896  les bx, ptr [bp + 0xa]                  
  0899  push word ptr es:[bx + 0xe]             
  089D  push word ptr [bp - 0x3e]               
  08A0  push word ptr [bp - 0x40]               
  08A3  les bx, ptr [bp - 0x40]                 
  08A6  mov bx, word ptr es:[bx + 2]            
  08AA  lcall [bx + 0xc]                        
  08AD  add sp, 8                               
  08B0  push word ptr [bp - 0x3e]               
  08B3  push word ptr [bp - 0x40]               
  08B6  les bx, ptr [bp + 6]                    
  08B9  push word ptr es:[bx + 0x82]            
  08BE  push word ptr es:[bx + 0x80]            
  08C3  lcall 0, 0xffff                         ; cList::Append
  08C8  add sp, 8                               
  08CB  jmp 0xaa2                               
  08CE  push 0x40                               
  08D0  lcall 0, 0xffff                         ; operator_new
  08D5  pop cx                                  
  08D6  mov word ptr [bp - 0x14], dx            
  08D9  mov word ptr [bp - 0x16], ax            
  08DC  or ax, dx                               
  08DE  je 0x941                                
  08E0  mov word ptr [bp - 0x2c], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  08E5  les bx, ptr [bp - 0x16]                 
  08E8  mov word ptr es:[bx + 2], 0x82c9        
  08EE  add word ptr ss:[0x10], 1               
  08F4  adc word ptr ss:[0x12], 0               
  08FA  mov word ptr es:[bx + 2], 0x853a        
  0900  add word ptr ss:[0x10], 1               
  0906  adc word ptr ss:[0x12], 0               
  090C  mov word ptr es:[bx + 2], 0x8616        
  0912  add word ptr ss:[0x10], 1               
  0918  adc word ptr ss:[0x12], 0               
  091E  mov word ptr es:[bx + 2], 0x86be        
  0924  add word ptr ss:[0x10], 1               
  092A  adc word ptr ss:[0x12], 0               
  0930  sub word ptr ss:[0x10], 4               
  0936  sbb word ptr ss:[0x12], 0               
  093C  mov word ptr [bp - 0x2c], 0x46          
L_0941:
  0941  mov dx, word ptr [bp - 0x14]            
  0944  mov ax, word ptr [bp - 0x16]            
  0947  push dx                                 
  0948  push ax                                 
  0949  lcall 0, 0xffff                         ; ConstructObject
  094E  add sp, 4                               
  0951  les bx, ptr [bp + 6]                    
  0954  mov word ptr es:[bx + 0x86], dx         
  0959  mov word ptr es:[bx + 0x84], ax         
  095E  push word ptr [bp + 0xc]                
  0961  push word ptr [bp + 0xa]                
  0964  push word ptr es:[bx + 0x32]            
  0968  push word ptr es:[bx + 0x30]            
  096C  push word ptr [bp + 8]                  
  096F  push bx                                 
  0970  push word ptr es:[bx + 0x86]            
  0975  push word ptr es:[bx + 0x84]            
  097A  lcall 0, 0xffff                         ; cGraphic::Attach
  097F  add sp, 0x10                            
  0982  push 0x85                               
  0985  push 0x1bee                             
  0988  push 0xa                                
  098A  push 0x1bee                             
  098D  les bx, ptr [bp + 6]                    
  0990  push word ptr es:[bx + 0x86]            
  0995  push word ptr es:[bx + 0x84]            
  099A  lcall 0, 0xffff                         ; cSStar::Spawn
  099F  add sp, 0xc                             
  09A2  jmp 0xaa2                               
  09A5  push 0x30                               
  09A7  lcall 0, 0xffff                         ; operator_new
  09AC  pop cx                                  
  09AD  mov word ptr [bp - 0x18], dx            
  09B0  mov word ptr [bp - 0x1a], ax            
  09B3  or ax, dx                               
  09B5  je 0xa18                                
  09B7  mov word ptr [bp - 0x2c], 0x5e          ; "ight 1994 Borland Intl."
  09BC  les bx, ptr [bp - 0x1a]                 
  09BF  mov word ptr es:[bx + 2], 0x82c9        
  09C5  add word ptr ss:[0x10], 1               
  09CB  adc word ptr ss:[0x12], 0               
  09D1  mov word ptr es:[bx + 2], 0x853a        
  09D7  add word ptr ss:[0x10], 1               
  09DD  adc word ptr ss:[0x12], 0               
  09E3  mov word ptr es:[bx + 2], 0x8616        
  09E9  add word ptr ss:[0x10], 1               
  09EF  adc word ptr ss:[0x12], 0               
  09F5  mov word ptr es:[bx + 2], 0x88f2        
  09FB  add word ptr ss:[0x10], 1               
  0A01  adc word ptr ss:[0x12], 0               
  0A07  sub word ptr ss:[0x10], 4               
  0A0D  sbb word ptr ss:[0x12], 0               
  0A13  mov word ptr [bp - 0x2c], 0x56          ; " - Copyright 1994 Borland Intl."
L_0A18:
  0A18  mov dx, word ptr [bp - 0x18]            
  0A1B  mov ax, word ptr [bp - 0x1a]            
  0A1E  push dx                                 
  0A1F  push ax                                 
  0A20  lcall 0, 0xffff                         ; ConstructObject
  0A25  add sp, 4                               
  0A28  mov word ptr [bp - 0x42], dx            
  0A2B  mov word ptr [bp - 0x44], ax            
  0A2E  push word ptr [bp + 0xc]                
  0A31  push word ptr [bp + 0xa]                
  0A34  les bx, ptr [bp + 6]                    
  0A37  push word ptr es:[bx + 0x32]            
  0A3B  push word ptr es:[bx + 0x30]            
  0A3F  push word ptr [bp + 8]                  
  0A42  push bx                                 
  0A43  push dx                                 
  0A44  push ax                                 
  0A45  lcall 0, 0xffff                         ; cGraphic::Attach
  0A4A  add sp, 0x10                            
  0A4D  les bx, ptr [bp + 0xa]                  
  0A50  push word ptr es:[bx + 0x10]            
  0A54  push word ptr es:[bx + 0xe]             
  0A58  push word ptr es:[bx + 0xe]             
  0A5C  push word ptr [bp - 0x42]               
  0A5F  push word ptr [bp - 0x44]               
  0A62  les bx, ptr [bp - 0x44]                 
  0A65  mov bx, word ptr es:[bx + 2]            
  0A69  lcall [bx + 0xc]                        
  0A6C  add sp, 0xa                             
  0A6F  push word ptr [bp - 0x42]               
  0A72  push word ptr [bp - 0x44]               
  0A75  les bx, ptr [bp + 6]                    
  0A78  push word ptr es:[bx + 0x8a]            
  0A7D  push word ptr es:[bx + 0x88]            
  0A82  lcall 0, 0xffff                         ; cList::Append
  0A87  add sp, 8                               
  0A8A  jmp 0xaa2                               
L_0A8C:
  0A8C  mov ax, word ptr [bp + 0xa]             
  0A8F  or ax, word ptr [bp + 0xc]              
  0A92  je 0xaa2                                
  0A94  push word ptr [bp + 0xc]                
  0A97  push word ptr [bp + 0xa]                
  0A9A  lcall 0, 0xffff                         ; operator_delete_far
  0A9F  add sp, 4                               
L_0AA2:
  0AA2  lcall 0, 0xffff                         ; PopErrorFrame
  0AA7  jmp 0xb95                               
L_0AAA:
  0AAA  mov ax, word ptr [bp - 0x3c]            
  0AAD  or ax, word ptr [bp - 0x3a]             
  0AB0  je 0xac0                                
  0AB2  push word ptr [bp - 0x3a]               
  0AB5  push word ptr [bp - 0x3c]               
  0AB8  lcall 0, 0xffff                         ; operator_delete_far
  0ABD  add sp, 4                               
L_0AC0:
  0AC0  mov ax, word ptr [bp - 0x40]            
  0AC3  or ax, word ptr [bp - 0x3e]             
  0AC6  je 0xad6                                
  0AC8  push word ptr [bp - 0x3e]               
  0ACB  push word ptr [bp - 0x40]               
  0ACE  lcall 0, 0xffff                         ; operator_delete_far
  0AD3  add sp, 4                               
L_0AD6:
  0AD6  mov ax, word ptr [bp - 0x44]            
  0AD9  or ax, word ptr [bp - 0x42]             
  0ADC  je 0xaec                                
  0ADE  push word ptr [bp - 0x42]               
  0AE1  push word ptr [bp - 0x44]               
  0AE4  lcall 0, 0xffff                         ; operator_delete_far
  0AE9  add sp, 4                               
L_0AEC:
  0AEC  les bx, ptr [bp + 6]                    
  0AEF  mov ax, word ptr es:[bx + 0x74]         
  0AF3  or ax, word ptr es:[bx + 0x76]          
  0AF7  je 0xb18                                
  0AF9  push word ptr es:[bx + 0x76]            
  0AFD  push word ptr es:[bx + 0x74]            
  0B01  lcall 0, 0xffff                         ; operator_delete_far
  0B06  add sp, 4                               
  0B09  les bx, ptr [bp + 6]                    
  0B0C  mov word ptr es:[bx + 0x76], 0          
  0B12  mov word ptr es:[bx + 0x74], 0          
L_0B18:
  0B18  les bx, ptr [bp + 6]                    
  0B1B  mov ax, word ptr es:[bx + 0x78]         
  0B1F  or ax, word ptr es:[bx + 0x7a]          
  0B23  je 0xb44                                
  0B25  push word ptr es:[bx + 0x7a]            
  0B29  push word ptr es:[bx + 0x78]            
  0B2D  lcall 0, 0xffff                         ; operator_delete_far
  0B32  add sp, 4                               
  0B35  les bx, ptr [bp + 6]                    
  0B38  mov word ptr es:[bx + 0x7a], 0          
  0B3E  mov word ptr es:[bx + 0x78], 0          
L_0B44:
  0B44  les bx, ptr [bp + 6]                    
  0B47  mov ax, word ptr es:[bx + 0x84]         
  0B4C  or ax, word ptr es:[bx + 0x86]          
  0B51  je 0xb76                                
  0B53  push word ptr es:[bx + 0x86]            
  0B58  push word ptr es:[bx + 0x84]            
  0B5D  lcall 0, 0xffff                         ; operator_delete_far
  0B62  add sp, 4                               
  0B65  les bx, ptr [bp + 6]                    
  0B68  mov word ptr es:[bx + 0x86], 0          
  0B6F  mov word ptr es:[bx + 0x84], 0          
L_0B76:
  0B76  cmp byte ptr [bp - 0x63], 0             ; "1994 Borland Intl."
  0B7A  je 0xb95                                
  0B7C  lcall 0, 0xffff                         ; PopErrorFrame
  0B81  push word ptr [0x9860]                  
  0B85  push word ptr [0x985e]                  
  0B89  push word ptr [0x985c]                  
  0B8D  lcall 0, 0xffff                         ; rtl_throw_helper
  0B92  add sp, 6                               
L_0B95:
  0B95  mov ax, word ptr [bp - 0x38]            
  0B98  mov word ptr ss:[0x14], ax              
  0B9C  pop di                                  
  0B9D  pop si                                  
  0B9E  lea sp, [bp - 2]                        
  0BA1  pop ds                                  
  0BA2  pop bp                                  
  0BA3  dec bp                                  
  0BA4  retf                                    
  0BA5  add ax, 0xb00                           
  0BA8  add byte ptr [bp + di], dl              
  0BAA  add byte ptr [bx], dl                   
  0BAC  add byte ptr [si], bl                   
  0BAE  add byte ptr [di], bl                   
  0BB0  add byte ptr [bx + 6], bl               
  0BB3  sub al, byte ptr [bx]                   
  0BB5  into                                    
  0BB6  or dh, bh                               
  0BB8  pop es                                  
  0BB9  movsw word ptr es:[di], word ptr [si]   
  0BBA  or word ptr [bp + si - 0x73fb], bx      
  0BBE  rcl byte ptr [bx + si + 0x5545]         
  0BC2  mov bp, sp                              
  0BC4  push ds                                 
  0BC5  mov ds, ax                              
  0BC7  sub sp, 0xc                             
  0BCA  push si                                 
  0BCB  push di                                 
  0BCC  les bx, ptr [bp + 6]                    
  0BCF  mov ax, word ptr es:[bx + 0x74]         
  0BD3  or ax, word ptr es:[bx + 0x76]          
  0BD7  je 0xbef                                
  0BD9  push word ptr es:[bx + 0x76]            
  0BDD  push word ptr es:[bx + 0x74]            
  0BE1  les bx, ptr es:[bx + 0x74]              
  0BE5  mov bx, word ptr es:[bx + 2]            
  0BE9  lcall [bx + 0x10]                       
  0BEC  add sp, 4                               
L_0BEF:
  0BEF  les bx, ptr [bp + 6]                    
  0BF2  mov ax, word ptr es:[bx + 0x78]         
  0BF6  or ax, word ptr es:[bx + 0x7a]          
  0BFA  je 0xc12                                
  0BFC  push word ptr es:[bx + 0x7a]            
  0C00  push word ptr es:[bx + 0x78]            
  0C04  les bx, ptr es:[bx + 0x78]              
  0C08  mov bx, word ptr es:[bx + 2]            
  0C0C  lcall [bx + 0x10]                       
  0C0F  add sp, 4                               
L_0C12:
  0C12  les bx, ptr [bp + 6]                    
  0C15  push word ptr es:[bx + 0x7e]            
  0C19  push word ptr es:[bx + 0x7c]            
  0C1D  lcall 0, 0xffff                         ; cList::Count
  0C22  add sp, 4                               
  0C25  mov word ptr [bp - 4], ax               
  0C28  mov word ptr [bp - 6], 0                
  0C2D  jmp 0xc58                               
L_0C2F:
  0C2F  push word ptr [bp - 6]                  
  0C32  les bx, ptr [bp + 6]                    
  0C35  push word ptr es:[bx + 0x7e]            
  0C39  push word ptr es:[bx + 0x7c]            
  0C3D  les bx, ptr es:[bx + 0x7c]              
  0C41  mov bx, word ptr es:[bx + 2]            
  0C45  lcall [bx + 0xc]                        
  0C48  add sp, 6                               
  0C4B  push dx                                 
  0C4C  push ax                                 
  0C4D  lcall 0, 0xffff                         ; cCloud::Draw
  0C52  add sp, 4                               
  0C55  inc word ptr [bp - 6]                   
L_0C58:
  0C58  mov ax, word ptr [bp - 6]               
  0C5B  cmp ax, word ptr [bp - 4]               
  0C5E  jl 0xc2f                                
  0C60  les bx, ptr [bp + 6]                    
  0C63  push word ptr es:[bx + 0x82]            
  0C68  push word ptr es:[bx + 0x80]            
  0C6D  lcall 0, 0xffff                         ; cList::Count
  0C72  add sp, 4                               
  0C75  mov word ptr [bp - 4], ax               
  0C78  mov word ptr [bp - 6], 0                
  0C7D  jmp 0xcb6                               
L_0C7F:
  0C7F  push word ptr [bp - 6]                  
  0C82  les bx, ptr [bp + 6]                    
  0C85  push word ptr es:[bx + 0x82]            
  0C8A  push word ptr es:[bx + 0x80]            
  0C8F  les bx, ptr es:[bx + 0x80]              
  0C94  mov bx, word ptr es:[bx + 2]            
  0C98  lcall [bx + 0xc]                        
  0C9B  add sp, 6                               
  0C9E  mov word ptr [bp - 8], dx               
  0CA1  mov word ptr [bp - 0xa], ax             
  0CA4  push dx                                 
  0CA5  push ax                                 
  0CA6  les bx, ptr [bp - 0xa]                  
  0CA9  mov bx, word ptr es:[bx + 2]            
  0CAD  lcall [bx + 0x10]                       
  0CB0  add sp, 4                               
  0CB3  inc word ptr [bp - 6]                   
L_0CB6:
  0CB6  mov ax, word ptr [bp - 6]               
  0CB9  cmp ax, word ptr [bp - 4]               
  0CBC  jl 0xc7f                                
  0CBE  les bx, ptr [bp + 6]                    
  0CC1  push word ptr es:[bx + 0x8a]            
  0CC6  push word ptr es:[bx + 0x88]            
  0CCB  lcall 0, 0xffff                         ; cList::Count
  0CD0  add sp, 4                               
  0CD3  mov word ptr [bp - 4], ax               
  0CD6  mov word ptr [bp - 6], 0                
  0CDB  jmp 0xd14                               
L_0CDD:
  0CDD  push word ptr [bp - 6]                  
  0CE0  les bx, ptr [bp + 6]                    
  0CE3  push word ptr es:[bx + 0x8a]            
  0CE8  push word ptr es:[bx + 0x88]            
  0CED  les bx, ptr es:[bx + 0x88]              
  0CF2  mov bx, word ptr es:[bx + 2]            
  0CF6  lcall [bx + 0xc]                        
  0CF9  add sp, 6                               
  0CFC  mov word ptr [bp - 0xc], dx             
  0CFF  mov word ptr [bp - 0xe], ax             
  0D02  push dx                                 
  0D03  push ax                                 
  0D04  les bx, ptr [bp - 0xe]                  
  0D07  mov bx, word ptr es:[bx + 2]            
  0D0B  lcall [bx + 0x1c]                       
  0D0E  add sp, 4                               
  0D11  inc word ptr [bp - 6]                   
L_0D14:
  0D14  mov ax, word ptr [bp - 6]               
  0D17  cmp ax, word ptr [bp - 4]               
  0D1A  jl 0xcdd                                
  0D1C  les bx, ptr [bp + 6]                    
  0D1F  mov ax, word ptr es:[bx + 0x84]         
  0D24  or ax, word ptr es:[bx + 0x86]          
  0D29  je 0xd44                                
  0D2B  push word ptr es:[bx + 0x86]            
  0D30  push word ptr es:[bx + 0x84]            
  0D35  les bx, ptr es:[bx + 0x84]              
  0D3A  mov bx, word ptr es:[bx + 2]            
  0D3E  lcall [bx + 0x1c]                       
  0D41  add sp, 4                               
L_0D44:
  0D44  les bx, ptr [bp + 6]                    
  0D47  mov ax, word ptr es:[bx + 0x74]         
  0D4B  or ax, word ptr es:[bx + 0x76]          
  0D4F  je 0xd67                                
  0D51  push word ptr es:[bx + 0x76]            
  0D55  push word ptr es:[bx + 0x74]            
  0D59  les bx, ptr es:[bx + 0x74]              
  0D5D  mov bx, word ptr es:[bx + 2]            
  0D61  lcall [bx + 0x14]                       
  0D64  add sp, 4                               
L_0D67:
  0D67  les bx, ptr [bp + 6]                    
  0D6A  mov ax, word ptr es:[bx + 0x78]         
  0D6E  or ax, word ptr es:[bx + 0x7a]          
  0D72  je 0xd8a                                
  0D74  push word ptr es:[bx + 0x7a]            
  0D78  push word ptr es:[bx + 0x78]            
  0D7C  les bx, ptr es:[bx + 0x78]              
  0D80  mov bx, word ptr es:[bx + 2]            
  0D84  lcall [bx + 0x14]                       
  0D87  add sp, 4                               
L_0D8A:
  0D8A  pop di                                  
  0D8B  pop si                                  
  0D8C  lea sp, [bp - 2]                        
  0D8F  pop ds                                  
  0D90  pop bp                                  
  0D91  dec bp                                  
  0D92  retf                                    

;--- cJul::vf9 (seg12:0D93) ------------------------------
  0D93  mov ax, ss                              
  0D95  nop                                     
  0D96  inc bp                                  
  0D97  push bp                                 
  0D98  mov bp, sp                              
  0D9A  push ds                                 
  0D9B  mov ds, ax                              
  0D9D  push si                                 
  0D9E  push di                                 
  0D9F  les bx, ptr [bp + 6]                    
  0DA2  mov ax, word ptr es:[bx + 0x74]         
  0DA6  or ax, word ptr es:[bx + 0x76]          
  0DAA  je 0xdcb                                
  0DAC  push word ptr es:[bx + 0x76]            
  0DB0  push word ptr es:[bx + 0x74]            
  0DB4  lcall 0, 0xffff                         ; operator_delete_far
  0DB9  add sp, 4                               
  0DBC  les bx, ptr [bp + 6]                    
  0DBF  mov word ptr es:[bx + 0x76], 0          
  0DC5  mov word ptr es:[bx + 0x74], 0          
L_0DCB:
  0DCB  les bx, ptr [bp + 6]                    
  0DCE  mov ax, word ptr es:[bx + 0x78]         
  0DD2  or ax, word ptr es:[bx + 0x7a]          
  0DD6  je 0xdf7                                
  0DD8  push word ptr es:[bx + 0x7a]            
  0DDC  push word ptr es:[bx + 0x78]            
  0DE0  lcall 0, 0xffff                         ; operator_delete_far
  0DE5  add sp, 4                               
  0DE8  les bx, ptr [bp + 6]                    
  0DEB  mov word ptr es:[bx + 0x7a], 0          
  0DF1  mov word ptr es:[bx + 0x78], 0          
L_0DF7:
  0DF7  les bx, ptr [bp + 6]                    
  0DFA  push word ptr es:[bx + 0x7e]            
  0DFE  push word ptr es:[bx + 0x7c]            
  0E02  lcall 0, 0xffff                         ; cList::Clear
  0E07  add sp, 4                               
  0E0A  les bx, ptr [bp + 6]                    
  0E0D  push word ptr es:[bx + 0x82]            
  0E12  push word ptr es:[bx + 0x80]            
  0E17  lcall 0, 0xffff                         ; cList::Clear
  0E1C  add sp, 4                               
  0E1F  les bx, ptr [bp + 6]                    
  0E22  mov ax, word ptr es:[bx + 0x84]         
  0E27  or ax, word ptr es:[bx + 0x86]          
  0E2C  je 0xe51                                
  0E2E  push word ptr es:[bx + 0x86]            
  0E33  push word ptr es:[bx + 0x84]            
  0E38  lcall 0, 0xffff                         ; operator_delete_far
  0E3D  add sp, 4                               
  0E40  les bx, ptr [bp + 6]                    
  0E43  mov word ptr es:[bx + 0x86], 0          
  0E4A  mov word ptr es:[bx + 0x84], 0          
L_0E51:
  0E51  les bx, ptr [bp + 6]                    
  0E54  push word ptr es:[bx + 0x8a]            
  0E59  push word ptr es:[bx + 0x88]            
  0E5E  lcall 0, 0xffff                         ; cList::Clear
  0E63  add sp, 4                               
  0E66  push word ptr [bp + 8]                  
  0E69  push word ptr [bp + 6]                  
  0E6C  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0E71  add sp, 4                               
  0E74  pop di                                  
  0E75  pop si                                  
  0E76  pop ds                                  
  0E77  pop bp                                  
  0E78  dec bp                                  
  0E79  retf                                    

;--- cJul::vf10 (seg12:0E7A) ------------------------------
  0E7A  mov ax, ss                              
  0E7C  nop                                     
  0E7D  inc bp                                  
  0E7E  push bp                                 
  0E7F  mov bp, sp                              
  0E81  push ds                                 
  0E82  mov ds, ax                              
  0E84  sub sp, 8                               
  0E87  push si                                 
  0E88  push di                                 
  0E89  les bx, ptr [bp + 6]                    
  0E8C  mov ax, word ptr es:[bx + 0x74]         
  0E90  or ax, word ptr es:[bx + 0x76]          
  0E94  je 0xeea                                
  0E96  push word ptr [bp + 0xc]                
  0E99  push word ptr [bp + 0xa]                
  0E9C  push word ptr es:[bx + 0x76]            
  0EA0  push word ptr es:[bx + 0x74]            
  0EA4  lcall 0, 0xffff                         ; cTDiss::Update
  0EA9  add sp, 8                               
  0EAC  or ax, ax                               
  0EAE  jne 0xeea                               
  0EB0  les bx, ptr [bp + 6]                    
  0EB3  mov ax, word ptr es:[bx + 0x74]         
  0EB7  or ax, word ptr es:[bx + 0x76]          
  0EBB  je 0xedc                                
  0EBD  push word ptr es:[bx + 0x76]            
  0EC1  push word ptr es:[bx + 0x74]            
  0EC5  lcall 0, 0xffff                         ; operator_delete_far
  0ECA  add sp, 4                               
  0ECD  les bx, ptr [bp + 6]                    
  0ED0  mov word ptr es:[bx + 0x76], 0          
  0ED6  mov word ptr es:[bx + 0x74], 0          
L_0EDC:
  0EDC  push word ptr [bp + 8]                  
  0EDF  push word ptr [bp + 6]                  
  0EE2  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0EE7  add sp, 4                               
L_0EEA:
  0EEA  les bx, ptr [bp + 6]                    
  0EED  mov ax, word ptr es:[bx + 0x78]         
  0EF1  or ax, word ptr es:[bx + 0x7a]          
  0EF5  je 0xf4b                                
  0EF7  push word ptr [bp + 0xc]                
  0EFA  push word ptr [bp + 0xa]                
  0EFD  push word ptr es:[bx + 0x7a]            
  0F01  push word ptr es:[bx + 0x78]            
  0F05  lcall 0, 0xffff                         ; cTDiss::Update
  0F0A  add sp, 8                               
  0F0D  or ax, ax                               
  0F0F  jne 0xf4b                               
  0F11  les bx, ptr [bp + 6]                    
  0F14  mov ax, word ptr es:[bx + 0x78]         
  0F18  or ax, word ptr es:[bx + 0x7a]          
  0F1C  je 0xf3d                                
  0F1E  push word ptr es:[bx + 0x7a]            
  0F22  push word ptr es:[bx + 0x78]            
  0F26  lcall 0, 0xffff                         ; operator_delete_far
  0F2B  add sp, 4                               
  0F2E  les bx, ptr [bp + 6]                    
  0F31  mov word ptr es:[bx + 0x7a], 0          
  0F37  mov word ptr es:[bx + 0x78], 0          
L_0F3D:
  0F3D  push word ptr [bp + 8]                  
  0F40  push word ptr [bp + 6]                  
  0F43  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0F48  add sp, 4                               
L_0F4B:
  0F4B  les bx, ptr [bp + 6]                    
  0F4E  mov ax, word ptr es:[bx + 0x84]         
  0F53  or ax, word ptr es:[bx + 0x86]          
  0F58  je 0xfaf                                
  0F5A  push word ptr [bp + 0xc]                
  0F5D  push word ptr [bp + 0xa]                
  0F60  push word ptr es:[bx + 0x86]            
  0F65  push word ptr es:[bx + 0x84]            
  0F6A  les bx, ptr es:[bx + 0x84]              
  0F6F  mov bx, word ptr es:[bx + 2]            
  0F73  lcall [bx + 0x18]                       
  0F76  add sp, 8                               
  0F79  or ax, ax                               
  0F7B  jne 0xfaf                               
  0F7D  les bx, ptr [bp + 6]                    
  0F80  mov ax, word ptr es:[bx + 0x84]         
  0F85  or ax, word ptr es:[bx + 0x86]          
  0F8A  je 0xfaf                                
  0F8C  push word ptr es:[bx + 0x86]            
  0F91  push word ptr es:[bx + 0x84]            
  0F96  lcall 0, 0xffff                         ; operator_delete_far
  0F9B  add sp, 4                               
  0F9E  les bx, ptr [bp + 6]                    
  0FA1  mov word ptr es:[bx + 0x86], 0          
  0FA8  mov word ptr es:[bx + 0x84], 0          
L_0FAF:
  0FAF  les bx, ptr [bp + 6]                    
  0FB2  push word ptr es:[bx + 0x7e]            
  0FB6  push word ptr es:[bx + 0x7c]            
  0FBA  lcall 0, 0xffff                         ; cList::Count
  0FBF  add sp, 4                               
  0FC2  mov word ptr [bp - 6], ax               
  0FC5  mov word ptr [bp - 4], 0                
  0FCA  jmp 0x101b                              
L_0FCC:
  0FCC  push word ptr [bp + 0xc]                
  0FCF  push word ptr [bp + 0xa]                
  0FD2  push word ptr [bp - 4]                  
  0FD5  les bx, ptr [bp + 6]                    
  0FD8  push word ptr es:[bx + 0x7e]            
  0FDC  push word ptr es:[bx + 0x7c]            
  0FE0  les bx, ptr es:[bx + 0x7c]              
  0FE4  mov bx, word ptr es:[bx + 2]            
  0FE8  lcall [bx + 0xc]                        
  0FEB  add sp, 6                               
  0FEE  push dx                                 
  0FEF  push ax                                 
  0FF0  lcall 0, 0xffff                         ; cCloud::Tick
  0FF5  add sp, 8                               
  0FF8  or ax, ax                               
  0FFA  jne 0x1018                              
  0FFC  push word ptr [bp - 4]                  
  0FFF  les bx, ptr [bp + 6]                    
  1002  push word ptr es:[bx + 0x7e]            
  1006  push word ptr es:[bx + 0x7c]            
  100A  lcall 0, 0xffff                         ; cList::RemoveAt
  100F  add sp, 6                               
  1012  dec word ptr [bp - 4]                   
  1015  dec word ptr [bp - 6]                   
L_1018:
  1018  inc word ptr [bp - 4]                   
L_101B:
  101B  mov ax, word ptr [bp - 4]               
  101E  cmp ax, word ptr [bp - 6]               
  1021  jl 0xfcc                                
  1023  les bx, ptr [bp + 6]                    
  1026  push word ptr es:[bx + 0x82]            
  102B  push word ptr es:[bx + 0x80]            
  1030  lcall 0, 0xffff                         ; cList::Count
  1035  add sp, 4                               
  1038  mov word ptr [bp - 6], ax               
  103B  mov word ptr [bp - 4], 0                
  1040  jmp 0x1096                              
L_1042:
  1042  push word ptr [bp + 0xc]                
  1045  push word ptr [bp + 0xa]                
  1048  push word ptr [bp - 4]                  
  104B  les bx, ptr [bp + 6]                    
  104E  push word ptr es:[bx + 0x82]            
  1053  push word ptr es:[bx + 0x80]            
  1058  les bx, ptr es:[bx + 0x80]              
  105D  mov bx, word ptr es:[bx + 2]            
  1061  lcall [bx + 0xc]                        
  1064  add sp, 6                               
  1067  push dx                                 
  1068  push ax                                 
  1069  lcall 0, 0xffff                         ; cTOver::Update
  106E  add sp, 8                               
  1071  or ax, ax                               
  1073  jne 0x1093                              
  1075  push word ptr [bp - 4]                  
  1078  les bx, ptr [bp + 6]                    
  107B  push word ptr es:[bx + 0x82]            
  1080  push word ptr es:[bx + 0x80]            
  1085  lcall 0, 0xffff                         ; cList::RemoveAt
  108A  add sp, 6                               
  108D  dec word ptr [bp - 4]                   
  1090  dec word ptr [bp - 6]                   
L_1093:
  1093  inc word ptr [bp - 4]                   
L_1096:
  1096  mov ax, word ptr [bp - 4]               
  1099  cmp ax, word ptr [bp - 6]               
  109C  jl 0x1042                               
  109E  les bx, ptr [bp + 6]                    
  10A1  push word ptr es:[bx + 0x8a]            
  10A6  push word ptr es:[bx + 0x88]            
  10AB  lcall 0, 0xffff                         ; cList::Count
  10B0  add sp, 4                               
  10B3  mov word ptr [bp - 6], ax               
  10B6  mov word ptr [bp - 4], 0                
  10BB  jmp 0x111c                              
L_10BD:
  10BD  push word ptr [bp - 4]                  
  10C0  les bx, ptr [bp + 6]                    
  10C3  push word ptr es:[bx + 0x8a]            
  10C8  push word ptr es:[bx + 0x88]            
  10CD  les bx, ptr es:[bx + 0x88]              
  10D2  mov bx, word ptr es:[bx + 2]            
  10D6  lcall [bx + 0xc]                        
  10D9  add sp, 6                               
  10DC  mov word ptr [bp - 8], dx               
  10DF  mov word ptr [bp - 0xa], ax             
  10E2  push word ptr [bp + 0xc]                
  10E5  push word ptr [bp + 0xa]                
  10E8  push dx                                 
  10E9  push ax                                 
  10EA  les bx, ptr [bp - 0xa]                  
  10ED  mov bx, word ptr es:[bx + 2]            
  10F1  lcall [bx + 0x18]                       
  10F4  add sp, 8                               
  10F7  or ax, ax                               
  10F9  jne 0x1119                              
  10FB  push word ptr [bp - 4]                  
  10FE  les bx, ptr [bp + 6]                    
  1101  push word ptr es:[bx + 0x8a]            
  1106  push word ptr es:[bx + 0x88]            
  110B  lcall 0, 0xffff                         ; cList::RemoveAt
  1110  add sp, 6                               
  1113  dec word ptr [bp - 4]                   
  1116  dec word ptr [bp - 6]                   
L_1119:
  1119  inc word ptr [bp - 4]                   
L_111C:
  111C  mov ax, word ptr [bp - 4]               
  111F  cmp ax, word ptr [bp - 6]               
  1122  jl 0x10bd                               
  1124  pop di                                  
  1125  pop si                                  
  1126  lea sp, [bp - 2]                        
  1129  pop ds                                  
  112A  pop bp                                  
  112B  dec bp                                  
  112C  retf                                    

;--- sub_12_112D (seg12:112D) ------------------------------
  112D  add al, 0                               
  112F  nop                                     
  1130  and byte ptr [bp + si], cl              
  1132  add bh, bh                              ; seg12:1142
  1134  inc word ptr [bx + si]                  
  1136  add byte ptr [bp + di + 0x46], ah       
  1139  imul si, word ptr [bp + si + 0x65], 0x7277; "94 Borland Intl."
  113E  imul sp, word ptr [bx + si], 0x2a       
  1141  add byte ptr [bx + si], dh              
  1143  add byte ptr [bp + di], al              
  1145  add byte ptr [0x200], ah                
  1149  add byte ptr [bx], dh                   
  114C  xor byte ptr [bx + si], al              
  114E  cmp al, 0                               
  1150  add byte ptr [bx + si], al              
  1152  add byte ptr [bx + si], al              
  1154  add byte ptr [bx + si], al              
  1156  add byte ptr [bx + si], al              
  1158  add byte ptr [bx + si], al              
  115A  add byte ptr [bx + si], al              
  115C  add al, 0                               
  115E  add al, 0                               
  1160  db 0xff                                 
  1161  inc word ptr [bx + si]                  
  1163  add byte ptr [di], al                   
  1165  add byte ptr [bx + si], al              
  1168  arpl word ptr [bp + 0x69], ax           ; "orland Intl."
  116B  jb 0x11d2                               
  116D  ja 0x11e1                               
  116F  imul ax, word ptr [bx + si], 0          
  1172  db 0xff                                 
  1173  inc word ptr [bx + si]                  
  1175  add byte ptr [bx + si], al              
  1177  add byte ptr [bp + di], al              
  1179  add byte ptr [bx + si], al              
  117B  add byte ptr [bx + si], al              
  117D  add byte ptr [bx + si], al              
  117F  add byte ptr [bx + si], al              
  1181  add byte ptr [bx + si], al              
  1183  add byte ptr [bx + si], al              
  1185  add byte ptr [si - 0x6f30], cl          
  1189  inc bp                                  
  118A  push bp                                 
  118B  mov bp, sp                              
  118D  push ds                                 
  118E  mov ds, ax                              
  1190  push si                                 
  1191  push di                                 
  1192  mov ax, word ptr [bp + 6]               
  1195  or ax, word ptr [bp + 8]                
  1198  je 0x11ce                               
  119A  sub word ptr ss:[0x10], 1               
  11A0  sbb word ptr ss:[0x12], 0               
  11A6  push 0                                  
  11A8  push word ptr [bp + 8]                  
  11AB  push word ptr [bp + 6]                  
  11AE  lcall 0, 0xffff                         ; cCycOver::~cCycOver
  11B3  add sp, 6                               
  11B6  test byte ptr [bp + 0xa], 1             
  11BA  je 0x11cc                               
  11BC  push word ptr [bp + 8]                  
  11BF  push word ptr [bp + 6]                  
  11C2  lcall 0, 0xffff                         ; operator_delete
  11C7  add sp, 4                               
  11CA  jmp 0x11d0                              
L_11CC:
  11CC  jmp 0x11d0                              
L_11CE:
  11CE  xor ax, ax                              
L_11D0:
  11D0  pop di                                  
  11D1  pop si                                  
L_11D2:
  11D2  pop ds                                  
  11D3  pop bp                                  
  11D4  dec bp                                  
  11D5  retf                                    

;--- cJun::vf0 (seg12:11D6) ------------------------------
  11D6  mov ax, ss                              
  11D8  nop                                     
  11D9  inc bp                                  
  11DA  push bp                                 
  11DB  mov bp, sp                              
  11DD  push ds                                 
  11DE  mov ds, ax                              
  11E0  push si                                 
L_11E1:
  11E1  push di                                 
  11E2  push word ptr [bp + 8]                  
  11E5  push word ptr [bp + 6]                  
  11E8  lcall 0, 0xffff                         ; cMonth::Init
  11ED  add sp, 4                               
  11F0  les bx, ptr [bp + 6]                    
  11F3  mov word ptr es:[bx + 0x76], 0          
  11F9  mov word ptr es:[bx + 0x74], 0          
  11FF  mov word ptr es:[bx + 0x7a], 0          
  1205  mov word ptr es:[bx + 0x78], 0          
  120B  pop di                                  
  120C  pop si                                  
  120D  pop ds                                  
  120E  pop bp                                  
  120F  dec bp                                  
  1210  retf                                    

;--- sub_12_1211 (seg12:1211) ------------------------------
  1211  db 0xff                                 
  1212  inc word ptr [bx + si]                  
  1214  add byte ptr [bx - 0x5e0], al           
  1218  inc word ptr [bx + si]                  
  121A  add byte ptr [bx + si], al              
  121C  add byte ptr [bx + si], al              
  121E  add byte ptr [bx + si], al              
  1220  add byte ptr [bx + si], al              
  1222  add ah, bl                              
  1224  inc word ptr [bx + si]                  
  1226  add byte ptr [di], al                   
  1228  add byte ptr [bx + si], al              
  122A  add bh, bh                              
  122C  inc word ptr [0x500]                    
  1230  add byte ptr [bx + si], al              
  1232  add bh, bh                              ; seg12:1211
  1234  dec word ptr [si - 0x6f30]              
  1238  inc bp                                  
  1239  push bp                                 
  123A  mov bp, sp                              
  123C  push ds                                 
  123D  mov ds, ax                              
  123F  sub sp, 0x22                            
  1242  push si                                 
  1243  push di                                 
  1244  mov ax, 0xffff                          ; SEG cJun::vf0
  1247  mov bx, 0xffff                          ; seg12:121F
  124A  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  124F  push word ptr [bp + 8]                  
  1252  push word ptr [bp + 6]                  
  1255  lcall 0, 0xffff                         ; cMonth::CreateMembers
  125A  add sp, 4                               
  125D  les bx, ptr [bp + 6]                    
  1260  mov word ptr es:[bx + 0xe], 0x1770      
  1266  push 0xc                                
  1268  lcall 0, 0xffff                         ; operator_new
  126D  pop cx                                  
  126E  mov word ptr [bp - 4], dx               
  1271  mov word ptr [bp - 6], ax               
  1274  or ax, dx                               
  1276  je 0x12b5                               
  1278  mov word ptr [bp - 0x18], 0xe           
  127D  les bx, ptr [bp - 6]                    
  1280  mov word ptr es:[bx + 2], 0x82c9        
  1286  add word ptr ss:[0x10], 1               
  128C  adc word ptr ss:[0x12], 0               
  1292  mov word ptr es:[bx + 2], 0x85a2        
  1298  add word ptr ss:[0x10], 1               
  129E  adc word ptr ss:[0x12], 0               
  12A4  sub word ptr ss:[0x10], 2               
  12AA  sbb word ptr ss:[0x12], 0               
  12B0  mov word ptr [bp - 0x18], 6             
L_12B5:
  12B5  mov dx, word ptr [bp - 4]               
  12B8  mov ax, word ptr [bp - 6]               
  12BB  push dx                                 
  12BC  push ax                                 
  12BD  lcall 0, 0xffff                         ; ConstructObject
  12C2  add sp, 4                               
  12C5  les bx, ptr [bp + 6]                    
  12C8  mov word ptr es:[bx + 0x76], dx         
  12CC  mov word ptr es:[bx + 0x74], ax         
  12D0  mov ax, word ptr [bp - 0x24]            
  12D3  mov word ptr ss:[0x14], ax              
  12D7  pop di                                  
  12D8  pop si                                  
  12D9  lea sp, [bp - 2]                        
  12DC  pop ds                                  
  12DD  pop bp                                  
  12DE  dec bp                                  
  12DF  retf                                    

;--- cJun::vf2 (seg12:12E0) ------------------------------
  12E0  mov ax, ss                              
  12E2  nop                                     
  12E3  inc bp                                  
  12E4  push bp                                 
  12E5  mov bp, sp                              
  12E7  push ds                                 
  12E8  mov ds, ax                              
  12EA  push si                                 
  12EB  push di                                 
  12EC  sub word ptr ss:[0x10], 1               
  12F2  sbb word ptr ss:[0x12], 0               
  12F8  mov ax, word ptr [bp + 6]               
  12FB  or ax, word ptr [bp + 8]                
  12FE  jne 0x1303                              
  1300  jmp 0x1385                              
L_1303:
  1303  les bx, ptr [bp + 6]                    
  1306  mov word ptr es:[bx + 2], 0x87ee        
  130C  mov ax, word ptr es:[bx + 0x74]         
  1310  or ax, word ptr es:[bx + 0x76]          
  1314  je 0x1335                               
  1316  push word ptr es:[bx + 0x76]            
  131A  push word ptr es:[bx + 0x74]            
  131E  lcall 0, 0xffff                         ; operator_delete_far
  1323  add sp, 4                               
  1326  les bx, ptr [bp + 6]                    
  1329  mov word ptr es:[bx + 0x76], 0          
  132F  mov word ptr es:[bx + 0x74], 0          
L_1335:
  1335  les bx, ptr [bp + 6]                    
  1338  mov ax, word ptr es:[bx + 0x78]         
  133C  or ax, word ptr es:[bx + 0x7a]          
  1340  je 0x1361                               
  1342  push word ptr es:[bx + 0x7a]            
  1346  push word ptr es:[bx + 0x78]            
  134A  lcall 0, 0xffff                         ; operator_delete_far
  134F  add sp, 4                               
  1352  les bx, ptr [bp + 6]                    
  1355  mov word ptr es:[bx + 0x7a], 0          
  135B  mov word ptr es:[bx + 0x78], 0          
L_1361:
  1361  push 0                                  
  1363  push word ptr [bp + 8]                  
  1366  push word ptr [bp + 6]                  
  1369  lcall 0, 0xffff                         ; cMonth::Destroy
  136E  add sp, 6                               
  1371  test byte ptr [bp + 0xa], 1             
  1375  je 0x1385                               
  1377  push word ptr [bp + 8]                  
  137A  push word ptr [bp + 6]                  
  137D  lcall 0, 0xffff                         ; operator_delete
  1382  add sp, 4                               
L_1385:
  1385  pop di                                  
  1386  pop si                                  
  1387  pop ds                                  
  1388  pop bp                                  
  1389  dec bp                                  
  138A  retf                                    

;--- cJun::vf7 (seg12:138B) ------------------------------
  138B  mov ax, ss                              
  138D  nop                                     
  138E  inc bp                                  
  138F  push bp                                 
  1390  mov bp, sp                              
  1392  push ds                                 
  1393  mov ds, ax                              
  1395  push si                                 
  1396  push di                                 
  1397  push word ptr [bp + 0xc]                
  139A  push word ptr [bp + 0xa]                
  139D  push word ptr [bp + 8]                  
  13A0  push word ptr [bp + 6]                  
  13A3  lcall 0, 0xffff                         ; cMonth::AttachArt
  13A8  add sp, 8                               
  13AB  les bx, ptr [bp + 6]                    
  13AE  push word ptr es:[bx + 0x2e]            
  13B2  push word ptr es:[bx + 0x2c]            
  13B6  push 0x1770                             
  13B9  push word ptr es:[bx + 0x32]            
  13BD  push word ptr es:[bx + 0x30]            
  13C1  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  13C6  add sp, 0xa                             
  13C9  les bx, ptr [bp + 6]                    
  13CC  push word ptr es:[bx + 0x3e]            
  13D0  push word ptr es:[bx + 0x3c]            
  13D4  push 0x1770                             
  13D7  push word ptr es:[bx + 0x32]            
  13DB  push word ptr es:[bx + 0x30]            
  13DF  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  13E4  add sp, 0xa                             
  13E7  les bx, ptr [bp + 6]                    
  13EA  push word ptr es:[bx + 0x3a]            
  13EE  push word ptr es:[bx + 0x38]            
  13F2  push 0x1770                             
  13F5  push word ptr es:[bx + 0x32]            
  13F9  push word ptr es:[bx + 0x30]            
  13FD  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  1402  add sp, 0xa                             
  1405  les bx, ptr [bp + 6]                    
  1408  push word ptr es:[bx + 0x46]            
  140C  push word ptr es:[bx + 0x44]            
  1410  push 0x17d9                             
  1413  push word ptr es:[bx + 0x32]            
  1417  push word ptr es:[bx + 0x30]            
  141B  lcall 0, 0xffff                         ; cArtFile::LoadImage
  1420  add sp, 0xa                             
  1423  pop di                                  
  1424  pop si                                  
  1425  pop ds                                  
  1426  pop bp                                  
  1427  dec bp                                  
  1428  retf                                    

;--- sub_12_1429 (seg12:1429) ------------------------------
  1429  db 0xff                                 
  142A  inc word ptr [bx + si]                  
  142C  add byte ptr [bx - 0x5e0], al           
  1430  inc word ptr [bx + si]                  
  1432  add byte ptr [bx + si], al              
  1434  add byte ptr [bx + si], al              
  1436  add bh, bh                              ; seg6:12F7
  1438  inc word ptr [bx + si]                  
  143A  add byte ptr [bx - 0x9e0], al           
  143E  inc word ptr [bx + si]                  
  1440  add byte ptr [bx + si], al              
  1442  add byte ptr [bx + si], al              
  1444  add byte ptr [bx + si], al              
  1446  add byte ptr [bx + si], al              
  1448  add al, bl                              
  144A  inc word ptr [bx + si]                  
  144C  add byte ptr [di], al                   
  144E  add byte ptr [bx + si], al              
  1450  add bh, bh                              
  1452  inc word ptr [0x500]                    
  1456  add byte ptr [bx + si], al              
  1458  add bh, bh                              ; seg12:1429
  145A  inc word ptr [bx + si]                  
  145C  add byte ptr [di], al                   
  145E  add byte ptr [bx + si], al              
  1460  add bh, bh                              
  1462  call word ptr [0x500]                   
  1466  add byte ptr [bx + si], al              
  1468  add bh, bh                              ; seg12:1437
  146A  dec word ptr [si - 0x6f30]              
  146E  inc bp                                  
  146F  push bp                                 
  1470  mov bp, sp                              
  1472  push ds                                 
  1473  mov ds, ax                              
  1475  sub sp, 0x48                            
  1478  push si                                 
  1479  push di                                 
  147A  mov ax, 0xffff                          ; SEG cJun::vf0
  147D  mov bx, 0xffff                          ; seg12:1445
  1480  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1485  mov word ptr [bp - 0x2a], 0             
  148A  mov word ptr [bp - 0x2c], 0             
  148F  push ss                                 
  1490  lea ax, [bp - 0x4a]                     
  1493  push ax                                 
  1494  lcall 0, 0xffff                         ; PushErrorFrame
  1499  add sp, 4                               
  149C  push ss                                 
  149D  lea ax, [bp - 0x48]                     
  14A0  push ax                                 
  14A1  lcall 0, 0xffff                         ; rtl_setjmp
  14A6  or ax, ax                               
  14A8  je 0x14ad                               
  14AA  jmp 0x1691                              
L_14AD:
  14AD  push word ptr [bp + 0xc]                
  14B0  push word ptr [bp + 0xa]                
  14B3  lcall 0, 0xffff                         ; cArtEvent::Kind
  14B8  add sp, 4                               
  14BB  cmp ax, 1                               
  14BE  je 0x14e4                               
  14C0  cmp ax, 3                               
  14C3  jne 0x14c8                              
  14C5  jmp 0x15bf                              
L_14C8:
  14C8  mov ax, word ptr [bp + 0xa]             
  14CB  or ax, word ptr [bp + 0xc]              
  14CE  jne 0x14d3                              
  14D0  jmp 0x168a                              
L_14D3:
  14D3  push word ptr [bp + 0xc]                
  14D6  push word ptr [bp + 0xa]                
  14D9  lcall 0, 0xffff                         ; operator_delete_far
  14DE  add sp, 4                               
  14E1  jmp 0x168a                              
L_14E4:
  14E4  push 0x30                               
  14E6  lcall 0, 0xffff                         ; operator_new
  14EB  pop cx                                  
  14EC  mov word ptr [bp - 4], dx               
  14EF  mov word ptr [bp - 6], ax               
  14F2  or ax, dx                               
  14F4  je 0x1557                               
  14F6  mov word ptr [bp - 0x1c], 0xe           
  14FB  les bx, ptr [bp - 6]                    
  14FE  mov word ptr es:[bx + 2], 0x82c9        
  1504  add word ptr ss:[0x10], 1               
  150A  adc word ptr ss:[0x12], 0               
  1510  mov word ptr es:[bx + 2], 0x853a        
  1516  add word ptr ss:[0x10], 1               
  151C  adc word ptr ss:[0x12], 0               
  1522  mov word ptr es:[bx + 2], 0x8512        
  1528  add word ptr ss:[0x10], 1               
  152E  adc word ptr ss:[0x12], 0               
  1534  mov word ptr es:[bx + 2], 0x8526        
  153A  add word ptr ss:[0x10], 1               
  1540  adc word ptr ss:[0x12], 0               
  1546  sub word ptr ss:[0x10], 4               
  154C  sbb word ptr ss:[0x12], 0               
  1552  mov word ptr [bp - 0x1c], 6             
L_1557:
  1557  mov dx, word ptr [bp - 4]               
  155A  mov ax, word ptr [bp - 6]               
  155D  push dx                                 
  155E  push ax                                 
  155F  lcall 0, 0xffff                         ; ConstructObject
  1564  add sp, 4                               
  1567  mov word ptr [bp - 0x2a], dx            
  156A  mov word ptr [bp - 0x2c], ax            
  156D  push word ptr [bp + 0xc]                
  1570  push word ptr [bp + 0xa]                
  1573  les bx, ptr [bp + 6]                    
  1576  push word ptr es:[bx + 0x32]            
  157A  push word ptr es:[bx + 0x30]            
  157E  push word ptr [bp + 8]                  
  1581  push bx                                 
  1582  push dx                                 
  1583  push ax                                 
  1584  lcall 0, 0xffff                         ; cGraphic::Attach
  1589  add sp, 0x10                            
  158C  push 5                                  
  158E  push 1                                  
  1590  push 1                                  
  1592  push 0xbe                               
  1595  push word ptr [bp - 0x2a]               
  1598  push word ptr [bp - 0x2c]               
  159B  lcall 0, 0xffff                         ; cFireFly::Load
  15A0  add sp, 0xc                             
  15A3  push word ptr [bp - 0x2a]               
  15A6  push word ptr [bp - 0x2c]               
  15A9  les bx, ptr [bp + 6]                    
  15AC  push word ptr es:[bx + 0x76]            
  15B0  push word ptr es:[bx + 0x74]            
  15B4  lcall 0, 0xffff                         ; cList::Append
  15B9  add sp, 8                               
  15BC  jmp 0x168a                              
L_15BF:
  15BF  push 0x50                               ; "nd C++ - Copyright 1994 Borland Intl."
  15C1  lcall 0, 0xffff                         ; operator_new
  15C6  pop cx                                  
  15C7  mov word ptr [bp - 8], dx               
  15CA  mov word ptr [bp - 0xa], ax             
  15CD  or ax, dx                               
  15CF  je 0x1632                               
  15D1  mov word ptr [bp - 0x1c], 0x1e          
  15D6  les bx, ptr [bp - 0xa]                  
  15D9  mov word ptr es:[bx + 2], 0x82c9        
  15DF  add word ptr ss:[0x10], 1               
  15E5  adc word ptr ss:[0x12], 0               
  15EB  mov word ptr es:[bx + 2], 0x853a        
  15F1  add word ptr ss:[0x10], 1               
  15F7  adc word ptr ss:[0x12], 0               
  15FD  mov word ptr es:[bx + 2], 0x84be        
  1603  add word ptr ss:[0x10], 1               
  1609  adc word ptr ss:[0x12], 0               
  160F  mov word ptr es:[bx + 2], 0x84da        
  1615  add word ptr ss:[0x10], 1               
  161B  adc word ptr ss:[0x12], 0               
  1621  sub word ptr ss:[0x10], 4               
  1627  sbb word ptr ss:[0x12], 0               
  162D  mov word ptr [bp - 0x1c], 0x16          
L_1632:
  1632  mov dx, word ptr [bp - 8]               
  1635  mov ax, word ptr [bp - 0xa]             
  1638  push dx                                 
  1639  push ax                                 
  163A  lcall 0, 0xffff                         ; ConstructObject
  163F  add sp, 4                               
  1642  les bx, ptr [bp + 6]                    
  1645  mov word ptr es:[bx + 0x7a], dx         
  1649  mov word ptr es:[bx + 0x78], ax         
  164D  push word ptr [bp + 0xc]                
  1650  push word ptr [bp + 0xa]                
  1653  push word ptr es:[bx + 0x32]            
  1657  push word ptr es:[bx + 0x30]            
  165B  push word ptr [bp + 8]                  
  165E  push bx                                 
  165F  push word ptr es:[bx + 0x7a]            
  1663  push word ptr es:[bx + 0x78]            
  1667  lcall 0, 0xffff                         ; cGraphic::Attach
  166C  add sp, 0x10                            
  166F  push 5                                  
  1671  push word ptr [bp + 0x10]               
  1674  push word ptr [bp + 0xe]                
  1677  les bx, ptr [bp + 6]                    
  167A  push word ptr es:[bx + 0x7a]            
  167E  push word ptr es:[bx + 0x78]            
  1682  lcall 0, 0xffff                         ; cFairy::Spawn
  1687  add sp, 0xa                             
L_168A:
  168A  lcall 0, 0xffff                         ; PopErrorFrame
  168F  jmp 0x16f2                              
L_1691:
  1691  mov ax, word ptr [bp - 0x2c]            
  1694  or ax, word ptr [bp - 0x2a]             
  1697  je 0x16a7                               
  1699  push word ptr [bp - 0x2a]               
  169C  push word ptr [bp - 0x2c]               
  169F  lcall 0, 0xffff                         ; operator_delete_far
  16A4  add sp, 4                               
L_16A7:
  16A7  les bx, ptr [bp + 6]                    
  16AA  mov ax, word ptr es:[bx + 0x78]         
  16AE  or ax, word ptr es:[bx + 0x7a]          
  16B2  je 0x16d3                               
  16B4  push word ptr es:[bx + 0x7a]            
  16B8  push word ptr es:[bx + 0x78]            
  16BC  lcall 0, 0xffff                         ; operator_delete_far
  16C1  add sp, 4                               
  16C4  les bx, ptr [bp + 6]                    
  16C7  mov word ptr es:[bx + 0x7a], 0          
  16CD  mov word ptr es:[bx + 0x78], 0          
L_16D3:
  16D3  cmp byte ptr [bp - 0x49], 0             
  16D7  je 0x16f2                               
  16D9  lcall 0, 0xffff                         ; PopErrorFrame
  16DE  push word ptr [0x9860]                  
  16E2  push word ptr [0x985e]                  
  16E6  push word ptr [0x985c]                  
  16EA  lcall 0, 0xffff                         ; rtl_throw_helper
  16EF  add sp, 6                               
L_16F2:
  16F2  mov ax, word ptr [bp - 0x28]            
  16F5  mov word ptr ss:[0x14], ax              
  16F9  pop di                                  
  16FA  pop si                                  
  16FB  lea sp, [bp - 2]                        
  16FE  pop ds                                  
  16FF  pop bp                                  
  1700  dec bp                                  
  1701  retf                                    

;--- cJun::vf6 (seg12:1702) ------------------------------
  1702  mov ax, ss                              
  1704  nop                                     
  1705  inc bp                                  
  1706  push bp                                 
  1707  mov bp, sp                              
  1709  push ds                                 
  170A  mov ds, ax                              
  170C  push si                                 
  170D  push di                                 
  170E  les bx, ptr [bp + 6]                    
  1711  mov ax, word ptr es:[bx + 0x78]         
  1715  or ax, word ptr es:[bx + 0x7a]          
  1719  je 0x172b                               
  171B  push word ptr es:[bx + 0x7a]            
  171F  push word ptr es:[bx + 0x78]            
  1723  lcall 0, 0xffff                         ; cMovImag::Draw
  1728  add sp, 4                               
L_172B:
  172B  pop di                                  
  172C  pop si                                  
  172D  pop ds                                  
  172E  pop bp                                  
  172F  dec bp                                  
  1730  retf                                    

;--- cJun::vf9 (seg12:1731) ------------------------------
  1731  mov ax, ss                              
  1733  nop                                     
  1734  inc bp                                  
  1735  push bp                                 
  1736  mov bp, sp                              
  1738  push ds                                 
  1739  mov ds, ax                              
  173B  push si                                 
  173C  push di                                 
  173D  les bx, ptr [bp + 6]                    
  1740  push word ptr es:[bx + 0x76]            
  1744  push word ptr es:[bx + 0x74]            
  1748  lcall 0, 0xffff                         ; cList::Clear
  174D  add sp, 4                               
  1750  les bx, ptr [bp + 6]                    
  1753  mov ax, word ptr es:[bx + 0x78]         
  1757  or ax, word ptr es:[bx + 0x7a]          
  175B  je 0x177c                               
  175D  push word ptr es:[bx + 0x7a]            
  1761  push word ptr es:[bx + 0x78]            
  1765  lcall 0, 0xffff                         ; operator_delete_far
  176A  add sp, 4                               
  176D  les bx, ptr [bp + 6]                    
  1770  mov word ptr es:[bx + 0x7a], 0          
  1776  mov word ptr es:[bx + 0x78], 0          
L_177C:
  177C  push word ptr [bp + 8]                  
  177F  push word ptr [bp + 6]                  
  1782  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1787  add sp, 4                               
  178A  pop di                                  
  178B  pop si                                  
  178C  pop ds                                  
  178D  pop bp                                  
  178E  dec bp                                  
  178F  retf                                    

;--- cJun::vf10 (seg12:1790) ------------------------------
  1790  mov ax, ss                              
  1792  nop                                     
  1793  inc bp                                  
  1794  push bp                                 
  1795  mov bp, sp                              
  1797  push ds                                 
  1798  mov ds, ax                              
  179A  sub sp, 4                               
  179D  push si                                 
  179E  push di                                 
  179F  les bx, ptr [bp + 6]                    
  17A2  push word ptr es:[bx + 0x76]            
  17A6  push word ptr es:[bx + 0x74]            
  17AA  lcall 0, 0xffff                         ; cList::Count
  17AF  add sp, 4                               
  17B2  mov word ptr [bp - 6], ax               
  17B5  mov word ptr [bp - 4], 0                
  17BA  jmp 0x1805                              
L_17BC:
  17BC  push word ptr [bp - 4]                  
  17BF  les bx, ptr [bp + 6]                    
  17C2  push word ptr es:[bx + 0x76]            
  17C6  push word ptr es:[bx + 0x74]            
  17CA  les bx, ptr es:[bx + 0x74]              
  17CE  mov bx, word ptr es:[bx + 2]            
  17D2  lcall [bx + 0xc]                        
  17D5  add sp, 6                               
  17D8  push dx                                 
  17D9  push ax                                 
  17DA  lcall 0, 0xffff                         ; cFireFly::Update
  17DF  add sp, 4                               
  17E2  or ax, ax                               
  17E4  jne 0x1802                              
  17E6  push word ptr [bp - 4]                  
  17E9  les bx, ptr [bp + 6]                    
  17EC  push word ptr es:[bx + 0x76]            
  17F0  push word ptr es:[bx + 0x74]            
  17F4  lcall 0, 0xffff                         ; cList::RemoveAt
  17F9  add sp, 6                               
  17FC  dec word ptr [bp - 4]                   
  17FF  dec word ptr [bp - 6]                   
L_1802:
  1802  inc word ptr [bp - 4]                   
L_1805:
  1805  mov ax, word ptr [bp - 4]               
  1808  cmp ax, word ptr [bp - 6]               
  180B  jl 0x17bc                               
  180D  les bx, ptr [bp + 6]                    
  1810  mov ax, word ptr es:[bx + 0x78]         
  1814  or ax, word ptr es:[bx + 0x7a]          
  1818  je 0x1860                               
  181A  push word ptr [bp + 0xc]                
  181D  push word ptr [bp + 0xa]                
  1820  push word ptr es:[bx + 0x7a]            
  1824  push word ptr es:[bx + 0x78]            
  1828  lcall 0, 0xffff                         ; cMovImag::Tick
  182D  add sp, 8                               
  1830  or ax, ax                               
  1832  jne 0x1860                              
  1834  les bx, ptr [bp + 6]                    
  1837  mov ax, word ptr es:[bx + 0x78]         
  183B  or ax, word ptr es:[bx + 0x7a]          
  183F  je 0x1860                               
  1841  push word ptr es:[bx + 0x7a]            
  1845  push word ptr es:[bx + 0x78]            
  1849  lcall 0, 0xffff                         ; operator_delete_far
  184E  add sp, 4                               
  1851  les bx, ptr [bp + 6]                    
  1854  mov word ptr es:[bx + 0x7a], 0          
  185A  mov word ptr es:[bx + 0x78], 0          
L_1860:
  1860  pop di                                  
  1861  pop si                                  
  1862  pop cx                                  
  1863  pop cx                                  
  1864  pop ds                                  
  1865  pop bp                                  
  1866  dec bp                                  
  1867  retf                                    

;--- cList::Init (seg12:1868) ------------------------------
  1868  mov ax, ss                              
  186A  nop                                     
  186B  inc bp                                  
  186C  push bp                                 
  186D  mov bp, sp                              
  186F  push ds                                 
  1870  mov ds, ax                              
  1872  push si                                 
  1873  push di                                 
  1874  push word ptr [bp + 8]                  
  1877  push word ptr [bp + 6]                  
  187A  lcall 0, 0xffff                         ; cObject::vf0_nop
  187F  add sp, 4                               
  1882  les bx, ptr [bp + 6]                    
  1885  mov word ptr es:[bx + 6], 0             
  188B  mov word ptr es:[bx + 4], 0             
  1891  mov word ptr es:[bx + 8], 0             
  1897  mov word ptr es:[bx + 0xa], 1           
  189D  pop di                                  
  189E  pop si                                  
  189F  pop ds                                  
  18A0  pop bp                                  
  18A1  dec bp                                  
  18A2  retf                                    

;--- sub_12_18A3 (seg12:18A3) ------------------------------
  18A3  db 0xff                                 
  18A4  inc word ptr [bx + si]                  
  18A6  add byte ptr [bx - 0x5e0], al           
  18AA  inc word ptr [bx + si]                  
  18AC  add byte ptr [bx + si], al              
  18AE  add byte ptr [bx + si], al              
  18B0  add byte ptr [bx + si], al              
  18B2  add byte ptr [bx + si], al              
  18B4  add ah, bl                              
  18B6  inc word ptr [bx + si]                  
  18B8  add byte ptr [di], al                   
  18BA  add byte ptr [bx + si], al              
  18BC  add bh, bh                              
  18BE  inc word ptr [0x500]                    
  18C2  add byte ptr [bx + si], al              
  18C4  add bh, bh                              ; seg12:18A3
  18C6  dec word ptr [si - 0x6f30]              
  18CA  inc bp                                  
  18CB  push bp                                 
  18CC  mov bp, sp                              
  18CE  push ds                                 
  18CF  mov ds, ax                              
  18D1  sub sp, 0x22                            
  18D4  push si                                 
  18D5  push di                                 
  18D6  mov ax, 0xffff                          ; SEG cList::Init
  18D9  mov bx, 0xffff                          ; seg12:18B1
  18DC  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  18E1  push word ptr [bp + 8]                  
  18E4  push word ptr [bp + 6]                  
  18E7  lcall 0, 0xffff                         ; cObject::vf1_nop
  18EC  add sp, 4                               
  18EF  push 0x10                               
  18F1  lcall 0, 0xffff                         ; operator_new
  18F6  pop cx                                  
  18F7  mov word ptr [bp - 4], dx               
  18FA  mov word ptr [bp - 6], ax               
  18FD  or ax, dx                               
  18FF  je 0x1950                               
  1901  mov word ptr [bp - 0x18], 0xe           
  1906  les bx, ptr [bp - 6]                    
  1909  mov word ptr es:[bx + 2], 0x82c9        
  190F  add word ptr ss:[0x10], 1               
  1915  adc word ptr ss:[0x12], 0               
  191B  mov word ptr es:[bx + 2], 0x8225        
  1921  add word ptr ss:[0x10], 1               
  1927  adc word ptr ss:[0x12], 0               
  192D  mov word ptr es:[bx + 2], 0x8482        
  1933  add word ptr ss:[0x10], 1               
  1939  adc word ptr ss:[0x12], 0               
  193F  sub word ptr ss:[0x10], 3               
  1945  sbb word ptr ss:[0x12], 0               
  194B  mov word ptr [bp - 0x18], 6             
L_1950:
  1950  mov dx, word ptr [bp - 4]               
  1953  mov ax, word ptr [bp - 6]               
  1956  push dx                                 
  1957  push ax                                 
  1958  lcall 0, 0xffff                         ; ConstructObject
  195D  add sp, 4                               
  1960  les bx, ptr [bp + 6]                    
  1963  mov word ptr es:[bx + 6], dx            
  1967  mov word ptr es:[bx + 4], ax            
  196B  mov ax, word ptr [bp - 0x24]            
  196E  mov word ptr ss:[0x14], ax              
  1972  pop di                                  
  1973  pop si                                  
  1974  lea sp, [bp - 2]                        
  1977  pop ds                                  
  1978  pop bp                                  
  1979  dec bp                                  
  197A  retf                                    

;--- cList::vf2 (seg12:197B) ------------------------------
  197B  mov ax, ss                              
  197D  nop                                     
  197E  inc bp                                  
  197F  push bp                                 
  1980  mov bp, sp                              
  1982  push ds                                 
  1983  mov ds, ax                              
  1985  push si                                 
  1986  push di                                 
  1987  sub word ptr ss:[0x10], 1               
  198D  sbb word ptr ss:[0x12], 0               
  1993  mov ax, word ptr [bp + 6]               
  1996  or ax, word ptr [bp + 8]                
  1999  je 0x1a07                               
  199B  les bx, ptr [bp + 6]                    
  199E  mov word ptr es:[bx + 2], 0x85a2        
  19A4  cmp word ptr es:[bx + 0xa], 0           
  19A9  je 0x19b7                               
  19AB  push word ptr [bp + 8]                  
  19AE  push bx                                 
  19AF  lcall 0, 0xffff                         ; cList::Clear
  19B4  add sp, 4                               
L_19B7:
  19B7  les bx, ptr [bp + 6]                    
  19BA  mov ax, word ptr es:[bx + 4]            
  19BE  or ax, word ptr es:[bx + 6]             
  19C2  je 0x19e3                               
  19C4  push word ptr es:[bx + 6]               
  19C8  push word ptr es:[bx + 4]               
  19CC  lcall 0, 0xffff                         ; operator_delete_far
  19D1  add sp, 4                               
  19D4  les bx, ptr [bp + 6]                    
  19D7  mov word ptr es:[bx + 6], 0             
  19DD  mov word ptr es:[bx + 4], 0             
L_19E3:
  19E3  push 0                                  
  19E5  push word ptr [bp + 8]                  
  19E8  push word ptr [bp + 6]                  
  19EB  lcall 0, 0xffff                         ; cObject::~cObject
  19F0  add sp, 6                               
  19F3  test byte ptr [bp + 0xa], 1             
  19F7  je 0x1a07                               
  19F9  push word ptr [bp + 8]                  
  19FC  push word ptr [bp + 6]                  
  19FF  lcall 0, 0xffff                         ; operator_delete
  1A04  add sp, 4                               
L_1A07:
  1A07  pop di                                  
  1A08  pop si                                  
  1A09  pop ds                                  
  1A0A  pop bp                                  
  1A0B  dec bp                                  
  1A0C  retf                                    

;--- cList::Append (seg12:1A0D) ------------------------------
  1A0D  mov ax, ss                              
  1A0F  nop                                     
  1A10  inc bp                                  
  1A11  push bp                                 
  1A12  mov bp, sp                              
  1A14  push ds                                 
  1A15  mov ds, ax                              
  1A17  push si                                 
  1A18  push di                                 
  1A19  push word ptr [bp + 0xc]                
  1A1C  push word ptr [bp + 0xa]                
  1A1F  lcall 0, 0xffff                         ; CheckAlloc
  1A24  add sp, 4                               
  1A27  les bx, ptr [bp + 6]                    
  1A2A  mov ax, word ptr es:[bx + 8]            
  1A2E  inc ax                                  
  1A2F  shl ax, 2                               
  1A32  push 0                                  
  1A34  push ax                                 
  1A35  push word ptr es:[bx + 6]               
  1A39  push word ptr es:[bx + 4]               
  1A3D  les bx, ptr es:[bx + 4]                 
  1A41  mov bx, word ptr es:[bx + 2]            
  1A45  lcall [bx + 0x2c]                       
  1A48  add sp, 8                               
  1A4B  push word ptr [bp + 0xc]                
  1A4E  push word ptr [bp + 0xa]                
  1A51  les bx, ptr [bp + 6]                    
  1A54  mov ax, word ptr es:[bx + 8]            
  1A58  cdq                                     
  1A59  push dx                                 
  1A5A  push ax                                 
  1A5B  push word ptr es:[bx + 6]               
  1A5F  push word ptr es:[bx + 4]               
  1A63  lcall 0, 0xffff                         ; cHandle::SetPtrAt
  1A68  add sp, 0xc                             
  1A6B  les bx, ptr [bp + 6]                    
  1A6E  inc word ptr es:[bx + 8]                
  1A72  pop di                                  
  1A73  pop si                                  
  1A74  pop ds                                  
  1A75  pop bp                                  
  1A76  dec bp                                  
  1A77  retf                                    

;--- cList::Count (seg12:1A78) ------------------------------
  1A78  mov ax, ss                              
  1A7A  nop                                     
  1A7B  inc bp                                  
  1A7C  push bp                                 
  1A7D  mov bp, sp                              
  1A7F  push ds                                 
  1A80  mov ds, ax                              
  1A82  push si                                 
  1A83  push di                                 
  1A84  les bx, ptr [bp + 6]                    
  1A87  mov ax, word ptr es:[bx + 8]            
  1A8B  pop di                                  
  1A8C  pop si                                  
  1A8D  pop ds                                  
  1A8E  pop bp                                  
  1A8F  dec bp                                  
  1A90  retf                                    

;--- cList::At (seg12:1A91) ------------------------------
  1A91  mov ax, ss                              
  1A93  nop                                     
  1A94  inc bp                                  
  1A95  push bp                                 
  1A96  mov bp, sp                              
  1A98  push ds                                 
  1A99  mov ds, ax                              
  1A9B  push si                                 
  1A9C  push di                                 
  1A9D  mov ax, word ptr [bp + 0xa]             
  1AA0  cdq                                     
  1AA1  push dx                                 
  1AA2  push ax                                 
  1AA3  les bx, ptr [bp + 6]                    
  1AA6  push word ptr es:[bx + 6]               
  1AAA  push word ptr es:[bx + 4]               
  1AAE  lcall 0, 0xffff                         ; cHandle::GetPtrAt
  1AB3  add sp, 8                               
  1AB6  pop di                                  
  1AB7  pop si                                  
  1AB8  pop ds                                  
  1AB9  pop bp                                  
  1ABA  dec bp                                  
  1ABB  retf                                    

;--- cList::Clear (seg12:1ABC) ------------------------------
  1ABC  mov ax, ss                              
  1ABE  nop                                     
  1ABF  inc bp                                  
  1AC0  push bp                                 
  1AC1  mov bp, sp                              
  1AC3  push ds                                 
  1AC4  mov ds, ax                              
  1AC6  sub sp, 4                               
  1AC9  push si                                 
  1ACA  push di                                 
  1ACB  push word ptr [bp + 8]                  
  1ACE  push word ptr [bp + 6]                  
  1AD1  push cs                                 
  1AD2  call 0x1a78                             
  1AD5  add sp, 4                               
  1AD8  mov word ptr [bp - 4], ax               
  1ADB  mov word ptr [bp - 6], 0                
  1AE0  jmp 0x1b08                              
L_1AE2:
  1AE2  mov ax, word ptr [bp - 6]               
  1AE5  cdq                                     
  1AE6  push dx                                 
  1AE7  push ax                                 
  1AE8  les bx, ptr [bp + 6]                    
  1AEB  push word ptr es:[bx + 6]               
  1AEF  push word ptr es:[bx + 4]               
  1AF3  lcall 0, 0xffff                         ; cHandle::GetPtrAt
  1AF8  add sp, 8                               
  1AFB  push dx                                 
  1AFC  push ax                                 
  1AFD  lcall 0, 0xffff                         ; operator_delete_far
  1B02  add sp, 4                               
  1B05  inc word ptr [bp - 6]                   
L_1B08:
  1B08  mov ax, word ptr [bp - 6]               
  1B0B  cmp ax, word ptr [bp - 4]               
  1B0E  jl 0x1ae2                               
  1B10  les bx, ptr [bp + 6]                    
  1B13  mov word ptr es:[bx + 8], 0             
  1B19  push 0                                  
  1B1B  push 0                                  
  1B1D  push word ptr es:[bx + 6]               
  1B21  push word ptr es:[bx + 4]               
  1B25  les bx, ptr es:[bx + 4]                 
  1B29  mov bx, word ptr es:[bx + 2]            
  1B2D  lcall [bx + 0x2c]                       
  1B30  add sp, 8                               
  1B33  pop di                                  
  1B34  pop si                                  
  1B35  pop cx                                  
  1B36  pop cx                                  
  1B37  pop ds                                  
  1B38  pop bp                                  
  1B39  dec bp                                  
  1B3A  retf                                    

;--- cList::Reset (seg12:1B3B) ------------------------------
  1B3B  mov ax, ss                              
  1B3D  nop                                     
  1B3E  inc bp                                  
  1B3F  push bp                                 
  1B40  mov bp, sp                              
  1B42  push ds                                 
  1B43  mov ds, ax                              
  1B45  push si                                 
  1B46  push di                                 
  1B47  les bx, ptr [bp + 6]                    
  1B4A  mov word ptr es:[bx + 8], 0             
  1B50  push 0                                  
  1B52  push 0                                  
  1B54  push word ptr es:[bx + 6]               
  1B58  push word ptr es:[bx + 4]               
  1B5C  les bx, ptr es:[bx + 4]                 
  1B60  mov bx, word ptr es:[bx + 2]            
  1B64  lcall [bx + 0x2c]                       
  1B67  add sp, 8                               
  1B6A  pop di                                  
  1B6B  pop si                                  
  1B6C  pop ds                                  
  1B6D  pop bp                                  
  1B6E  dec bp                                  
  1B6F  retf                                    

;--- cList::Add (seg12:1B70) ------------------------------
  1B70  mov ax, ss                              
  1B72  nop                                     
  1B73  inc bp                                  
  1B74  push bp                                 
  1B75  mov bp, sp                              
  1B77  push ds                                 
  1B78  mov ds, ax                              
  1B7A  sub sp, 0x1e                            
  1B7D  push si                                 
  1B7E  push di                                 
  1B7F  push ss                                 
  1B80  lea ax, [bp - 0x20]                     
  1B83  push ax                                 
  1B84  lcall 0, 0xffff                         ; PushErrorFrame
  1B89  add sp, 4                               
  1B8C  push ss                                 
  1B8D  lea ax, [bp - 0x1e]                     
  1B90  push ax                                 
  1B91  lcall 0, 0xffff                         ; rtl_setjmp
  1B96  or ax, ax                               
  1B98  jne 0x1bb4                              
  1B9A  push word ptr [bp + 0xc]                
  1B9D  push word ptr [bp + 0xa]                
  1BA0  push word ptr [bp + 8]                  
  1BA3  push word ptr [bp + 6]                  
  1BA6  push cs                                 
  1BA7  call 0x1a0d                             
  1BAA  add sp, 8                               
  1BAD  lcall 0, 0xffff                         ; PopErrorFrame
  1BB2  jmp 0x1bf3                              
L_1BB4:
  1BB4  mov ax, word ptr [bp + 0xa]             
  1BB7  or ax, word ptr [bp + 0xc]              
  1BBA  je 0x1bd4                               
  1BBC  push word ptr [bp + 0xc]                
  1BBF  push word ptr [bp + 0xa]                
  1BC2  lcall 0, 0xffff                         ; operator_delete_far
  1BC7  add sp, 4                               
  1BCA  mov word ptr [bp + 0xc], 0              
  1BCF  mov word ptr [bp + 0xa], 0              
L_1BD4:
  1BD4  cmp byte ptr [bp - 0x1f], 0             
  1BD8  je 0x1bf3                               
  1BDA  lcall 0, 0xffff                         ; PopErrorFrame
  1BDF  push word ptr [0x9860]                  
  1BE3  push word ptr [0x985e]                  
  1BE7  push word ptr [0x985c]                  
  1BEB  lcall 0, 0xffff                         ; rtl_throw_helper
  1BF0  add sp, 6                               
L_1BF3:
  1BF3  mov dx, word ptr [bp + 0xc]             
  1BF6  mov ax, word ptr [bp + 0xa]             
  1BF9  pop di                                  
  1BFA  pop si                                  
  1BFB  lea sp, [bp - 2]                        
  1BFE  pop ds                                  
  1BFF  pop bp                                  
  1C00  dec bp                                  
  1C01  retf                                    

;--- cList::IndexOf (seg12:1C02) ------------------------------
  1C02  mov ax, ss                              
  1C04  nop                                     
  1C05  inc bp                                  
  1C06  push bp                                 
  1C07  mov bp, sp                              
  1C09  push ds                                 
  1C0A  mov ds, ax                              
  1C0C  sub sp, 4                               
  1C0F  push si                                 
  1C10  push di                                 
  1C11  mov word ptr [bp - 6], 0xffff           
  1C16  mov word ptr [bp - 4], 0                
  1C1B  jmp 0x1c48                              
L_1C1D:
  1C1D  push word ptr [bp - 4]                  
  1C20  push word ptr [bp + 8]                  
  1C23  push word ptr [bp + 6]                  
  1C26  les bx, ptr [bp + 6]                    
  1C29  mov bx, word ptr es:[bx + 2]            
  1C2D  lcall [bx + 0xc]                        
  1C30  add sp, 6                               
  1C33  cmp dx, word ptr [bp + 0xc]             
  1C36  jne 0x1c45                              
  1C38  cmp ax, word ptr [bp + 0xa]             
  1C3B  jne 0x1c45                              
  1C3D  mov ax, word ptr [bp - 4]               
  1C40  mov word ptr [bp - 6], ax               
  1C43  jmp 0x1c54                              
L_1C45:
  1C45  inc word ptr [bp - 4]                   
L_1C48:
  1C48  les bx, ptr [bp + 6]                    
  1C4B  mov ax, word ptr es:[bx + 8]            
  1C4F  cmp ax, word ptr [bp - 4]               
  1C52  jg 0x1c1d                               
L_1C54:
  1C54  cmp word ptr [bp - 6], -1               
  1C58  jne 0x1c67                              
  1C5A  mov ax, word ptr [bp + 0xa]             
  1C5D  or ax, word ptr [bp + 0xc]              
  1C60  jne 0x1c65                              
  1C62  jmp 0x1cee                              
L_1C65:
  1C65  jmp 0x1ce0                              
L_1C67:
  1C67  mov ax, word ptr [bp - 6]               
  1C6A  inc ax                                  
  1C6B  mov word ptr [bp - 4], ax               
  1C6E  jmp 0x1ca8                              
L_1C70:
  1C70  mov ax, word ptr [bp - 4]               
  1C73  cdq                                     
  1C74  push dx                                 
  1C75  push ax                                 
  1C76  les bx, ptr [bp + 6]                    
  1C79  push word ptr es:[bx + 6]               
  1C7D  push word ptr es:[bx + 4]               
  1C81  lcall 0, 0xffff                         ; cHandle::GetPtrAt
  1C86  add sp, 8                               
  1C89  push dx                                 
  1C8A  push ax                                 
  1C8B  mov ax, word ptr [bp - 4]               
  1C8E  dec ax                                  
  1C8F  cdq                                     
  1C90  push dx                                 
  1C91  push ax                                 
  1C92  les bx, ptr [bp + 6]                    
  1C95  push word ptr es:[bx + 6]               
  1C99  push word ptr es:[bx + 4]               
  1C9D  lcall 0, 0xffff                         ; cHandle::SetPtrAt
  1CA2  add sp, 0xc                             
  1CA5  inc word ptr [bp - 4]                   
L_1CA8:
  1CA8  les bx, ptr [bp + 6]                    
  1CAB  mov ax, word ptr es:[bx + 8]            
  1CAF  cmp ax, word ptr [bp - 4]               
  1CB2  jg 0x1c70                               
  1CB4  dec word ptr es:[bx + 8]                
  1CB8  mov ax, word ptr es:[bx + 8]            
  1CBC  shl ax, 2                               
  1CBF  push 0                                  
  1CC1  push ax                                 
  1CC2  push word ptr es:[bx + 6]               
  1CC6  push word ptr es:[bx + 4]               
  1CCA  les bx, ptr es:[bx + 4]                 
  1CCE  mov bx, word ptr es:[bx + 2]            
  1CD2  lcall [bx + 0x2c]                       
  1CD5  add sp, 8                               
  1CD8  mov ax, word ptr [bp + 0xa]             
  1CDB  or ax, word ptr [bp + 0xc]              
  1CDE  je 0x1cee                               
L_1CE0:
  1CE0  push word ptr [bp + 0xc]                
  1CE3  push word ptr [bp + 0xa]                
  1CE6  lcall 0, 0xffff                         ; operator_delete_far
  1CEB  add sp, 4                               
L_1CEE:
  1CEE  pop di                                  
  1CEF  pop si                                  
  1CF0  pop cx                                  
  1CF1  pop cx                                  
  1CF2  pop ds                                  
  1CF3  pop bp                                  
  1CF4  dec bp                                  
  1CF5  retf                                    

;--- cList::RemoveAt (seg12:1CF6) ------------------------------
  1CF6  mov ax, ss                              
  1CF8  nop                                     
  1CF9  inc bp                                  
  1CFA  push bp                                 
  1CFB  mov bp, sp                              
  1CFD  push ds                                 
  1CFE  mov ds, ax                              
  1D00  sub sp, 6                               
  1D03  push si                                 
  1D04  push di                                 
  1D05  push word ptr [bp + 0xa]                
  1D08  push word ptr [bp + 8]                  
  1D0B  push word ptr [bp + 6]                  
  1D0E  les bx, ptr [bp + 6]                    
  1D11  mov bx, word ptr es:[bx + 2]            
  1D15  lcall [bx + 0xc]                        
  1D18  add sp, 6                               
  1D1B  mov word ptr [bp - 6], dx               
  1D1E  mov word ptr [bp - 8], ax               
  1D21  mov ax, word ptr [bp + 0xa]             
  1D24  inc ax                                  
  1D25  mov word ptr [bp - 4], ax               
  1D28  jmp 0x1d62                              
L_1D2A:
  1D2A  mov ax, word ptr [bp - 4]               
  1D2D  cdq                                     
  1D2E  push dx                                 
  1D2F  push ax                                 
  1D30  les bx, ptr [bp + 6]                    
  1D33  push word ptr es:[bx + 6]               
  1D37  push word ptr es:[bx + 4]               
  1D3B  lcall 0, 0xffff                         ; cHandle::GetPtrAt
  1D40  add sp, 8                               
  1D43  push dx                                 
  1D44  push ax                                 
  1D45  mov ax, word ptr [bp - 4]               
  1D48  dec ax                                  
  1D49  cdq                                     
  1D4A  push dx                                 
  1D4B  push ax                                 
  1D4C  les bx, ptr [bp + 6]                    
  1D4F  push word ptr es:[bx + 6]               
  1D53  push word ptr es:[bx + 4]               
  1D57  lcall 0, 0xffff                         ; cHandle::SetPtrAt
  1D5C  add sp, 0xc                             
  1D5F  inc word ptr [bp - 4]                   
L_1D62:
  1D62  les bx, ptr [bp + 6]                    
  1D65  mov ax, word ptr es:[bx + 8]            
  1D69  cmp ax, word ptr [bp - 4]               
  1D6C  jg 0x1d2a                               
  1D6E  dec word ptr es:[bx + 8]                
  1D72  mov ax, word ptr es:[bx + 8]            
  1D76  shl ax, 2                               
  1D79  push 0                                  
  1D7B  push ax                                 
  1D7C  push word ptr es:[bx + 6]               
  1D80  push word ptr es:[bx + 4]               
  1D84  les bx, ptr es:[bx + 4]                 
  1D88  mov bx, word ptr es:[bx + 2]            
  1D8C  lcall [bx + 0x2c]                       
  1D8F  add sp, 8                               
  1D92  mov ax, word ptr [bp - 8]               
  1D95  or ax, word ptr [bp - 6]                
  1D98  je 0x1da8                               
  1D9A  push word ptr [bp - 6]                  
  1D9D  push word ptr [bp - 8]                  
  1DA0  lcall 0, 0xffff                         ; operator_delete_far
  1DA5  add sp, 4                               
L_1DA8:
  1DA8  pop di                                  
  1DA9  pop si                                  
  1DAA  lea sp, [bp - 2]                        
  1DAD  pop ds                                  
  1DAE  pop bp                                  
  1DAF  dec bp                                  
  1DB0  retf                                    

;--- cList::RemoveAtNoDelete (seg12:1DB1) ------------------------------
  1DB1  mov ax, ss                              
  1DB3  nop                                     
  1DB4  inc bp                                  
  1DB5  push bp                                 
  1DB6  mov bp, sp                              
  1DB8  push ds                                 
  1DB9  mov ds, ax                              
  1DBB  sub sp, 2                               
  1DBE  push si                                 
  1DBF  push di                                 
  1DC0  mov ax, word ptr [bp + 0xa]             
  1DC3  inc ax                                  
  1DC4  mov word ptr [bp - 4], ax               
  1DC7  jmp 0x1e01                              
L_1DC9:
  1DC9  mov ax, word ptr [bp - 4]               
  1DCC  cdq                                     
  1DCD  push dx                                 
  1DCE  push ax                                 
  1DCF  les bx, ptr [bp + 6]                    
  1DD2  push word ptr es:[bx + 6]               
  1DD6  push word ptr es:[bx + 4]               
  1DDA  lcall 0, 0xffff                         ; cHandle::GetPtrAt
  1DDF  add sp, 8                               
  1DE2  push dx                                 
  1DE3  push ax                                 
  1DE4  mov ax, word ptr [bp - 4]               
  1DE7  dec ax                                  
  1DE8  cdq                                     
  1DE9  push dx                                 
  1DEA  push ax                                 
  1DEB  les bx, ptr [bp + 6]                    
  1DEE  push word ptr es:[bx + 6]               
  1DF2  push word ptr es:[bx + 4]               
  1DF6  lcall 0, 0xffff                         ; cHandle::SetPtrAt
  1DFB  add sp, 0xc                             
  1DFE  inc word ptr [bp - 4]                   
L_1E01:
  1E01  les bx, ptr [bp + 6]                    
  1E04  mov ax, word ptr es:[bx + 8]            
  1E08  cmp ax, word ptr [bp - 4]               
  1E0B  jg 0x1dc9                               
  1E0D  dec word ptr es:[bx + 8]                
  1E11  mov ax, word ptr es:[bx + 8]            
  1E15  shl ax, 2                               
  1E18  push 0                                  
  1E1A  push ax                                 
  1E1B  push word ptr es:[bx + 6]               
  1E1F  push word ptr es:[bx + 4]               
  1E23  les bx, ptr es:[bx + 4]                 
  1E27  mov bx, word ptr es:[bx + 2]            
  1E2B  lcall [bx + 0x2c]                       
  1E2E  add sp, 8                               
  1E31  pop di                                  
  1E32  pop si                                  
  1E33  pop cx                                  
  1E34  pop ds                                  
  1E35  pop bp                                  
  1E36  dec bp                                  
  1E37  retf                                    

;--- cList::IndexOfPtr (seg12:1E38) ------------------------------
  1E38  mov ax, ss                              
  1E3A  nop                                     
  1E3B  inc bp                                  
  1E3C  push bp                                 
  1E3D  mov bp, sp                              
  1E3F  push ds                                 
  1E40  mov ds, ax                              
  1E42  sub sp, 2                               
  1E45  push si                                 
  1E46  push di                                 
  1E47  mov word ptr [bp - 4], 0                
  1E4C  jmp 0x1e76                              
L_1E4E:
  1E4E  push word ptr [bp - 4]                  
  1E51  push word ptr [bp + 8]                  
  1E54  push word ptr [bp + 6]                  
  1E57  les bx, ptr [bp + 6]                    
  1E5A  mov bx, word ptr es:[bx + 2]            
  1E5E  lcall [bx + 0xc]                        
  1E61  add sp, 6                               
  1E64  cmp dx, word ptr [bp + 0xc]             
  1E67  jne 0x1e73                              
  1E69  cmp ax, word ptr [bp + 0xa]             
  1E6C  jne 0x1e73                              
  1E6E  mov ax, word ptr [bp - 4]               
  1E71  jmp 0x1e85                              
L_1E73:
  1E73  inc word ptr [bp - 4]                   
L_1E76:
  1E76  les bx, ptr [bp + 6]                    
  1E79  mov ax, word ptr es:[bx + 8]            
  1E7D  cmp ax, word ptr [bp - 4]               
  1E80  jg 0x1e4e                               
  1E82  mov ax, 0xffff                          
L_1E85:
  1E85  pop di                                  
  1E86  pop si                                  
  1E87  pop cx                                  
  1E88  pop ds                                  
  1E89  pop bp                                  
  1E8A  dec bp                                  
  1E8B  retf                                    

;--- cList::InsertGap (seg12:1E8C) ------------------------------
  1E8C  mov ax, ss                              
  1E8E  nop                                     
  1E8F  inc bp                                  
  1E90  push bp                                 
  1E91  mov bp, sp                              
  1E93  push ds                                 
  1E94  mov ds, ax                              
  1E96  sub sp, 2                               
  1E99  push si                                 
  1E9A  push di                                 
  1E9B  les bx, ptr [bp + 6]                    
  1E9E  mov ax, word ptr es:[bx + 8]            
  1EA2  inc ax                                  
  1EA3  push ax                                 
  1EA4  push word ptr [bp + 8]                  
  1EA7  push bx                                 
  1EA8  lcall 0, 0xffff                         ; cList::Resize
  1EAD  add sp, 6                               
  1EB0  les bx, ptr [bp + 6]                    
  1EB3  mov ax, word ptr es:[bx + 8]            
  1EB7  dec ax                                  
  1EB8  mov word ptr [bp - 4], ax               
  1EBB  jmp 0x1ef5                              
L_1EBD:
  1EBD  mov ax, word ptr [bp - 4]               
  1EC0  dec ax                                  
  1EC1  cdq                                     
  1EC2  push dx                                 
  1EC3  push ax                                 
  1EC4  les bx, ptr [bp + 6]                    
  1EC7  push word ptr es:[bx + 6]               
  1ECB  push word ptr es:[bx + 4]               
  1ECF  lcall 0, 0xffff                         ; cHandle::GetPtrAt
  1ED4  add sp, 8                               
  1ED7  push dx                                 
  1ED8  push ax                                 
  1ED9  mov ax, word ptr [bp - 4]               
  1EDC  cdq                                     
  1EDD  push dx                                 
  1EDE  push ax                                 
  1EDF  les bx, ptr [bp + 6]                    
  1EE2  push word ptr es:[bx + 6]               
  1EE6  push word ptr es:[bx + 4]               
  1EEA  lcall 0, 0xffff                         ; cHandle::SetPtrAt
  1EEF  add sp, 0xc                             
  1EF2  dec word ptr [bp - 4]                   
L_1EF5:
  1EF5  mov ax, word ptr [bp - 4]               
  1EF8  cmp ax, word ptr [bp + 0xa]             
  1EFB  jg 0x1ebd                               
  1EFD  pop di                                  
  1EFE  pop si                                  
  1EFF  pop cx                                  
  1F00  pop ds                                  
  1F01  pop bp                                  
  1F02  dec bp                                  
  1F03  retf                                    

;--- cList::SetAt (seg12:1F04) ------------------------------
  1F04  mov ax, ss                              
  1F06  nop                                     
  1F07  inc bp                                  
  1F08  push bp                                 
  1F09  mov bp, sp                              
  1F0B  push ds                                 
  1F0C  mov ds, ax                              
  1F0E  push si                                 
  1F0F  push di                                 
  1F10  push word ptr [bp + 0xe]                
  1F13  push word ptr [bp + 0xc]                
  1F16  mov ax, word ptr [bp + 0xa]             
  1F19  cdq                                     
  1F1A  push dx                                 
  1F1B  push ax                                 
  1F1C  les bx, ptr [bp + 6]                    
  1F1F  push word ptr es:[bx + 6]               
  1F23  push word ptr es:[bx + 4]               
  1F27  lcall 0, 0xffff                         ; cHandle::SetPtrAt
  1F2C  add sp, 0xc                             
  1F2F  pop di                                  
  1F30  pop si                                  
  1F31  pop ds                                  
  1F32  pop bp                                  
  1F33  dec bp                                  
  1F34  retf                                    

;--- cList::Resize (seg12:1F35) ------------------------------
  1F35  mov ax, ss                              
  1F37  nop                                     
  1F38  inc bp                                  
  1F39  push bp                                 
  1F3A  mov bp, sp                              
  1F3C  push ds                                 
  1F3D  mov ds, ax                              
  1F3F  push si                                 
  1F40  push di                                 
  1F41  mov ax, word ptr [bp + 0xa]             
  1F44  shl ax, 2                               
  1F47  push 0                                  
  1F49  push ax                                 
  1F4A  les bx, ptr [bp + 6]                    
  1F4D  push word ptr es:[bx + 6]               
  1F51  push word ptr es:[bx + 4]               
  1F55  les bx, ptr es:[bx + 4]                 
  1F59  mov bx, word ptr es:[bx + 2]            
  1F5D  lcall [bx + 0x2c]                       
  1F60  add sp, 8                               
  1F63  les bx, ptr [bp + 6]                    
  1F66  mov ax, word ptr [bp + 0xa]             
  1F69  mov word ptr es:[bx + 8], ax            
  1F6D  pop di                                  
  1F6E  pop si                                  
  1F6F  pop ds                                  
  1F70  pop bp                                  
  1F71  dec bp                                  
  1F72  retf                                    

;--- cList::RemovePtr (seg12:1F73) ------------------------------
  1F73  mov ax, ss                              
  1F75  nop                                     
  1F76  inc bp                                  
  1F77  push bp                                 
  1F78  mov bp, sp                              
  1F7A  push ds                                 
  1F7B  mov ds, ax                              
  1F7D  push si                                 
  1F7E  push di                                 
  1F7F  push word ptr [bp + 0xc]                
  1F82  push word ptr [bp + 0xa]                
  1F85  push word ptr [bp + 8]                  
  1F88  push word ptr [bp + 6]                  
  1F8B  push cs                                 
  1F8C  call 0x1e38                             
  1F8F  add sp, 8                               
  1F92  mov dx, ax                              
  1F94  cmp dx, -1                              
  1F97  je 0x1fa7                               
  1F99  push ax                                 
  1F9A  push word ptr [bp + 8]                  
  1F9D  push word ptr [bp + 6]                  
  1FA0  push cs                                 
  1FA1  call 0x1db1                             
  1FA4  add sp, 6                               
L_1FA7:
  1FA7  pop di                                  
  1FA8  pop si                                  
  1FA9  pop ds                                  
  1FAA  pop bp                                  
  1FAB  dec bp                                  
  1FAC  retf                                    

;--- sub_12_1FAD (seg12:1FAD) ------------------------------
  1FAD  add al, 0                               
  1FAF  nop                                     
  1FB0  and byte ptr [bp + si], cl              
  1FB2  add bh, bh                              ; seg6:036C
  1FB4  inc word ptr [bx + si]                  
  1FB6  add byte ptr [bp + di + 0x48], ah       
  1FB9  popaw                                   
  1FBA  outsb dx, byte ptr [si]                 
  1FBB  insb byte ptr es:[di], dx               
  1FBD  and byte ptr gs:[bp + si], ch           
  1FC0  db 0x00                                 
