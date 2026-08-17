; ================ SEGMENT 17 (CODE) len=0xF22 file=0x22C00 ================

;--- cNov::vf0 (seg17:0000) ------------------------------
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
  005D  pop di                                  
  005E  pop si                                  
  005F  pop ds                                  
  0060  pop bp                                  
  0061  dec bp                                  
  0062  retf                                    

;--- sub_17_0063 (seg17:0063) ------------------------------
  0063  db 0xff                                 
  0064  inc word ptr [bx + si]                  
  0066  add byte ptr [bx - 0x5e0], al           
  006A  inc word ptr [bx + si]                  
  006C  add byte ptr [bx + si], al              
  006E  add byte ptr [bx + si], al              
  0070  add byte ptr [bx + si], al              
  0072  add byte ptr [bx + si], al              
  0074  add ah, bl                              
  0076  inc word ptr [bx + si]                  
  0078  add byte ptr [di], al                   
  007A  add byte ptr [bx + si], al              
  007C  add bh, bh                              
  007E  inc word ptr [0x500]                    
  0082  add byte ptr [bx + si], al              
  0084  add bh, bh                              ; seg17:0063
  0086  dec word ptr [si - 0x6f30]              
  008A  inc bp                                  
  008B  push bp                                 
  008C  mov bp, sp                              
  008E  push ds                                 
  008F  mov ds, ax                              
  0091  sub sp, 0x22                            
  0094  push si                                 
  0095  push di                                 
  0096  mov ax, 0xffff                          ; SEG cNov::vf0
  0099  mov bx, 0xffff                          ; seg17:0071
  009C  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  00A1  push word ptr [bp + 8]                  
  00A4  push word ptr [bp + 6]                  
  00A7  lcall 0, 0xffff                         ; cMonth::CreateMembers
  00AC  add sp, 4                               
  00AF  les bx, ptr [bp + 6]                    
  00B2  mov word ptr es:[bx + 0xe], 0x2af8      
  00B8  push 0xc                                
  00BA  lcall 0, 0xffff                         ; operator_new
  00BF  pop cx                                  
  00C0  mov word ptr [bp - 4], dx               
  00C3  mov word ptr [bp - 6], ax               
  00C6  or ax, dx                               
  00C8  je 0x107                                
  00CA  mov word ptr [bp - 0x18], 0xe           
  00CF  les bx, ptr [bp - 6]                    
  00D2  mov word ptr es:[bx + 2], 0x82c9        
  00D8  add word ptr ss:[0x10], 1               
  00DE  adc word ptr ss:[0x12], 0               
  00E4  mov word ptr es:[bx + 2], 0x85a2        
  00EA  add word ptr ss:[0x10], 1               
  00F0  adc word ptr ss:[0x12], 0               
  00F6  sub word ptr ss:[0x10], 2               
  00FC  sbb word ptr ss:[0x12], 0               
  0102  mov word ptr [bp - 0x18], 6             
L_0107:
  0107  mov dx, word ptr [bp - 4]               
  010A  mov ax, word ptr [bp - 6]               
  010D  push dx                                 
  010E  push ax                                 
  010F  lcall 0, 0xffff                         ; ConstructObject
  0114  add sp, 4                               
  0117  les bx, ptr [bp + 6]                    
  011A  mov word ptr es:[bx + 0x7e], dx         
  011E  mov word ptr es:[bx + 0x7c], ax         
  0122  mov ax, word ptr [bp - 0x24]            
  0125  mov word ptr ss:[0x14], ax              
  0129  pop di                                  
  012A  pop si                                  
  012B  lea sp, [bp - 2]                        
  012E  pop ds                                  
  012F  pop bp                                  
  0130  dec bp                                  
  0131  retf                                    

;--- cNov::vf2 (seg17:0132) ------------------------------
  0132  mov ax, ss                              
  0134  nop                                     
  0135  inc bp                                  
  0136  push bp                                 
  0137  mov bp, sp                              
  0139  push ds                                 
  013A  mov ds, ax                              
  013C  push si                                 
  013D  push di                                 
  013E  sub word ptr ss:[0x10], 1               
  0144  sbb word ptr ss:[0x12], 0               
  014A  mov ax, word ptr [bp + 6]               
  014D  or ax, word ptr [bp + 8]                
  0150  jne 0x155                               
  0152  jmp 0x267                               
L_0155:
  0155  les bx, ptr [bp + 6]                    
  0158  mov word ptr es:[bx + 2], 0x871e        
  015E  mov ax, word ptr es:[bx + 0x74]         
  0162  or ax, word ptr es:[bx + 0x76]          
  0166  je 0x187                                
  0168  push word ptr es:[bx + 0x76]            
  016C  push word ptr es:[bx + 0x74]            
  0170  lcall 0, 0xffff                         ; operator_delete_far
  0175  add sp, 4                               
  0178  les bx, ptr [bp + 6]                    
  017B  mov word ptr es:[bx + 0x76], 0          
  0181  mov word ptr es:[bx + 0x74], 0          
L_0187:
  0187  les bx, ptr [bp + 6]                    
  018A  mov ax, word ptr es:[bx + 0x78]         
  018E  or ax, word ptr es:[bx + 0x7a]          
  0192  je 0x1b3                                
  0194  push word ptr es:[bx + 0x7a]            
  0198  push word ptr es:[bx + 0x78]            
  019C  lcall 0, 0xffff                         ; operator_delete_far
  01A1  add sp, 4                               
  01A4  les bx, ptr [bp + 6]                    
  01A7  mov word ptr es:[bx + 0x7a], 0          
  01AD  mov word ptr es:[bx + 0x78], 0          
L_01B3:
  01B3  les bx, ptr [bp + 6]                    
  01B6  mov ax, word ptr es:[bx + 0x7c]         
  01BA  or ax, word ptr es:[bx + 0x7e]          
  01BE  je 0x1df                                
  01C0  push word ptr es:[bx + 0x7e]            
  01C4  push word ptr es:[bx + 0x7c]            
  01C8  lcall 0, 0xffff                         ; operator_delete_far
  01CD  add sp, 4                               
  01D0  les bx, ptr [bp + 6]                    
  01D3  mov word ptr es:[bx + 0x7e], 0          
  01D9  mov word ptr es:[bx + 0x7c], 0          
L_01DF:
  01DF  les bx, ptr [bp + 6]                    
  01E2  mov ax, word ptr es:[bx + 0x80]         
  01E7  or ax, word ptr es:[bx + 0x82]          
  01EC  je 0x211                                
  01EE  push word ptr es:[bx + 0x82]            
  01F3  push word ptr es:[bx + 0x80]            
  01F8  lcall 0, 0xffff                         ; operator_delete_far
  01FD  add sp, 4                               
  0200  les bx, ptr [bp + 6]                    
  0203  mov word ptr es:[bx + 0x82], 0          
  020A  mov word ptr es:[bx + 0x80], 0          
L_0211:
  0211  les bx, ptr [bp + 6]                    
  0214  mov ax, word ptr es:[bx + 0x84]         
  0219  or ax, word ptr es:[bx + 0x86]          
  021E  je 0x243                                
  0220  push word ptr es:[bx + 0x86]            
  0225  push word ptr es:[bx + 0x84]            
  022A  lcall 0, 0xffff                         ; operator_delete_far
  022F  add sp, 4                               
  0232  les bx, ptr [bp + 6]                    
  0235  mov word ptr es:[bx + 0x86], 0          
  023C  mov word ptr es:[bx + 0x84], 0          
