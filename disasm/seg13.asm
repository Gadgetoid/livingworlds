; ================ SEGMENT 13 (CODE) len=0x12D6 file=0x1B000 ================

;--- cMar::Init (seg13:0000) ------------------------------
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
  001D  mov word ptr es:[bx + 0x7a], 0          
  0023  mov word ptr es:[bx + 0x78], 0          
  0029  mov word ptr es:[bx + 0x76], 0          
  002F  mov word ptr es:[bx + 0x74], 0          
  0035  mov word ptr es:[bx + 0x7e], 0          
  003B  mov word ptr es:[bx + 0x7c], 0          
  0041  mov word ptr es:[bx + 0x82], 0          
  0048  mov word ptr es:[bx + 0x80], 0          
  004F  mov word ptr es:[bx + 0x86], 0          
  0056  mov word ptr es:[bx + 0x84], 0          
  005D  mov word ptr es:[bx + 0x8a], 0          
  0064  mov word ptr es:[bx + 0x88], 0          
  006B  mov word ptr es:[bx + 0x8e], 0          
  0072  mov word ptr es:[bx + 0x8c], 0          
  0079  pop di                                  
  007A  pop si                                  
  007B  pop ds                                  
  007C  pop bp                                  
  007D  dec bp                                  
  007E  retf                                    

;--- sub_13_007F (seg13:007F) ------------------------------
  007F  db 0xff                                 
  0080  inc word ptr [bx + si]                  
  0082  add byte ptr [bx - 0x5e0], al           
  0086  inc word ptr [bx + si]                  
  0088  add byte ptr [bx + si], al              
  008A  add byte ptr [bx + si], al              
  008C  add bh, bh                              ; seg6:12AA
  008E  inc word ptr [bx + si]                  
  0090  add byte ptr [bx - 0x9e0], al           
  0094  inc word ptr [bx + si]                  
  0096  add byte ptr [bx + si], al              
  0098  add byte ptr [bx + si], al              
  009A  add byte ptr [bx + si], al              
  009C  add byte ptr [bx + si], al              
  009E  add al, bl                              
  00A0  inc word ptr [bx + si]                  
  00A2  add byte ptr [di], al                   
  00A4  add byte ptr [bx + si], al              
  00A6  add bh, bh                              
  00A8  inc word ptr [0x500]                    
  00AC  add byte ptr [bx + si], al              
  00AE  add bh, bh                              ; seg13:007F
  00B0  inc word ptr [bx + si]                  
  00B2  add byte ptr [di], al                   
  00B4  add byte ptr [bx + si], al              
  00B6  add bh, bh                              
  00B8  call word ptr [0x500]                   
  00BC  add byte ptr [bx + si], al              
  00BE  add bh, bh                              ; seg13:008D
  00C0  dec word ptr [si - 0x6f30]              
  00C4  inc bp                                  
  00C5  push bp                                 
  00C6  mov bp, sp                              
  00C8  push ds                                 
  00C9  mov ds, ax                              
  00CB  sub sp, 0x26                            
  00CE  push si                                 
  00CF  push di                                 
  00D0  mov ax, 0xffff                          ; SEG cMar::Init
  00D3  mov bx, 0xffff                          ; seg13:009B
  00D6  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  00DB  push word ptr [bp + 8]                  
  00DE  push word ptr [bp + 6]                  
  00E1  lcall 0, 0xffff                         ; cMonth::CreateMembers
  00E6  add sp, 4                               
  00E9  les bx, ptr [bp + 6]                    
  00EC  mov word ptr es:[bx + 0xe], 0xbb8       
  00F2  push 0xc                                
  00F4  lcall 0, 0xffff                         ; operator_new
  00F9  pop cx                                  
  00FA  mov word ptr [bp - 4], dx               
  00FD  mov word ptr [bp - 6], ax               
  0100  or ax, dx                               
  0102  je 0x141                                
  0104  mov word ptr [bp - 0x1c], 0xe           
  0109  les bx, ptr [bp - 6]                    
  010C  mov word ptr es:[bx + 2], 0x82c9        
  0112  add word ptr ss:[0x10], 1               
  0118  adc word ptr ss:[0x12], 0               
  011E  mov word ptr es:[bx + 2], 0x85a2        
  0124  add word ptr ss:[0x10], 1               
  012A  adc word ptr ss:[0x12], 0               
  0130  sub word ptr ss:[0x10], 2               
  0136  sbb word ptr ss:[0x12], 0               
  013C  mov word ptr [bp - 0x1c], 6             
L_0141:
  0141  mov dx, word ptr [bp - 4]               
  0144  mov ax, word ptr [bp - 6]               
  0147  push dx                                 
  0148  push ax                                 
  0149  lcall 0, 0xffff                         ; ConstructObject
  014E  add sp, 4                               
  0151  les bx, ptr [bp + 6]                    
  0154  mov word ptr es:[bx + 0x8a], dx         
  0159  mov word ptr es:[bx + 0x88], ax         
  015E  push 0xc                                
  0160  lcall 0, 0xffff                         ; operator_new
  0165  pop cx                                  
  0166  mov word ptr [bp - 8], dx               
  0169  mov word ptr [bp - 0xa], ax             
  016C  or ax, dx                               
  016E  je 0x1ad                                
  0170  mov word ptr [bp - 0x1c], 0x1e          
  0175  les bx, ptr [bp - 0xa]                  
  0178  mov word ptr es:[bx + 2], 0x82c9        
  017E  add word ptr ss:[0x10], 1               
  0184  adc word ptr ss:[0x12], 0               
  018A  mov word ptr es:[bx + 2], 0x85a2        
  0190  add word ptr ss:[0x10], 1               
  0196  adc word ptr ss:[0x12], 0               
  019C  sub word ptr ss:[0x10], 2               
  01A2  sbb word ptr ss:[0x12], 0               
  01A8  mov word ptr [bp - 0x1c], 0x16          
L_01AD:
  01AD  mov dx, word ptr [bp - 8]               
  01B0  mov ax, word ptr [bp - 0xa]             
  01B3  push dx                                 
  01B4  push ax                                 
  01B5  lcall 0, 0xffff                         ; ConstructObject
  01BA  add sp, 4                               
  01BD  les bx, ptr [bp + 6]                    
  01C0  mov word ptr es:[bx + 0x8e], dx         
  01C5  mov word ptr es:[bx + 0x8c], ax         
  01CA  mov ax, word ptr [bp - 0x28]            
  01CD  mov word ptr ss:[0x14], ax              
  01D1  pop di                                  
  01D2  pop si                                  
  01D3  lea sp, [bp - 2]                        
  01D6  pop ds                                  
  01D7  pop bp                                  
  01D8  dec bp                                  
  01D9  retf                                    

;--- cMar::~cMar (seg13:01DA) ------------------------------
  01DA  mov ax, ss                              
  01DC  nop                                     
  01DD  inc bp                                  
  01DE  push bp                                 
  01DF  mov bp, sp                              
  01E1  push ds                                 
  01E2  mov ds, ax                              
  01E4  push si                                 
  01E5  push di                                 
  01E6  sub word ptr ss:[0x10], 1               
  01EC  sbb word ptr ss:[0x12], 0               
  01F2  mov ax, word ptr [bp + 6]               
  01F5  or ax, word ptr [bp + 8]                
  01F8  jne 0x1fd                               
  01FA  jmp 0x373                               
L_01FD:
  01FD  les bx, ptr [bp + 6]                    
  0200  mov word ptr es:[bx + 2], 0x8856        
  0206  mov ax, word ptr es:[bx + 0x78]         
  020A  or ax, word ptr es:[bx + 0x7a]          
  020E  je 0x22f                                
  0210  push word ptr es:[bx + 0x7a]            
  0214  push word ptr es:[bx + 0x78]            
  0218  lcall 0, 0xffff                         ; operator_delete_far
  021D  add sp, 4                               
  0220  les bx, ptr [bp + 6]                    
  0223  mov word ptr es:[bx + 0x7a], 0          
  0229  mov word ptr es:[bx + 0x78], 0          
L_022F:
  022F  les bx, ptr [bp + 6]                    
  0232  mov ax, word ptr es:[bx + 0x74]         
  0236  or ax, word ptr es:[bx + 0x76]          
  023A  je 0x25b                                
  023C  push word ptr es:[bx + 0x76]            
  0240  push word ptr es:[bx + 0x74]            
  0244  lcall 0, 0xffff                         ; operator_delete_far
  0249  add sp, 4                               
  024C  les bx, ptr [bp + 6]                    
  024F  mov word ptr es:[bx + 0x76], 0          
  0255  mov word ptr es:[bx + 0x74], 0          
L_025B:
  025B  les bx, ptr [bp + 6]                    
  025E  mov ax, word ptr es:[bx + 0x7c]         
  0262  or ax, word ptr es:[bx + 0x7e]          
  0266  je 0x287                                
  0268  push word ptr es:[bx + 0x7e]            
  026C  push word ptr es:[bx + 0x7c]            
  0270  lcall 0, 0xffff                         ; operator_delete_far
  0275  add sp, 4                               
  0278  les bx, ptr [bp + 6]                    
  027B  mov word ptr es:[bx + 0x7e], 0          
  0281  mov word ptr es:[bx + 0x7c], 0          
