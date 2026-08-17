; ================ SEGMENT 16 (CODE) len=0x168B file=0x21000 ================

;--- cMoon::Init (seg16:0000) ------------------------------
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
  0035  mov word ptr es:[bx + 0x1e], 0          
  003B  mov word ptr es:[bx + 0x1c], 0          
  0041  mov word ptr es:[bx + 0x22], 0          
  0047  mov word ptr es:[bx + 0x20], 0          
  004D  mov word ptr es:[bx + 0x34], 0          
  0053  mov word ptr es:[bx + 0x32], 0          
  0059  mov word ptr es:[bx + 0x38], 0          
  005F  mov word ptr es:[bx + 0x36], 0          
  0065  pop di                                  
  0066  pop si                                  
  0067  pop ds                                  
  0068  pop bp                                  
  0069  dec bp                                  
  006A  retf                                    

;--- sub_16_006B (seg16:006B) ------------------------------
  006B  db 0xff                                 
  006C  inc word ptr [bx + si]                  
  006E  add byte ptr [bx - 0x5e0], al           
  0072  inc word ptr [bx + si]                  
  0074  add byte ptr [bx + si], al              
  0076  add byte ptr [bx + si], al              
  0078  add bh, bh                              ; seg3:13C9
  007A  inc word ptr [bx + si]                  
  007C  add byte ptr [bx - 0x9e0], al           
  0080  inc word ptr [bx + si]                  
  0082  add byte ptr [bx + si], al              
  0084  add byte ptr [bx + si], al              
  0086  add bh, bh                              ; seg3:13C9
  0088  inc word ptr [bx + si]                  
  008A  add byte ptr [bx - 0xde0], al           
  008E  inc word ptr [bx + si]                  
  0090  add byte ptr [bx + si], al              
  0092  add byte ptr [bx + si], al              
  0094  add bh, bh                              ; seg3:13C9
  0096  inc word ptr [bx + si]                  
  0098  add byte ptr [bx - 0x11e0], al          
  009C  inc word ptr [bx + si]                  
  009E  add byte ptr [bx + si], al              
  00A0  add byte ptr [bx + si], al              
  00A2  add bh, bh                              ; seg3:13C9
  00A4  inc word ptr [bx + si]                  
  00A6  add byte ptr [bx - 0x15e0], al          
  00AA  inc word ptr [bx + si]                  
  00AC  add byte ptr [bx + si], al              
  00AE  add byte ptr [bx + si], al              
  00B0  add bh, bh                              ; seg16:0B7D
  00B2  inc word ptr [bx + si]                  
  00B4  add byte ptr [bx - 0x19e0], al          
  00B8  inc word ptr [bx + si]                  
  00BA  add byte ptr [bx + si], al              
  00BC  add byte ptr [bx + si], al              
  00BE  add byte ptr [bx + si], al              
  00C0  add byte ptr [bx + si], al              
  00C2  add al, cl                              
  00C4  inc word ptr [bx + si]                  
  00C6  add byte ptr [di], al                   
  00C8  add byte ptr [bx + si], al              
  00CA  add bh, bh                              
  00CC  inc word ptr [0x500]                    
  00D0  add byte ptr [bx + si], al              
  00D2  add bh, bh                              ; seg16:006B
  00D4  inc word ptr [bx + si]                  
  00D6  add byte ptr [di], al                   
  00D8  add byte ptr [bx + si], al              
  00DA  add bh, bh                              
  00DC  call word ptr [0x500]                   
  00E0  add byte ptr [bx + si], al              
  00E2  add bh, bh                              ; seg16:0079
  00E4  inc word ptr [bx + si]                  
  00E6  add byte ptr [di], al                   
  00E8  add byte ptr [bx + si], al              
  00EA  add bh, bh                              
  00EC  jmp word ptr [0x500]                    
  00F0  add byte ptr [bx + si], al              
  00F2  add bh, bh                              ; seg16:0087
  00F4  inc word ptr [bx + si]                  
  00F6  add byte ptr [di], al                   
  00F8  add byte ptr [bx + si], al              
  00FA  add bh, bh                              
  00FC  push word ptr [0x500]                   
  0100  add byte ptr [bx + si], al              
  0102  add bh, bh                              ; seg16:0095
  0104  inc word ptr [bx + si]                  
  0106  add byte ptr [di], al                   
  0108  add byte ptr [bx + si], al              
  010A  add bh, bh                              
  010C  inc word ptr [bp]                       
  010F  add ax, 0                               
  0112  add bh, bh                              ; seg16:00A3
  0114  inc word ptr [bx + si]                  
  0116  add byte ptr [di], al                   
  0118  add byte ptr [bx + si], al              
  011A  add bh, bh                              
  011C  call word ptr [bp]                      
  011F  add ax, 0                               
  0122  add bh, bh                              ; seg16:00B1
  0124  dec word ptr [si - 0x6f30]              
  0128  inc bp                                  
  0129  push bp                                 
  012A  mov bp, sp                              
  012C  push ds                                 
  012D  mov ds, ax                              
  012F  sub sp, 0x36                            
  0132  push si                                 
  0133  push di                                 
  0134  mov ax, 0xffff                          ; SEG cMoon::Init
  0137  mov bx, 0xffff                          ; seg16:00BF
  013A  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  013F  push word ptr [bp + 8]                  
  0142  push word ptr [bp + 6]                  
  0145  lcall 0, 0xffff                         ; cObject::vf1_nop
  014A  add sp, 4                               
  014D  push 0x15                               
  014F  lcall 0, 0xffff                         ; operator_new
  0154  pop cx                                  
  0155  mov word ptr [bp - 4], dx               
  0158  mov word ptr [bp - 6], ax               
  015B  or ax, dx                               
  015D  je 0x19c                                
  015F  mov word ptr [bp - 0x2c], 0xe           
  0164  les bx, ptr [bp - 6]                    
  0167  mov word ptr es:[bx + 2], 0x82c9        
  016D  add word ptr ss:[0x10], 1               
  0173  adc word ptr ss:[0x12], 0               
  0179  mov word ptr es:[bx + 2], 0x82f4        
  017F  add word ptr ss:[0x10], 1               
  0185  adc word ptr ss:[0x12], 0               
  018B  sub word ptr ss:[0x10], 2               
  0191  sbb word ptr ss:[0x12], 0               
  0197  mov word ptr [bp - 0x2c], 6             
L_019C:
  019C  mov dx, word ptr [bp - 4]               
  019F  mov ax, word ptr [bp - 6]               
  01A2  push dx                                 
  01A3  push ax                                 
  01A4  lcall 0, 0xffff                         ; ConstructObject
  01A9  add sp, 4                               
  01AC  les bx, ptr [bp + 6]                    
  01AF  mov word ptr es:[bx + 0x16], dx         
  01B3  mov word ptr es:[bx + 0x14], ax         
  01B7  push 0xc                                
  01B9  lcall 0, 0xffff                         ; operator_new
  01BE  pop cx                                  
  01BF  mov word ptr [bp - 8], dx               
  01C2  mov word ptr [bp - 0xa], ax             
  01C5  or ax, dx                               
  01C7  je 0x206                                
  01C9  mov word ptr [bp - 0x2c], 0x1e          
  01CE  les bx, ptr [bp - 0xa]                  
  01D1  mov word ptr es:[bx + 2], 0x82c9        
  01D7  add word ptr ss:[0x10], 1               
  01DD  adc word ptr ss:[0x12], 0               
  01E3  mov word ptr es:[bx + 2], 0x8308        
  01E9  add word ptr ss:[0x10], 1               
  01EF  adc word ptr ss:[0x12], 0               
  01F5  sub word ptr ss:[0x10], 2               
  01FB  sbb word ptr ss:[0x12], 0               
  0201  mov word ptr [bp - 0x2c], 0x16          
L_0206:
  0206  mov dx, word ptr [bp - 8]               
  0209  mov ax, word ptr [bp - 0xa]             
  020C  push dx                                 
  020D  push ax                                 
  020E  lcall 0, 0xffff                         ; ConstructObject
  0213  add sp, 4                               
  0216  les bx, ptr [bp + 6]                    
  0219  mov word ptr es:[bx + 0x1a], dx         
  021D  mov word ptr es:[bx + 0x18], ax         
  0221  push 0xc                                
  0223  lcall 0, 0xffff                         ; operator_new
  0228  pop cx                                  
  0229  mov word ptr [bp - 0xc], dx             
  022C  mov word ptr [bp - 0xe], ax             
  022F  or ax, dx                               
  0231  je 0x270                                
  0233  mov word ptr [bp - 0x2c], 0x2e          
  0238  les bx, ptr [bp - 0xe]                  
  023B  mov word ptr es:[bx + 2], 0x82c9        
  0241  add word ptr ss:[0x10], 1               
  0247  adc word ptr ss:[0x12], 0               
  024D  mov word ptr es:[bx + 2], 0x8308        
  0253  add word ptr ss:[0x10], 1               
  0259  adc word ptr ss:[0x12], 0               
  025F  sub word ptr ss:[0x10], 2               
  0265  sbb word ptr ss:[0x12], 0               
  026B  mov word ptr [bp - 0x2c], 0x26          
L_0270:
  0270  mov dx, word ptr [bp - 0xc]             
  0273  mov ax, word ptr [bp - 0xe]             
  0276  push dx                                 
  0277  push ax                                 
  0278  lcall 0, 0xffff                         ; ConstructObject
  027D  add sp, 4                               
  0280  les bx, ptr [bp + 6]                    
  0283  mov word ptr es:[bx + 0x1e], dx         
  0287  mov word ptr es:[bx + 0x1c], ax         
  028B  push 0xc                                
  028D  lcall 0, 0xffff                         ; operator_new
  0292  pop cx                                  
  0293  mov word ptr [bp - 0x10], dx            
  0296  mov word ptr [bp - 0x12], ax            
  0299  or ax, dx                               
  029B  je 0x2da                                
  029D  mov word ptr [bp - 0x2c], 0x3e          
  02A2  les bx, ptr [bp - 0x12]                 
  02A5  mov word ptr es:[bx + 2], 0x82c9        
  02AB  add word ptr ss:[0x10], 1               
  02B1  adc word ptr ss:[0x12], 0               
  02B7  mov word ptr es:[bx + 2], 0x8308        
  02BD  add word ptr ss:[0x10], 1               
  02C3  adc word ptr ss:[0x12], 0               
  02C9  sub word ptr ss:[0x10], 2               
  02CF  sbb word ptr ss:[0x12], 0               
  02D5  mov word ptr [bp - 0x2c], 0x36          
L_02DA:
  02DA  mov dx, word ptr [bp - 0x10]            
  02DD  mov ax, word ptr [bp - 0x12]            
  02E0  push dx                                 
  02E1  push ax                                 
  02E2  lcall 0, 0xffff                         ; ConstructObject
  02E7  add sp, 4                               
  02EA  les bx, ptr [bp + 6]                    
  02ED  mov word ptr es:[bx + 0x22], dx         
  02F1  mov word ptr es:[bx + 0x20], ax         
  02F5  push 0xc                                
  02F7  lcall 0, 0xffff                         ; operator_new
  02FC  pop cx                                  
  02FD  mov word ptr [bp - 0x14], dx            
  0300  mov word ptr [bp - 0x16], ax            
  0303  or ax, dx                               
  0305  je 0x344                                
  0307  mov word ptr [bp - 0x2c], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  030C  les bx, ptr [bp - 0x16]                 
  030F  mov word ptr es:[bx + 2], 0x82c9        
  0315  add word ptr ss:[0x10], 1               
  031B  adc word ptr ss:[0x12], 0               
  0321  mov word ptr es:[bx + 2], 0x8308        
  0327  add word ptr ss:[0x10], 1               
  032D  adc word ptr ss:[0x12], 0               
  0333  sub word ptr ss:[0x10], 2               
  0339  sbb word ptr ss:[0x12], 0               
  033F  mov word ptr [bp - 0x2c], 0x46          