L_0243:
  0243  push 0                                  
  0245  push word ptr [bp + 8]                  
  0248  push word ptr [bp + 6]                  
  024B  lcall 0, 0xffff                         ; cMonth::Destroy
  0250  add sp, 6                               
  0253  test byte ptr [bp + 0xa], 1             
  0257  je 0x267                                
  0259  push word ptr [bp + 8]                  
  025C  push word ptr [bp + 6]                  
  025F  lcall 0, 0xffff                         ; operator_delete
  0264  add sp, 4                               
L_0267:
  0267  pop di                                  
  0268  pop si                                  
  0269  pop ds                                  
  026A  pop bp                                  
  026B  dec bp                                  
  026C  retf                                    

;--- cNov::vf7 (seg17:026D) ------------------------------
  026D  mov ax, ss                              
  026F  nop                                     
  0270  inc bp                                  
  0271  push bp                                 
  0272  mov bp, sp                              
  0274  push ds                                 
  0275  mov ds, ax                              
  0277  push si                                 
  0278  push di                                 
  0279  push word ptr [bp + 0xc]                
  027C  push word ptr [bp + 0xa]                
  027F  push word ptr [bp + 8]                  
  0282  push word ptr [bp + 6]                  
  0285  lcall 0, 0xffff                         ; cMonth::AttachArt
  028A  add sp, 8                               
  028D  les bx, ptr [bp + 6]                    
  0290  push word ptr es:[bx + 0x2e]            
  0294  push word ptr es:[bx + 0x2c]            
  0298  push 0x2af8                             
  029B  push word ptr es:[bx + 0x32]            
  029F  push word ptr es:[bx + 0x30]            
  02A3  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  02A8  add sp, 0xa                             
  02AB  les bx, ptr [bp + 6]                    
  02AE  push word ptr es:[bx + 0x3e]            
  02B2  push word ptr es:[bx + 0x3c]            
  02B6  push 0x2af8                             
  02B9  push word ptr es:[bx + 0x32]            
  02BD  push word ptr es:[bx + 0x30]            
  02C1  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  02C6  add sp, 0xa                             
  02C9  les bx, ptr [bp + 6]                    
  02CC  push word ptr es:[bx + 0x3a]            
  02D0  push word ptr es:[bx + 0x38]            
  02D4  push 0x2af8                             
  02D7  push word ptr es:[bx + 0x32]            
  02DB  push word ptr es:[bx + 0x30]            
  02DF  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  02E4  add sp, 0xa                             
  02E7  les bx, ptr [bp + 6]                    
  02EA  push word ptr es:[bx + 0x46]            
  02EE  push word ptr es:[bx + 0x44]            
  02F2  push 0x2afa                             
  02F5  push word ptr es:[bx + 0x32]            
  02F9  push word ptr es:[bx + 0x30]            
  02FD  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0302  add sp, 0xa                             
  0305  pop di                                  
  0306  pop si                                  
  0307  pop ds                                  
  0308  pop bp                                  
  0309  dec bp                                  
  030A  retf                                    

;--- sub_17_030B (seg17:030B) ------------------------------
  030B  db 0xff                                 
  030C  inc word ptr [bx + si]                  
  030E  add byte ptr [bx - 0x5e0], al           
  0312  inc word ptr [bx + si]                  
  0314  add byte ptr [bx + si], al              
  0316  add byte ptr [bx + si], al              
  0318  add bh, bh                              ; seg6:12BC
  031A  inc word ptr [bx + si]                  
  031C  add byte ptr [bx - 0x9e0], al           
  0320  inc word ptr [bx + si]                  
  0322  add byte ptr [bx + si], al              
  0324  add byte ptr [bx + si], al              
  0326  add bh, bh                              ; seg8:1B48
  0328  inc word ptr [bx + si]                  
  032A  add byte ptr [bx - 0xde0], al           
  032E  inc word ptr [bx + si]                  
  0330  add byte ptr [bx + si], al              
  0332  add byte ptr [bx + si], al              
  0334  add bh, bh                              ; seg8:1B5B
  0336  inc word ptr [bx + si]                  
  0338  add byte ptr [bx - 0x11e0], al          
  033C  inc word ptr [bx + si]                  
  033E  add byte ptr [bx + si], al              
  0340  add byte ptr [bx + si], al              
  0342  add bh, bh                              ; seg9:1A1A
  0344  inc word ptr [bx + si]                  
  0346  add byte ptr [bx - 0x15e0], al          
  034A  inc word ptr [bx + si]                  
  034C  add byte ptr [bx + si], al              
  034E  add byte ptr [bx + si], al              
  0350  add byte ptr [bx + si], al              
  0352  add byte ptr [bx + si], al              
  0354  add ah, cl                              
  0356  inc word ptr [bx + si]                  
  0358  add byte ptr [di], al                   
  035A  add byte ptr [bx + si], al              
  035C  add bh, bh                              
  035E  inc word ptr [0x500]                    
  0362  add byte ptr [bx + si], al              
  0364  add bh, bh                              ; seg17:030B
  0366  inc word ptr [bx + si]                  
  0368  add byte ptr [di], al                   
  036A  add byte ptr [bx + si], al              
  036C  add bh, bh                              
  036E  call word ptr [0x500]                   
  0372  add byte ptr [bx + si], al              
  0374  add bh, bh                              ; seg17:0319
  0376  inc word ptr [bx + si]                  
  0378  add byte ptr [di], al                   
  037A  add byte ptr [bx + si], al              
  037C  add bh, bh                              
  037E  jmp word ptr [0x500]                    
  0382  add byte ptr [bx + si], al              
  0384  add bh, bh                              ; seg17:0327
  0386  inc word ptr [bx + si]                  
  0388  add byte ptr [di], al                   
  038A  add byte ptr [bx + si], al              
  038C  add bh, bh                              
  038E  push word ptr [0x500]                   
  0392  add byte ptr [bx + si], al              
  0394  add bh, bh                              ; seg17:0335
  0396  inc word ptr [bx + si]                  
  0398  add byte ptr [di], al                   
  039A  add byte ptr [bx + si], al              
  039C  add bh, bh                              
  039E  inc word ptr [bp]                       
  03A1  add ax, 0                               
  03A4  add bh, bh                              ; seg17:0343
  03A6  dec word ptr [si - 0x6f30]              
  03AA  inc bp                                  
  03AB  push bp                                 
  03AC  mov bp, sp                              
  03AE  push ds                                 
  03AF  mov ds, ax                              
  03B1  sub sp, 0x56                            ; " - Copyright 1994 Borland Intl."
  03B4  push si                                 
  03B5  push di                                 
  03B6  mov ax, 0xffff                          ; SEG cNov::vf0
  03B9  mov bx, 0xffff                          ; seg17:0351
  03BC  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  03C1  mov word ptr [bp - 0x36], 0             
  03C6  mov word ptr [bp - 0x38], 0             
  03CB  push ss                                 
  03CC  lea ax, [bp - 0x58]                     ; " Copyright 1994 Borland Intl."
  03CF  push ax                                 
  03D0  lcall 0, 0xffff                         ; PushErrorFrame
  03D5  add sp, 4                               
  03D8  push ss                                 
  03D9  lea ax, [bp - 0x56]                     ; " - Copyright 1994 Borland Intl."
  03DC  push ax                                 
  03DD  lcall 0, 0xffff                         ; rtl_setjmp
  03E2  or ax, ax                               
  03E4  je 0x3e9                                
  03E6  jmp 0x82e                               