L_0287:
  0287  les bx, ptr [bp + 6]                    
  028A  mov ax, word ptr es:[bx + 0x80]         
  028F  or ax, word ptr es:[bx + 0x82]          
  0294  je 0x2b9                                
  0296  push word ptr es:[bx + 0x82]            
  029B  push word ptr es:[bx + 0x80]            
  02A0  lcall 0, 0xffff                         ; operator_delete_far
  02A5  add sp, 4                               
  02A8  les bx, ptr [bp + 6]                    
  02AB  mov word ptr es:[bx + 0x82], 0          
  02B2  mov word ptr es:[bx + 0x80], 0          
L_02B9:
  02B9  les bx, ptr [bp + 6]                    
  02BC  mov ax, word ptr es:[bx + 0x84]         
  02C1  or ax, word ptr es:[bx + 0x86]          
  02C6  je 0x2eb                                
  02C8  push word ptr es:[bx + 0x86]            
  02CD  push word ptr es:[bx + 0x84]            
  02D2  lcall 0, 0xffff                         ; operator_delete_far
  02D7  add sp, 4                               
  02DA  les bx, ptr [bp + 6]                    
  02DD  mov word ptr es:[bx + 0x86], 0          
  02E4  mov word ptr es:[bx + 0x84], 0          
L_02EB:
  02EB  les bx, ptr [bp + 6]                    
  02EE  mov ax, word ptr es:[bx + 0x88]         
  02F3  or ax, word ptr es:[bx + 0x8a]          
  02F8  je 0x31d                                
  02FA  push word ptr es:[bx + 0x8a]            
  02FF  push word ptr es:[bx + 0x88]            
  0304  lcall 0, 0xffff                         ; operator_delete_far
  0309  add sp, 4                               
  030C  les bx, ptr [bp + 6]                    
  030F  mov word ptr es:[bx + 0x8a], 0          
  0316  mov word ptr es:[bx + 0x88], 0          
L_031D:
  031D  les bx, ptr [bp + 6]                    
  0320  mov ax, word ptr es:[bx + 0x8c]         
  0325  or ax, word ptr es:[bx + 0x8e]          
  032A  je 0x34f                                
  032C  push word ptr es:[bx + 0x8e]            
  0331  push word ptr es:[bx + 0x8c]            
  0336  lcall 0, 0xffff                         ; operator_delete_far
  033B  add sp, 4                               
  033E  les bx, ptr [bp + 6]                    
  0341  mov word ptr es:[bx + 0x8e], 0          
  0348  mov word ptr es:[bx + 0x8c], 0          
L_034F:
  034F  push 0                                  
  0351  push word ptr [bp + 8]                  
  0354  push word ptr [bp + 6]                  
  0357  lcall 0, 0xffff                         ; cMonth::Destroy
  035C  add sp, 6                               
  035F  test byte ptr [bp + 0xa], 1             
  0363  je 0x373                                
  0365  push word ptr [bp + 8]                  
  0368  push word ptr [bp + 6]                  
  036B  lcall 0, 0xffff                         ; operator_delete
  0370  add sp, 4                               
L_0373:
  0373  pop di                                  
  0374  pop si                                  
  0375  pop ds                                  
  0376  pop bp                                  
  0377  dec bp                                  
  0378  retf                                    

;--- cMar::Load (seg13:0379) ------------------------------
  0379  mov ax, ss                              
  037B  nop                                     
  037C  inc bp                                  
  037D  push bp                                 
  037E  mov bp, sp                              
  0380  push ds                                 
  0381  mov ds, ax                              
  0383  push si                                 
  0384  push di                                 
  0385  push word ptr [bp + 0xc]                
  0388  push word ptr [bp + 0xa]                
  038B  push word ptr [bp + 8]                  
  038E  push word ptr [bp + 6]                  
  0391  lcall 0, 0xffff                         ; cMonth::AttachArt
  0396  add sp, 8                               
  0399  les bx, ptr [bp + 6]                    
  039C  push word ptr es:[bx + 0x2e]            
  03A0  push word ptr es:[bx + 0x2c]            
  03A4  push 0xbb8                              
  03A7  push word ptr es:[bx + 0x32]            
  03AB  push word ptr es:[bx + 0x30]            
  03AF  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  03B4  add sp, 0xa                             
  03B7  les bx, ptr [bp + 6]                    
  03BA  push word ptr es:[bx + 0x3e]            
  03BE  push word ptr es:[bx + 0x3c]            
  03C2  push 0xbb8                              
  03C5  push word ptr es:[bx + 0x32]            
  03C9  push word ptr es:[bx + 0x30]            
  03CD  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  03D2  add sp, 0xa                             
  03D5  les bx, ptr [bp + 6]                    
  03D8  push word ptr es:[bx + 0x3a]            
  03DC  push word ptr es:[bx + 0x38]            
  03E0  push 0xbb8                              
  03E3  push word ptr es:[bx + 0x32]            
  03E7  push word ptr es:[bx + 0x30]            
  03EB  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  03F0  add sp, 0xa                             
  03F3  les bx, ptr [bp + 6]                    
  03F6  push word ptr es:[bx + 0x46]            
  03FA  push word ptr es:[bx + 0x44]            
  03FE  push 0xbba                              
  0401  push word ptr es:[bx + 0x32]            
  0405  push word ptr es:[bx + 0x30]            
  0409  lcall 0, 0xffff                         ; cArtFile::LoadImage
  040E  add sp, 0xa                             
  0411  pop di                                  
  0412  pop si                                  
  0413  pop ds                                  
  0414  pop bp                                  
  0415  dec bp                                  
  0416  retf                                    

;--- sub_13_0417 (seg13:0417) ------------------------------
  0417  db 0xff                                 
  0418  inc word ptr [bx + si]                  
  041A  add byte ptr [bx - 0x5e0], al           
  041E  inc word ptr [bx + si]                  
  0420  add byte ptr [bx + si], al              
  0422  add byte ptr [bx + si], al              
  0424  add bh, bh                              ; seg8:1B48
  0426  inc word ptr [bx + si]                  
  0428  add byte ptr [bx - 0x9e0], al           
  042C  inc word ptr [bx + si]                  
  042E  add byte ptr [bx + si], al              
  0430  add byte ptr [bx + si], al              
  0432  add bh, bh                              ; seg9:1A1A
  0434  inc word ptr [bx + si]                  
  0436  add byte ptr [bx - 0xde0], al           
  043A  inc word ptr [bx + si]                  
  043C  add byte ptr [bx + si], al              
  043E  add byte ptr [bx + si], al              
  0440  add bh, bh                              ; seg6:12E4
  0442  inc word ptr [bx + si]                  
  0444  add byte ptr [bx - 0x11e0], al          
  0448  inc word ptr [bx + si]                  
  044A  add byte ptr [bx + si], al              
  044C  add byte ptr [bx + si], al              
  044E  add bh, bh                              ; seg6:12BC
  0450  inc word ptr [bx + si]                  
  0452  add byte ptr [bx - 0x15e0], al          
  0456  inc word ptr [bx + si]                  
  0458  add byte ptr [bx + si], al              
  045A  add byte ptr [bx + si], al              
  045C  add bh, bh                              ; seg8:1B5B
  045E  inc word ptr [bx + si]                  
  0460  add byte ptr [bx - 0x19e0], al          
  0464  inc word ptr [bx + si]                  
  0466  add byte ptr [bx + si], al              
  0468  add byte ptr [bx + si], al              
  046A  add bh, bh                              ; seg13:1280
  046C  inc word ptr [bx + si]                  
  046E  add byte ptr [bx - 0x1de0], al          
  0472  inc word ptr [bx + si]                  
  0474  add byte ptr [bx + si], al              
  0476  add byte ptr [bx + si], al              
  0478  add byte ptr [bx + si], al              
  047A  add byte ptr [bx + si], al              
  047C  add ah, al                              
  047E  inc word ptr [bx + si]                  
  0480  add byte ptr [di], al                   
  0482  add byte ptr [bx + si], al              
  0484  add bh, bh                              
  0486  inc word ptr [0x500]                    
  048A  add byte ptr [bx + si], al              
  048C  add bh, bh                              ; seg13:0417
  048E  inc word ptr [bx + si]                  
  0490  add byte ptr [di], al                   
  0492  add byte ptr [bx + si], al              
  0494  add bh, bh                              
  0496  call word ptr [0x500]                   
  049A  add byte ptr [bx + si], al              
  049C  add bh, bh                              ; seg13:0425
  049E  inc word ptr [bx + si]                  
  04A0  add byte ptr [di], al                   
  04A2  add byte ptr [bx + si], al              
  04A4  add bh, bh                              
  04A6  jmp word ptr [0x500]                    
  04AA  add byte ptr [bx + si], al              
  04AC  add bh, bh                              ; seg13:0433
  04AE  inc word ptr [bx + si]                  
  04B0  add byte ptr [di], al                   
  04B2  add byte ptr [bx + si], al              
  04B4  add bh, bh                              
  04B6  push word ptr [0x500]                   
  04BA  add byte ptr [bx + si], al              
  04BC  add bh, bh                              ; seg13:0441
  04BE  inc word ptr [bx + si]                  
  04C0  add byte ptr [di], al                   
  04C2  add byte ptr [bx + si], al              
  04C4  add bh, bh                              
  04C6  inc word ptr [bp]                       
  04C9  add ax, 0                               
  04CC  add bh, bh                              ; seg13:044F
  04CE  inc word ptr [bx + si]                  
  04D0  add byte ptr [di], al                   
  04D2  add byte ptr [bx + si], al              
  04D4  add bh, bh                              
  04D6  call word ptr [bp]                      
  04D9  add ax, 0                               
  04DC  add bh, bh                              ; seg13:045D
  04DE  inc word ptr [bx + si]                  
  04E0  add byte ptr [di], al                   
  04E2  add byte ptr [bx + si], al              
  04E4  add bh, bh                              
  04E6  jmp word ptr [bp]                       
  04E9  add ax, 0                               
  04EC  add bh, bh                              ; seg13:046B
  04EE  dec word ptr [si - 0x6f30]              
  04F2  inc bp                                  
  04F3  push bp                                 
  04F4  mov bp, sp                              
  04F6  push ds                                 
  04F7  mov ds, ax                              
  04F9  sub sp, 0x62                            ; " 1994 Borland Intl."
  04FC  push si                                 
  04FD  push di                                 
  04FE  mov ax, 0xffff                          ; SEG cMar::Init
  0501  mov bx, 0xffff                          ; seg13:0479
  0504  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0509  mov word ptr [bp - 0x3e], 0             
  050E  mov word ptr [bp - 0x40], 0             
  0513  mov word ptr [bp - 0x42], 0             
  0518  mov word ptr [bp - 0x44], 0             
  051D  push ss                                 
  051E  lea ax, [bp - 0x64]                     ; "994 Borland Intl."
  0521  push ax                                 
  0522  lcall 0, 0xffff                         ; PushErrorFrame
  0527  add sp, 4                               
  052A  push ss                                 
  052B  lea ax, [bp - 0x62]                     ; " 1994 Borland Intl."
  052E  push ax                                 
  052F  lcall 0, 0xffff                         ; rtl_setjmp
  0534  or ax, ax                               
  0536  je 0x53b                                
  0538  jmp 0xb20                               