L_0344:
  0344  mov dx, word ptr [bp - 0x14]            
  0347  mov ax, word ptr [bp - 0x16]            
  034A  push dx                                 
  034B  push ax                                 
  034C  lcall 0, 0xffff                         ; ConstructObject
  0351  add sp, 4                               
  0354  les bx, ptr [bp + 6]                    
  0357  mov word ptr es:[bx + 0x30], dx         
  035B  mov word ptr es:[bx + 0x2e], ax         
  035F  push 0xe                                
  0361  lcall 0, 0xffff                         ; operator_new
  0366  pop cx                                  
  0367  mov word ptr [bp - 0x18], dx            
  036A  mov word ptr [bp - 0x1a], ax            
  036D  or ax, dx                               
  036F  je 0x3c0                                
  0371  mov word ptr [bp - 0x2c], 0x5e          ; "ight 1994 Borland Intl."
  0376  les bx, ptr [bp - 0x1a]                 
  0379  mov word ptr es:[bx + 2], 0x82c9        
  037F  add word ptr ss:[0x10], 1               
  0385  adc word ptr ss:[0x12], 0               
  038B  mov word ptr es:[bx + 2], 0x8966        
  0391  add word ptr ss:[0x10], 1               
  0397  adc word ptr ss:[0x12], 0               
  039D  mov word ptr es:[bx + 2], 0x89f2        
  03A3  add word ptr ss:[0x10], 1               
  03A9  adc word ptr ss:[0x12], 0               
  03AF  sub word ptr ss:[0x10], 3               
  03B5  sbb word ptr ss:[0x12], 0               
  03BB  mov word ptr [bp - 0x2c], 0x56          ; " - Copyright 1994 Borland Intl."
L_03C0:
  03C0  mov dx, word ptr [bp - 0x18]            
  03C3  mov ax, word ptr [bp - 0x1a]            
  03C6  push dx                                 
  03C7  push ax                                 
  03C8  lcall 0, 0xffff                         ; ConstructObject
  03CD  add sp, 4                               
  03D0  les bx, ptr [bp + 6]                    
  03D3  mov word ptr es:[bx + 0x38], dx         
  03D7  mov word ptr es:[bx + 0x36], ax         
  03DB  mov ax, word ptr [bp - 0x38]            
  03DE  mov word ptr ss:[0x14], ax              
  03E2  pop di                                  
  03E3  pop si                                  
  03E4  lea sp, [bp - 2]                        
  03E7  pop ds                                  
  03E8  pop bp                                  
  03E9  dec bp                                  
  03EA  retf                                    

;--- cMoon::~cMoon (seg16:03EB) ------------------------------
  03EB  mov ax, ss                              
  03ED  nop                                     
  03EE  inc bp                                  
  03EF  push bp                                 
  03F0  mov bp, sp                              
  03F2  push ds                                 
  03F3  mov ds, ax                              
  03F5  push si                                 
  03F6  push di                                 
  03F7  sub word ptr ss:[0x10], 1               
  03FD  sbb word ptr ss:[0x12], 0               
  0403  mov ax, word ptr [bp + 6]               
  0406  or ax, word ptr [bp + 8]                
  0409  jne 0x40e                               
  040B  jmp 0x56c                               
L_040E:
  040E  les bx, ptr [bp + 6]                    
  0411  mov word ptr es:[bx + 2], 0x8642        
  0417  mov ax, word ptr es:[bx + 0x14]         
  041B  or ax, word ptr es:[bx + 0x16]          
  041F  je 0x440                                
  0421  push word ptr es:[bx + 0x16]            
  0425  push word ptr es:[bx + 0x14]            
  0429  lcall 0, 0xffff                         ; operator_delete_far
  042E  add sp, 4                               
  0431  les bx, ptr [bp + 6]                    
  0434  mov word ptr es:[bx + 0x16], 0          
  043A  mov word ptr es:[bx + 0x14], 0          
L_0440:
  0440  les bx, ptr [bp + 6]                    
  0443  mov ax, word ptr es:[bx + 0x18]         
  0447  or ax, word ptr es:[bx + 0x1a]          
  044B  je 0x46c                                
  044D  push word ptr es:[bx + 0x1a]            
  0451  push word ptr es:[bx + 0x18]            
  0455  lcall 0, 0xffff                         ; operator_delete_far
  045A  add sp, 4                               
  045D  les bx, ptr [bp + 6]                    
  0460  mov word ptr es:[bx + 0x1a], 0          
  0466  mov word ptr es:[bx + 0x18], 0          
L_046C:
  046C  les bx, ptr [bp + 6]                    
  046F  mov ax, word ptr es:[bx + 0x1c]         
  0473  or ax, word ptr es:[bx + 0x1e]          
  0477  je 0x498                                
  0479  push word ptr es:[bx + 0x1e]            
  047D  push word ptr es:[bx + 0x1c]            
  0481  lcall 0, 0xffff                         ; operator_delete_far
  0486  add sp, 4                               
  0489  les bx, ptr [bp + 6]                    
  048C  mov word ptr es:[bx + 0x1e], 0          
  0492  mov word ptr es:[bx + 0x1c], 0          
L_0498:
  0498  les bx, ptr [bp + 6]                    
  049B  mov ax, word ptr es:[bx + 0x20]         
  049F  or ax, word ptr es:[bx + 0x22]          
  04A3  je 0x4c4                                
  04A5  push word ptr es:[bx + 0x22]            
  04A9  push word ptr es:[bx + 0x20]            
  04AD  lcall 0, 0xffff                         ; operator_delete_far
  04B2  add sp, 4                               
  04B5  les bx, ptr [bp + 6]                    
  04B8  mov word ptr es:[bx + 0x22], 0          
  04BE  mov word ptr es:[bx + 0x20], 0          
L_04C4:
  04C4  les bx, ptr [bp + 6]                    
  04C7  mov ax, word ptr es:[bx + 0x2e]         
  04CB  or ax, word ptr es:[bx + 0x30]          
  04CF  je 0x4f0                                
  04D1  push word ptr es:[bx + 0x30]            
  04D5  push word ptr es:[bx + 0x2e]            
  04D9  lcall 0, 0xffff                         ; operator_delete_far
  04DE  add sp, 4                               
  04E1  les bx, ptr [bp + 6]                    
  04E4  mov word ptr es:[bx + 0x30], 0          
  04EA  mov word ptr es:[bx + 0x2e], 0          
L_04F0:
  04F0  les bx, ptr [bp + 6]                    
  04F3  mov ax, word ptr es:[bx + 0x32]         
  04F7  or ax, word ptr es:[bx + 0x34]          
  04FB  je 0x51c                                
  04FD  push word ptr es:[bx + 0x34]            
  0501  push word ptr es:[bx + 0x32]            
  0505  lcall 0, 0xffff                         ; operator_delete_far
  050A  add sp, 4                               
  050D  les bx, ptr [bp + 6]                    
  0510  mov word ptr es:[bx + 0x34], 0          
  0516  mov word ptr es:[bx + 0x32], 0          
L_051C:
  051C  les bx, ptr [bp + 6]                    
  051F  mov ax, word ptr es:[bx + 0x36]         
  0523  or ax, word ptr es:[bx + 0x38]          
  0527  je 0x548                                
  0529  push word ptr es:[bx + 0x38]            
  052D  push word ptr es:[bx + 0x36]            
  0531  lcall 0, 0xffff                         ; operator_delete_far
  0536  add sp, 4                               
  0539  les bx, ptr [bp + 6]                    
  053C  mov word ptr es:[bx + 0x38], 0          
  0542  mov word ptr es:[bx + 0x36], 0          
L_0548:
  0548  push 0                                  
  054A  push word ptr [bp + 8]                  
  054D  push word ptr [bp + 6]                  
  0550  lcall 0, 0xffff                         ; cGraphic::vf2
  0555  add sp, 6                               
  0558  test byte ptr [bp + 0xa], 1             
  055C  je 0x56c                                
  055E  push word ptr [bp + 8]                  
  0561  push word ptr [bp + 6]                  
  0564  lcall 0, 0xffff                         ; operator_delete
  0569  add sp, 4                               
L_056C:
  056C  pop di                                  
  056D  pop si                                  
  056E  pop ds                                  
  056F  pop bp                                  
  0570  dec bp                                  
  0571  retf                                    

;--- cMoon::Load (seg16:0572) ------------------------------
  0572  mov ax, ss                              
  0574  nop                                     
  0575  inc bp                                  
  0576  push bp                                 
  0577  mov bp, sp                              
  0579  push ds                                 
  057A  mov ds, ax                              
  057C  sub sp, 0x2a                            
  057F  push si                                 
  0580  push di                                 
  0581  mov word ptr [bp - 8], 0                
  0586  mov word ptr [bp - 0xa], 0              
  058B  mov word ptr [bp - 0xc], 0              
  0590  mov word ptr [bp - 0xe], 0              
  0595  push ss                                 
  0596  lea ax, [bp - 0x2c]                     
  0599  push ax                                 
  059A  lcall 0, 0xffff                         ; PushErrorFrame
  059F  add sp, 4                               
  05A2  push ss                                 
  05A3  lea ax, [bp - 0x2a]                     
  05A6  push ax                                 
  05A7  lcall 0, 0xffff                         ; rtl_setjmp
  05AC  or ax, ax                               
  05AE  je 0x5b3                                
  05B0  jmp 0x73f                               