L_03E9:
  03E9  push word ptr [bp + 0xc]                
  03EC  push word ptr [bp + 0xa]                
  03EF  lcall 0, 0xffff                         ; cArtEvent::Kind
  03F4  add sp, 4                               
  03F7  mov word ptr [bp - 0x3a], ax            
  03FA  mov cx, 5                               
  03FD  mov bx, 0x92f                           
L_0400:
  0400  mov ax, word ptr cs:[bx]                
  0403  cmp ax, word ptr [bp - 0x3a]            
  0406  je 0x410                                
  0408  add bx, 2                               
  040B  loop 0x400                              
  040D  jmp 0x810                               
L_0410:
  0410  jmp word ptr cs:[bx + 0xa]              
  0414  push 0x1c                               
  0416  lcall 0, 0xffff                         ; operator_new
  041B  pop cx                                  
  041C  mov word ptr [bp - 4], dx               
  041F  mov word ptr [bp - 6], ax               
  0422  or ax, dx                               
  0424  je 0x475                                
  0426  mov word ptr [bp - 0x28], 0xe           
  042B  les bx, ptr [bp - 6]                    
  042E  mov word ptr es:[bx + 2], 0x82c9        
  0434  add word ptr ss:[0x10], 1               
  043A  adc word ptr ss:[0x12], 0               
  0440  mov word ptr es:[bx + 2], 0x853a        
  0446  add word ptr ss:[0x10], 1               
  044C  adc word ptr ss:[0x12], 0               
  0452  mov word ptr es:[bx + 2], 0x84f6        
  0458  add word ptr ss:[0x10], 1               
  045E  adc word ptr ss:[0x12], 0               
  0464  sub word ptr ss:[0x10], 3               
  046A  sbb word ptr ss:[0x12], 0               
  0470  mov word ptr [bp - 0x28], 6             
L_0475:
  0475  mov dx, word ptr [bp - 4]               
  0478  mov ax, word ptr [bp - 6]               
  047B  push dx                                 
  047C  push ax                                 
  047D  lcall 0, 0xffff                         ; ConstructObject
  0482  add sp, 4                               
  0485  les bx, ptr [bp + 6]                    
  0488  mov word ptr es:[bx + 0x86], dx         
  048D  mov word ptr es:[bx + 0x84], ax         
  0492  push word ptr [bp + 0xc]                
  0495  push word ptr [bp + 0xa]                
  0498  push word ptr es:[bx + 0x32]            
  049C  push word ptr es:[bx + 0x30]            
  04A0  push word ptr [bp + 8]                  
  04A3  push bx                                 
  04A4  push word ptr es:[bx + 0x86]            
  04A9  push word ptr es:[bx + 0x84]            
  04AE  lcall 0, 0xffff                         ; cGraphic::Attach
  04B3  add sp, 0x10                            
  04B6  push 1                                  
  04B8  push 0x2afb                             
  04BB  les bx, ptr [bp + 6]                    
  04BE  push word ptr es:[bx + 0x86]            
  04C3  push word ptr es:[bx + 0x84]            
  04C8  les bx, ptr es:[bx + 0x84]              
  04CD  mov bx, word ptr es:[bx + 2]            
  04D1  lcall [bx + 0xc]                        
  04D4  add sp, 8                               
  04D7  jmp 0x826                               
  04DA  push 0x38                               
  04DC  lcall 0, 0xffff                         ; operator_new
  04E1  pop cx                                  
  04E2  mov word ptr [bp - 8], dx               
  04E5  mov word ptr [bp - 0xa], ax             
  04E8  or ax, dx                               
  04EA  je 0x53b                                
  04EC  mov word ptr [bp - 0x28], 0x1e          
  04F1  les bx, ptr [bp - 0xa]                  
  04F4  mov word ptr es:[bx + 2], 0x82c9        
  04FA  add word ptr ss:[0x10], 1               
  0500  adc word ptr ss:[0x12], 0               
  0506  mov word ptr es:[bx + 2], 0x853a        
  050C  add word ptr ss:[0x10], 1               
  0512  adc word ptr ss:[0x12], 0               
  0518  mov word ptr es:[bx + 2], 0x854e        
  051E  add word ptr ss:[0x10], 1               
  0524  adc word ptr ss:[0x12], 0               
  052A  sub word ptr ss:[0x10], 3               
  0530  sbb word ptr ss:[0x12], 0               
  0536  mov word ptr [bp - 0x28], 0x16          
L_053B:
  053B  mov dx, word ptr [bp - 8]               
  053E  mov ax, word ptr [bp - 0xa]             
  0541  push dx                                 
  0542  push ax                                 
  0543  lcall 0, 0xffff                         ; ConstructObject
  0548  add sp, 4                               
  054B  les bx, ptr [bp + 6]                    
  054E  mov word ptr es:[bx + 0x76], dx         
  0552  mov word ptr es:[bx + 0x74], ax         
  0556  push word ptr [bp + 0xc]                
  0559  push word ptr [bp + 0xa]                
  055C  push word ptr es:[bx + 0x32]            
  0560  push word ptr es:[bx + 0x30]            
  0564  push word ptr [bp + 8]                  
  0567  push bx                                 
  0568  push word ptr es:[bx + 0x76]            
  056C  push word ptr es:[bx + 0x74]            
  0570  lcall 0, 0xffff                         ; cGraphic::Attach
  0575  add sp, 0x10                            
  0578  push 3                                  
  057A  push 5                                  
  057C  push word ptr [bp + 0x10]               
  057F  push word ptr [bp + 0xe]                
  0582  push 0x2af9                             
  0585  les bx, ptr [bp + 6]                    
  0588  push word ptr es:[bx + 0x76]            
  058C  push word ptr es:[bx + 0x74]            
  0590  jmp 0x65b                               
  0593  push 0x38                               
  0595  lcall 0, 0xffff                         ; operator_new
  059A  pop cx                                  
  059B  mov word ptr [bp - 0xc], dx             
  059E  mov word ptr [bp - 0xe], ax             
  05A1  or ax, dx                               
  05A3  je 0x606                                
  05A5  mov word ptr [bp - 0x28], 0x2e          
  05AA  les bx, ptr [bp - 0xe]                  
  05AD  mov word ptr es:[bx + 2], 0x82c9        
  05B3  add word ptr ss:[0x10], 1               
  05B9  adc word ptr ss:[0x12], 0               
  05BF  mov word ptr es:[bx + 2], 0x853a        
  05C5  add word ptr ss:[0x10], 1               
  05CB  adc word ptr ss:[0x12], 0               
  05D1  mov word ptr es:[bx + 2], 0x854e        
  05D7  add word ptr ss:[0x10], 1               
  05DD  adc word ptr ss:[0x12], 0               
  05E3  mov word ptr es:[bx + 2], 0x8656        
  05E9  add word ptr ss:[0x10], 1               
  05EF  adc word ptr ss:[0x12], 0               
  05F5  sub word ptr ss:[0x10], 4               
  05FB  sbb word ptr ss:[0x12], 0               
  0601  mov word ptr [bp - 0x28], 0x26          