L_053B:
  053B  push word ptr [bp + 0xc]                
  053E  push word ptr [bp + 0xa]                
  0541  lcall 0, 0xffff                         ; cArtEvent::Kind
  0546  add sp, 4                               
  0549  mov word ptr [bp - 0x46], ax            
  054C  mov cx, 7                               
  054F  mov bx, 0xc63                           
L_0552:
  0552  mov ax, word ptr cs:[bx]                
  0555  cmp ax, word ptr [bp - 0x46]            
  0558  je 0x562                                
  055A  add bx, 2                               
  055D  loop 0x552                              
  055F  jmp 0xb02                               
L_0562:
  0562  jmp word ptr cs:[bx + 0xe]              
  0566  push 0x38                               
  0568  lcall 0, 0xffff                         ; operator_new
  056D  pop cx                                  
  056E  mov word ptr [bp - 4], dx               
  0571  mov word ptr [bp - 6], ax               
  0574  or ax, dx                               
  0576  je 0x5c7                                
  0578  mov word ptr [bp - 0x30], 0xe           
  057D  les bx, ptr [bp - 6]                    
  0580  mov word ptr es:[bx + 2], 0x82c9        
  0586  add word ptr ss:[0x10], 1               
  058C  adc word ptr ss:[0x12], 0               
  0592  mov word ptr es:[bx + 2], 0x853a        
  0598  add word ptr ss:[0x10], 1               
  059E  adc word ptr ss:[0x12], 0               
  05A4  mov word ptr es:[bx + 2], 0x854e        
  05AA  add word ptr ss:[0x10], 1               
  05B0  adc word ptr ss:[0x12], 0               
  05B6  sub word ptr ss:[0x10], 3               
  05BC  sbb word ptr ss:[0x12], 0               
  05C2  mov word ptr [bp - 0x30], 6             
L_05C7:
  05C7  mov dx, word ptr [bp - 4]               
  05CA  mov ax, word ptr [bp - 6]               
  05CD  push dx                                 
  05CE  push ax                                 
  05CF  lcall 0, 0xffff                         ; ConstructObject
  05D4  add sp, 4                               
  05D7  les bx, ptr [bp + 6]                    
  05DA  mov word ptr es:[bx + 0x7a], dx         
  05DE  mov word ptr es:[bx + 0x78], ax         
  05E2  push word ptr [bp + 0xc]                
  05E5  push word ptr [bp + 0xa]                
  05E8  push word ptr es:[bx + 0x32]            
  05EC  push word ptr es:[bx + 0x30]            
  05F0  push word ptr [bp + 8]                  
  05F3  push bx                                 
  05F4  push word ptr es:[bx + 0x7a]            
  05F8  push word ptr es:[bx + 0x78]            
  05FC  lcall 0, 0xffff                         ; cGraphic::Attach
  0601  add sp, 0x10                            
  0604  push 3                                  
  0606  push 5                                  
  0608  push word ptr [bp + 0x10]               
  060B  push word ptr [bp + 0xe]                
  060E  push 0xbb9                              
  0611  les bx, ptr [bp + 6]                    
  0614  push word ptr es:[bx + 0x7a]            
  0618  push word ptr es:[bx + 0x78]            
  061C  jmp 0x940                               
  061F  push 0x38                               
  0621  lcall 0, 0xffff                         ; operator_new
  0626  pop cx                                  
  0627  mov word ptr [bp - 8], dx               
  062A  mov word ptr [bp - 0xa], ax             
  062D  or ax, dx                               
  062F  je 0x692                                
  0631  mov word ptr [bp - 0x30], 0x1e          
  0636  les bx, ptr [bp - 0xa]                  
  0639  mov word ptr es:[bx + 2], 0x82c9        
  063F  add word ptr ss:[0x10], 1               
  0645  adc word ptr ss:[0x12], 0               
  064B  mov word ptr es:[bx + 2], 0x853a        
  0651  add word ptr ss:[0x10], 1               
  0657  adc word ptr ss:[0x12], 0               
  065D  mov word ptr es:[bx + 2], 0x854e        
  0663  add word ptr ss:[0x10], 1               
  0669  adc word ptr ss:[0x12], 0               
  066F  mov word ptr es:[bx + 2], 0x8656        
  0675  add word ptr ss:[0x10], 1               
  067B  adc word ptr ss:[0x12], 0               
  0681  sub word ptr ss:[0x10], 4               
  0687  sbb word ptr ss:[0x12], 0               
  068D  mov word ptr [bp - 0x30], 0x16          
L_0692:
  0692  mov dx, word ptr [bp - 8]               
  0695  mov ax, word ptr [bp - 0xa]             
  0698  push dx                                 
  0699  push ax                                 
  069A  lcall 0, 0xffff                         ; ConstructObject
  069F  add sp, 4                               
  06A2  les bx, ptr [bp + 6]                    
  06A5  mov word ptr es:[bx + 0x76], dx         
  06A9  mov word ptr es:[bx + 0x74], ax         
  06AD  push word ptr [bp + 0xc]                
  06B0  push word ptr [bp + 0xa]                
  06B3  push word ptr es:[bx + 0x32]            
  06B7  push word ptr es:[bx + 0x30]            
  06BB  push word ptr [bp + 8]                  
  06BE  push bx                                 
  06BF  push word ptr es:[bx + 0x76]            
  06C3  push word ptr es:[bx + 0x74]            
  06C7  lcall 0, 0xffff                         ; cGraphic::Attach
  06CC  add sp, 0x10                            
  06CF  push 3                                  
  06D1  push 3                                  
  06D3  push word ptr [bp + 0x10]               
  06D6  push word ptr [bp + 0xe]                
  06D9  push 0x9e                               
  06DC  les bx, ptr [bp + 6]                    
  06DF  push word ptr es:[bx + 0x76]            
  06E3  push word ptr es:[bx + 0x74]            
  06E7  jmp 0x940                               
  06EA  push 0x40                               
  06EC  lcall 0, 0xffff                         ; operator_new
  06F1  pop cx                                  
  06F2  mov word ptr [bp - 0xc], dx             
  06F5  mov word ptr [bp - 0xe], ax             
  06F8  or ax, dx                               
  06FA  je 0x75d                                
  06FC  mov word ptr [bp - 0x30], 0x2e          
  0701  les bx, ptr [bp - 0xe]                  
  0704  mov word ptr es:[bx + 2], 0x82c9        
  070A  add word ptr ss:[0x10], 1               
  0710  adc word ptr ss:[0x12], 0               
  0716  mov word ptr es:[bx + 2], 0x853a        
  071C  add word ptr ss:[0x10], 1               
  0722  adc word ptr ss:[0x12], 0               
  0728  mov word ptr es:[bx + 2], 0x8616        
  072E  add word ptr ss:[0x10], 1               
  0734  adc word ptr ss:[0x12], 0               
  073A  mov word ptr es:[bx + 2], 0x86be        
  0740  add word ptr ss:[0x10], 1               
  0746  adc word ptr ss:[0x12], 0               
  074C  sub word ptr ss:[0x10], 4               
  0752  sbb word ptr ss:[0x12], 0               
  0758  mov word ptr [bp - 0x30], 0x26          