L_05B3:
  05B3  les bx, ptr [bp + 6]                    
  05B6  push word ptr es:[bx + 0x16]            
  05BA  push word ptr es:[bx + 0x14]            
  05BE  les bx, ptr es:[bx + 0xc]               
  05C2  push word ptr es:[bx + 0xe]             
  05C6  les bx, ptr [bp + 6]                    
  05C9  push word ptr es:[bx + 6]               
  05CD  push word ptr es:[bx + 4]               
  05D1  lcall 0, 0xffff                         ; cArtFile::LoadImage
  05D6  add sp, 0xa                             
  05D9  les bx, ptr [bp + 6]                    
  05DC  push word ptr es:[bx + 0x16]            
  05E0  push word ptr es:[bx + 0x14]            
  05E4  lcall 0, 0xffff                         ; cImage::Rect
  05E9  add sp, 4                               
  05EC  mov word ptr [bp - 4], dx               
  05EF  mov word ptr [bp - 6], ax               
  05F2  les bx, ptr [bp + 6]                    
  05F5  push word ptr es:[bx + 0x1a]            
  05F9  push word ptr es:[bx + 0x18]            
  05FD  push dx                                 
  05FE  push ax                                 
  05FF  lcall 0, 0xffff                         ; cRect::Copy
  0604  add sp, 8                               
  0607  les bx, ptr [bp + 6]                    
  060A  push word ptr es:[bx + 0x16]            
  060E  push word ptr es:[bx + 0x14]            
  0612  lcall 0, 0xffff                         ; BuildMask
  0617  add sp, 4                               
  061A  les bx, ptr [bp + 6]                    
  061D  mov word ptr es:[bx + 0x34], dx         
  0621  mov word ptr es:[bx + 0x32], ax         
  0625  push word ptr es:[bx + 0x38]            
  0629  push word ptr es:[bx + 0x36]            
  062D  push word ptr [bp + 0xe]                
  0630  push word ptr es:[bx + 6]               
  0634  push word ptr es:[bx + 4]               
  0638  lcall 0, 0xffff                         ; cArtFile::LoadPointList
  063D  add sp, 0xa                             
  0640  push 0                                  
  0642  les bx, ptr [bp + 6]                    
  0645  push word ptr es:[bx + 0x38]            
  0649  push word ptr es:[bx + 0x36]            
  064D  lcall 0, 0xffff                         ; cWorkList::At
  0652  add sp, 6                               
  0655  mov word ptr [bp - 8], dx               
  0658  mov word ptr [bp - 0xa], ax             
  065B  push 1                                  
  065D  les bx, ptr [bp + 6]                    
  0660  push word ptr es:[bx + 0x38]            
  0664  push word ptr es:[bx + 0x36]            
  0668  lcall 0, 0xffff                         ; cWorkList::At
  066D  add sp, 6                               
  0670  mov word ptr [bp - 0xc], dx             
  0673  mov word ptr [bp - 0xe], ax             
  0676  les bx, ptr [bp + 6]                    
  0679  push word ptr es:[bx + 0x1a]            
  067D  push word ptr es:[bx + 0x18]            
  0681  push word ptr [bp - 8]                  
  0684  push word ptr [bp - 0xa]                
  0687  lcall 0, 0xffff                         ; cRect::CentreOnPoint
  068C  add sp, 8                               
  068F  push word ptr [bp - 8]                  
  0692  push word ptr [bp - 0xa]                
  0695  lcall 0, 0xffff                         ; cPoint::X
  069A  add sp, 4                               
  069D  les bx, ptr [bp + 6]                    
  06A0  mov word ptr es:[bx + 0x3a], ax         
  06A4  push word ptr [bp - 8]                  
  06A7  push word ptr [bp - 0xa]                
  06AA  lcall 0, 0xffff                         ; cPoint::Y
  06AF  add sp, 4                               
  06B2  les bx, ptr [bp + 6]                    
  06B5  mov word ptr es:[bx + 0x3c], ax         
  06B9  push word ptr [bp - 0xc]                
  06BC  push word ptr [bp - 0xe]                
  06BF  lcall 0, 0xffff                         ; cPoint::X
  06C4  add sp, 4                               
  06C7  les bx, ptr [bp + 6]                    
  06CA  sub ax, word ptr es:[bx + 0x3a]         
  06CE  mov word ptr es:[bx + 0x2a], ax         
  06D2  push word ptr [bp - 0xc]                
  06D5  push word ptr [bp - 0xe]                
  06D8  lcall 0, 0xffff                         ; cPoint::Y
  06DD  add sp, 4                               
  06E0  les bx, ptr [bp + 6]                    
  06E3  sub ax, word ptr es:[bx + 0x3c]         
  06E7  mov word ptr es:[bx + 0x2c], ax         
  06EB  mov ax, word ptr [bp - 0xa]             
  06EE  or ax, word ptr [bp - 8]                
  06F1  je 0x701                                
  06F3  push word ptr [bp - 8]                  
  06F6  push word ptr [bp - 0xa]                
  06F9  lcall 0, 0xffff                         ; operator_delete_far
  06FE  add sp, 4                               
L_0701:
  0701  mov ax, word ptr [bp - 0xe]             
  0704  or ax, word ptr [bp - 0xc]              
  0707  je 0x717                                
  0709  push word ptr [bp - 0xc]                
  070C  push word ptr [bp - 0xe]                
  070F  lcall 0, 0xffff                         ; operator_delete_far
  0714  add sp, 4                               
L_0717:
  0717  les bx, ptr [bp + 6]                    
  071A  mov word ptr es:[bx + 0x24], 0xffff     
  0720  push 0                                  
  0722  push 0                                  
  0724  push 0                                  
  0726  push 0                                  
  0728  push word ptr es:[bx + 0x22]            
  072C  push word ptr es:[bx + 0x20]            
  0730  lcall 0, 0xffff                         ; cRect::Set
  0735  add sp, 0xc                             
  0738  lcall 0, 0xffff                         ; PopErrorFrame
  073D  jmp 0x78a                               
L_073F:
  073F  mov ax, word ptr [bp - 0xa]             
  0742  or ax, word ptr [bp - 8]                
  0745  je 0x755                                
  0747  push word ptr [bp - 8]                  
  074A  push word ptr [bp - 0xa]                
  074D  lcall 0, 0xffff                         ; operator_delete_far
  0752  add sp, 4                               
L_0755:
  0755  mov ax, word ptr [bp - 0xe]             
  0758  or ax, word ptr [bp - 0xc]              
  075B  je 0x76b                                
  075D  push word ptr [bp - 0xc]                
  0760  push word ptr [bp - 0xe]                
  0763  lcall 0, 0xffff                         ; operator_delete_far
  0768  add sp, 4                               
L_076B:
  076B  cmp byte ptr [bp - 0x2b], 0             
  076F  je 0x78a                                
  0771  lcall 0, 0xffff                         ; PopErrorFrame
  0776  push word ptr [0x9860]                  
  077A  push word ptr [0x985e]                  
  077E  push word ptr [0x985c]                  
  0782  lcall 0, 0xffff                         ; rtl_throw_helper
  0787  add sp, 6                               
L_078A:
  078A  pop di                                  
  078B  pop si                                  
  078C  lea sp, [bp - 2]                        
  078F  pop ds                                  
  0790  pop bp                                  
  0791  dec bp                                  
  0792  retf                                    

;--- sub_16_0793 (seg16:0793) ------------------------------
  0793  db 0xff                                 
  0794  inc word ptr [bx + si]                  
  0796  add byte ptr [bx - 0x5e0], al           
  079A  inc word ptr [bx + si]                  
  079C  add byte ptr [bx + si], al              
  079E  add byte ptr [bx + si], al              
  07A0  add byte ptr [bx + si], al              
  07A2  add byte ptr [bx + si], al              
  07A4  add ah, bl                              
  07A6  inc word ptr [bx + si]                  
  07A8  add byte ptr [di], al                   
  07AA  add byte ptr [bx + si], al              
  07AC  add bh, bh                              
  07AE  inc word ptr [0x500]                    
  07B2  add byte ptr [bx + si], al              
  07B4  add bh, bh                              ; seg16:0793
  07B6  dec word ptr [si - 0x6f30]              
  07BA  inc bp                                  
  07BB  push bp                                 
  07BC  mov bp, sp                              
  07BE  push ds                                 
  07BF  mov ds, ax                              
  07C1  sub sp, 0x4a                            
  07C4  push si                                 
  07C5  push di                                 
  07C6  mov ax, 0xffff                          ; SEG cMoon::Init
  07C9  mov bx, 0xffff                          ; seg16:07A1
  07CC  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  07D1  mov word ptr [bp - 0x2c], 0             
  07D6  mov word ptr [bp - 0x2e], 0             
  07DB  les bx, ptr [bp + 6]                    
  07DE  push word ptr es:[bx + 0x12]            
  07E2  push word ptr es:[bx + 0x10]            
  07E6  push word ptr [bp + 0xc]                
  07E9  push word ptr [bp + 0xa]                
  07EC  les bx, ptr es:[bx + 0xc]               
  07F0  push word ptr es:[bx + 6]               
  07F4  push word ptr es:[bx + 4]               
  07F8  lcall 0, 0xffff                         ; Progress
  07FD  add sp, 0xc                             
  0800  mov word ptr [bp - 0x26], ax            
  0803  les bx, ptr [bp + 6]                    
  0806  mov ax, word ptr es:[bx + 0x24]         
  080A  cmp ax, word ptr [bp - 0x26]            
  080D  je 0x87b                                
  080F  les bx, ptr [bp + 6]                    
  0812  mov ax, word ptr [bp - 0x26]            
  0815  mov word ptr es:[bx + 0x24], ax         
  0819  push 0                                  
  081B  push 0x3e8                              
  081E  mov ax, word ptr es:[bx + 0x2a]         
  0822  cdq                                     
  0823  push ax                                 
  0824  mov ax, word ptr [bp - 0x26]            
  0827  push dx                                 
  0828  cdq                                     
  0829  pop cx                                  
  082A  pop bx                                  
  082B  lcall 0, 0xffff                         ; rtl_lmul
  0830  push dx                                 
  0831  push ax                                 
  0832  lcall 0, 0xffff                         ; rtl_ldiv
  0837  les bx, ptr [bp + 6]                    
  083A  add ax, word ptr es:[bx + 0x3a]         
  083E  mov word ptr [bp - 0x28], ax            
  0841  push 0                                  
  0843  push 0x3e8                              
  0846  mov ax, word ptr es:[bx + 0x2c]         
  084A  cdq                                     
  084B  push ax                                 
  084C  mov ax, word ptr [bp - 0x26]            
  084F  push dx                                 
  0850  cdq                                     
  0851  pop cx                                  
  0852  pop bx                                  
  0853  lcall 0, 0xffff                         ; rtl_lmul
  0858  push dx                                 
  0859  push ax                                 
  085A  lcall 0, 0xffff                         ; rtl_ldiv
  085F  les bx, ptr [bp + 6]                    
  0862  add ax, word ptr es:[bx + 0x3c]         
  0866  mov word ptr [bp - 0x2a], ax            
  0869  mov ax, word ptr es:[bx + 0x26]         
  086D  cmp ax, word ptr [bp - 0x28]            
  0870  jne 0x880                               
  0872  mov ax, word ptr es:[bx + 0x28]         
  0876  cmp ax, word ptr [bp - 0x2a]            
  0879  jne 0x880                               
L_087B:
  087B  xor ax, ax                              
  087D  jmp 0xa72                               
L_0880:
  0880  les bx, ptr [bp + 6]                    
  0883  mov ax, word ptr [bp - 0x28]            
  0886  mov word ptr es:[bx + 0x26], ax         
  088A  mov ax, word ptr [bp - 0x2a]            
  088D  mov word ptr es:[bx + 0x28], ax         
  0891  push word ptr es:[bx + 0x30]            
  0895  push word ptr es:[bx + 0x2e]            
  0899  push word ptr es:[bx + 0x22]            
  089D  push word ptr es:[bx + 0x20]            
  08A1  lcall 0, 0xffff                         ; cRect::Copy
  08A6  add sp, 8                               
  08A9  push ss                                 
  08AA  lea ax, [bp - 0x4c]                     ; "orland C++ - Copyright 1994 Borland Intl."
  08AD  push ax                                 
  08AE  lcall 0, 0xffff                         ; PushErrorFrame
  08B3  add sp, 4                               
  08B6  push ss                                 
  08B7  lea ax, [bp - 0x4a]                     
  08BA  push ax                                 
  08BB  lcall 0, 0xffff                         ; rtl_setjmp
  08C0  or ax, ax                               
  08C2  je 0x8c7                                
  08C4  jmp 0x972                               