L_0606:
  0606  mov dx, word ptr [bp - 0xc]             
  0609  mov ax, word ptr [bp - 0xe]             
  060C  push dx                                 
  060D  push ax                                 
  060E  lcall 0, 0xffff                         ; ConstructObject
  0613  add sp, 4                               
  0616  les bx, ptr [bp + 6]                    
  0619  mov word ptr es:[bx + 0x7a], dx         
  061D  mov word ptr es:[bx + 0x78], ax         
  0621  push word ptr [bp + 0xc]                
  0624  push word ptr [bp + 0xa]                
  0627  push word ptr es:[bx + 0x32]            
  062B  push word ptr es:[bx + 0x30]            
  062F  push word ptr [bp + 8]                  
  0632  push bx                                 
  0633  push word ptr es:[bx + 0x7a]            
  0637  push word ptr es:[bx + 0x78]            
  063B  lcall 0, 0xffff                         ; cGraphic::Attach
  0640  add sp, 0x10                            
  0643  push 3                                  
  0645  push 3                                  
  0647  push word ptr [bp + 0x10]               
  064A  push word ptr [bp + 0xe]                
  064D  push 0x9e                               
  0650  les bx, ptr [bp + 6]                    
  0653  push word ptr es:[bx + 0x7a]            
  0657  push word ptr es:[bx + 0x78]            
L_065B:
  065B  lcall 0, 0xffff                         ; cTDiss::Spawn
  0660  add sp, 0xe                             
  0663  jmp 0x729                               
  0666  push 0x32                               
  0668  lcall 0, 0xffff                         ; operator_new
  066D  pop cx                                  
  066E  mov word ptr [bp - 0x10], dx            
  0671  mov word ptr [bp - 0x12], ax            
  0674  or ax, dx                               
  0676  je 0x6c7                                
  0678  mov word ptr [bp - 0x28], 0x3e          
  067D  les bx, ptr [bp - 0x12]                 
  0680  mov word ptr es:[bx + 2], 0x82c9        
  0686  add word ptr ss:[0x10], 1               
  068C  adc word ptr ss:[0x12], 0               
  0692  mov word ptr es:[bx + 2], 0x853a        
  0698  add word ptr ss:[0x10], 1               
  069E  adc word ptr ss:[0x12], 0               
  06A4  mov word ptr es:[bx + 2], 0x8602        
  06AA  add word ptr ss:[0x10], 1               
  06B0  adc word ptr ss:[0x12], 0               
  06B6  sub word ptr ss:[0x10], 3               
  06BC  sbb word ptr ss:[0x12], 0               
  06C2  mov word ptr [bp - 0x28], 0x36          
L_06C7:
  06C7  mov dx, word ptr [bp - 0x10]            
  06CA  mov ax, word ptr [bp - 0x12]            
  06CD  push dx                                 
  06CE  push ax                                 
  06CF  lcall 0, 0xffff                         ; ConstructObject
  06D4  add sp, 4                               
  06D7  mov word ptr [bp - 0x36], dx            
  06DA  mov word ptr [bp - 0x38], ax            
  06DD  push word ptr [bp + 0xc]                
  06E0  push word ptr [bp + 0xa]                
  06E3  les bx, ptr [bp + 6]                    
  06E6  push word ptr es:[bx + 0x32]            
  06EA  push word ptr es:[bx + 0x30]            
  06EE  push word ptr [bp + 8]                  
  06F1  push bx                                 
  06F2  push dx                                 
  06F3  push ax                                 
  06F4  lcall 0, 0xffff                         ; cGraphic::Attach
  06F9  add sp, 0x10                            
  06FC  push word ptr [bp + 0x10]               
  06FF  push word ptr [bp + 0xe]                
  0702  push word ptr [bp - 0x36]               
  0705  push word ptr [bp - 0x38]               
  0708  lcall 0, 0xffff                         ; cCloud::Load
  070D  add sp, 8                               
  0710  push word ptr [bp - 0x36]               
  0713  push word ptr [bp - 0x38]               
  0716  les bx, ptr [bp + 6]                    
  0719  push word ptr es:[bx + 0x7e]            
  071D  push word ptr es:[bx + 0x7c]            
  0721  lcall 0, 0xffff                         ; cList::Append
  0726  add sp, 8                               
L_0729:
  0729  push word ptr [bp + 8]                  
  072C  push word ptr [bp + 6]                  
  072F  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0734  add sp, 4                               
  0737  jmp 0x826                               
  073A  push 0x40                               
  073C  lcall 0, 0xffff                         ; operator_new
  0741  pop cx                                  
  0742  mov word ptr [bp - 0x14], dx            
  0745  mov word ptr [bp - 0x16], ax            
  0748  or ax, dx                               
  074A  je 0x7ad                                
  074C  mov word ptr [bp - 0x28], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  0751  les bx, ptr [bp - 0x16]                 
  0754  mov word ptr es:[bx + 2], 0x82c9        
  075A  add word ptr ss:[0x10], 1               
  0760  adc word ptr ss:[0x12], 0               
  0766  mov word ptr es:[bx + 2], 0x853a        
  076C  add word ptr ss:[0x10], 1               
  0772  adc word ptr ss:[0x12], 0               
  0778  mov word ptr es:[bx + 2], 0x8616        
  077E  add word ptr ss:[0x10], 1               
  0784  adc word ptr ss:[0x12], 0               
  078A  mov word ptr es:[bx + 2], 0x86be        
  0790  add word ptr ss:[0x10], 1               
  0796  adc word ptr ss:[0x12], 0               
  079C  sub word ptr ss:[0x10], 4               
  07A2  sbb word ptr ss:[0x12], 0               
  07A8  mov word ptr [bp - 0x28], 0x46          
L_07AD:
  07AD  mov dx, word ptr [bp - 0x14]            
  07B0  mov ax, word ptr [bp - 0x16]            
  07B3  push dx                                 
  07B4  push ax                                 
  07B5  lcall 0, 0xffff                         ; ConstructObject
  07BA  add sp, 4                               
  07BD  les bx, ptr [bp + 6]                    
  07C0  mov word ptr es:[bx + 0x82], dx         
  07C5  mov word ptr es:[bx + 0x80], ax         
  07CA  push word ptr [bp + 0xc]                
  07CD  push word ptr [bp + 0xa]                
  07D0  push word ptr es:[bx + 0x32]            
  07D4  push word ptr es:[bx + 0x30]            
  07D8  push word ptr [bp + 8]                  
  07DB  push bx                                 
  07DC  push word ptr es:[bx + 0x82]            
  07E1  push word ptr es:[bx + 0x80]            
  07E6  lcall 0, 0xffff                         ; cGraphic::Attach
  07EB  add sp, 0x10                            
  07EE  push 0xb0                               
  07F1  push 0x2b8e                             
  07F4  push 8                                  
  07F6  push 0x2b8e                             
  07F9  les bx, ptr [bp + 6]                    
  07FC  push word ptr es:[bx + 0x82]            
  0801  push word ptr es:[bx + 0x80]            
  0806  lcall 0, 0xffff                         ; cSStar::Spawn
  080B  add sp, 0xc                             
  080E  jmp 0x826                               
L_0810:
  0810  mov ax, word ptr [bp + 0xa]             
  0813  or ax, word ptr [bp + 0xc]              
  0816  je 0x826                                
  0818  push word ptr [bp + 0xc]                
  081B  push word ptr [bp + 0xa]                
  081E  lcall 0, 0xffff                         ; operator_delete_far
  0823  add sp, 4                               
L_0826:
  0826  lcall 0, 0xffff                         ; PopErrorFrame
  082B  jmp 0x91f                               