L_075D:
  075D  mov dx, word ptr [bp - 0xc]             
  0760  mov ax, word ptr [bp - 0xe]             
  0763  push dx                                 
  0764  push ax                                 
  0765  lcall 0, 0xffff                         ; ConstructObject
  076A  add sp, 4                               
  076D  les bx, ptr [bp + 6]                    
  0770  mov word ptr es:[bx + 0x7e], dx         
  0774  mov word ptr es:[bx + 0x7c], ax         
  0778  push word ptr [bp + 0xc]                
  077B  push word ptr [bp + 0xa]                
  077E  push word ptr es:[bx + 0x32]            
  0782  push word ptr es:[bx + 0x30]            
  0786  push word ptr [bp + 8]                  
  0789  push bx                                 
  078A  push word ptr es:[bx + 0x7e]            
  078E  push word ptr es:[bx + 0x7c]            
  0792  lcall 0, 0xffff                         ; cGraphic::Attach
  0797  add sp, 0x10                            
  079A  push 0x76                               
  079C  push 0xc4e                              
  079F  push 8                                  
  07A1  push 0xc4e                              
  07A4  les bx, ptr [bp + 6]                    
  07A7  push word ptr es:[bx + 0x7e]            
  07AB  push word ptr es:[bx + 0x7c]            
  07AF  lcall 0, 0xffff                         ; cSStar::Spawn
  07B4  add sp, 0xc                             
  07B7  jmp 0xb18                               
  07BA  push 0x1c                               
  07BC  lcall 0, 0xffff                         ; operator_new
  07C1  pop cx                                  
  07C2  mov word ptr [bp - 0x10], dx            
  07C5  mov word ptr [bp - 0x12], ax            
  07C8  or ax, dx                               
  07CA  je 0x81b                                
  07CC  mov word ptr [bp - 0x30], 0x3e          
  07D1  les bx, ptr [bp - 0x12]                 
  07D4  mov word ptr es:[bx + 2], 0x82c9        
  07DA  add word ptr ss:[0x10], 1               
  07E0  adc word ptr ss:[0x12], 0               
  07E6  mov word ptr es:[bx + 2], 0x853a        
  07EC  add word ptr ss:[0x10], 1               
  07F2  adc word ptr ss:[0x12], 0               
  07F8  mov word ptr es:[bx + 2], 0x84f6        
  07FE  add word ptr ss:[0x10], 1               
  0804  adc word ptr ss:[0x12], 0               
  080A  sub word ptr ss:[0x10], 3               
  0810  sbb word ptr ss:[0x12], 0               
  0816  mov word ptr [bp - 0x30], 0x36          
L_081B:
  081B  mov dx, word ptr [bp - 0x10]            
  081E  mov ax, word ptr [bp - 0x12]            
  0821  push dx                                 
  0822  push ax                                 
  0823  lcall 0, 0xffff                         ; ConstructObject
  0828  add sp, 4                               
  082B  les bx, ptr [bp + 6]                    
  082E  mov word ptr es:[bx + 0x82], dx         
  0833  mov word ptr es:[bx + 0x80], ax         
  0838  push word ptr [bp + 0xc]                
  083B  push word ptr [bp + 0xa]                
  083E  push word ptr es:[bx + 0x32]            
  0842  push word ptr es:[bx + 0x30]            
  0846  push word ptr [bp + 8]                  
  0849  push bx                                 
  084A  push word ptr es:[bx + 0x82]            
  084F  push word ptr es:[bx + 0x80]            
  0854  lcall 0, 0xffff                         ; cGraphic::Attach
  0859  add sp, 0x10                            
  085C  push 1                                  
  085E  les bx, ptr [bp + 0xa]                  
  0861  push word ptr es:[bx + 0xe]             
  0865  les bx, ptr [bp + 6]                    
  0868  push word ptr es:[bx + 0x82]            
  086D  push word ptr es:[bx + 0x80]            
  0872  les bx, ptr es:[bx + 0x80]              
  0877  mov bx, word ptr es:[bx + 2]            
  087B  lcall [bx + 0xc]                        
  087E  add sp, 8                               
  0881  jmp 0xb18                               
  0884  push 0x38                               
  0886  lcall 0, 0xffff                         ; operator_new
  088B  pop cx                                  
  088C  mov word ptr [bp - 0x14], dx            
  088F  mov word ptr [bp - 0x16], ax            
  0892  or ax, dx                               
  0894  je 0x8e5                                
  0896  mov word ptr [bp - 0x30], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  089B  les bx, ptr [bp - 0x16]                 
  089E  mov word ptr es:[bx + 2], 0x82c9        
  08A4  add word ptr ss:[0x10], 1               
  08AA  adc word ptr ss:[0x12], 0               
  08B0  mov word ptr es:[bx + 2], 0x853a        
  08B6  add word ptr ss:[0x10], 1               
  08BC  adc word ptr ss:[0x12], 0               
  08C2  mov word ptr es:[bx + 2], 0x854e        
  08C8  add word ptr ss:[0x10], 1               
  08CE  adc word ptr ss:[0x12], 0               
  08D4  sub word ptr ss:[0x10], 3               
  08DA  sbb word ptr ss:[0x12], 0               
  08E0  mov word ptr [bp - 0x30], 0x46          
L_08E5:
  08E5  mov dx, word ptr [bp - 0x14]            
  08E8  mov ax, word ptr [bp - 0x16]            
  08EB  push dx                                 
  08EC  push ax                                 
  08ED  lcall 0, 0xffff                         ; ConstructObject
  08F2  add sp, 4                               
  08F5  les bx, ptr [bp + 6]                    
  08F8  mov word ptr es:[bx + 0x86], dx         
  08FD  mov word ptr es:[bx + 0x84], ax         
  0902  push word ptr [bp + 0xc]                
  0905  push word ptr [bp + 0xa]                
  0908  push word ptr es:[bx + 0x32]            
  090C  push word ptr es:[bx + 0x30]            
  0910  push word ptr [bp + 8]                  
  0913  push bx                                 
  0914  push word ptr es:[bx + 0x86]            
  0919  push word ptr es:[bx + 0x84]            
  091E  lcall 0, 0xffff                         ; cGraphic::Attach
  0923  add sp, 0x10                            
  0926  push 1                                  
  0928  push 2                                  
  092A  push word ptr [bp + 0x10]               
  092D  push word ptr [bp + 0xe]                
  0930  push 0xbbd                              
  0933  les bx, ptr [bp + 6]                    
  0936  push word ptr es:[bx + 0x86]            
  093B  push word ptr es:[bx + 0x84]            
L_0940:
  0940  lcall 0, 0xffff                         ; cTDiss::Spawn
  0945  add sp, 0xe                             
  0948  push word ptr [bp + 8]                  
  094B  push word ptr [bp + 6]                  
  094E  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0953  add sp, 4                               
  0956  jmp 0xb18                               
  0959  push 0x32                               
  095B  lcall 0, 0xffff                         ; operator_new
  0960  pop cx                                  
  0961  mov word ptr [bp - 0x18], dx            
  0964  mov word ptr [bp - 0x1a], ax            
  0967  or ax, dx                               
  0969  je 0x9ba                                
  096B  mov word ptr [bp - 0x30], 0x5e          ; "ight 1994 Borland Intl."
  0970  les bx, ptr [bp - 0x1a]                 
  0973  mov word ptr es:[bx + 2], 0x82c9        
  0979  add word ptr ss:[0x10], 1               
  097F  adc word ptr ss:[0x12], 0               
  0985  mov word ptr es:[bx + 2], 0x853a        
  098B  add word ptr ss:[0x10], 1               
  0991  adc word ptr ss:[0x12], 0               
  0997  mov word ptr es:[bx + 2], 0x8602        
  099D  add word ptr ss:[0x10], 1               
  09A3  adc word ptr ss:[0x12], 0               
  09A9  sub word ptr ss:[0x10], 3               
  09AF  sbb word ptr ss:[0x12], 0               
  09B5  mov word ptr [bp - 0x30], 0x56          ; " - Copyright 1994 Borland Intl."