L_08C7:
  08C7  push 8                                  
  08C9  lcall 0, 0xffff                         ; operator_new
  08CE  pop cx                                  
  08CF  mov word ptr [bp - 4], dx               
  08D2  mov word ptr [bp - 6], ax               
  08D5  or ax, dx                               
  08D7  je 0x916                                
  08D9  mov word ptr [bp - 0x18], 0xe           
  08DE  les bx, ptr [bp - 6]                    
  08E1  mov word ptr es:[bx + 2], 0x82c9        
  08E7  add word ptr ss:[0x10], 1               
  08ED  adc word ptr ss:[0x12], 0               
  08F3  mov word ptr es:[bx + 2], 0x85ee        
  08F9  add word ptr ss:[0x10], 1               
  08FF  adc word ptr ss:[0x12], 0               
  0905  sub word ptr ss:[0x10], 2               
  090B  sbb word ptr ss:[0x12], 0               
  0911  mov word ptr [bp - 0x18], 6             
L_0916:
  0916  mov dx, word ptr [bp - 4]               
  0919  mov ax, word ptr [bp - 6]               
  091C  push dx                                 
  091D  push ax                                 
  091E  lcall 0, 0xffff                         ; ConstructObject
  0923  add sp, 4                               
  0926  mov word ptr [bp - 0x2c], dx            
  0929  mov word ptr [bp - 0x2e], ax            
  092C  push word ptr [bp - 0x2a]               
  092F  push word ptr [bp - 0x28]               
  0932  push dx                                 
  0933  push ax                                 
  0934  lcall 0, 0xffff                         ; cPoint::Set
  0939  add sp, 8                               
  093C  les bx, ptr [bp + 6]                    
  093F  push word ptr es:[bx + 0x1a]            
  0943  push word ptr es:[bx + 0x18]            
  0947  push word ptr [bp - 0x2c]               
  094A  push word ptr [bp - 0x2e]               
  094D  lcall 0, 0xffff                         ; cRect::CentreOnPoint
  0952  add sp, 8                               
  0955  mov ax, word ptr [bp - 0x2e]            
  0958  or ax, word ptr [bp - 0x2c]             
  095B  je 0x96b                                
  095D  push word ptr [bp - 0x2c]               
  0960  push word ptr [bp - 0x2e]               
  0963  lcall 0, 0xffff                         ; operator_delete_far
  0968  add sp, 4                               
L_096B:
  096B  lcall 0, 0xffff                         ; PopErrorFrame
  0970  jmp 0x9a7                               
L_0972:
  0972  mov ax, word ptr [bp - 0x2e]            
  0975  or ax, word ptr [bp - 0x2c]             
  0978  je 0x988                                
  097A  push word ptr [bp - 0x2c]               
  097D  push word ptr [bp - 0x2e]               
  0980  lcall 0, 0xffff                         ; operator_delete_far
  0985  add sp, 4                               
L_0988:
  0988  cmp byte ptr [bp - 0x4b], 0             ; "Borland C++ - Copyright 1994 Borland Intl."
  098C  je 0x9a7                                
  098E  lcall 0, 0xffff                         ; PopErrorFrame
  0993  push word ptr [0x9860]                  
  0997  push word ptr [0x985e]                  
  099B  push word ptr [0x985c]                  
  099F  lcall 0, 0xffff                         ; rtl_throw_helper
  09A4  add sp, 6                               
L_09A7:
  09A7  les bx, ptr [bp + 6]                    
  09AA  push word ptr es:[bx + 0x22]            
  09AE  push word ptr es:[bx + 0x20]            
  09B2  les bx, ptr es:[bx + 8]                 
  09B6  push word ptr es:[bx + 0x1c]            
  09BA  push word ptr es:[bx + 0x1a]            
  09BE  lcall 0, 0xffff                         ; cImage::Rect
  09C3  add sp, 4                               
  09C6  push dx                                 
  09C7  push ax                                 
  09C8  les bx, ptr [bp + 6]                    
  09CB  push word ptr es:[bx + 0x1a]            
  09CF  push word ptr es:[bx + 0x18]            
  09D3  lcall 0, 0xffff                         ; cRect::Intersect
  09D8  add sp, 0xc                             
  09DB  or ax, ax                               
  09DD  je 0xa39                                
  09DF  les bx, ptr [bp + 6]                    
  09E2  push word ptr es:[bx + 0x1e]            
  09E6  push word ptr es:[bx + 0x1c]            
  09EA  push word ptr es:[bx + 0x22]            
  09EE  push word ptr es:[bx + 0x20]            
  09F2  lcall 0, 0xffff                         ; cRect::Copy
  09F7  add sp, 8                               
  09FA  les bx, ptr [bp + 6]                    
  09FD  push word ptr es:[bx + 0x1a]            
  0A01  push word ptr es:[bx + 0x18]            
  0A05  lcall 0, 0xffff                         ; cRect::Top
  0A0A  add sp, 4                               
  0A0D  neg ax                                  
  0A0F  push ax                                 
  0A10  les bx, ptr [bp + 6]                    
  0A13  push word ptr es:[bx + 0x1a]            
  0A17  push word ptr es:[bx + 0x18]            
  0A1B  lcall 0, 0xffff                         ; cRect::Left
  0A20  add sp, 4                               
  0A23  neg ax                                  
  0A25  push ax                                 
  0A26  les bx, ptr [bp + 6]                    
  0A29  push word ptr es:[bx + 0x1e]            
  0A2D  push word ptr es:[bx + 0x1c]            
  0A31  lcall 0, 0xffff                         ; cRect::Offset
  0A36  add sp, 8                               
L_0A39:
  0A39  les bx, ptr [bp + 6]                    
  0A3C  push word ptr es:[bx + 0x30]            
  0A40  push word ptr es:[bx + 0x2e]            
  0A44  push word ptr es:[bx + 0x22]            
  0A48  push word ptr es:[bx + 0x20]            
  0A4C  push word ptr es:[bx + 0x30]            
  0A50  push word ptr es:[bx + 0x2e]            
  0A54  lcall 0, 0xffff                         ; cRect::Union
  0A59  add sp, 0xc                             
  0A5C  les bx, ptr [bp + 6]                    
  0A5F  push word ptr es:[bx + 0xa]             
  0A63  push word ptr es:[bx + 8]               
  0A67  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0A6C  add sp, 4                               
  0A6F  mov ax, 1                               
L_0A72:
  0A72  mov dx, word ptr [bp - 0x24]            
  0A75  mov word ptr ss:[0x14], dx              
  0A7A  pop di                                  
  0A7B  pop si                                  
  0A7C  lea sp, [bp - 2]                        
  0A7F  pop ds                                  
  0A80  pop bp                                  
  0A81  dec bp                                  
  0A82  retf                                    

;--- cMoon::Draw (seg16:0A83) ------------------------------
  0A83  mov ax, ss                              
  0A85  nop                                     
  0A86  inc bp                                  
  0A87  push bp                                 
  0A88  mov bp, sp                              
  0A8A  push ds                                 
  0A8B  mov ds, ax                              
  0A8D  push si                                 
  0A8E  push di                                 
  0A8F  push 0                                  
  0A91  les bx, ptr [bp + 6]                    
  0A94  push word ptr es:[bx + 0x22]            
  0A98  push word ptr es:[bx + 0x20]            
  0A9C  push word ptr es:[bx + 0x1e]            
  0AA0  push word ptr es:[bx + 0x1c]            
  0AA4  les bx, ptr es:[bx + 8]                 
  0AA8  push word ptr es:[bx + 0x4a]            
  0AAC  push word ptr es:[bx + 0x48]            
  0AB0  les bx, ptr [bp + 6]                    
  0AB3  push word ptr es:[bx + 0x34]            
  0AB7  push word ptr es:[bx + 0x32]            
  0ABB  lcall 0, 0xffff                         ; BlitClipped
  0AC0  add sp, 0x12                            
  0AC3  les bx, ptr [bp + 6]                    
  0AC6  push word ptr es:[bx + 0x22]            
  0ACA  push word ptr es:[bx + 0x20]            
  0ACE  push word ptr es:[bx + 0x22]            
  0AD2  push word ptr es:[bx + 0x20]            
  0AD6  les bx, ptr es:[bx + 8]                 
  0ADA  push word ptr es:[bx + 0x4a]            
  0ADE  push word ptr es:[bx + 0x48]            
  0AE2  push word ptr es:[bx + 0x46]            
  0AE6  push word ptr es:[bx + 0x44]            
  0AEA  lcall 0, 0xffff                         ; BlitBackdrop
  0AEF  add sp, 0x10                            
  0AF2  les bx, ptr [bp + 6]                    
  0AF5  push word ptr es:[bx + 0x22]            
  0AF9  push word ptr es:[bx + 0x20]            
  0AFD  push word ptr es:[bx + 0x22]            
  0B01  push word ptr es:[bx + 0x20]            
  0B05  push word ptr es:[bx + 0x1e]            
  0B09  push word ptr es:[bx + 0x1c]            
  0B0D  les bx, ptr es:[bx + 8]                 
  0B11  push word ptr es:[bx + 0x4a]            
  0B15  push word ptr es:[bx + 0x48]            
  0B19  push word ptr es:[bx + 0x18]            
  0B1D  push word ptr es:[bx + 0x16]            
  0B21  les bx, ptr [bp + 6]                    
  0B24  push word ptr es:[bx + 0x16]            
  0B28  push word ptr es:[bx + 0x14]            
  0B2C  lcall 0, 0xffff                         ; BlitMasked
  0B31  add sp, 0x18                            
  0B34  pop di                                  
  0B35  pop si                                  
  0B36  pop ds                                  
  0B37  pop bp                                  
  0B38  dec bp                                  
  0B39  retf                                    

;--- cMoon::Tick (seg16:0B3A) ------------------------------
  0B3A  mov ax, ss                              
  0B3C  nop                                     
  0B3D  inc bp                                  
  0B3E  push bp                                 
  0B3F  mov bp, sp                              
  0B41  push ds                                 
  0B42  mov ds, ax                              
  0B44  push si                                 
  0B45  push di                                 
  0B46  les bx, ptr [bp + 6]                    
  0B49  mov dx, word ptr es:[bx + 0x12]         
  0B4D  mov ax, word ptr es:[bx + 0x10]         
  0B51  cmp dx, word ptr [bp + 0xc]             
  0B54  jg 0xb61                                
  0B56  jl 0xb5d                                
  0B58  cmp ax, word ptr [bp + 0xa]             
  0B5B  jae 0xb61                               
L_0B5D:
  0B5D  xor ax, ax                              
  0B5F  jmp 0xb77                               
L_0B61:
  0B61  push word ptr [bp + 0xc]                
  0B64  push word ptr [bp + 0xa]                
  0B67  push word ptr [bp + 8]                  
  0B6A  push word ptr [bp + 6]                  
  0B6D  push cs                                 
  0B6E  call 0x7b7                              
  0B71  add sp, 8                               
  0B74  mov ax, 1                               
L_0B77:
  0B77  pop di                                  
  0B78  pop si                                  
  0B79  pop ds                                  
  0B7A  pop bp                                  
  0B7B  dec bp                                  
  0B7C  retf                                    