L_082E:
  082E  mov ax, word ptr [bp - 0x38]            
  0831  or ax, word ptr [bp - 0x36]             
  0834  je 0x844                                
  0836  push word ptr [bp - 0x36]               
  0839  push word ptr [bp - 0x38]               
  083C  lcall 0, 0xffff                         ; operator_delete_far
  0841  add sp, 4                               
L_0844:
  0844  les bx, ptr [bp + 6]                    
  0847  mov ax, word ptr es:[bx + 0x74]         
  084B  or ax, word ptr es:[bx + 0x76]          
  084F  je 0x870                                
  0851  push word ptr es:[bx + 0x76]            
  0855  push word ptr es:[bx + 0x74]            
  0859  lcall 0, 0xffff                         ; operator_delete_far
  085E  add sp, 4                               
  0861  les bx, ptr [bp + 6]                    
  0864  mov word ptr es:[bx + 0x76], 0          
  086A  mov word ptr es:[bx + 0x74], 0          
L_0870:
  0870  les bx, ptr [bp + 6]                    
  0873  mov ax, word ptr es:[bx + 0x78]         
  0877  or ax, word ptr es:[bx + 0x7a]          
  087B  je 0x89c                                
  087D  push word ptr es:[bx + 0x7a]            
  0881  push word ptr es:[bx + 0x78]            
  0885  lcall 0, 0xffff                         ; operator_delete_far
  088A  add sp, 4                               
  088D  les bx, ptr [bp + 6]                    
  0890  mov word ptr es:[bx + 0x7a], 0          
  0896  mov word ptr es:[bx + 0x78], 0          
L_089C:
  089C  les bx, ptr [bp + 6]                    
  089F  mov ax, word ptr es:[bx + 0x80]         
  08A4  or ax, word ptr es:[bx + 0x82]          
  08A9  je 0x8ce                                
  08AB  push word ptr es:[bx + 0x82]            
  08B0  push word ptr es:[bx + 0x80]            
  08B5  lcall 0, 0xffff                         ; operator_delete_far
  08BA  add sp, 4                               
  08BD  les bx, ptr [bp + 6]                    
  08C0  mov word ptr es:[bx + 0x82], 0          
  08C7  mov word ptr es:[bx + 0x80], 0          
L_08CE:
  08CE  les bx, ptr [bp + 6]                    
  08D1  mov ax, word ptr es:[bx + 0x84]         
  08D6  or ax, word ptr es:[bx + 0x86]          
  08DB  je 0x900                                
  08DD  push word ptr es:[bx + 0x86]            
  08E2  push word ptr es:[bx + 0x84]            
  08E7  lcall 0, 0xffff                         ; operator_delete_far
  08EC  add sp, 4                               
  08EF  les bx, ptr [bp + 6]                    
  08F2  mov word ptr es:[bx + 0x86], 0          
  08F9  mov word ptr es:[bx + 0x84], 0          
L_0900:
  0900  cmp byte ptr [bp - 0x57], 0             ; "- Copyright 1994 Borland Intl."
  0904  je 0x91f                                
  0906  lcall 0, 0xffff                         ; PopErrorFrame
  090B  push word ptr [0x9860]                  
  090F  push word ptr [0x985e]                  
  0913  push word ptr [0x985c]                  
  0917  lcall 0, 0xffff                         ; rtl_throw_helper
  091C  add sp, 6                               
L_091F:
  091F  mov ax, word ptr [bp - 0x34]            
  0922  mov word ptr ss:[0x14], ax              
  0926  pop di                                  
  0927  pop si                                  
  0928  lea sp, [bp - 2]                        
  092B  pop ds                                  
  092C  pop bp                                  
  092D  dec bp                                  
  092E  retf                                    
  092F  add al, 0                               
  0931  or ax, word ptr [bx + si]               
  0933  adc ax, word ptr [bx + si]              
  0935  push ds                                 
  0936  add byte ptr [bx], bl                   
  0938  add dl, bl                              
  093A  add al, 0x66                            ; "4 Borland Intl."
  093C  push es                                 
  093D  cmp al, byte ptr [bx]                   
  093F  adc al, 4                               
  0941  xchg bx, ax                             
  0942  add ax, 0xd08c                          
  0945  nop                                     
  0946  inc bp                                  
  0947  push bp                                 
  0948  mov bp, sp                              
  094A  push ds                                 
  094B  mov ds, ax                              
  094D  sub sp, 4                               
  0950  push si                                 
  0951  push di                                 
  0952  les bx, ptr [bp + 6]                    
  0955  mov ax, word ptr es:[bx + 0x84]         
  095A  or ax, word ptr es:[bx + 0x86]          
  095F  je 0x97a                                
  0961  push word ptr es:[bx + 0x86]            
  0966  push word ptr es:[bx + 0x84]            
  096B  les bx, ptr es:[bx + 0x84]              
  0970  mov bx, word ptr es:[bx + 2]            
  0974  lcall [bx + 0x10]                       
  0977  add sp, 4                               
L_097A:
  097A  les bx, ptr [bp + 6]                    
  097D  mov ax, word ptr es:[bx + 0x74]         
  0981  or ax, word ptr es:[bx + 0x76]          
  0985  je 0x995                                
  0987  push word ptr es:[bx + 0x76]            
  098B  push word ptr es:[bx + 0x74]            
  098F  les bx, ptr es:[bx + 0x74]              
  0993  jmp 0x9ae                               
L_0995:
  0995  les bx, ptr [bp + 6]                    
  0998  mov ax, word ptr es:[bx + 0x78]         
  099C  or ax, word ptr es:[bx + 0x7a]          
  09A0  je 0x9b8                                
  09A2  push word ptr es:[bx + 0x7a]            
  09A6  push word ptr es:[bx + 0x78]            
  09AA  les bx, ptr es:[bx + 0x78]              
L_09AE:
  09AE  mov bx, word ptr es:[bx + 2]            
  09B2  lcall [bx + 0x10]                       
  09B5  add sp, 4                               
L_09B8:
  09B8  les bx, ptr [bp + 6]                    
  09BB  push word ptr es:[bx + 0x7e]            
  09BF  push word ptr es:[bx + 0x7c]            
  09C3  lcall 0, 0xffff                         ; cList::Count
  09C8  add sp, 4                               
  09CB  mov word ptr [bp - 4], ax               
  09CE  mov word ptr [bp - 6], 0                
  09D3  jmp 0x9fe                               
L_09D5:
  09D5  push word ptr [bp - 6]                  
  09D8  les bx, ptr [bp + 6]                    
  09DB  push word ptr es:[bx + 0x7e]            
  09DF  push word ptr es:[bx + 0x7c]            
  09E3  les bx, ptr es:[bx + 0x7c]              
  09E7  mov bx, word ptr es:[bx + 2]            
  09EB  lcall [bx + 0xc]                        
  09EE  add sp, 6                               
  09F1  push dx                                 
  09F2  push ax                                 
  09F3  lcall 0, 0xffff                         ; cCloud::Draw
  09F8  add sp, 4                               
  09FB  inc word ptr [bp - 6]                   
L_09FE:
  09FE  mov ax, word ptr [bp - 6]               
  0A01  cmp ax, word ptr [bp - 4]               
  0A04  jl 0x9d5                                
  0A06  les bx, ptr [bp + 6]                    
  0A09  mov ax, word ptr es:[bx + 0x80]         
  0A0E  or ax, word ptr es:[bx + 0x82]          
  0A13  je 0xa2e                                
  0A15  push word ptr es:[bx + 0x82]            
  0A1A  push word ptr es:[bx + 0x80]            
  0A1F  les bx, ptr es:[bx + 0x80]              
  0A24  mov bx, word ptr es:[bx + 2]            
  0A28  lcall [bx + 0x1c]                       
  0A2B  add sp, 4                               