L_09BA:
  09BA  mov dx, word ptr [bp - 0x18]            
  09BD  mov ax, word ptr [bp - 0x1a]            
  09C0  push dx                                 
  09C1  push ax                                 
  09C2  lcall 0, 0xffff                         ; ConstructObject
  09C7  add sp, 4                               
  09CA  mov word ptr [bp - 0x3e], dx            
  09CD  mov word ptr [bp - 0x40], ax            
  09D0  push word ptr [bp + 0xc]                
  09D3  push word ptr [bp + 0xa]                
  09D6  les bx, ptr [bp + 6]                    
  09D9  push word ptr es:[bx + 0x32]            
  09DD  push word ptr es:[bx + 0x30]            
  09E1  push word ptr [bp + 8]                  
  09E4  push bx                                 
  09E5  push dx                                 
  09E6  push ax                                 
  09E7  lcall 0, 0xffff                         ; cGraphic::Attach
  09EC  add sp, 0x10                            
  09EF  push word ptr [bp + 0x10]               
  09F2  push word ptr [bp + 0xe]                
  09F5  push word ptr [bp - 0x3e]               
  09F8  push word ptr [bp - 0x40]               
  09FB  lcall 0, 0xffff                         ; cCloud::Load
  0A00  add sp, 8                               
  0A03  push word ptr [bp - 0x3e]               
  0A06  push word ptr [bp - 0x40]               
  0A09  les bx, ptr [bp + 6]                    
  0A0C  push word ptr es:[bx + 0x8a]            
  0A11  push word ptr es:[bx + 0x88]            
  0A16  lcall 0, 0xffff                         ; cList::Append
  0A1B  add sp, 8                               
  0A1E  jmp 0xb18                               
  0A21  push 0x20                               
  0A23  lcall 0, 0xffff                         ; operator_new
  0A28  pop cx                                  
  0A29  mov word ptr [bp - 0x1c], dx            
  0A2C  mov word ptr [bp - 0x1e], ax            
  0A2F  or ax, dx                               
  0A31  je 0xa94                                
  0A33  mov word ptr [bp - 0x30], 0x6e          ; "d Intl."
  0A38  les bx, ptr [bp - 0x1e]                 
  0A3B  mov word ptr es:[bx + 2], 0x82c9        
  0A41  add word ptr ss:[0x10], 1               
  0A47  adc word ptr ss:[0x12], 0               
  0A4D  mov word ptr es:[bx + 2], 0x853a        
  0A53  add word ptr ss:[0x10], 1               
  0A59  adc word ptr ss:[0x12], 0               
  0A5F  mov word ptr es:[bx + 2], 0x84f6        
  0A65  add word ptr ss:[0x10], 1               
  0A6B  adc word ptr ss:[0x12], 0               
  0A71  mov word ptr es:[bx + 2], 0x891e        
  0A77  add word ptr ss:[0x10], 1               
  0A7D  adc word ptr ss:[0x12], 0               
  0A83  sub word ptr ss:[0x10], 4               
  0A89  sbb word ptr ss:[0x12], 0               
  0A8F  mov word ptr [bp - 0x30], 0x66          ; "4 Borland Intl."
L_0A94:
  0A94  mov dx, word ptr [bp - 0x1c]            
  0A97  mov ax, word ptr [bp - 0x1e]            
  0A9A  push dx                                 
  0A9B  push ax                                 
  0A9C  lcall 0, 0xffff                         ; ConstructObject
  0AA1  add sp, 4                               
  0AA4  mov word ptr [bp - 0x42], dx            
  0AA7  mov word ptr [bp - 0x44], ax            
  0AAA  push word ptr [bp + 0xc]                
  0AAD  push word ptr [bp + 0xa]                
  0AB0  les bx, ptr [bp + 6]                    
  0AB3  push word ptr es:[bx + 0x32]            
  0AB7  push word ptr es:[bx + 0x30]            
  0ABB  push word ptr [bp + 8]                  
  0ABE  push bx                                 
  0ABF  push dx                                 
  0AC0  push ax                                 
  0AC1  lcall 0, 0xffff                         ; cGraphic::Attach
  0AC6  add sp, 0x10                            
  0AC9  push 3                                  
  0ACB  les bx, ptr [bp + 0xa]                  
  0ACE  push word ptr es:[bx + 0xe]             
  0AD2  push word ptr [bp - 0x42]               
  0AD5  push word ptr [bp - 0x44]               
  0AD8  les bx, ptr [bp - 0x44]                 
  0ADB  mov bx, word ptr es:[bx + 2]            
  0ADF  lcall [bx + 0xc]                        
  0AE2  add sp, 8                               
  0AE5  push word ptr [bp - 0x42]               
  0AE8  push word ptr [bp - 0x44]               
  0AEB  les bx, ptr [bp + 6]                    
  0AEE  push word ptr es:[bx + 0x8e]            
  0AF3  push word ptr es:[bx + 0x8c]            
  0AF8  lcall 0, 0xffff                         ; cList::Append
  0AFD  add sp, 8                               
  0B00  jmp 0xb18                               
L_0B02:
  0B02  mov ax, word ptr [bp + 0xa]             
  0B05  or ax, word ptr [bp + 0xc]              
  0B08  je 0xb18                                
  0B0A  push word ptr [bp + 0xc]                
  0B0D  push word ptr [bp + 0xa]                
  0B10  lcall 0, 0xffff                         ; operator_delete_far
  0B15  add sp, 4                               
L_0B18:
  0B18  lcall 0, 0xffff                         ; PopErrorFrame
  0B1D  jmp 0xc53                               
L_0B20:
  0B20  mov ax, word ptr [bp - 0x40]            
  0B23  or ax, word ptr [bp - 0x3e]             
  0B26  je 0xb36                                
  0B28  push word ptr [bp - 0x3e]               
  0B2B  push word ptr [bp - 0x40]               
  0B2E  lcall 0, 0xffff                         ; operator_delete_far
  0B33  add sp, 4                               
L_0B36:
  0B36  mov ax, word ptr [bp - 0x44]            
  0B39  or ax, word ptr [bp - 0x42]             
  0B3C  je 0xb4c                                
  0B3E  push word ptr [bp - 0x42]               
  0B41  push word ptr [bp - 0x44]               
  0B44  lcall 0, 0xffff                         ; operator_delete_far
  0B49  add sp, 4                               
L_0B4C:
  0B4C  les bx, ptr [bp + 6]                    
  0B4F  mov ax, word ptr es:[bx + 0x78]         
  0B53  or ax, word ptr es:[bx + 0x7a]          
  0B57  je 0xb78                                
  0B59  push word ptr es:[bx + 0x7a]            
  0B5D  push word ptr es:[bx + 0x78]            
  0B61  lcall 0, 0xffff                         ; operator_delete_far
  0B66  add sp, 4                               
  0B69  les bx, ptr [bp + 6]                    
  0B6C  mov word ptr es:[bx + 0x7a], 0          
  0B72  mov word ptr es:[bx + 0x78], 0          
L_0B78:
  0B78  les bx, ptr [bp + 6]                    
  0B7B  mov ax, word ptr es:[bx + 0x74]         
  0B7F  or ax, word ptr es:[bx + 0x76]          
  0B83  je 0xba4                                
  0B85  push word ptr es:[bx + 0x76]            
  0B89  push word ptr es:[bx + 0x74]            
  0B8D  lcall 0, 0xffff                         ; operator_delete_far
  0B92  add sp, 4                               
  0B95  les bx, ptr [bp + 6]                    
  0B98  mov word ptr es:[bx + 0x76], 0          
  0B9E  mov word ptr es:[bx + 0x74], 0          
L_0BA4:
  0BA4  les bx, ptr [bp + 6]                    
  0BA7  mov ax, word ptr es:[bx + 0x7c]         
  0BAB  or ax, word ptr es:[bx + 0x7e]          
  0BAF  je 0xbd0                                
  0BB1  push word ptr es:[bx + 0x7e]            
  0BB5  push word ptr es:[bx + 0x7c]            
  0BB9  lcall 0, 0xffff                         ; operator_delete_far
  0BBE  add sp, 4                               
  0BC1  les bx, ptr [bp + 6]                    
  0BC4  mov word ptr es:[bx + 0x7e], 0          
  0BCA  mov word ptr es:[bx + 0x7c], 0          
L_0BD0:
  0BD0  les bx, ptr [bp + 6]                    
  0BD3  mov ax, word ptr es:[bx + 0x80]         
  0BD8  or ax, word ptr es:[bx + 0x82]          
  0BDD  je 0xc02                                
  0BDF  push word ptr es:[bx + 0x82]            
  0BE4  push word ptr es:[bx + 0x80]            
  0BE9  lcall 0, 0xffff                         ; operator_delete_far
  0BEE  add sp, 4                               
  0BF1  les bx, ptr [bp + 6]                    
  0BF4  mov word ptr es:[bx + 0x82], 0          
  0BFB  mov word ptr es:[bx + 0x80], 0          
L_0C02:
  0C02  les bx, ptr [bp + 6]                    
  0C05  mov ax, word ptr es:[bx + 0x84]         
  0C0A  or ax, word ptr es:[bx + 0x86]          
  0C0F  je 0xc34                                
  0C11  push word ptr es:[bx + 0x86]            
  0C16  push word ptr es:[bx + 0x84]            
  0C1B  lcall 0, 0xffff                         ; operator_delete_far
  0C20  add sp, 4                               
  0C23  les bx, ptr [bp + 6]                    
  0C26  mov word ptr es:[bx + 0x86], 0          
  0C2D  mov word ptr es:[bx + 0x84], 0          