;--- sub_16_0B7D (seg16:0B7D) ------------------------------
  0B7D  add al, 0                               
  0B7F  nop                                     
  0B80  and byte ptr [bp + si], cl              
  0B82  add bh, bh                              ; seg16:0B94
  0B84  inc word ptr [bx + si]                  
  0B86  add byte ptr [bp + di + 0x50], ah       ; "nd C++ - Copyright 1994 Borland Intl."
  0B89  outsw dx, word ptr [si]                 
  0B8A  imul bp, word ptr [bp + 0x74], 0x694c   
  0B8F  jae 0xc05                               
  0B91  and byte ptr [bp + si], ch              
  0B93  add byte ptr [0x300], cl                
  0B97  add byte ptr [0x200], ah                
  0B9B  add byte ptr [bx], dh                   
  0B9E  xor al, byte ptr [bx + si]              
  0BA0  add byte ptr ds:[bx + si], al           
  0BA3  add byte ptr [bx + si], al              
  0BA5  add byte ptr [bx + si], al              
  0BA7  add byte ptr [bx + si], al              
  0BA9  add byte ptr [bx + si], al              
  0BAB  add byte ptr [bx + si], al              
  0BAD  add byte ptr [bp + di], al              
  0BAF  add byte ptr [bp + di], al              
  0BB1  add bh, bh                              ; cPointList::vf2
  0BB3  inc word ptr [bx + si]                  
  0BB5  add byte ptr [di], al                   
  0BB7  add byte ptr [bp + si], al              
  0BBA  arpl word ptr [bx + si + 0x6f], dx      ; " Intl."
  0BBD  imul bp, word ptr [bp + 0x74], 0x694c   
  0BC2  jae 0xc38                               
  0BC4  add byte ptr [bx + si], al              
  0BC6  db 0xff                                 
  0BC7  inc word ptr [bx + si]                  
  0BC9  add byte ptr [bx + si], al              
  0BCB  add byte ptr [bp + di], al              
  0BCD  add byte ptr [bx + si], al              
  0BCF  add byte ptr [bx + si], al              
  0BD1  add byte ptr [bx + si], al              
  0BD3  add byte ptr [bx + si], al              
  0BD5  add byte ptr [bx + si], al              
  0BD7  add byte ptr [bx + si], al              
  0BD9  add byte ptr [si - 0x6f30], cl          
  0BDD  inc bp                                  
  0BDE  push bp                                 
  0BDF  mov bp, sp                              
  0BE1  push ds                                 
  0BE2  mov ds, ax                              
  0BE4  push si                                 
  0BE5  push di                                 
  0BE6  mov ax, word ptr [bp + 6]               
  0BE9  or ax, word ptr [bp + 8]                
  0BEC  je 0xc22                                
  0BEE  sub word ptr ss:[0x10], 1               
  0BF4  sbb word ptr ss:[0x12], 0               
  0BFA  push 0                                  
  0BFC  push word ptr [bp + 8]                  
  0BFF  push word ptr [bp + 6]                  
  0C02  lcall 0, 0xffff                         ; cWorkList::vf2
  0C07  add sp, 6                               
  0C0A  test byte ptr [bp + 0xa], 1             
  0C0E  je 0xc20                                
  0C10  push word ptr [bp + 8]                  
  0C13  push word ptr [bp + 6]                  
  0C16  lcall 0, 0xffff                         ; operator_delete
  0C1B  add sp, 4                               
  0C1E  jmp 0xc24                               
L_0C20:
  0C20  jmp 0xc24                               
L_0C22:
  0C22  xor ax, ax                              
L_0C24:
  0C24  pop di                                  
  0C25  pop si                                  
  0C26  pop ds                                  
  0C27  pop bp                                  
  0C28  dec bp                                  
  0C29  retf                                    

;--- cMovImag::Init (seg16:0C2A) ------------------------------
  0C2A  mov ax, ss                              
  0C2C  nop                                     
  0C2D  inc bp                                  
  0C2E  push bp                                 
  0C2F  mov bp, sp                              
  0C31  push ds                                 
  0C32  mov ds, ax                              
  0C34  push si                                 
  0C35  push di                                 
  0C36  push word ptr [bp + 8]                  
  0C39  push word ptr [bp + 6]                  
  0C3C  lcall 0, 0xffff                         ; cGraphic::vf0
  0C41  add sp, 4                               
  0C44  les bx, ptr [bp + 6]                    
  0C47  mov word ptr es:[bx + 0x16], 0          
  0C4D  mov word ptr es:[bx + 0x14], 0          
  0C53  mov word ptr es:[bx + 0x1a], 0          
  0C59  mov word ptr es:[bx + 0x18], 0          
  0C5F  mov word ptr es:[bx + 0x1e], 0          
  0C65  mov word ptr es:[bx + 0x1c], 0          
  0C6B  mov word ptr es:[bx + 0x22], 0          
  0C71  mov word ptr es:[bx + 0x20], 0          
  0C77  mov word ptr es:[bx + 0x30], 0          
  0C7D  mov word ptr es:[bx + 0x2e], 0          
  0C83  mov word ptr es:[bx + 0x3e], 1          
  0C89  mov word ptr es:[bx + 0x42], 0          
  0C8F  mov word ptr es:[bx + 0x40], 0          
  0C95  mov word ptr es:[bx + 0x44], 0          
  0C9B  pop di                                  
  0C9C  pop si                                  
  0C9D  pop ds                                  
  0C9E  pop bp                                  
  0C9F  dec bp                                  
  0CA0  retf                                    

;--- sub_16_0CA1 (seg16:0CA1) ------------------------------
  0CA1  db 0xff                                 
  0CA2  inc word ptr [bx + si]                  
  0CA4  add byte ptr [bx - 0x5e0], al           
  0CA8  inc word ptr [bx + si]                  
  0CAA  add byte ptr [bx + si], al              
  0CAC  add byte ptr [bx + si], al              
  0CAE  add bh, bh                              ; seg3:13C9
  0CB0  inc word ptr [bx + si]                  
  0CB2  add byte ptr [bx - 0x9e0], al           
  0CB6  inc word ptr [bx + si]                  
  0CB8  add byte ptr [bx + si], al              
  0CBA  add byte ptr [bx + si], al              
  0CBC  add bh, bh                              ; seg3:13C9
  0CBE  inc word ptr [bx + si]                  
  0CC0  add byte ptr [bx - 0xde0], al           
  0CC4  inc word ptr [bx + si]                  
  0CC6  add byte ptr [bx + si], al              
  0CC8  add byte ptr [bx + si], al              
  0CCA  add bh, bh                              ; seg3:13C9
  0CCC  inc word ptr [bx + si]                  
  0CCE  add byte ptr [bx - 0x11e0], al          
  0CD2  inc word ptr [bx + si]                  
  0CD4  add byte ptr [bx + si], al              
  0CD6  add byte ptr [bx + si], al              
  0CD8  add bh, bh                              ; seg3:13C9
  0CDA  inc word ptr [bx + si]                  
  0CDC  add byte ptr [bx - 0x15e0], al          
  0CE0  inc word ptr [bx + si]                  
  0CE2  add byte ptr [bx + si], al              
  0CE4  add byte ptr [bx + si], al              
  0CE6  add byte ptr [bx + si], al              
  0CE8  add byte ptr [bx + si], al              
  0CEA  add ah, cl                              
  0CEC  inc word ptr [bx + si]                  
  0CEE  add byte ptr [di], al                   
  0CF0  add byte ptr [bx + si], al              
  0CF2  add bh, bh                              
  0CF4  inc word ptr [0x500]                    
  0CF8  add byte ptr [bx + si], al              
  0CFA  add bh, bh                              ; seg16:0CA1
  0CFC  inc word ptr [bx + si]                  
  0CFE  add byte ptr [di], al                   
  0D00  add byte ptr [bx + si], al              
  0D02  add bh, bh                              
  0D04  call word ptr [0x500]                   
  0D08  add byte ptr [bx + si], al              
  0D0A  add bh, bh                              ; seg16:0CAF
  0D0C  inc word ptr [bx + si]                  
  0D0E  add byte ptr [di], al                   
  0D10  add byte ptr [bx + si], al              
  0D12  add bh, bh                              
  0D14  jmp word ptr [0x500]                    
  0D18  add byte ptr [bx + si], al              
  0D1A  add bh, bh                              ; seg16:0CBD
  0D1C  inc word ptr [bx + si]                  
  0D1E  add byte ptr [di], al                   
  0D20  add byte ptr [bx + si], al              
  0D22  add bh, bh                              
  0D24  push word ptr [0x500]                   
  0D28  add byte ptr [bx + si], al              
  0D2A  add bh, bh                              ; seg16:0CCB
  0D2C  inc word ptr [bx + si]                  
  0D2E  add byte ptr [di], al                   
  0D30  add byte ptr [bx + si], al              
  0D32  add bh, bh                              
  0D34  inc word ptr [bp]                       
  0D37  add ax, 0                               
  0D3A  add bh, bh                              ; seg16:0CD9
  0D3C  dec word ptr [si - 0x6f30]              
  0D40  inc bp                                  
  0D41  push bp                                 
  0D42  mov bp, sp                              
  0D44  push ds                                 
  0D45  mov ds, ax                              
  0D47  sub sp, 0x32                            
  0D4A  push si                                 
  0D4B  push di                                 
  0D4C  mov ax, 0xffff                          ; SEG cMovImag::Init
  0D4F  mov bx, 0xffff                          ; seg16:0CE7
  0D52  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0D57  push word ptr [bp + 8]                  
  0D5A  push word ptr [bp + 6]                  
  0D5D  lcall 0, 0xffff                         ; cObject::vf1_nop
  0D62  add sp, 4                               
  0D65  push 0x15                               
  0D67  lcall 0, 0xffff                         ; operator_new
  0D6C  pop cx                                  
  0D6D  mov word ptr [bp - 4], dx               
  0D70  mov word ptr [bp - 6], ax               
  0D73  or ax, dx                               
  0D75  je 0xdb4                                
  0D77  mov word ptr [bp - 0x28], 0xe           
  0D7C  les bx, ptr [bp - 6]                    
  0D7F  mov word ptr es:[bx + 2], 0x82c9        
  0D85  add word ptr ss:[0x10], 1               
  0D8B  adc word ptr ss:[0x12], 0               
  0D91  mov word ptr es:[bx + 2], 0x82f4        
  0D97  add word ptr ss:[0x10], 1               
  0D9D  adc word ptr ss:[0x12], 0               
  0DA3  sub word ptr ss:[0x10], 2               
  0DA9  sbb word ptr ss:[0x12], 0               
  0DAF  mov word ptr [bp - 0x28], 6             
L_0DB4:
  0DB4  mov dx, word ptr [bp - 4]               
  0DB7  mov ax, word ptr [bp - 6]               
  0DBA  push dx                                 
  0DBB  push ax                                 
  0DBC  lcall 0, 0xffff                         ; ConstructObject
  0DC1  add sp, 4                               
  0DC4  les bx, ptr [bp + 6]                    
  0DC7  mov word ptr es:[bx + 0x16], dx         
  0DCB  mov word ptr es:[bx + 0x14], ax         
  0DCF  push 0xc                                
  0DD1  lcall 0, 0xffff                         ; operator_new
  0DD6  pop cx                                  
  0DD7  mov word ptr [bp - 8], dx               
  0DDA  mov word ptr [bp - 0xa], ax             
  0DDD  or ax, dx                               
  0DDF  je 0xe1e                                
  0DE1  mov word ptr [bp - 0x28], 0x1e          
  0DE6  les bx, ptr [bp - 0xa]                  
  0DE9  mov word ptr es:[bx + 2], 0x82c9        
  0DEF  add word ptr ss:[0x10], 1               
  0DF5  adc word ptr ss:[0x12], 0               
  0DFB  mov word ptr es:[bx + 2], 0x8308        
  0E01  add word ptr ss:[0x10], 1               
  0E07  adc word ptr ss:[0x12], 0               
  0E0D  sub word ptr ss:[0x10], 2               
  0E13  sbb word ptr ss:[0x12], 0               
  0E19  mov word ptr [bp - 0x28], 0x16          