L_0A2E:
  0A2E  les bx, ptr [bp + 6]                    
  0A31  mov ax, word ptr es:[bx + 0x74]         
  0A35  or ax, word ptr es:[bx + 0x76]          
  0A39  je 0xa49                                
  0A3B  push word ptr es:[bx + 0x76]            
  0A3F  push word ptr es:[bx + 0x74]            
  0A43  les bx, ptr es:[bx + 0x74]              
  0A47  jmp 0xa62                               
L_0A49:
  0A49  les bx, ptr [bp + 6]                    
  0A4C  mov ax, word ptr es:[bx + 0x78]         
  0A50  or ax, word ptr es:[bx + 0x7a]          
  0A54  je 0xa6c                                
  0A56  push word ptr es:[bx + 0x7a]            
  0A5A  push word ptr es:[bx + 0x78]            
  0A5E  les bx, ptr es:[bx + 0x78]              
L_0A62:
  0A62  mov bx, word ptr es:[bx + 2]            
  0A66  lcall [bx + 0x14]                       
  0A69  add sp, 4                               
L_0A6C:
  0A6C  pop di                                  
  0A6D  pop si                                  
  0A6E  pop cx                                  
  0A6F  pop cx                                  
  0A70  pop ds                                  
  0A71  pop bp                                  
  0A72  dec bp                                  
  0A73  retf                                    

;--- cNov::vf9 (seg17:0A74) ------------------------------
  0A74  mov ax, ss                              
  0A76  nop                                     
  0A77  inc bp                                  
  0A78  push bp                                 
  0A79  mov bp, sp                              
  0A7B  push ds                                 
  0A7C  mov ds, ax                              
  0A7E  push si                                 
  0A7F  push di                                 
  0A80  les bx, ptr [bp + 6]                    
  0A83  mov ax, word ptr es:[bx + 0x74]         
  0A87  or ax, word ptr es:[bx + 0x76]          
  0A8B  je 0xaac                                
  0A8D  push word ptr es:[bx + 0x76]            
  0A91  push word ptr es:[bx + 0x74]            
  0A95  lcall 0, 0xffff                         ; operator_delete_far
  0A9A  add sp, 4                               
  0A9D  les bx, ptr [bp + 6]                    
  0AA0  mov word ptr es:[bx + 0x76], 0          
  0AA6  mov word ptr es:[bx + 0x74], 0          
L_0AAC:
  0AAC  les bx, ptr [bp + 6]                    
  0AAF  mov ax, word ptr es:[bx + 0x78]         
  0AB3  or ax, word ptr es:[bx + 0x7a]          
  0AB7  je 0xad8                                
  0AB9  push word ptr es:[bx + 0x7a]            
  0ABD  push word ptr es:[bx + 0x78]            
  0AC1  lcall 0, 0xffff                         ; operator_delete_far
  0AC6  add sp, 4                               
  0AC9  les bx, ptr [bp + 6]                    
  0ACC  mov word ptr es:[bx + 0x7a], 0          
  0AD2  mov word ptr es:[bx + 0x78], 0          
L_0AD8:
  0AD8  les bx, ptr [bp + 6]                    
  0ADB  push word ptr es:[bx + 0x7e]            
  0ADF  push word ptr es:[bx + 0x7c]            
  0AE3  lcall 0, 0xffff                         ; cList::Clear
  0AE8  add sp, 4                               
  0AEB  les bx, ptr [bp + 6]                    
  0AEE  mov ax, word ptr es:[bx + 0x80]         
  0AF3  or ax, word ptr es:[bx + 0x82]          
  0AF8  je 0xb1d                                
  0AFA  push word ptr es:[bx + 0x82]            
  0AFF  push word ptr es:[bx + 0x80]            
  0B04  lcall 0, 0xffff                         ; operator_delete_far
  0B09  add sp, 4                               
  0B0C  les bx, ptr [bp + 6]                    
  0B0F  mov word ptr es:[bx + 0x82], 0          
  0B16  mov word ptr es:[bx + 0x80], 0          
L_0B1D:
  0B1D  les bx, ptr [bp + 6]                    
  0B20  mov ax, word ptr es:[bx + 0x84]         
  0B25  or ax, word ptr es:[bx + 0x86]          
  0B2A  je 0xb4f                                
  0B2C  push word ptr es:[bx + 0x86]            
  0B31  push word ptr es:[bx + 0x84]            
  0B36  lcall 0, 0xffff                         ; operator_delete_far
  0B3B  add sp, 4                               
  0B3E  les bx, ptr [bp + 6]                    
  0B41  mov word ptr es:[bx + 0x86], 0          
  0B48  mov word ptr es:[bx + 0x84], 0          
L_0B4F:
  0B4F  push word ptr [bp + 8]                  
  0B52  push word ptr [bp + 6]                  
  0B55  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0B5A  add sp, 4                               
  0B5D  pop di                                  
  0B5E  pop si                                  
  0B5F  pop ds                                  
  0B60  pop bp                                  
  0B61  dec bp                                  
  0B62  retf                                    

;--- cNov::vf10 (seg17:0B63) ------------------------------
  0B63  mov ax, ss                              
  0B65  nop                                     
  0B66  inc bp                                  
  0B67  push bp                                 
  0B68  mov bp, sp                              
  0B6A  push ds                                 
  0B6B  mov ds, ax                              
  0B6D  sub sp, 4                               
  0B70  push si                                 
  0B71  push di                                 
  0B72  les bx, ptr [bp + 6]                    
  0B75  mov ax, word ptr es:[bx + 0x84]         
  0B7A  or ax, word ptr es:[bx + 0x86]          
  0B7F  je 0xbcf                                
  0B81  push word ptr [bp + 0xc]                
  0B84  push word ptr [bp + 0xa]                
  0B87  push word ptr es:[bx + 0x86]            
  0B8C  push word ptr es:[bx + 0x84]            
  0B91  lcall 0, 0xffff                         ; cTOver::Update
  0B96  add sp, 8                               
  0B99  or ax, ax                               
  0B9B  jne 0xbcf                               
  0B9D  les bx, ptr [bp + 6]                    
  0BA0  mov ax, word ptr es:[bx + 0x84]         
  0BA5  or ax, word ptr es:[bx + 0x86]          
  0BAA  je 0xbcf                                
  0BAC  push word ptr es:[bx + 0x86]            
  0BB1  push word ptr es:[bx + 0x84]            
  0BB6  lcall 0, 0xffff                         ; operator_delete_far
  0BBB  add sp, 4                               
  0BBE  les bx, ptr [bp + 6]                    
  0BC1  mov word ptr es:[bx + 0x86], 0          
  0BC8  mov word ptr es:[bx + 0x84], 0          
L_0BCF:
  0BCF  les bx, ptr [bp + 6]                    
  0BD2  mov ax, word ptr es:[bx + 0x74]         
  0BD6  or ax, word ptr es:[bx + 0x76]          
  0BDA  je 0xc27                                
  0BDC  push word ptr [bp + 0xc]                
  0BDF  push word ptr [bp + 0xa]                
  0BE2  push word ptr es:[bx + 0x76]            
  0BE6  push word ptr es:[bx + 0x74]            
  0BEA  lcall 0, 0xffff                         ; cTDiss::Update
  0BEF  add sp, 8                               
  0BF2  or ax, ax                               
  0BF4  je 0xbf9                                
  0BF6  jmp 0xc88                               