L_0C34:
  0C34  cmp byte ptr [bp - 0x63], 0             ; "1994 Borland Intl."
  0C38  je 0xc53                                
  0C3A  lcall 0, 0xffff                         ; PopErrorFrame
  0C3F  push word ptr [0x9860]                  
  0C43  push word ptr [0x985e]                  
  0C47  push word ptr [0x985c]                  
  0C4B  lcall 0, 0xffff                         ; rtl_throw_helper
  0C50  add sp, 6                               
L_0C53:
  0C53  mov ax, word ptr [bp - 0x3c]            
  0C56  mov word ptr ss:[0x14], ax              
  0C5A  pop di                                  
  0C5B  pop si                                  
  0C5C  lea sp, [bp - 2]                        
  0C5F  pop ds                                  
  0C60  pop bp                                  
  0C61  dec bp                                  
  0C62  retf                                    
  0C63  add al, 0                               
  0C65  or ax, word ptr [bx + si]               
  0C67  adc ax, word ptr [bx + si]              
  0C69  adc ax, 0x1f00                          
  0C6C  add byte ptr [bx + di], ch              
  0C6E  add byte ptr [bp + si], ch              
  0C70  add byte ptr [bp + 5], ah               
  0C73  pop cx                                  
  0C74  or dx, bp                               
  0C76  push es                                 
  0C77  test byte ptr [bx + si], cl             
  0C79  pop ds                                  
  0C7A  push es                                 
  0C7B  mov dx, 0x2107                          
  0C7E  or cl, byte ptr [si - 0x6f30]           
  0C82  inc bp                                  
  0C83  push bp                                 
  0C84  mov bp, sp                              
  0C86  push ds                                 
  0C87  mov ds, ax                              
  0C89  sub sp, 8                               
  0C8C  push si                                 
  0C8D  push di                                 
  0C8E  les bx, ptr [bp + 6]                    
  0C91  mov ax, word ptr es:[bx + 0x74]         
  0C95  or ax, word ptr es:[bx + 0x76]          
  0C99  je 0xcb1                                
  0C9B  push word ptr es:[bx + 0x76]            
  0C9F  push word ptr es:[bx + 0x74]            
  0CA3  les bx, ptr es:[bx + 0x74]              
  0CA7  mov bx, word ptr es:[bx + 2]            
  0CAB  lcall [bx + 0x10]                       
  0CAE  add sp, 4                               
L_0CB1:
  0CB1  les bx, ptr [bp + 6]                    
  0CB4  push word ptr es:[bx + 0x8a]            
  0CB9  push word ptr es:[bx + 0x88]            
  0CBE  lcall 0, 0xffff                         ; cList::Count
  0CC3  add sp, 4                               
  0CC6  mov word ptr [bp - 4], ax               
  0CC9  mov word ptr [bp - 6], 0                
  0CCE  jmp 0xcfc                               
L_0CD0:
  0CD0  push word ptr [bp - 6]                  
  0CD3  les bx, ptr [bp + 6]                    
  0CD6  push word ptr es:[bx + 0x8a]            
  0CDB  push word ptr es:[bx + 0x88]            
  0CE0  les bx, ptr es:[bx + 0x88]              
  0CE5  mov bx, word ptr es:[bx + 2]            
  0CE9  lcall [bx + 0xc]                        
  0CEC  add sp, 6                               
  0CEF  push dx                                 
  0CF0  push ax                                 
  0CF1  lcall 0, 0xffff                         ; cCloud::Draw
  0CF6  add sp, 4                               
  0CF9  inc word ptr [bp - 6]                   
L_0CFC:
  0CFC  mov ax, word ptr [bp - 6]               
  0CFF  cmp ax, word ptr [bp - 4]               
  0D02  jl 0xcd0                                
  0D04  les bx, ptr [bp + 6]                    
  0D07  push word ptr es:[bx + 0x8e]            
  0D0C  push word ptr es:[bx + 0x8c]            
  0D11  lcall 0, 0xffff                         ; cList::Count
  0D16  add sp, 4                               
  0D19  mov word ptr [bp - 4], ax               
  0D1C  mov word ptr [bp - 6], 0                
  0D21  jmp 0xd5a                               
L_0D23:
  0D23  push word ptr [bp - 6]                  
  0D26  les bx, ptr [bp + 6]                    
  0D29  push word ptr es:[bx + 0x8e]            
  0D2E  push word ptr es:[bx + 0x8c]            
  0D33  les bx, ptr es:[bx + 0x8c]              
  0D38  mov bx, word ptr es:[bx + 2]            
  0D3C  lcall [bx + 0xc]                        
  0D3F  add sp, 6                               
  0D42  mov word ptr [bp - 8], dx               
  0D45  mov word ptr [bp - 0xa], ax             
  0D48  push dx                                 
  0D49  push ax                                 
  0D4A  les bx, ptr [bp - 0xa]                  
  0D4D  mov bx, word ptr es:[bx + 2]            
  0D51  lcall [bx + 0x10]                       
  0D54  add sp, 4                               
  0D57  inc word ptr [bp - 6]                   
L_0D5A:
  0D5A  mov ax, word ptr [bp - 6]               
  0D5D  cmp ax, word ptr [bp - 4]               
  0D60  jl 0xd23                                
  0D62  les bx, ptr [bp + 6]                    
  0D65  mov ax, word ptr es:[bx + 0x7c]         
  0D69  or ax, word ptr es:[bx + 0x7e]          
  0D6D  je 0xd85                                
  0D6F  push word ptr es:[bx + 0x7e]            
  0D73  push word ptr es:[bx + 0x7c]            
  0D77  les bx, ptr es:[bx + 0x7c]              
  0D7B  mov bx, word ptr es:[bx + 2]            
  0D7F  lcall [bx + 0x1c]                       
  0D82  add sp, 4                               
L_0D85:
  0D85  les bx, ptr [bp + 6]                    
  0D88  mov ax, word ptr es:[bx + 0x80]         
  0D8D  or ax, word ptr es:[bx + 0x82]          
  0D92  je 0xdad                                
  0D94  push word ptr es:[bx + 0x82]            
  0D99  push word ptr es:[bx + 0x80]            
  0D9E  les bx, ptr es:[bx + 0x80]              
  0DA3  mov bx, word ptr es:[bx + 2]            
  0DA7  lcall [bx + 0x10]                       
  0DAA  add sp, 4                               
L_0DAD:
  0DAD  les bx, ptr [bp + 6]                    
  0DB0  mov ax, word ptr es:[bx + 0x84]         
  0DB5  or ax, word ptr es:[bx + 0x86]          
  0DBA  je 0xdd5                                
  0DBC  push word ptr es:[bx + 0x86]            
  0DC1  push word ptr es:[bx + 0x84]            
  0DC6  les bx, ptr es:[bx + 0x84]              
  0DCB  mov bx, word ptr es:[bx + 2]            
  0DCF  lcall [bx + 0x10]                       
  0DD2  add sp, 4                               
L_0DD5:
  0DD5  les bx, ptr [bp + 6]                    
  0DD8  mov ax, word ptr es:[bx + 0x78]         
  0DDC  or ax, word ptr es:[bx + 0x7a]          
  0DE0  je 0xdf8                                
  0DE2  push word ptr es:[bx + 0x7a]            
  0DE6  push word ptr es:[bx + 0x78]            
  0DEA  les bx, ptr es:[bx + 0x78]              
  0DEE  mov bx, word ptr es:[bx + 2]            
  0DF2  lcall [bx + 0x10]                       
  0DF5  add sp, 4                               
L_0DF8:
  0DF8  les bx, ptr [bp + 6]                    
  0DFB  mov ax, word ptr es:[bx + 0x84]         
  0E00  or ax, word ptr es:[bx + 0x86]          
  0E05  je 0xe20                                
  0E07  push word ptr es:[bx + 0x86]            
  0E0C  push word ptr es:[bx + 0x84]            
  0E11  les bx, ptr es:[bx + 0x84]              
  0E16  mov bx, word ptr es:[bx + 2]            
  0E1A  lcall [bx + 0x14]                       
  0E1D  add sp, 4                               
L_0E20:
  0E20  les bx, ptr [bp + 6]                    
  0E23  mov ax, word ptr es:[bx + 0x78]         
  0E27  or ax, word ptr es:[bx + 0x7a]          
  0E2B  je 0xe3b                                
  0E2D  push word ptr es:[bx + 0x7a]            
  0E31  push word ptr es:[bx + 0x78]            
  0E35  les bx, ptr es:[bx + 0x78]              
  0E39  jmp 0xe54                               
L_0E3B:
  0E3B  les bx, ptr [bp + 6]                    
  0E3E  mov ax, word ptr es:[bx + 0x74]         
  0E42  or ax, word ptr es:[bx + 0x76]          
  0E46  je 0xe5e                                
  0E48  push word ptr es:[bx + 0x76]            
  0E4C  push word ptr es:[bx + 0x74]            
  0E50  les bx, ptr es:[bx + 0x74]              