L_0E1E:
  0E1E  mov dx, word ptr [bp - 8]               
  0E21  mov ax, word ptr [bp - 0xa]             
  0E24  push dx                                 
  0E25  push ax                                 
  0E26  lcall 0, 0xffff                         ; ConstructObject
  0E2B  add sp, 4                               
  0E2E  les bx, ptr [bp + 6]                    
  0E31  mov word ptr es:[bx + 0x1a], dx         
  0E35  mov word ptr es:[bx + 0x18], ax         
  0E39  push 0xc                                
  0E3B  lcall 0, 0xffff                         ; operator_new
  0E40  pop cx                                  
  0E41  mov word ptr [bp - 0xc], dx             
  0E44  mov word ptr [bp - 0xe], ax             
  0E47  or ax, dx                               
  0E49  je 0xe88                                
  0E4B  mov word ptr [bp - 0x28], 0x2e          
  0E50  les bx, ptr [bp - 0xe]                  
  0E53  mov word ptr es:[bx + 2], 0x82c9        
  0E59  add word ptr ss:[0x10], 1               
  0E5F  adc word ptr ss:[0x12], 0               
  0E65  mov word ptr es:[bx + 2], 0x8308        
  0E6B  add word ptr ss:[0x10], 1               
  0E71  adc word ptr ss:[0x12], 0               
  0E77  sub word ptr ss:[0x10], 2               
  0E7D  sbb word ptr ss:[0x12], 0               
  0E83  mov word ptr [bp - 0x28], 0x26          
L_0E88:
  0E88  mov dx, word ptr [bp - 0xc]             
  0E8B  mov ax, word ptr [bp - 0xe]             
  0E8E  push dx                                 
  0E8F  push ax                                 
  0E90  lcall 0, 0xffff                         ; ConstructObject
  0E95  add sp, 4                               
  0E98  les bx, ptr [bp + 6]                    
  0E9B  mov word ptr es:[bx + 0x1e], dx         
  0E9F  mov word ptr es:[bx + 0x1c], ax         
  0EA3  push 0xc                                
  0EA5  lcall 0, 0xffff                         ; operator_new
  0EAA  pop cx                                  
  0EAB  mov word ptr [bp - 0x10], dx            
  0EAE  mov word ptr [bp - 0x12], ax            
  0EB1  or ax, dx                               
  0EB3  je 0xef2                                
  0EB5  mov word ptr [bp - 0x28], 0x3e          
  0EBA  les bx, ptr [bp - 0x12]                 
  0EBD  mov word ptr es:[bx + 2], 0x82c9        
  0EC3  add word ptr ss:[0x10], 1               
  0EC9  adc word ptr ss:[0x12], 0               
  0ECF  mov word ptr es:[bx + 2], 0x8308        
  0ED5  add word ptr ss:[0x10], 1               
  0EDB  adc word ptr ss:[0x12], 0               
  0EE1  sub word ptr ss:[0x10], 2               
  0EE7  sbb word ptr ss:[0x12], 0               
  0EED  mov word ptr [bp - 0x28], 0x36          
L_0EF2:
  0EF2  mov dx, word ptr [bp - 0x10]            
  0EF5  mov ax, word ptr [bp - 0x12]            
  0EF8  push dx                                 
  0EF9  push ax                                 
  0EFA  lcall 0, 0xffff                         ; ConstructObject
  0EFF  add sp, 4                               
  0F02  les bx, ptr [bp + 6]                    
  0F05  mov word ptr es:[bx + 0x22], dx         
  0F09  mov word ptr es:[bx + 0x20], ax         
  0F0D  push 0xc                                
  0F0F  lcall 0, 0xffff                         ; operator_new
  0F14  pop cx                                  
  0F15  mov word ptr [bp - 0x14], dx            
  0F18  mov word ptr [bp - 0x16], ax            
  0F1B  or ax, dx                               
  0F1D  je 0xf5c                                
  0F1F  mov word ptr [bp - 0x28], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  0F24  les bx, ptr [bp - 0x16]                 
  0F27  mov word ptr es:[bx + 2], 0x82c9        
  0F2D  add word ptr ss:[0x10], 1               
  0F33  adc word ptr ss:[0x12], 0               
  0F39  mov word ptr es:[bx + 2], 0x8308        
  0F3F  add word ptr ss:[0x10], 1               
  0F45  adc word ptr ss:[0x12], 0               
  0F4B  sub word ptr ss:[0x10], 2               
  0F51  sbb word ptr ss:[0x12], 0               
  0F57  mov word ptr [bp - 0x28], 0x46          
L_0F5C:
  0F5C  mov dx, word ptr [bp - 0x14]            
  0F5F  mov ax, word ptr [bp - 0x16]            
  0F62  push dx                                 
  0F63  push ax                                 
  0F64  lcall 0, 0xffff                         ; ConstructObject
  0F69  add sp, 4                               
  0F6C  les bx, ptr [bp + 6]                    
  0F6F  mov word ptr es:[bx + 0x2c], dx         
  0F73  mov word ptr es:[bx + 0x2a], ax         
  0F77  mov ax, word ptr [bp - 0x34]            
  0F7A  mov word ptr ss:[0x14], ax              
  0F7E  pop di                                  
  0F7F  pop si                                  
  0F80  lea sp, [bp - 2]                        
  0F83  pop ds                                  
  0F84  pop bp                                  
  0F85  dec bp                                  
  0F86  retf                                    

;--- cMovImag::~cMovImag (seg16:0F87) ------------------------------
  0F87  mov ax, ss                              
  0F89  nop                                     
  0F8A  inc bp                                  
  0F8B  push bp                                 
  0F8C  mov bp, sp                              
  0F8E  push ds                                 
  0F8F  mov ds, ax                              
  0F91  push si                                 
  0F92  push di                                 
  0F93  sub word ptr ss:[0x10], 1               
  0F99  sbb word ptr ss:[0x12], 0               
  0F9F  mov ax, word ptr [bp + 6]               
  0FA2  or ax, word ptr [bp + 8]                
  0FA5  jne 0xfaa                               
  0FA7  jmp 0x1108                              
L_0FAA:
  0FAA  les bx, ptr [bp + 6]                    
  0FAD  mov word ptr es:[bx + 2], 0x84be        
  0FB3  mov ax, word ptr es:[bx + 0x40]         
  0FB7  or ax, word ptr es:[bx + 0x42]          
  0FBB  je 0xfdc                                
  0FBD  push word ptr es:[bx + 0x42]            
  0FC1  push word ptr es:[bx + 0x40]            
  0FC5  lcall 0, 0xffff                         ; operator_delete_far
  0FCA  add sp, 4                               
  0FCD  les bx, ptr [bp + 6]                    
  0FD0  mov word ptr es:[bx + 0x42], 0          
  0FD6  mov word ptr es:[bx + 0x40], 0          
L_0FDC:
  0FDC  les bx, ptr [bp + 6]                    
  0FDF  mov ax, word ptr es:[bx + 0x14]         
  0FE3  or ax, word ptr es:[bx + 0x16]          
  0FE7  je 0x1008                               
  0FE9  push word ptr es:[bx + 0x16]            
  0FED  push word ptr es:[bx + 0x14]            
  0FF1  lcall 0, 0xffff                         ; operator_delete_far
  0FF6  add sp, 4                               
  0FF9  les bx, ptr [bp + 6]                    
  0FFC  mov word ptr es:[bx + 0x16], 0          
  1002  mov word ptr es:[bx + 0x14], 0          
L_1008:
  1008  les bx, ptr [bp + 6]                    
  100B  mov ax, word ptr es:[bx + 0x18]         
  100F  or ax, word ptr es:[bx + 0x1a]          
  1013  je 0x1034                               
  1015  push word ptr es:[bx + 0x1a]            
  1019  push word ptr es:[bx + 0x18]            
  101D  lcall 0, 0xffff                         ; operator_delete_far
  1022  add sp, 4                               
  1025  les bx, ptr [bp + 6]                    
  1028  mov word ptr es:[bx + 0x1a], 0          
  102E  mov word ptr es:[bx + 0x18], 0          
L_1034:
  1034  les bx, ptr [bp + 6]                    
  1037  mov ax, word ptr es:[bx + 0x1c]         
  103B  or ax, word ptr es:[bx + 0x1e]          
  103F  je 0x1060                               
  1041  push word ptr es:[bx + 0x1e]            
  1045  push word ptr es:[bx + 0x1c]            
  1049  lcall 0, 0xffff                         ; operator_delete_far
  104E  add sp, 4                               
  1051  les bx, ptr [bp + 6]                    
  1054  mov word ptr es:[bx + 0x1e], 0          
  105A  mov word ptr es:[bx + 0x1c], 0          
L_1060:
  1060  les bx, ptr [bp + 6]                    
  1063  mov ax, word ptr es:[bx + 0x20]         
  1067  or ax, word ptr es:[bx + 0x22]          
  106B  je 0x108c                               
  106D  push word ptr es:[bx + 0x22]            
  1071  push word ptr es:[bx + 0x20]            
  1075  lcall 0, 0xffff                         ; operator_delete_far
  107A  add sp, 4                               
  107D  les bx, ptr [bp + 6]                    
  1080  mov word ptr es:[bx + 0x22], 0          
  1086  mov word ptr es:[bx + 0x20], 0          
L_108C:
  108C  les bx, ptr [bp + 6]                    
  108F  mov ax, word ptr es:[bx + 0x2a]         
  1093  or ax, word ptr es:[bx + 0x2c]          
  1097  je 0x10b8                               
  1099  push word ptr es:[bx + 0x2c]            
  109D  push word ptr es:[bx + 0x2a]            
  10A1  lcall 0, 0xffff                         ; operator_delete_far
  10A6  add sp, 4                               
  10A9  les bx, ptr [bp + 6]                    
  10AC  mov word ptr es:[bx + 0x2c], 0          
  10B2  mov word ptr es:[bx + 0x2a], 0          
L_10B8:
  10B8  les bx, ptr [bp + 6]                    
  10BB  mov ax, word ptr es:[bx + 0x2e]         
  10BF  or ax, word ptr es:[bx + 0x30]          
  10C3  je 0x10e4                               
  10C5  push word ptr es:[bx + 0x30]            
  10C9  push word ptr es:[bx + 0x2e]            
  10CD  lcall 0, 0xffff                         ; operator_delete_far
  10D2  add sp, 4                               
  10D5  les bx, ptr [bp + 6]                    
  10D8  mov word ptr es:[bx + 0x30], 0          
  10DE  mov word ptr es:[bx + 0x2e], 0          
L_10E4:
  10E4  push 0                                  
  10E6  push word ptr [bp + 8]                  
  10E9  push word ptr [bp + 6]                  
  10EC  lcall 0, 0xffff                         ; cGraphic::vf2
  10F1  add sp, 6                               
  10F4  test byte ptr [bp + 0xa], 1             
  10F8  je 0x1108                               
  10FA  push word ptr [bp + 8]                  
  10FD  push word ptr [bp + 6]                  
  1100  lcall 0, 0xffff                         ; operator_delete
  1105  add sp, 4                               