L_0BF9:
  0BF9  les bx, ptr [bp + 6]                    
  0BFC  mov ax, word ptr es:[bx + 0x74]         
  0C00  or ax, word ptr es:[bx + 0x76]          
  0C04  je 0xc7a                                
  0C06  push word ptr es:[bx + 0x76]            
  0C0A  push word ptr es:[bx + 0x74]            
  0C0E  lcall 0, 0xffff                         ; operator_delete_far
  0C13  add sp, 4                               
  0C16  les bx, ptr [bp + 6]                    
  0C19  mov word ptr es:[bx + 0x76], 0          
  0C1F  mov word ptr es:[bx + 0x74], 0          
  0C25  jmp 0xc7a                               
L_0C27:
  0C27  les bx, ptr [bp + 6]                    
  0C2A  mov ax, word ptr es:[bx + 0x78]         
  0C2E  or ax, word ptr es:[bx + 0x7a]          
  0C32  je 0xc88                                
  0C34  push word ptr [bp + 0xc]                
  0C37  push word ptr [bp + 0xa]                
  0C3A  push word ptr es:[bx + 0x7a]            
  0C3E  push word ptr es:[bx + 0x78]            
  0C42  lcall 0, 0xffff                         ; cTDiss::Update
  0C47  add sp, 8                               
  0C4A  or ax, ax                               
  0C4C  jne 0xc88                               
  0C4E  les bx, ptr [bp + 6]                    
  0C51  mov ax, word ptr es:[bx + 0x78]         
  0C55  or ax, word ptr es:[bx + 0x7a]          
  0C59  je 0xc7a                                
  0C5B  push word ptr es:[bx + 0x7a]            
  0C5F  push word ptr es:[bx + 0x78]            
  0C63  lcall 0, 0xffff                         ; operator_delete_far
  0C68  add sp, 4                               
  0C6B  les bx, ptr [bp + 6]                    
  0C6E  mov word ptr es:[bx + 0x7a], 0          
  0C74  mov word ptr es:[bx + 0x78], 0          
L_0C7A:
  0C7A  push word ptr [bp + 8]                  
  0C7D  push word ptr [bp + 6]                  
  0C80  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0C85  add sp, 4                               
L_0C88:
  0C88  les bx, ptr [bp + 6]                    
  0C8B  mov ax, word ptr es:[bx + 0x80]         
  0C90  or ax, word ptr es:[bx + 0x82]          
  0C95  je 0xcec                                
  0C97  push word ptr [bp + 0xc]                
  0C9A  push word ptr [bp + 0xa]                
  0C9D  push word ptr es:[bx + 0x82]            
  0CA2  push word ptr es:[bx + 0x80]            
  0CA7  les bx, ptr es:[bx + 0x80]              
  0CAC  mov bx, word ptr es:[bx + 2]            
  0CB0  lcall [bx + 0x18]                       
  0CB3  add sp, 8                               
  0CB6  or ax, ax                               
  0CB8  jne 0xcec                               
  0CBA  les bx, ptr [bp + 6]                    
  0CBD  mov ax, word ptr es:[bx + 0x80]         
  0CC2  or ax, word ptr es:[bx + 0x82]          
  0CC7  je 0xcec                                
  0CC9  push word ptr es:[bx + 0x82]            
  0CCE  push word ptr es:[bx + 0x80]            
  0CD3  lcall 0, 0xffff                         ; operator_delete_far
  0CD8  add sp, 4                               
  0CDB  les bx, ptr [bp + 6]                    
  0CDE  mov word ptr es:[bx + 0x82], 0          
  0CE5  mov word ptr es:[bx + 0x80], 0          
L_0CEC:
  0CEC  les bx, ptr [bp + 6]                    
  0CEF  push word ptr es:[bx + 0x7e]            
  0CF3  push word ptr es:[bx + 0x7c]            
  0CF7  lcall 0, 0xffff                         ; cList::Count
  0CFC  add sp, 4                               
  0CFF  mov word ptr [bp - 6], ax               
  0D02  mov word ptr [bp - 4], 0                
  0D07  jmp 0xd58                               
L_0D09:
  0D09  push word ptr [bp + 0xc]                
  0D0C  push word ptr [bp + 0xa]                
  0D0F  push word ptr [bp - 4]                  
  0D12  les bx, ptr [bp + 6]                    
  0D15  push word ptr es:[bx + 0x7e]            
  0D19  push word ptr es:[bx + 0x7c]            
  0D1D  les bx, ptr es:[bx + 0x7c]              
  0D21  mov bx, word ptr es:[bx + 2]            
  0D25  lcall [bx + 0xc]                        
  0D28  add sp, 6                               
  0D2B  push dx                                 
  0D2C  push ax                                 
  0D2D  lcall 0, 0xffff                         ; cCloud::Tick
  0D32  add sp, 8                               
  0D35  or ax, ax                               
  0D37  jne 0xd55                               
  0D39  push word ptr [bp - 4]                  
  0D3C  les bx, ptr [bp + 6]                    
  0D3F  push word ptr es:[bx + 0x7e]            
  0D43  push word ptr es:[bx + 0x7c]            
  0D47  lcall 0, 0xffff                         ; cList::RemoveAt
  0D4C  add sp, 6                               
  0D4F  dec word ptr [bp - 4]                   
  0D52  dec word ptr [bp - 6]                   
L_0D55:
  0D55  inc word ptr [bp - 4]                   
L_0D58:
  0D58  mov ax, word ptr [bp - 4]               
  0D5B  cmp ax, word ptr [bp - 6]               
  0D5E  jl 0xd09                                
  0D60  pop di                                  
  0D61  pop si                                  
  0D62  pop cx                                  
  0D63  pop cx                                  
  0D64  pop ds                                  
  0D65  pop bp                                  
  0D66  dec bp                                  
  0D67  retf                                    

;--- ConstructObject (seg17:0D68) ------------------------------
  0D68  mov ax, ss                              
  0D6A  nop                                     
  0D6B  inc bp                                  
  0D6C  push bp                                 
  0D6D  mov bp, sp                              
  0D6F  push ds                                 
  0D70  mov ds, ax                              
  0D72  sub sp, 0x1e                            
  0D75  push si                                 
  0D76  push di                                 
  0D77  push ss                                 
  0D78  lea ax, [bp - 0x20]                     
  0D7B  push ax                                 
  0D7C  lcall 0, 0xffff                         ; PushErrorFrame
  0D81  add sp, 4                               
  0D84  push ss                                 
  0D85  lea ax, [bp - 0x1e]                     
  0D88  push ax                                 
  0D89  lcall 0, 0xffff                         ; rtl_setjmp
  0D8E  or ax, ax                               
  0D90  jne 0xdcc                               
  0D92  push word ptr [bp + 8]                  
  0D95  push word ptr [bp + 6]                  
  0D98  lcall 0, 0xffff                         ; CheckAlloc
  0D9D  add sp, 4                               
  0DA0  push word ptr [bp + 8]                  
  0DA3  push word ptr [bp + 6]                  
  0DA6  les bx, ptr [bp + 6]                    
  0DA9  mov bx, word ptr es:[bx + 2]            
  0DAD  lcall [bx]                              
  0DAF  add sp, 4                               
  0DB2  push word ptr [bp + 8]                  
  0DB5  push word ptr [bp + 6]                  
  0DB8  les bx, ptr [bp + 6]                    
  0DBB  mov bx, word ptr es:[bx + 2]            
  0DBF  lcall [bx + 4]                          
  0DC2  add sp, 4                               
  0DC5  lcall 0, 0xffff                         ; PopErrorFrame
  0DCA  jmp 0xe0b                               