L_0E54:
  0E54  mov bx, word ptr es:[bx + 2]            
  0E58  lcall [bx + 0x14]                       
  0E5B  add sp, 4                               
L_0E5E:
  0E5E  pop di                                  
  0E5F  pop si                                  
  0E60  lea sp, [bp - 2]                        
  0E63  pop ds                                  
  0E64  pop bp                                  
  0E65  dec bp                                  
  0E66  retf                                    

;--- cMar::Reset (seg13:0E67) ------------------------------
  0E67  mov ax, ss                              
  0E69  nop                                     
  0E6A  inc bp                                  
  0E6B  push bp                                 
  0E6C  mov bp, sp                              
  0E6E  push ds                                 
  0E6F  mov ds, ax                              
  0E71  push si                                 
  0E72  push di                                 
  0E73  les bx, ptr [bp + 6]                    
  0E76  mov ax, word ptr es:[bx + 0x78]         
  0E7A  or ax, word ptr es:[bx + 0x7a]          
  0E7E  je 0xe9f                                
  0E80  push word ptr es:[bx + 0x7a]            
  0E84  push word ptr es:[bx + 0x78]            
  0E88  lcall 0, 0xffff                         ; operator_delete_far
  0E8D  add sp, 4                               
  0E90  les bx, ptr [bp + 6]                    
  0E93  mov word ptr es:[bx + 0x7a], 0          
  0E99  mov word ptr es:[bx + 0x78], 0          
L_0E9F:
  0E9F  les bx, ptr [bp + 6]                    
  0EA2  mov ax, word ptr es:[bx + 0x74]         
  0EA6  or ax, word ptr es:[bx + 0x76]          
  0EAA  je 0xecb                                
  0EAC  push word ptr es:[bx + 0x76]            
  0EB0  push word ptr es:[bx + 0x74]            
  0EB4  lcall 0, 0xffff                         ; operator_delete_far
  0EB9  add sp, 4                               
  0EBC  les bx, ptr [bp + 6]                    
  0EBF  mov word ptr es:[bx + 0x76], 0          
  0EC5  mov word ptr es:[bx + 0x74], 0          
L_0ECB:
  0ECB  les bx, ptr [bp + 6]                    
  0ECE  mov ax, word ptr es:[bx + 0x7c]         
  0ED2  or ax, word ptr es:[bx + 0x7e]          
  0ED6  je 0xef7                                
  0ED8  push word ptr es:[bx + 0x7e]            
  0EDC  push word ptr es:[bx + 0x7c]            
  0EE0  lcall 0, 0xffff                         ; operator_delete_far
  0EE5  add sp, 4                               
  0EE8  les bx, ptr [bp + 6]                    
  0EEB  mov word ptr es:[bx + 0x7e], 0          
  0EF1  mov word ptr es:[bx + 0x7c], 0          
L_0EF7:
  0EF7  les bx, ptr [bp + 6]                    
  0EFA  mov ax, word ptr es:[bx + 0x80]         
  0EFF  or ax, word ptr es:[bx + 0x82]          
  0F04  je 0xf29                                
  0F06  push word ptr es:[bx + 0x82]            
  0F0B  push word ptr es:[bx + 0x80]            
  0F10  lcall 0, 0xffff                         ; operator_delete_far
  0F15  add sp, 4                               
  0F18  les bx, ptr [bp + 6]                    
  0F1B  mov word ptr es:[bx + 0x82], 0          
  0F22  mov word ptr es:[bx + 0x80], 0          
L_0F29:
  0F29  les bx, ptr [bp + 6]                    
  0F2C  mov ax, word ptr es:[bx + 0x84]         
  0F31  or ax, word ptr es:[bx + 0x86]          
  0F36  je 0xf5b                                
  0F38  push word ptr es:[bx + 0x86]            
  0F3D  push word ptr es:[bx + 0x84]            
  0F42  lcall 0, 0xffff                         ; operator_delete_far
  0F47  add sp, 4                               
  0F4A  les bx, ptr [bp + 6]                    
  0F4D  mov word ptr es:[bx + 0x86], 0          
  0F54  mov word ptr es:[bx + 0x84], 0          
L_0F5B:
  0F5B  les bx, ptr [bp + 6]                    
  0F5E  push word ptr es:[bx + 0x8a]            
  0F63  push word ptr es:[bx + 0x88]            
  0F68  lcall 0, 0xffff                         ; cList::Clear
  0F6D  add sp, 4                               
  0F70  les bx, ptr [bp + 6]                    
  0F73  push word ptr es:[bx + 0x8e]            
  0F78  push word ptr es:[bx + 0x8c]            
  0F7D  lcall 0, 0xffff                         ; cList::Clear
  0F82  add sp, 4                               
  0F85  push word ptr [bp + 8]                  
  0F88  push word ptr [bp + 6]                  
  0F8B  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0F90  add sp, 4                               
  0F93  pop di                                  
  0F94  pop si                                  
  0F95  pop ds                                  
  0F96  pop bp                                  
  0F97  dec bp                                  
  0F98  retf                                    

;--- cMar::Update (seg13:0F99) ------------------------------
  0F99  mov ax, ss                              
  0F9B  nop                                     
  0F9C  inc bp                                  
  0F9D  push bp                                 
  0F9E  mov bp, sp                              
  0FA0  push ds                                 
  0FA1  mov ds, ax                              
  0FA3  sub sp, 4                               
  0FA6  push si                                 
  0FA7  push di                                 
  0FA8  les bx, ptr [bp + 6]                    
  0FAB  mov ax, word ptr es:[bx + 0x78]         
  0FAF  or ax, word ptr es:[bx + 0x7a]          
  0FB3  je 0x1000                               
  0FB5  push word ptr [bp + 0xc]                
  0FB8  push word ptr [bp + 0xa]                
  0FBB  push word ptr es:[bx + 0x7a]            
  0FBF  push word ptr es:[bx + 0x78]            
  0FC3  lcall 0, 0xffff                         ; cTDiss::Update
  0FC8  add sp, 8                               
  0FCB  or ax, ax                               
  0FCD  je 0xfd2                                
  0FCF  jmp 0x1061                              
L_0FD2:
  0FD2  les bx, ptr [bp + 6]                    
  0FD5  mov ax, word ptr es:[bx + 0x78]         
  0FD9  or ax, word ptr es:[bx + 0x7a]          
  0FDD  je 0x1053                               
  0FDF  push word ptr es:[bx + 0x7a]            
  0FE3  push word ptr es:[bx + 0x78]            
  0FE7  lcall 0, 0xffff                         ; operator_delete_far
  0FEC  add sp, 4                               
  0FEF  les bx, ptr [bp + 6]                    
  0FF2  mov word ptr es:[bx + 0x7a], 0          
  0FF8  mov word ptr es:[bx + 0x78], 0          
  0FFE  jmp 0x1053                              
L_1000:
  1000  les bx, ptr [bp + 6]                    
  1003  mov ax, word ptr es:[bx + 0x74]         
  1007  or ax, word ptr es:[bx + 0x76]          
  100B  je 0x1061                               
  100D  push word ptr [bp + 0xc]                
  1010  push word ptr [bp + 0xa]                
  1013  push word ptr es:[bx + 0x76]            
  1017  push word ptr es:[bx + 0x74]            
  101B  lcall 0, 0xffff                         ; cTDiss::Update
  1020  add sp, 8                               
  1023  or ax, ax                               
  1025  jne 0x1061                              
  1027  les bx, ptr [bp + 6]                    
  102A  mov ax, word ptr es:[bx + 0x74]         
  102E  or ax, word ptr es:[bx + 0x76]          
  1032  je 0x1053                               
  1034  push word ptr es:[bx + 0x76]            
  1038  push word ptr es:[bx + 0x74]            
  103C  lcall 0, 0xffff                         ; operator_delete_far
  1041  add sp, 4                               
  1044  les bx, ptr [bp + 6]                    
  1047  mov word ptr es:[bx + 0x76], 0          
  104D  mov word ptr es:[bx + 0x74], 0          
L_1053:
  1053  push word ptr [bp + 8]                  
  1056  push word ptr [bp + 6]                  
  1059  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  105E  add sp, 4                               
L_1061:
  1061  les bx, ptr [bp + 6]                    
  1064  mov ax, word ptr es:[bx + 0x7c]         
  1068  or ax, word ptr es:[bx + 0x7e]          
  106C  je 0x10ba                               
  106E  push word ptr [bp + 0xc]                
  1071  push word ptr [bp + 0xa]                
  1074  push word ptr es:[bx + 0x7e]            
  1078  push word ptr es:[bx + 0x7c]            
  107C  les bx, ptr es:[bx + 0x7c]              
  1080  mov bx, word ptr es:[bx + 2]            
  1084  lcall [bx + 0x18]                       
  1087  add sp, 8                               
  108A  or ax, ax                               
  108C  jne 0x10ba                              
  108E  les bx, ptr [bp + 6]                    
  1091  mov ax, word ptr es:[bx + 0x7c]         
  1095  or ax, word ptr es:[bx + 0x7e]          
  1099  je 0x10ba                               
  109B  push word ptr es:[bx + 0x7e]            
  109F  push word ptr es:[bx + 0x7c]            
  10A3  lcall 0, 0xffff                         ; operator_delete_far
  10A8  add sp, 4                               
  10AB  les bx, ptr [bp + 6]                    
  10AE  mov word ptr es:[bx + 0x7e], 0          
  10B4  mov word ptr es:[bx + 0x7c], 0          