L_1108:
  1108  pop di                                  
  1109  pop si                                  
  110A  pop ds                                  
  110B  pop bp                                  
  110C  dec bp                                  
  110D  retf                                    

;--- cMovImag::Spawn (seg16:110E) ------------------------------
  110E  mov ax, ss                              
  1110  nop                                     
  1111  inc bp                                  
  1112  push bp                                 
  1113  mov bp, sp                              
  1115  push ds                                 
  1116  mov ds, ax                              
  1118  push si                                 
  1119  push di                                 
  111A  les bx, ptr [bp + 6]                    
  111D  les bx, ptr es:[bx + 0xc]               
  1121  cmp word ptr es:[bx + 0xe], 0x1fa4      
  1127  jl 0x1131                               
  1129  cmp word ptr es:[bx + 0xe], 0x1fa6      
  112F  jle 0x1148                              
L_1131:
  1131  les bx, ptr [bp + 6]                    
  1134  les bx, ptr es:[bx + 0xc]               
  1138  cmp word ptr es:[bx + 0xe], 0x2008      
  113E  jl 0x1151                               
  1140  cmp word ptr es:[bx + 0xe], 0x200a      
  1146  jg 0x1151                               
L_1148:
  1148  les bx, ptr [bp + 6]                    
  114B  mov word ptr es:[bx + 0x3e], 0          
L_1151:
  1151  les bx, ptr [bp + 6]                    
  1154  mov word ptr es:[bx + 0x44], 1          
  115A  mov word ptr es:[bx + 0x46], 0          
  1160  pop di                                  
  1161  pop si                                  
  1162  pop ds                                  
  1163  pop bp                                  
  1164  dec bp                                  
  1165  retf                                    

;--- cMovImag::Load (seg16:1166) ------------------------------
  1166  mov ax, ss                              
  1168  nop                                     
  1169  inc bp                                  
  116A  push bp                                 
  116B  mov bp, sp                              
  116D  push ds                                 
  116E  mov ds, ax                              
  1170  sub sp, 4                               
  1173  push si                                 
  1174  push di                                 
  1175  les bx, ptr [bp + 6]                    
  1178  mov bx, word ptr es:[bx + 0x46]         
  117C  cmp bx, 3                               
  117F  jbe 0x1184                              
  1181  jmp 0x12f5                              
L_1184:
  1184  add bx, bx                              
  1186  jmp word ptr cs:[bx + 0x130d]           
  118B  les bx, ptr [bp + 6]                    
  118E  push word ptr es:[bx + 0x16]            
  1192  push word ptr es:[bx + 0x14]            
  1196  les bx, ptr es:[bx + 0xc]               
  119A  push word ptr es:[bx + 0xe]             
  119E  les bx, ptr [bp + 6]                    
  11A1  push word ptr es:[bx + 6]               
  11A5  push word ptr es:[bx + 4]               
  11A9  lcall 0, 0xffff                         ; cArtFile::LoadImage
  11AE  add sp, 0xa                             
  11B1  les bx, ptr [bp + 6]                    
  11B4  push word ptr es:[bx + 0x16]            
  11B8  push word ptr es:[bx + 0x14]            
  11BC  lcall 0, 0xffff                         ; cImage::Rect
  11C1  add sp, 4                               
  11C4  mov word ptr [bp - 4], dx               
  11C7  mov word ptr [bp - 6], ax               
  11CA  les bx, ptr [bp + 6]                    
  11CD  push word ptr es:[bx + 0x1a]            
  11D1  push word ptr es:[bx + 0x18]            
  11D5  push dx                                 
  11D6  push ax                                 
  11D7  lcall 0, 0xffff                         ; cRect::Copy
  11DC  add sp, 8                               
  11DF  jmp 0x12fe                              
  11E2  les bx, ptr [bp + 6]                    
  11E5  push word ptr es:[bx + 0x16]            
  11E9  push word ptr es:[bx + 0x14]            
  11ED  lcall 0, 0xffff                         ; BuildMask
  11F2  add sp, 4                               
  11F5  les bx, ptr [bp + 6]                    
  11F8  mov word ptr es:[bx + 0x42], dx         
  11FC  mov word ptr es:[bx + 0x40], ax         
  1200  jmp 0x12fe                              
  1203  les bx, ptr [bp + 6]                    
  1206  mov ax, word ptr es:[bx + 0x2e]         
  120A  or ax, word ptr es:[bx + 0x30]          
  120E  je 0x122f                               
  1210  push word ptr es:[bx + 0x30]            
  1214  push word ptr es:[bx + 0x2e]            
  1218  lcall 0, 0xffff                         ; operator_delete_far
  121D  add sp, 4                               
  1220  les bx, ptr [bp + 6]                    
  1223  mov word ptr es:[bx + 0x30], 0          
  1229  mov word ptr es:[bx + 0x2e], 0          
L_122F:
  122F  les bx, ptr [bp + 6]                    
  1232  les bx, ptr es:[bx + 0xc]               
  1236  push word ptr es:[bx + 0x10]            
  123A  les bx, ptr [bp + 6]                    
  123D  push word ptr es:[bx + 6]               
  1241  push word ptr es:[bx + 4]               
  1245  lcall 0, 0xffff                         ; cArtFile::NewPointList
  124A  add sp, 6                               
  124D  les bx, ptr [bp + 6]                    
  1250  mov word ptr es:[bx + 0x30], dx         
  1254  mov word ptr es:[bx + 0x2e], ax         
  1258  push word ptr es:[bx + 0x30]            
  125C  push word ptr es:[bx + 0x2e]            
  1260  lcall 0, 0xffff                         ; cWorkList::Count
  1265  add sp, 4                               
  1268  les bx, ptr [bp + 6]                    
  126B  mov word ptr es:[bx + 0x28], ax         
  126F  mov word ptr es:[bx + 0x24], 0xffff     
  1275  jmp 0x12fe                              
  1278  push 0                                  
  127A  push 0                                  
  127C  push 0                                  
  127E  push 0                                  
  1280  les bx, ptr [bp + 6]                    
  1283  push word ptr es:[bx + 0x22]            
  1287  push word ptr es:[bx + 0x20]            
  128B  lcall 0, 0xffff                         ; cRect::Set
  1290  add sp, 0xc                             
  1293  lcall 0, 0xffff                         ; EngineTick
  1298  les bx, ptr [bp + 6]                    
  129B  mov word ptr es:[bx + 0x3c], dx         
  129F  mov word ptr es:[bx + 0x3a], ax         
  12A3  les bx, ptr es:[bx + 0xc]               
  12A7  mov cx, word ptr es:[bx + 6]            
  12AB  mov bx, word ptr es:[bx + 4]            
  12AF  sub bx, word ptr [bp + 0xa]             
  12B2  sbb cx, word ptr [bp + 0xc]             
  12B5  xor dx, dx                              
  12B7  mov ax, 0x3c                            
  12BA  lcall 0, 0xffff                         ; rtl_lmul
  12BF  les bx, ptr [bp + 6]                    
  12C2  mov word ptr es:[bx + 0x34], dx         
  12C6  mov word ptr es:[bx + 0x32], ax         
  12CA  les bx, ptr es:[bx + 0xc]               
  12CE  mov cx, word ptr es:[bx + 0xc]          
  12D2  mov bx, word ptr es:[bx + 0xa]          
  12D6  xor dx, dx                              
  12D8  mov ax, 0x3c                            
  12DB  lcall 0, 0xffff                         ; rtl_lmul
  12E0  les bx, ptr [bp + 6]                    
  12E3  add ax, word ptr es:[bx + 0x32]         
  12E7  adc dx, word ptr es:[bx + 0x34]         
  12EB  mov word ptr es:[bx + 0x38], dx         
  12EF  mov word ptr es:[bx + 0x36], ax         
  12F3  jmp 0x12fe                              
L_12F5:
  12F5  les bx, ptr [bp + 6]                    
  12F8  mov word ptr es:[bx + 0x44], 0          
L_12FE:
  12FE  les bx, ptr [bp + 6]                    
  1301  inc word ptr es:[bx + 0x46]             
  1305  pop di                                  
  1306  pop si                                  
  1307  pop cx                                  
  1308  pop cx                                  
  1309  pop ds                                  
  130A  pop bp                                  
  130B  dec bp                                  
  130C  retf                                    
  130D  mov dx, word ptr [bx + di]              
  130F  loop 0x1322                             
  1311  add dx, word ptr [bp + si]              
  1313  js 0x1327                               

;--- cMovImag::Move (seg16:1315) ------------------------------
  1315  mov ax, ss                              
  1317  nop                                     
  1318  inc bp                                  
  1319  push bp                                 
  131A  mov bp, sp                              
  131C  push ds                                 
  131D  mov ds, ax                              
  131F  sub sp, 0x28                            
L_1322:
  1322  push si                                 
  1323  push di                                 
  1324  mov word ptr [bp - 6], 0                
  1329  mov word ptr [bp - 8], 0                
  132E  lcall 0, 0xffff                         ; EngineTick
  1333  les bx, ptr [bp + 6]                    
  1336  sub ax, word ptr es:[bx + 0x3a]         
  133A  sbb dx, word ptr es:[bx + 0x3c]         
  133E  mov word ptr [bp - 0xa], dx             
  1341  mov word ptr [bp - 0xc], ax             
  1344  push word ptr es:[bx + 0x38]            
  1348  push word ptr es:[bx + 0x36]            
  134C  push dx                                 
  134D  push ax                                 
  134E  push word ptr es:[bx + 0x34]            
  1352  push word ptr es:[bx + 0x32]            
  1356  lcall 0, 0xffff                         ; Progress
  135B  add sp, 0xc                             
  135E  mov cx, ax                              
  1360  les bx, ptr [bp + 6]                    
  1363  cmp word ptr es:[bx + 0x24], cx         
  1367  je 0x139c                               
  1369  les bx, ptr [bp + 6]                    
  136C  mov word ptr es:[bx + 0x24], cx         
  1370  push 0                                  
  1372  push 0x3e9                              
  1375  mov ax, word ptr es:[bx + 0x28]         
  1379  cdq                                     
  137A  push ax                                 
  137B  mov ax, cx                              
  137D  push dx                                 
  137E  cdq                                     
  137F  pop cx                                  
  1380  pop bx                                  
  1381  lcall 0, 0xffff                         ; rtl_lmul
  1386  push dx                                 
  1387  push ax                                 
  1388  lcall 0, 0xffff                         ; rtl_ldiv
  138D  mov word ptr [bp - 4], ax               
  1390  les bx, ptr [bp + 6]                    
  1393  mov ax, word ptr es:[bx + 0x26]         
  1397  cmp ax, word ptr [bp - 4]               
  139A  jne 0x13a1                              
L_139C:
  139C  xor ax, ax                              
  139E  jmp 0x1539                              
L_13A1:
  13A1  push ss                                 
  13A2  lea ax, [bp - 0x2a]                     
  13A5  push ax                                 
  13A6  lcall 0, 0xffff                         ; PushErrorFrame
  13AB  add sp, 4                               
  13AE  push ss                                 
  13AF  lea ax, [bp - 0x28]                     
  13B2  push ax                                 
  13B3  lcall 0, 0xffff                         ; rtl_setjmp
  13B8  or ax, ax                               
  13BA  je 0x13bf                               
  13BC  jmp 0x1501                              