L_0DCC:
  0DCC  mov ax, word ptr [bp + 6]               
  0DCF  or ax, word ptr [bp + 8]                
  0DD2  je 0xdec                                
  0DD4  push word ptr [bp + 8]                  
  0DD7  push word ptr [bp + 6]                  
  0DDA  lcall 0, 0xffff                         ; operator_delete_far
  0DDF  add sp, 4                               
  0DE2  mov word ptr [bp + 8], 0                
  0DE7  mov word ptr [bp + 6], 0                
L_0DEC:
  0DEC  cmp byte ptr [bp - 0x1f], 0             
  0DF0  je 0xe0b                                
  0DF2  lcall 0, 0xffff                         ; PopErrorFrame
  0DF7  push word ptr [0x9860]                  
  0DFB  push word ptr [0x985e]                  
  0DFF  push word ptr [0x985c]                  
  0E03  lcall 0, 0xffff                         ; rtl_throw_helper
  0E08  add sp, 6                               
L_0E0B:
  0E0B  mov dx, word ptr [bp + 8]               
  0E0E  mov ax, word ptr [bp + 6]               
  0E11  pop di                                  
  0E12  pop si                                  
  0E13  lea sp, [bp - 2]                        
  0E16  pop ds                                  
  0E17  pop bp                                  
  0E18  dec bp                                  
  0E19  retf                                    

;--- cObject::vf0_nop (seg17:0E1A) ------------------------------
  0E1A  mov ax, ss                              
  0E1C  nop                                     
  0E1D  push ds                                 
  0E1E  mov ds, ax                              
  0E20  push si                                 
  0E21  push di                                 
  0E22  pop di                                  
  0E23  pop si                                  
  0E24  pop ds                                  
  0E25  retf                                    

;--- cObject::vf1_nop (seg17:0E26) ------------------------------
  0E26  mov ax, ss                              
  0E28  nop                                     
  0E29  push ds                                 
  0E2A  mov ds, ax                              
  0E2C  push si                                 
  0E2D  push di                                 
  0E2E  pop di                                  
  0E2F  pop si                                  
  0E30  pop ds                                  
  0E31  retf                                    

;--- cObject::~cObject (seg17:0E32) ------------------------------
  0E32  mov ax, ss                              
  0E34  nop                                     
  0E35  inc bp                                  
  0E36  push bp                                 
  0E37  mov bp, sp                              
  0E39  push ds                                 
  0E3A  mov ds, ax                              
  0E3C  push si                                 
  0E3D  push di                                 
  0E3E  mov dx, word ptr [bp + 0xa]             
  0E41  sub word ptr ss:[0x10], 1               
  0E47  sbb word ptr ss:[0x12], 0               
  0E4D  mov ax, word ptr [bp + 6]               
  0E50  or ax, word ptr [bp + 8]                
  0E53  je 0xe6f                                
  0E55  les bx, ptr [bp + 6]                    
  0E58  mov word ptr es:[bx + 2], 0x82c9        
  0E5E  test dl, 1                              
  0E61  je 0xe6f                                
  0E63  push word ptr [bp + 8]                  
  0E66  push bx                                 
  0E67  lcall 0, 0xffff                         ; operator_delete
  0E6C  add sp, 4                               
L_0E6F:
  0E6F  pop di                                  
  0E70  pop si                                  
  0E71  pop ds                                  
  0E72  pop bp                                  
  0E73  dec bp                                  
  0E74  retf                                    

;--- sub_17_0E75 (seg17:0E75) ------------------------------
  0E75  db 0xff                                 
  0E76  inc word ptr [bx + si]                  
  0E78  add byte ptr [bx - 0x5c0], cl           
  0E7C  inc word ptr [bx + si]                  
  0E7E  add byte ptr [bx + si], al              
  0E80  add byte ptr [bx + si], al              
  0E82  add byte ptr [bx + si], al              
  0E84  add byte ptr [bx + si], al              
  0E86  add ah, bl                              
  0E88  inc word ptr [bx + si]                  
  0E8A  add byte ptr [di], al                   
  0E8C  add byte ptr [bx + si], al              
  0E8E  add bh, bh                              
  0E90  inc word ptr [0x500]                    
  0E94  add byte ptr [bx + si], al              
  0E96  add bh, bh                              ; seg17:0E75
  0E98  dec word ptr [si - 0x6f30]              
  0E9C  inc bp                                  
  0E9D  push bp                                 
  0E9E  mov bp, sp                              
  0EA0  push ds                                 
  0EA1  mov ds, ax                              
  0EA3  sub sp, 0x22                            
  0EA6  push si                                 
  0EA7  push di                                 
  0EA8  mov ax, 0xffff                          ; SEG ConstructObject
  0EAB  mov bx, 0xffff                          ; seg17:0E83
  0EAE  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0EB3  mov dx, word ptr [bp + 8]               
  0EB6  mov ax, word ptr [bp + 6]               
  0EB9  mov word ptr [bp - 4], dx               
  0EBC  mov word ptr [bp - 6], ax               
  0EBF  or ax, word ptr [bp - 4]                
  0EC2  je 0xefe                                
  0EC4  push 2                                  
  0EC6  push dx                                 
  0EC7  push word ptr [bp - 6]                  
  0ECA  lcall 0, 0xffff                         ; rtl_typedesc_word1A
  0ECF  add sp, 6                               
  0ED2  add word ptr ss:[0x10], ax              
  0ED7  adc word ptr ss:[0x12], 0               
  0EDD  mov word ptr [bp - 0x18], 0xe           
  0EE2  push 3                                  
  0EE4  push word ptr [bp - 4]                  
  0EE7  push word ptr [bp - 6]                  
  0EEA  les bx, ptr [bp - 6]                    
  0EED  mov bx, word ptr es:[bx + 2]            
  0EF1  lcall [bx + 8]                          
  0EF4  add sp, 6                               
  0EF7  mov word ptr [bp - 0x18], 6             
  0EFC  jmp 0xefe                               
L_0EFE:
  0EFE  mov ax, word ptr [bp - 0x24]            
  0F01  mov word ptr ss:[0x14], ax              
  0F05  pop di                                  
  0F06  pop si                                  
  0F07  lea sp, [bp - 2]                        
  0F0A  pop ds                                  
  0F0B  pop bp                                  
  0F0C  dec bp                                  
  0F0D  retf                                    

;--- sub_17_0F0E (seg17:0F0E) ------------------------------
  0F0E  add al, 0                               
  0F10  nop                                     
  0F11  and byte ptr [bp + si], cl              
  0F13  add bh, bh                              ; seg2:22DD
  0F15  inc word ptr [bx + si]                  
  0F17  add byte ptr [bp + di + 0x4f], ah       ; "and C++ - Copyright 1994 Borland Intl."
  0F1A  bound bp, dword ptr [bp + si + 0x65]    ; "94 Borland Intl."
  0F1D  arpl word ptr [si + 0x20], si           
  0F20  sub al, byte ptr [bx + si]              