L_10BA:
  10BA  les bx, ptr [bp + 6]                    
  10BD  mov ax, word ptr es:[bx + 0x80]         
  10C2  or ax, word ptr es:[bx + 0x82]          
  10C7  je 0x1117                               
  10C9  push word ptr [bp + 0xc]                
  10CC  push word ptr [bp + 0xa]                
  10CF  push word ptr es:[bx + 0x82]            
  10D4  push word ptr es:[bx + 0x80]            
  10D9  lcall 0, 0xffff                         ; cTOver::Update
  10DE  add sp, 8                               
  10E1  or ax, ax                               
  10E3  jne 0x1117                              
  10E5  les bx, ptr [bp + 6]                    
  10E8  mov ax, word ptr es:[bx + 0x80]         
  10ED  or ax, word ptr es:[bx + 0x82]          
  10F2  je 0x1117                               
  10F4  push word ptr es:[bx + 0x82]            
  10F9  push word ptr es:[bx + 0x80]            
  10FE  lcall 0, 0xffff                         ; operator_delete_far
  1103  add sp, 4                               
  1106  les bx, ptr [bp + 6]                    
  1109  mov word ptr es:[bx + 0x82], 0          
  1110  mov word ptr es:[bx + 0x80], 0          
L_1117:
  1117  les bx, ptr [bp + 6]                    
  111A  mov ax, word ptr es:[bx + 0x84]         
  111F  or ax, word ptr es:[bx + 0x86]          
  1124  je 0x1182                               
  1126  push word ptr [bp + 0xc]                
  1129  push word ptr [bp + 0xa]                
  112C  push word ptr es:[bx + 0x86]            
  1131  push word ptr es:[bx + 0x84]            
  1136  lcall 0, 0xffff                         ; cTDiss::Update
  113B  add sp, 8                               
  113E  or ax, ax                               
  1140  jne 0x1182                              
  1142  les bx, ptr [bp + 6]                    
  1145  mov ax, word ptr es:[bx + 0x84]         
  114A  or ax, word ptr es:[bx + 0x86]          
  114F  je 0x1174                               
  1151  push word ptr es:[bx + 0x86]            
  1156  push word ptr es:[bx + 0x84]            
  115B  lcall 0, 0xffff                         ; operator_delete_far
  1160  add sp, 4                               
  1163  les bx, ptr [bp + 6]                    
  1166  mov word ptr es:[bx + 0x86], 0          
  116D  mov word ptr es:[bx + 0x84], 0          
L_1174:
  1174  push word ptr [bp + 8]                  
  1177  push word ptr [bp + 6]                  
  117A  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  117F  add sp, 4                               
L_1182:
  1182  les bx, ptr [bp + 6]                    
  1185  push word ptr es:[bx + 0x8a]            
  118A  push word ptr es:[bx + 0x88]            
  118F  lcall 0, 0xffff                         ; cList::Count
  1194  add sp, 4                               
  1197  mov word ptr [bp - 6], ax               
  119A  mov word ptr [bp - 4], 0                
  119F  jmp 0x11f5                              
L_11A1:
  11A1  push word ptr [bp + 0xc]                
  11A4  push word ptr [bp + 0xa]                
  11A7  push word ptr [bp - 4]                  
  11AA  les bx, ptr [bp + 6]                    
  11AD  push word ptr es:[bx + 0x8a]            
  11B2  push word ptr es:[bx + 0x88]            
  11B7  les bx, ptr es:[bx + 0x88]              
  11BC  mov bx, word ptr es:[bx + 2]            
  11C0  lcall [bx + 0xc]                        
  11C3  add sp, 6                               
  11C6  push dx                                 
  11C7  push ax                                 
  11C8  lcall 0, 0xffff                         ; cCloud::Tick
  11CD  add sp, 8                               
  11D0  or ax, ax                               
  11D2  jne 0x11f2                              
  11D4  push word ptr [bp - 4]                  
  11D7  les bx, ptr [bp + 6]                    
  11DA  push word ptr es:[bx + 0x8a]            
  11DF  push word ptr es:[bx + 0x88]            
  11E4  lcall 0, 0xffff                         ; cList::RemoveAt
  11E9  add sp, 6                               
  11EC  dec word ptr [bp - 4]                   
  11EF  dec word ptr [bp - 6]                   
L_11F2:
  11F2  inc word ptr [bp - 4]                   
L_11F5:
  11F5  mov ax, word ptr [bp - 4]               
  11F8  cmp ax, word ptr [bp - 6]               
  11FB  jl 0x11a1                               
  11FD  les bx, ptr [bp + 6]                    
  1200  push word ptr es:[bx + 0x8e]            
  1205  push word ptr es:[bx + 0x8c]            
  120A  lcall 0, 0xffff                         ; cList::Count
  120F  add sp, 4                               
  1212  mov word ptr [bp - 6], ax               
  1215  mov word ptr [bp - 4], 0                
  121A  jmp 0x1270                              
L_121C:
  121C  push word ptr [bp + 0xc]                
  121F  push word ptr [bp + 0xa]                
  1222  push word ptr [bp - 4]                  
  1225  les bx, ptr [bp + 6]                    
  1228  push word ptr es:[bx + 0x8e]            
  122D  push word ptr es:[bx + 0x8c]            
  1232  les bx, ptr es:[bx + 0x8c]              
  1237  mov bx, word ptr es:[bx + 2]            
  123B  lcall [bx + 0xc]                        
  123E  add sp, 6                               
  1241  push dx                                 
  1242  push ax                                 
  1243  lcall 0, 0xffff                         ; cTOver::Update
  1248  add sp, 8                               
  124B  or ax, ax                               
  124D  jne 0x126d                              
  124F  push word ptr [bp - 4]                  
  1252  les bx, ptr [bp + 6]                    
  1255  push word ptr es:[bx + 0x8e]            
  125A  push word ptr es:[bx + 0x8c]            
  125F  lcall 0, 0xffff                         ; cList::RemoveAt
  1264  add sp, 6                               
  1267  dec word ptr [bp - 4]                   
  126A  dec word ptr [bp - 6]                   
L_126D:
  126D  inc word ptr [bp - 4]                   
L_1270:
  1270  mov ax, word ptr [bp - 4]               
  1273  cmp ax, word ptr [bp - 6]               
  1276  jl 0x121c                               
  1278  pop di                                  
  1279  pop si                                  
  127A  pop cx                                  
  127B  pop cx                                  
  127C  pop ds                                  
  127D  pop bp                                  
  127E  dec bp                                  
  127F  retf                                    

;--- sub_13_1280 (seg13:1280) ------------------------------
  1280  add al, 0                               
  1282  nop                                     
  1283  and byte ptr [bp + si], cl              
  1285  add bh, bh                              ; seg13:1294
  1287  inc word ptr [bx + si]                  
  1289  add byte ptr [bp + di + 0x54], ah       ; "++ - Copyright 1994 Borland Intl."
  128C  dec bp                                  
  128D  dec di                                  
  128E  jbe 0x12f5                              
  1290  jb 0x12b2                               
  1292  sub al, byte ptr [bx + si]              

;--- sub_13_1294 (seg13:1294) ------------------------------
  1294  and byte ptr [bx + si], al              
  1296  add ax, word ptr [bx + si]              
  1298  add byte ptr es:[bp + si], al           
  129B  add byte ptr [bx], dh                   
  129E  add byte ptr cs:[bp + si], bh           
  12A1  add byte ptr [bx + si], al              
  12A3  add byte ptr [bx + si], al              
  12A5  add byte ptr [bx + si], al              
  12A7  add byte ptr [bx + si], al              
  12A9  add byte ptr [bx + si], al              
  12AB  add byte ptr [bx + si], al              
  12AD  add byte ptr [si], al                   
  12AF  add byte ptr [si], al                   
  12B1  add bh, bh                              ; cTMOver::~cTMOver
  12B3  inc word ptr [bx + si]                  
  12B5  add byte ptr [di], al                   
  12B7  add byte ptr [0x6300], bh               
  12BB  push sp                                 
  12BC  dec bp                                  
  12BD  dec di                                  
  12BE  jbe 0x1325                              
  12C0  jb 0x12c2                               
L_12C2:
  12C2  db 0xff                                 
  12C3  inc word ptr [bx + si]                  
  12C5  add byte ptr [bx + si], al              
  12C7  add byte ptr [bp + di], al              
  12C9  add byte ptr [bx + si], al              
  12CB  add byte ptr [bx + si], al              
  12CD  add byte ptr [bx + si], al              
  12CF  add byte ptr [bx + si], al              
  12D1  add byte ptr [bx + si], al              
  12D3  add byte ptr [bx + si], al              
  12D5  db 0x00                                 