L_13BF:
  13BF  les bx, ptr [bp + 6]                    
  13C2  mov ax, word ptr [bp - 4]               
  13C5  mov word ptr es:[bx + 0x26], ax         
  13C9  push ax                                 
  13CA  push word ptr es:[bx + 0x30]            
  13CE  push word ptr es:[bx + 0x2e]            
  13D2  lcall 0, 0xffff                         ; cWorkList::At
  13D7  add sp, 6                               
  13DA  mov word ptr [bp - 6], dx               
  13DD  mov word ptr [bp - 8], ax               
  13E0  les bx, ptr [bp + 6]                    
  13E3  push word ptr es:[bx + 0x2c]            
  13E7  push word ptr es:[bx + 0x2a]            
  13EB  push word ptr es:[bx + 0x22]            
  13EF  push word ptr es:[bx + 0x20]            
  13F3  lcall 0, 0xffff                         ; cRect::Copy
  13F8  add sp, 8                               
  13FB  les bx, ptr [bp + 6]                    
  13FE  push word ptr es:[bx + 0x1a]            
  1402  push word ptr es:[bx + 0x18]            
  1406  push word ptr [bp - 6]                  
  1409  push word ptr [bp - 8]                  
  140C  lcall 0, 0xffff                         ; cRect::CentreOnPoint
  1411  add sp, 8                               
  1414  mov ax, word ptr [bp - 8]               
  1417  or ax, word ptr [bp - 6]                
  141A  je 0x142a                               
  141C  push word ptr [bp - 6]                  
  141F  push word ptr [bp - 8]                  
  1422  lcall 0, 0xffff                         ; operator_delete_far
  1427  add sp, 4                               
L_142A:
  142A  les bx, ptr [bp + 6]                    
  142D  push word ptr es:[bx + 0x22]            
  1431  push word ptr es:[bx + 0x20]            
  1435  les bx, ptr es:[bx + 8]                 
  1439  push word ptr es:[bx + 0x1c]            
  143D  push word ptr es:[bx + 0x1a]            
  1441  lcall 0, 0xffff                         ; cImage::Rect
  1446  add sp, 4                               
  1449  push dx                                 
  144A  push ax                                 
  144B  les bx, ptr [bp + 6]                    
  144E  push word ptr es:[bx + 0x1a]            
  1452  push word ptr es:[bx + 0x18]            
  1456  lcall 0, 0xffff                         ; cRect::Intersect
  145B  add sp, 0xc                             
  145E  or ax, ax                               
  1460  je 0x14bc                               
  1462  les bx, ptr [bp + 6]                    
  1465  push word ptr es:[bx + 0x1e]            
  1469  push word ptr es:[bx + 0x1c]            
  146D  push word ptr es:[bx + 0x22]            
  1471  push word ptr es:[bx + 0x20]            
  1475  lcall 0, 0xffff                         ; cRect::Copy
  147A  add sp, 8                               
  147D  les bx, ptr [bp + 6]                    
  1480  push word ptr es:[bx + 0x1a]            
  1484  push word ptr es:[bx + 0x18]            
  1488  lcall 0, 0xffff                         ; cRect::Top
  148D  add sp, 4                               
  1490  neg ax                                  
  1492  push ax                                 
  1493  les bx, ptr [bp + 6]                    
  1496  push word ptr es:[bx + 0x1a]            
  149A  push word ptr es:[bx + 0x18]            
  149E  lcall 0, 0xffff                         ; cRect::Left
  14A3  add sp, 4                               
  14A6  neg ax                                  
  14A8  push ax                                 
  14A9  les bx, ptr [bp + 6]                    
  14AC  push word ptr es:[bx + 0x1e]            
  14B0  push word ptr es:[bx + 0x1c]            
  14B4  lcall 0, 0xffff                         ; cRect::Offset
  14B9  add sp, 8                               
L_14BC:
  14BC  les bx, ptr [bp + 6]                    
  14BF  push word ptr es:[bx + 0x2c]            
  14C3  push word ptr es:[bx + 0x2a]            
  14C7  push word ptr es:[bx + 0x22]            
  14CB  push word ptr es:[bx + 0x20]            
  14CF  push word ptr es:[bx + 0x2c]            
  14D3  push word ptr es:[bx + 0x2a]            
  14D7  lcall 0, 0xffff                         ; cRect::Union
  14DC  add sp, 0xc                             
  14DF  les bx, ptr [bp + 6]                    
  14E2  push word ptr es:[bx + 0x2c]            
  14E6  push word ptr es:[bx + 0x2a]            
  14EA  push word ptr es:[bx + 0xa]             
  14EE  push word ptr es:[bx + 8]               
  14F2  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  14F7  add sp, 8                               
  14FA  lcall 0, 0xffff                         ; PopErrorFrame
  14FF  jmp 0x1536                              
L_1501:
  1501  mov ax, word ptr [bp - 8]               
  1504  or ax, word ptr [bp - 6]                
  1507  je 0x1517                               
  1509  push word ptr [bp - 6]                  
  150C  push word ptr [bp - 8]                  
  150F  lcall 0, 0xffff                         ; operator_delete_far
  1514  add sp, 4                               
L_1517:
  1517  cmp byte ptr [bp - 0x29], 0             
  151B  je 0x1536                               
  151D  lcall 0, 0xffff                         ; PopErrorFrame
  1522  push word ptr [0x9860]                  
  1526  push word ptr [0x985e]                  
  152A  push word ptr [0x985c]                  
  152E  lcall 0, 0xffff                         ; rtl_throw_helper
  1533  add sp, 6                               
L_1536:
  1536  mov ax, 1                               
L_1539:
  1539  pop di                                  
  153A  pop si                                  
  153B  lea sp, [bp - 2]                        
  153E  pop ds                                  
  153F  pop bp                                  
  1540  dec bp                                  
  1541  retf                                    

;--- cMovImag::Draw (seg16:1542) ------------------------------
  1542  mov ax, ss                              
  1544  nop                                     
  1545  inc bp                                  
  1546  push bp                                 
  1547  mov bp, sp                              
  1549  push ds                                 
  154A  mov ds, ax                              
  154C  push si                                 
  154D  push di                                 
  154E  les bx, ptr [bp + 6]                    
  1551  cmp word ptr es:[bx + 0x44], 0          
  1556  je 0x155b                               
  1558  jmp 0x1604                              
L_155B:
  155B  push 0                                  
  155D  push word ptr es:[bx + 0x22]            
  1561  push word ptr es:[bx + 0x20]            
  1565  push word ptr es:[bx + 0x1e]            
  1569  push word ptr es:[bx + 0x1c]            
  156D  les bx, ptr es:[bx + 8]                 
  1571  push word ptr es:[bx + 0x4a]            
  1575  push word ptr es:[bx + 0x48]            
  1579  les bx, ptr [bp + 6]                    
  157C  push word ptr es:[bx + 0x42]            
  1580  push word ptr es:[bx + 0x40]            
  1584  lcall 0, 0xffff                         ; BlitClipped
  1589  add sp, 0x12                            
  158C  les bx, ptr [bp + 6]                    
  158F  cmp word ptr es:[bx + 0x3e], 0          
  1594  je 0x15c2                               
  1596  push word ptr es:[bx + 0x22]            
  159A  push word ptr es:[bx + 0x20]            
  159E  push word ptr es:[bx + 0x22]            
  15A2  push word ptr es:[bx + 0x20]            
  15A6  les bx, ptr es:[bx + 8]                 
  15AA  push word ptr es:[bx + 0x4a]            
  15AE  push word ptr es:[bx + 0x48]            
  15B2  push word ptr es:[bx + 0x46]            
  15B6  push word ptr es:[bx + 0x44]            
  15BA  lcall 0, 0xffff                         ; BlitBackdrop
  15BF  add sp, 0x10                            
L_15C2:
  15C2  les bx, ptr [bp + 6]                    
  15C5  push word ptr es:[bx + 0x22]            
  15C9  push word ptr es:[bx + 0x20]            
  15CD  push word ptr es:[bx + 0x22]            
  15D1  push word ptr es:[bx + 0x20]            
  15D5  push word ptr es:[bx + 0x1e]            
  15D9  push word ptr es:[bx + 0x1c]            
  15DD  les bx, ptr es:[bx + 8]                 
  15E1  push word ptr es:[bx + 0x4a]            
  15E5  push word ptr es:[bx + 0x48]            
  15E9  push word ptr es:[bx + 0x18]            
  15ED  push word ptr es:[bx + 0x16]            
  15F1  les bx, ptr [bp + 6]                    
  15F4  push word ptr es:[bx + 0x16]            
  15F8  push word ptr es:[bx + 0x14]            
  15FC  lcall 0, 0xffff                         ; BlitMasked
  1601  add sp, 0x18                            
L_1604:
  1604  pop di                                  
  1605  pop si                                  
  1606  pop ds                                  
  1607  pop bp                                  
  1608  dec bp                                  
  1609  retf                                    

;--- cMovImag::Tick (seg16:160A) ------------------------------
  160A  mov ax, ss                              
  160C  nop                                     
  160D  inc bp                                  
  160E  push bp                                 
  160F  mov bp, sp                              
  1611  push ds                                 
  1612  mov ds, ax                              
  1614  push si                                 
  1615  push di                                 
  1616  les bx, ptr [bp + 6]                    
  1619  cmp word ptr es:[bx + 0x44], 0          
  161E  je 0x1633                               
  1620  push word ptr [bp + 0xc]                
  1623  push word ptr [bp + 0xa]                
  1626  push word ptr [bp + 8]                  
  1629  push bx                                 
  162A  mov bx, word ptr es:[bx + 2]            
  162E  lcall [bx + 0xc]                        
  1631  jmp 0x167f                              
L_1633:
  1633  les bx, ptr [bp + 6]                    
  1636  mov dx, word ptr es:[bx + 0x12]         
  163A  mov ax, word ptr es:[bx + 0x10]         
  163E  cmp dx, word ptr [bp + 0xc]             
  1641  jg 0x1669                               
  1643  jl 0x164a                               
  1645  cmp ax, word ptr [bp + 0xa]             
  1648  jae 0x1669                              
L_164A:
  164A  les bx, ptr [bp + 6]                    
  164D  push word ptr es:[bx + 0x2c]            
  1651  push word ptr es:[bx + 0x2a]            
  1655  push word ptr es:[bx + 0xa]             
  1659  push word ptr es:[bx + 8]               
  165D  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  1662  add sp, 8                               
  1665  xor ax, ax                              
  1667  jmp 0x1685                              
L_1669:
  1669  push word ptr [bp + 0xc]                
  166C  push word ptr [bp + 0xa]                
  166F  push word ptr [bp + 8]                  
  1672  push word ptr [bp + 6]                  
  1675  les bx, ptr [bp + 6]                    
  1678  mov bx, word ptr es:[bx + 2]            
  167C  lcall [bx + 0x10]                       
L_167F:
  167F  add sp, 8                               
  1682  mov ax, 1                               
L_1685:
  1685  pop di                                  
  1686  pop si                                  
  1687  pop ds                                  
  1688  pop bp                                  
  1689  dec bp                                  
  168A  retf                                    
