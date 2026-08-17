; ================ SEGMENT 11 (CODE) len=0x186E file=0x16A00 ================

;--- cJan::Init (seg11:0000) ------------------------------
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
  0079  mov word ptr es:[bx + 0x92], 0          
  0080  mov word ptr es:[bx + 0x90], 0          
  0087  mov word ptr es:[bx + 0x96], 0          
  008E  mov word ptr es:[bx + 0x94], 0          
  0095  mov word ptr es:[bx + 0x9a], 0          
  009C  mov word ptr es:[bx + 0x98], 0          
  00A3  pop di                                  
  00A4  pop si                                  
  00A5  pop ds                                  
  00A6  pop bp                                  
  00A7  dec bp                                  
  00A8  retf                                    

;--- sub_11_00A9 (seg11:00A9) ------------------------------
  00A9  db 0xff                                 
  00AA  inc word ptr [bx + si]                  
  00AC  add byte ptr [bx - 0x5e0], al           
  00B0  inc word ptr [bx + si]                  
  00B2  add byte ptr [bx + si], al              
  00B4  add byte ptr [bx + si], al              
  00B6  add bh, bh                              ; seg6:12AA
  00B8  inc word ptr [bx + si]                  
  00BA  add byte ptr [bx - 0x9e0], al           
  00BE  inc word ptr [bx + si]                  
  00C0  add byte ptr [bx + si], al              
  00C2  add byte ptr [bx + si], al              
  00C4  add byte ptr [bx + si], al              
  00C6  add byte ptr [bx + si], al              
  00C8  add al, bl                              
  00CA  inc word ptr [bx + si]                  
  00CC  add byte ptr [di], al                   
  00CE  add byte ptr [bx + si], al              
  00D0  add bh, bh                              
  00D2  inc word ptr [0x500]                    
  00D6  add byte ptr [bx + si], al              
  00D8  add bh, bh                              ; seg11:00A9
  00DA  inc word ptr [bx + si]                  
  00DC  add byte ptr [di], al                   
  00DE  add byte ptr [bx + si], al              
  00E0  add bh, bh                              
  00E2  call word ptr [0x500]                   
  00E6  add byte ptr [bx + si], al              
  00E8  add bh, bh                              ; seg11:00B7
  00EA  dec word ptr [si - 0x6f30]              
  00EE  inc bp                                  
  00EF  push bp                                 
  00F0  mov bp, sp                              
  00F2  push ds                                 
  00F3  mov ds, ax                              
  00F5  sub sp, 0x26                            
  00F8  push si                                 
  00F9  push di                                 
  00FA  mov ax, 0xffff                          ; SEG cJan::Init
  00FD  mov bx, 0xffff                          ; seg11:00C5
  0100  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0105  push word ptr [bp + 8]                  
  0108  push word ptr [bp + 6]                  
  010B  lcall 0, 0xffff                         ; cMonth::CreateMembers
  0110  add sp, 4                               
  0113  les bx, ptr [bp + 6]                    
  0116  mov word ptr es:[bx + 0xe], 0x3e8       
  011C  push 0xc                                
  011E  lcall 0, 0xffff                         ; operator_new
  0123  pop cx                                  
  0124  mov word ptr [bp - 4], dx               
  0127  mov word ptr [bp - 6], ax               
  012A  or ax, dx                               
  012C  je 0x16b                                
  012E  mov word ptr [bp - 0x1c], 0xe           
  0133  les bx, ptr [bp - 6]                    
  0136  mov word ptr es:[bx + 2], 0x82c9        
  013C  add word ptr ss:[0x10], 1               
  0142  adc word ptr ss:[0x12], 0               
  0148  mov word ptr es:[bx + 2], 0x85a2        
  014E  add word ptr ss:[0x10], 1               
  0154  adc word ptr ss:[0x12], 0               
  015A  sub word ptr ss:[0x10], 2               
  0160  sbb word ptr ss:[0x12], 0               
  0166  mov word ptr [bp - 0x1c], 6             
L_016B:
  016B  mov dx, word ptr [bp - 4]               
  016E  mov ax, word ptr [bp - 6]               
  0171  push dx                                 
  0172  push ax                                 
  0173  lcall 0, 0xffff                         ; ConstructObject
  0178  add sp, 4                               
  017B  les bx, ptr [bp + 6]                    
  017E  mov word ptr es:[bx + 0x7e], dx         
  0182  mov word ptr es:[bx + 0x7c], ax         
  0186  push 0xc                                
  0188  lcall 0, 0xffff                         ; operator_new
  018D  pop cx                                  
  018E  mov word ptr [bp - 8], dx               
  0191  mov word ptr [bp - 0xa], ax             
  0194  or ax, dx                               
  0196  je 0x1d5                                
  0198  mov word ptr [bp - 0x1c], 0x1e          
  019D  les bx, ptr [bp - 0xa]                  
  01A0  mov word ptr es:[bx + 2], 0x82c9        
  01A6  add word ptr ss:[0x10], 1               
  01AC  adc word ptr ss:[0x12], 0               
  01B2  mov word ptr es:[bx + 2], 0x85a2        
  01B8  add word ptr ss:[0x10], 1               
  01BE  adc word ptr ss:[0x12], 0               
  01C4  sub word ptr ss:[0x10], 2               
  01CA  sbb word ptr ss:[0x12], 0               
  01D0  mov word ptr [bp - 0x1c], 0x16          
L_01D5:
  01D5  mov dx, word ptr [bp - 8]               
  01D8  mov ax, word ptr [bp - 0xa]             
  01DB  push dx                                 
  01DC  push ax                                 
  01DD  lcall 0, 0xffff                         ; ConstructObject
  01E2  add sp, 4                               
  01E5  les bx, ptr [bp + 6]                    
  01E8  mov word ptr es:[bx + 0x82], dx         
  01ED  mov word ptr es:[bx + 0x80], ax         
  01F2  mov ax, word ptr [bp - 0x28]            
  01F5  mov word ptr ss:[0x14], ax              
  01F9  pop di                                  
  01FA  pop si                                  
  01FB  lea sp, [bp - 2]                        
  01FE  pop ds                                  
  01FF  pop bp                                  
  0200  dec bp                                  
  0201  retf                                    

;--- cJan::~cJan (seg11:0202) ------------------------------
  0202  mov ax, ss                              
  0204  nop                                     
  0205  inc bp                                  
  0206  push bp                                 
  0207  mov bp, sp                              
  0209  push ds                                 
  020A  mov ds, ax                              
  020C  push si                                 
  020D  push di                                 
  020E  sub word ptr ss:[0x10], 1               
  0214  sbb word ptr ss:[0x12], 0               
  021A  mov ax, word ptr [bp + 6]               
  021D  or ax, word ptr [bp + 8]                
  0220  jne 0x225                               
  0222  jmp 0x431                               
L_0225:
  0225  les bx, ptr [bp + 6]                    
  0228  mov word ptr es:[bx + 2], 0x88be        
  022E  mov ax, word ptr es:[bx + 0x78]         
  0232  or ax, word ptr es:[bx + 0x7a]          
  0236  je 0x257                                
  0238  push word ptr es:[bx + 0x7a]            
  023C  push word ptr es:[bx + 0x78]            
  0240  lcall 0, 0xffff                         ; operator_delete_far
  0245  add sp, 4                               
  0248  les bx, ptr [bp + 6]                    
  024B  mov word ptr es:[bx + 0x7a], 0          
  0251  mov word ptr es:[bx + 0x78], 0          
L_0257:
  0257  les bx, ptr [bp + 6]                    
  025A  mov ax, word ptr es:[bx + 0x74]         
  025E  or ax, word ptr es:[bx + 0x76]          
  0262  je 0x283                                
  0264  push word ptr es:[bx + 0x76]            
  0268  push word ptr es:[bx + 0x74]            
  026C  lcall 0, 0xffff                         ; operator_delete_far
  0271  add sp, 4                               
  0274  les bx, ptr [bp + 6]                    
  0277  mov word ptr es:[bx + 0x76], 0          
  027D  mov word ptr es:[bx + 0x74], 0          
L_0283:
  0283  les bx, ptr [bp + 6]                    
  0286  mov ax, word ptr es:[bx + 0x7c]         
  028A  or ax, word ptr es:[bx + 0x7e]          
  028E  je 0x2af                                
  0290  push word ptr es:[bx + 0x7e]            
  0294  push word ptr es:[bx + 0x7c]            
  0298  lcall 0, 0xffff                         ; operator_delete_far
  029D  add sp, 4                               
  02A0  les bx, ptr [bp + 6]                    
  02A3  mov word ptr es:[bx + 0x7e], 0          
  02A9  mov word ptr es:[bx + 0x7c], 0          
L_02AF:
  02AF  les bx, ptr [bp + 6]                    
  02B2  mov ax, word ptr es:[bx + 0x80]         
  02B7  or ax, word ptr es:[bx + 0x82]          
  02BC  je 0x2e1                                
  02BE  push word ptr es:[bx + 0x82]            
  02C3  push word ptr es:[bx + 0x80]            
  02C8  lcall 0, 0xffff                         ; operator_delete_far
  02CD  add sp, 4                               
  02D0  les bx, ptr [bp + 6]                    
  02D3  mov word ptr es:[bx + 0x82], 0          
  02DA  mov word ptr es:[bx + 0x80], 0          
L_02E1:
  02E1  les bx, ptr [bp + 6]                    
  02E4  mov ax, word ptr es:[bx + 0x84]         
  02E9  or ax, word ptr es:[bx + 0x86]          
  02EE  je 0x313                                
  02F0  push word ptr es:[bx + 0x86]            
  02F5  push word ptr es:[bx + 0x84]            
  02FA  lcall 0, 0xffff                         ; operator_delete_far
  02FF  add sp, 4                               
  0302  les bx, ptr [bp + 6]                    
  0305  mov word ptr es:[bx + 0x86], 0          
  030C  mov word ptr es:[bx + 0x84], 0          
L_0313:
  0313  les bx, ptr [bp + 6]                    
  0316  mov ax, word ptr es:[bx + 0x88]         
  031B  or ax, word ptr es:[bx + 0x8a]          
  0320  je 0x345                                
  0322  push word ptr es:[bx + 0x8a]            
  0327  push word ptr es:[bx + 0x88]            
  032C  lcall 0, 0xffff                         ; operator_delete_far
  0331  add sp, 4                               
  0334  les bx, ptr [bp + 6]                    
  0337  mov word ptr es:[bx + 0x8a], 0          
  033E  mov word ptr es:[bx + 0x88], 0          
L_0345:
  0345  les bx, ptr [bp + 6]                    
  0348  mov ax, word ptr es:[bx + 0x8c]         
  034D  or ax, word ptr es:[bx + 0x8e]          
  0352  je 0x377                                
  0354  push word ptr es:[bx + 0x8e]            
  0359  push word ptr es:[bx + 0x8c]            
  035E  lcall 0, 0xffff                         ; operator_delete_far
  0363  add sp, 4                               
  0366  les bx, ptr [bp + 6]                    
  0369  mov word ptr es:[bx + 0x8e], 0          
  0370  mov word ptr es:[bx + 0x8c], 0          
L_0377:
  0377  les bx, ptr [bp + 6]                    
  037A  mov ax, word ptr es:[bx + 0x90]         
  037F  or ax, word ptr es:[bx + 0x92]          
  0384  je 0x3a9                                
  0386  push word ptr es:[bx + 0x92]            
  038B  push word ptr es:[bx + 0x90]            
  0390  lcall 0, 0xffff                         ; operator_delete_far
  0395  add sp, 4                               
  0398  les bx, ptr [bp + 6]                    
  039B  mov word ptr es:[bx + 0x92], 0          
  03A2  mov word ptr es:[bx + 0x90], 0          
L_03A9:
  03A9  les bx, ptr [bp + 6]                    
  03AC  mov ax, word ptr es:[bx + 0x94]         
  03B1  or ax, word ptr es:[bx + 0x96]          
  03B6  je 0x3db                                
  03B8  push word ptr es:[bx + 0x96]            
  03BD  push word ptr es:[bx + 0x94]            
  03C2  lcall 0, 0xffff                         ; operator_delete_far
  03C7  add sp, 4                               
  03CA  les bx, ptr [bp + 6]                    
  03CD  mov word ptr es:[bx + 0x96], 0          
  03D4  mov word ptr es:[bx + 0x94], 0          
L_03DB:
  03DB  les bx, ptr [bp + 6]                    
  03DE  mov ax, word ptr es:[bx + 0x98]         
  03E3  or ax, word ptr es:[bx + 0x9a]          
  03E8  je 0x40d                                
  03EA  push word ptr es:[bx + 0x9a]            
  03EF  push word ptr es:[bx + 0x98]            
  03F4  lcall 0, 0xffff                         ; operator_delete_far
  03F9  add sp, 4                               
  03FC  les bx, ptr [bp + 6]                    
  03FF  mov word ptr es:[bx + 0x9a], 0          
  0406  mov word ptr es:[bx + 0x98], 0          
L_040D:
  040D  push 0                                  
  040F  push word ptr [bp + 8]                  
  0412  push word ptr [bp + 6]                  
  0415  lcall 0, 0xffff                         ; cMonth::Destroy
  041A  add sp, 6                               
  041D  test byte ptr [bp + 0xa], 1             
  0421  je 0x431                                
  0423  push word ptr [bp + 8]                  
  0426  push word ptr [bp + 6]                  
  0429  lcall 0, 0xffff                         ; operator_delete
  042E  add sp, 4                               
L_0431:
  0431  pop di                                  
  0432  pop si                                  
  0433  pop ds                                  
  0434  pop bp                                  
  0435  dec bp                                  
  0436  retf                                    

;--- cJan::Load (seg11:0437) ------------------------------
  0437  mov ax, ss                              
  0439  nop                                     
  043A  inc bp                                  
  043B  push bp                                 
  043C  mov bp, sp                              
  043E  push ds                                 
  043F  mov ds, ax                              
  0441  push si                                 
  0442  push di                                 
  0443  push word ptr [bp + 0xc]                
  0446  push word ptr [bp + 0xa]                
  0449  push word ptr [bp + 8]                  
  044C  push word ptr [bp + 6]                  
  044F  lcall 0, 0xffff                         ; cMonth::AttachArt
  0454  add sp, 8                               
  0457  les bx, ptr [bp + 6]                    
  045A  push word ptr es:[bx + 0x2e]            
  045E  push word ptr es:[bx + 0x2c]            
  0462  push 0x3e8                              
  0465  push word ptr es:[bx + 0x32]            
  0469  push word ptr es:[bx + 0x30]            
  046D  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  0472  add sp, 0xa                             
  0475  les bx, ptr [bp + 6]                    
  0478  push word ptr es:[bx + 0x3e]            
  047C  push word ptr es:[bx + 0x3c]            
  0480  push 0x3e8                              
  0483  push word ptr es:[bx + 0x32]            
  0487  push word ptr es:[bx + 0x30]            
  048B  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  0490  add sp, 0xa                             
  0493  les bx, ptr [bp + 6]                    
  0496  push word ptr es:[bx + 0x3a]            
  049A  push word ptr es:[bx + 0x38]            
  049E  push 0x3e8                              
  04A1  push word ptr es:[bx + 0x32]            
  04A5  push word ptr es:[bx + 0x30]            
  04A9  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  04AE  add sp, 0xa                             
  04B1  les bx, ptr [bp + 6]                    
  04B4  push word ptr es:[bx + 0x46]            
  04B8  push word ptr es:[bx + 0x44]            
  04BC  push 0x3ea                              
  04BF  push word ptr es:[bx + 0x32]            
  04C3  push word ptr es:[bx + 0x30]            
  04C7  lcall 0, 0xffff                         ; cArtFile::LoadImage
  04CC  add sp, 0xa                             
  04CF  pop di                                  
  04D0  pop si                                  
  04D1  pop ds                                  
  04D2  pop bp                                  
  04D3  dec bp                                  
  04D4  retf                                    

;--- sub_11_04D5 (seg11:04D5) ------------------------------
  04D5  db 0xff                                 
  04D6  inc word ptr [bx + si]                  
  04D8  add byte ptr [bx - 0x5e0], al           
  04DC  inc word ptr [bx + si]                  
  04DE  add byte ptr [bx + si], al              
  04E0  add byte ptr [bx + si], al              
  04E2  add bh, bh                              ; seg8:1B48
  04E4  inc word ptr [bx + si]                  
  04E6  add byte ptr [bx - 0x9e0], al           
  04EA  inc word ptr [bx + si]                  
  04EC  add byte ptr [bx + si], al              
  04EE  add byte ptr [bx + si], al              
  04F0  add bh, bh                              ; seg8:1B5B
  04F2  inc word ptr [bx + si]                  
  04F4  add byte ptr [bx - 0xde0], al           
  04F8  inc word ptr [bx + si]                  
  04FA  add byte ptr [bx + si], al              
  04FC  add byte ptr [bx + si], al              
  04FE  add bh, bh                              ; seg6:12E4
  0500  inc word ptr [bx + si]                  
  0502  add byte ptr [bx - 0x11e0], al          
  0506  inc word ptr [bx + si]                  
  0508  add byte ptr [bx + si], al              
  050A  add byte ptr [bx + si], al              
  050C  add bh, bh                              ; seg6:12E4
  050E  inc word ptr [bx + si]                  
  0510  add byte ptr [bx - 0x15e0], al          
  0514  inc word ptr [bx + si]                  
  0516  add byte ptr [bx + si], al              
  0518  add byte ptr [bx + si], al              
  051A  add bh, bh                              ; seg6:12BC
  051C  inc word ptr [bx + si]                  
  051E  add byte ptr [bx - 0x19e0], al          
  0522  inc word ptr [bx + si]                  
  0524  add byte ptr [bx + si], al              
  0526  add byte ptr [bx + si], al              
  0528  add bh, bh                              ; seg9:1A1A
  052A  inc word ptr [bx + si]                  
  052C  add byte ptr [bx - 0x1de0], al          
  0530  inc word ptr [bx + si]                  
  0532  add byte ptr [bx + si], al              
  0534  add byte ptr [bx + si], al              
  0536  add bh, bh                              ; seg6:12E4
  0538  inc word ptr [bx + si]                  
  053A  add byte ptr [bx - 0x21e0], al          
  053E  inc word ptr [bx + si]                  
  0540  add byte ptr [bx + si], al              
  0542  add byte ptr [bx + si], al              
  0544  add bh, bh                              ; seg8:1B6E
  0546  inc word ptr [bx + si]                  
  0548  add byte ptr [bx - 0x25e0], al          
  054C  inc word ptr [bx + si]                  
  054E  add byte ptr [bx + si], al              
  0550  add byte ptr [bx + si], al              
  0552  add bh, bh                              ; seg8:1B6E
  0554  inc word ptr [bx + si]                  
  0556  add byte ptr [bx - 0x29e0], al          
  055A  inc word ptr [bx + si]                  
  055C  add byte ptr [bx + si], al              
  055E  add byte ptr [bx + si], al              
  0560  add byte ptr [bx + si], al              
  0562  add byte ptr [bx + si], al              
  0564  add byte ptr [bx + si + 0xff], bh       
  0568  add byte ptr [di], al                   
  056A  add byte ptr [bx + si], al              
  056C  add bh, bh                              
  056E  inc word ptr [0x500]                    
  0572  add byte ptr [bx + si], al              
  0574  add bh, bh                              ; seg11:04D5
  0576  inc word ptr [bx + si]                  
  0578  add byte ptr [di], al                   
  057A  add byte ptr [bx + si], al              
  057C  add bh, bh                              
  057E  call word ptr [0x500]                   
  0582  add byte ptr [bx + si], al              
  0584  add bh, bh                              ; seg11:04E3
  0586  inc word ptr [bx + si]                  
  0588  add byte ptr [di], al                   
  058A  add byte ptr [bx + si], al              
  058C  add bh, bh                              
  058E  jmp word ptr [0x500]                    
  0592  add byte ptr [bx + si], al              
  0594  add bh, bh                              ; seg11:04F1
  0596  inc word ptr [bx + si]                  
  0598  add byte ptr [di], al                   
  059A  add byte ptr [bx + si], al              
  059C  add bh, bh                              
  059E  push word ptr [0x500]                   
  05A2  add byte ptr [bx + si], al              
  05A4  add bh, bh                              ; seg11:04FF
  05A6  inc word ptr [bx + si]                  
  05A8  add byte ptr [di], al                   
  05AA  add byte ptr [bx + si], al              
  05AC  add bh, bh                              
  05AE  inc word ptr [bp]                       
  05B1  add ax, 0                               
  05B4  add bh, bh                              ; seg11:050D
  05B6  inc word ptr [bx + si]                  
  05B8  add byte ptr [di], al                   
  05BA  add byte ptr [bx + si], al              
  05BC  add bh, bh                              
  05BE  call word ptr [bp]                      
  05C1  add ax, 0                               
  05C4  add bh, bh                              ; seg11:051B
  05C6  inc word ptr [bx + si]                  
  05C8  add byte ptr [di], al                   
  05CA  add byte ptr [bx + si], al              
  05CC  add bh, bh                              
  05CE  jmp word ptr [bp]                       
  05D1  add ax, 0                               
  05D4  add bh, bh                              ; seg11:0529
  05D6  inc word ptr [bx + si]                  
  05D8  add byte ptr [di], al                   
  05DA  add byte ptr [bx + si], al              
  05DC  add bh, bh                              
  05DE  push word ptr [bp]                      
  05E1  add ax, 0                               
  05E4  add bh, bh                              ; seg11:0537
  05E6  inc word ptr [bx + si]                  
  05E8  add byte ptr [di], al                   
  05EA  add byte ptr [bx + si], al              
  05EC  add bh, bh                              
  05EE  inc word ptr [bp + 0x500]               
  05F2  add byte ptr [bx + si], al              
  05F4  add bh, bh                              ; seg11:0545
  05F6  inc word ptr [bx + si]                  
  05F8  add byte ptr [di], al                   
  05FA  add byte ptr [bx + si], al              
  05FC  add bh, bh                              
  05FE  call word ptr [bp + 0x500]              
  0602  add byte ptr [bx + si], al              
  0604  add bh, bh                              ; seg11:0553
  0606  dec word ptr [si - 0x6f30]              
  060A  inc bp                                  
  060B  push bp                                 
  060C  mov bp, sp                              
  060E  push ds                                 
  060F  mov ds, ax                              
  0611  sub sp, 0x6e                            ; "d Intl."
  0614  push si                                 
  0615  push di                                 
  0616  mov ax, 0xffff                          ; SEG cJan::Init
  0619  mov bx, 0xffff                          ; seg11:0561
  061C  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0621  mov word ptr [bp - 0x4a], 0             
  0626  mov word ptr [bp - 0x4c], 0             ; "orland C++ - Copyright 1994 Borland Intl."
  062B  mov word ptr [bp - 0x4e], 0             ; "land C++ - Copyright 1994 Borland Intl."
  0630  mov word ptr [bp - 0x50], 0             ; "nd C++ - Copyright 1994 Borland Intl."
  0635  push ss                                 
  0636  lea ax, [bp - 0x70]                     ; "Intl."
  0639  push ax                                 
  063A  lcall 0, 0xffff                         ; PushErrorFrame
  063F  add sp, 4                               
  0642  push ss                                 
  0643  lea ax, [bp - 0x6e]                     ; "d Intl."
  0646  push ax                                 
  0647  lcall 0, 0xffff                         ; rtl_setjmp
  064C  or ax, ax                               
  064E  je 0x653                                
  0650  jmp 0xe69                               
L_0653:
  0653  push word ptr [bp + 0xc]                
  0656  push word ptr [bp + 0xa]                
  0659  lcall 0, 0xffff                         ; cArtEvent::Kind
  065E  add sp, 4                               
  0661  mov word ptr [bp - 0x52], ax            ; " C++ - Copyright 1994 Borland Intl."
  0664  mov cx, 0xa                             
  0667  mov bx, 0x1048                          
L_066A:
  066A  mov ax, word ptr cs:[bx]                
  066D  cmp ax, word ptr [bp - 0x52]            ; " C++ - Copyright 1994 Borland Intl."
  0670  je 0x67a                                
  0672  add bx, 2                               
  0675  loop 0x66a                              
  0677  jmp 0xe4b                               
L_067A:
  067A  jmp word ptr cs:[bx + 0x14]             
  067E  push 0x38                               
  0680  lcall 0, 0xffff                         ; operator_new
  0685  pop cx                                  
  0686  mov word ptr [bp - 4], dx               
  0689  mov word ptr [bp - 6], ax               
  068C  or ax, dx                               
  068E  je 0x6df                                
  0690  mov word ptr [bp - 0x3c], 0xe           
  0695  les bx, ptr [bp - 6]                    
  0698  mov word ptr es:[bx + 2], 0x82c9        
  069E  add word ptr ss:[0x10], 1               
  06A4  adc word ptr ss:[0x12], 0               
  06AA  mov word ptr es:[bx + 2], 0x853a        
  06B0  add word ptr ss:[0x10], 1               
  06B6  adc word ptr ss:[0x12], 0               
  06BC  mov word ptr es:[bx + 2], 0x854e        
  06C2  add word ptr ss:[0x10], 1               
  06C8  adc word ptr ss:[0x12], 0               
  06CE  sub word ptr ss:[0x10], 3               
  06D4  sbb word ptr ss:[0x12], 0               
  06DA  mov word ptr [bp - 0x3c], 6             
L_06DF:
  06DF  mov dx, word ptr [bp - 4]               
  06E2  mov ax, word ptr [bp - 6]               
  06E5  push dx                                 
  06E6  push ax                                 
  06E7  lcall 0, 0xffff                         ; ConstructObject
  06EC  add sp, 4                               
  06EF  les bx, ptr [bp + 6]                    
  06F2  mov word ptr es:[bx + 0x7a], dx         
  06F6  mov word ptr es:[bx + 0x78], ax         
  06FA  push word ptr [bp + 0xc]                
  06FD  push word ptr [bp + 0xa]                
  0700  push word ptr es:[bx + 0x32]            
  0704  push word ptr es:[bx + 0x30]            
  0708  push word ptr [bp + 8]                  
  070B  push bx                                 
  070C  push word ptr es:[bx + 0x7a]            
  0710  push word ptr es:[bx + 0x78]            
  0714  lcall 0, 0xffff                         ; cGraphic::Attach
  0719  add sp, 0x10                            
  071C  push 3                                  
  071E  push 5                                  
  0720  push word ptr [bp + 0x10]               
  0723  push word ptr [bp + 0xe]                
  0726  les bx, ptr [bp + 0xa]                  
  0729  push word ptr es:[bx + 0xe]             
  072D  les bx, ptr [bp + 6]                    
  0730  push word ptr es:[bx + 0x7a]            
  0734  push word ptr es:[bx + 0x78]            
  0738  jmp 0x803                               
  073B  push 0x38                               
  073D  lcall 0, 0xffff                         ; operator_new
  0742  pop cx                                  
  0743  mov word ptr [bp - 8], dx               
  0746  mov word ptr [bp - 0xa], ax             
  0749  or ax, dx                               
  074B  je 0x7ae                                
  074D  mov word ptr [bp - 0x3c], 0x1e          
  0752  les bx, ptr [bp - 0xa]                  
  0755  mov word ptr es:[bx + 2], 0x82c9        
  075B  add word ptr ss:[0x10], 1               
  0761  adc word ptr ss:[0x12], 0               
  0767  mov word ptr es:[bx + 2], 0x853a        
  076D  add word ptr ss:[0x10], 1               
  0773  adc word ptr ss:[0x12], 0               
  0779  mov word ptr es:[bx + 2], 0x854e        
  077F  add word ptr ss:[0x10], 1               
  0785  adc word ptr ss:[0x12], 0               
  078B  mov word ptr es:[bx + 2], 0x8656        
  0791  add word ptr ss:[0x10], 1               
  0797  adc word ptr ss:[0x12], 0               
  079D  sub word ptr ss:[0x10], 4               
  07A3  sbb word ptr ss:[0x12], 0               
  07A9  mov word ptr [bp - 0x3c], 0x16          
L_07AE:
  07AE  mov dx, word ptr [bp - 8]               
  07B1  mov ax, word ptr [bp - 0xa]             
  07B4  push dx                                 
  07B5  push ax                                 
  07B6  lcall 0, 0xffff                         ; ConstructObject
  07BB  add sp, 4                               
  07BE  les bx, ptr [bp + 6]                    
  07C1  mov word ptr es:[bx + 0x76], dx         
  07C5  mov word ptr es:[bx + 0x74], ax         
  07C9  push word ptr [bp + 0xc]                
  07CC  push word ptr [bp + 0xa]                
  07CF  push word ptr es:[bx + 0x32]            
  07D3  push word ptr es:[bx + 0x30]            
  07D7  push word ptr [bp + 8]                  
  07DA  push bx                                 
  07DB  push word ptr es:[bx + 0x76]            
  07DF  push word ptr es:[bx + 0x74]            
  07E3  lcall 0, 0xffff                         ; cGraphic::Attach
  07E8  add sp, 0x10                            
  07EB  push 3                                  
  07ED  push 3                                  
  07EF  push word ptr [bp + 0x10]               
  07F2  push word ptr [bp + 0xe]                
  07F5  push 0x9a                               
  07F8  les bx, ptr [bp + 6]                    
  07FB  push word ptr es:[bx + 0x76]            
  07FF  push word ptr es:[bx + 0x74]            
L_0803:
  0803  lcall 0, 0xffff                         ; cTDiss::Spawn
  0808  add sp, 0xe                             
  080B  push word ptr [bp + 8]                  
  080E  push word ptr [bp + 6]                  
  0811  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0816  add sp, 4                               
  0819  jmp 0xe61                               
  081C  push 0x32                               
  081E  lcall 0, 0xffff                         ; operator_new
  0823  pop cx                                  
  0824  mov word ptr [bp - 0xc], dx             
  0827  mov word ptr [bp - 0xe], ax             
  082A  or ax, dx                               
  082C  je 0x87d                                
  082E  mov word ptr [bp - 0x3c], 0x2e          
  0833  les bx, ptr [bp - 0xe]                  
  0836  mov word ptr es:[bx + 2], 0x82c9        
  083C  add word ptr ss:[0x10], 1               
  0842  adc word ptr ss:[0x12], 0               
  0848  mov word ptr es:[bx + 2], 0x853a        
  084E  add word ptr ss:[0x10], 1               
  0854  adc word ptr ss:[0x12], 0               
  085A  mov word ptr es:[bx + 2], 0x8602        
  0860  add word ptr ss:[0x10], 1               
  0866  adc word ptr ss:[0x12], 0               
  086C  sub word ptr ss:[0x10], 3               
  0872  sbb word ptr ss:[0x12], 0               
  0878  mov word ptr [bp - 0x3c], 0x26          
L_087D:
  087D  mov dx, word ptr [bp - 0xc]             
  0880  mov ax, word ptr [bp - 0xe]             
  0883  push dx                                 
  0884  push ax                                 
  0885  lcall 0, 0xffff                         ; ConstructObject
  088A  add sp, 4                               
  088D  mov word ptr [bp - 0x4a], dx            
  0890  mov word ptr [bp - 0x4c], ax            ; "orland C++ - Copyright 1994 Borland Intl."
  0893  push word ptr [bp + 0xc]                
  0896  push word ptr [bp + 0xa]                
  0899  les bx, ptr [bp + 6]                    
  089C  push word ptr es:[bx + 0x32]            
  08A0  push word ptr es:[bx + 0x30]            
  08A4  push word ptr [bp + 8]                  
  08A7  push bx                                 
  08A8  push dx                                 
  08A9  push ax                                 
  08AA  lcall 0, 0xffff                         ; cGraphic::Attach
  08AF  add sp, 0x10                            
  08B2  push word ptr [bp + 0x10]               
  08B5  push word ptr [bp + 0xe]                
  08B8  push word ptr [bp - 0x4a]               
  08BB  push word ptr [bp - 0x4c]               ; "orland C++ - Copyright 1994 Borland Intl."
  08BE  lcall 0, 0xffff                         ; cCloud::Load
  08C3  add sp, 8                               
  08C6  push word ptr [bp - 0x4a]               
  08C9  push word ptr [bp - 0x4c]               ; "orland C++ - Copyright 1994 Borland Intl."
  08CC  les bx, ptr [bp + 6]                    
  08CF  push word ptr es:[bx + 0x7e]            
  08D3  push word ptr es:[bx + 0x7c]            
  08D7  lcall 0, 0xffff                         ; cList::Append
  08DC  add sp, 8                               
  08DF  jmp 0xe61                               
  08E2  push 0x1c                               
  08E4  lcall 0, 0xffff                         ; operator_new
  08E9  pop cx                                  
  08EA  mov word ptr [bp - 0x10], dx            
  08ED  mov word ptr [bp - 0x12], ax            
  08F0  or ax, dx                               
  08F2  je 0x943                                
  08F4  mov word ptr [bp - 0x3c], 0x3e          
  08F9  les bx, ptr [bp - 0x12]                 
  08FC  mov word ptr es:[bx + 2], 0x82c9        
  0902  add word ptr ss:[0x10], 1               
  0908  adc word ptr ss:[0x12], 0               
  090E  mov word ptr es:[bx + 2], 0x853a        
  0914  add word ptr ss:[0x10], 1               
  091A  adc word ptr ss:[0x12], 0               
  0920  mov word ptr es:[bx + 2], 0x84f6        
  0926  add word ptr ss:[0x10], 1               
  092C  adc word ptr ss:[0x12], 0               
  0932  sub word ptr ss:[0x10], 3               
  0938  sbb word ptr ss:[0x12], 0               
  093E  mov word ptr [bp - 0x3c], 0x36          
L_0943:
  0943  mov dx, word ptr [bp - 0x10]            
  0946  mov ax, word ptr [bp - 0x12]            
  0949  push dx                                 
  094A  push ax                                 
  094B  lcall 0, 0xffff                         ; ConstructObject
  0950  add sp, 4                               
  0953  mov word ptr [bp - 0x4e], dx            ; "land C++ - Copyright 1994 Borland Intl."
  0956  mov word ptr [bp - 0x50], ax            ; "nd C++ - Copyright 1994 Borland Intl."
  0959  push word ptr [bp + 0xc]                
  095C  push word ptr [bp + 0xa]                
  095F  les bx, ptr [bp + 6]                    
  0962  push word ptr es:[bx + 0x32]            
  0966  push word ptr es:[bx + 0x30]            
  096A  push word ptr [bp + 8]                  
  096D  push bx                                 
  096E  push dx                                 
  096F  push ax                                 
  0970  lcall 0, 0xffff                         ; cGraphic::Attach
  0975  add sp, 0x10                            
  0978  push 1                                  
  097A  les bx, ptr [bp + 0xa]                  
  097D  push word ptr es:[bx + 0xe]             
  0981  push word ptr [bp - 0x4e]               ; "land C++ - Copyright 1994 Borland Intl."
  0984  push word ptr [bp - 0x50]               ; "nd C++ - Copyright 1994 Borland Intl."
  0987  les bx, ptr [bp - 0x50]                 ; "nd C++ - Copyright 1994 Borland Intl."
  098A  mov bx, word ptr es:[bx + 2]            
  098E  lcall [bx + 0xc]                        
  0991  add sp, 8                               
  0994  push word ptr [bp - 0x4e]               ; "land C++ - Copyright 1994 Borland Intl."
  0997  push word ptr [bp - 0x50]               ; "nd C++ - Copyright 1994 Borland Intl."
  099A  les bx, ptr [bp + 6]                    
  099D  push word ptr es:[bx + 0x82]            
  09A2  push word ptr es:[bx + 0x80]            
  09A7  lcall 0, 0xffff                         ; cList::Append
  09AC  add sp, 8                               
  09AF  jmp 0xe61                               
  09B2  push 0x1c                               
  09B4  lcall 0, 0xffff                         ; operator_new
  09B9  pop cx                                  
  09BA  mov word ptr [bp - 0x14], dx            
  09BD  mov word ptr [bp - 0x16], ax            
  09C0  or ax, dx                               
  09C2  je 0xa13                                
  09C4  mov word ptr [bp - 0x3c], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  09C9  les bx, ptr [bp - 0x16]                 
  09CC  mov word ptr es:[bx + 2], 0x82c9        
  09D2  add word ptr ss:[0x10], 1               
  09D8  adc word ptr ss:[0x12], 0               
  09DE  mov word ptr es:[bx + 2], 0x853a        
  09E4  add word ptr ss:[0x10], 1               
  09EA  adc word ptr ss:[0x12], 0               
  09F0  mov word ptr es:[bx + 2], 0x84f6        
  09F6  add word ptr ss:[0x10], 1               
  09FC  adc word ptr ss:[0x12], 0               
  0A02  sub word ptr ss:[0x10], 3               
  0A08  sbb word ptr ss:[0x12], 0               
  0A0E  mov word ptr [bp - 0x3c], 0x46          
L_0A13:
  0A13  mov dx, word ptr [bp - 0x14]            
  0A16  mov ax, word ptr [bp - 0x16]            
  0A19  push dx                                 
  0A1A  push ax                                 
  0A1B  lcall 0, 0xffff                         ; ConstructObject
  0A20  add sp, 4                               
  0A23  les bx, ptr [bp + 6]                    
  0A26  mov word ptr es:[bx + 0x92], dx         
  0A2B  mov word ptr es:[bx + 0x90], ax         
  0A30  push word ptr [bp + 0xc]                
  0A33  push word ptr [bp + 0xa]                
  0A36  push word ptr es:[bx + 0x32]            
  0A3A  push word ptr es:[bx + 0x30]            
  0A3E  push word ptr [bp + 8]                  
  0A41  push bx                                 
  0A42  push word ptr es:[bx + 0x92]            
  0A47  push word ptr es:[bx + 0x90]            
  0A4C  lcall 0, 0xffff                         ; cGraphic::Attach
  0A51  add sp, 0x10                            
  0A54  push 1                                  
  0A56  push 0x3fd                              
  0A59  les bx, ptr [bp + 6]                    
  0A5C  push word ptr es:[bx + 0x92]            
  0A61  push word ptr es:[bx + 0x90]            
  0A66  les bx, ptr es:[bx + 0x90]              
  0A6B  jmp 0xcc1                               
  0A6E  push 0x38                               
  0A70  lcall 0, 0xffff                         ; operator_new
  0A75  pop cx                                  
  0A76  mov word ptr [bp - 0x18], dx            
  0A79  mov word ptr [bp - 0x1a], ax            
  0A7C  or ax, dx                               
  0A7E  je 0xacf                                
  0A80  mov word ptr [bp - 0x3c], 0x5e          ; "ight 1994 Borland Intl."
  0A85  les bx, ptr [bp - 0x1a]                 
  0A88  mov word ptr es:[bx + 2], 0x82c9        
  0A8E  add word ptr ss:[0x10], 1               
  0A94  adc word ptr ss:[0x12], 0               
  0A9A  mov word ptr es:[bx + 2], 0x853a        
  0AA0  add word ptr ss:[0x10], 1               
  0AA6  adc word ptr ss:[0x12], 0               
  0AAC  mov word ptr es:[bx + 2], 0x854e        
  0AB2  add word ptr ss:[0x10], 1               
  0AB8  adc word ptr ss:[0x12], 0               
  0ABE  sub word ptr ss:[0x10], 3               
  0AC4  sbb word ptr ss:[0x12], 0               
  0ACA  mov word ptr [bp - 0x3c], 0x56          ; " - Copyright 1994 Borland Intl."
L_0ACF:
  0ACF  mov dx, word ptr [bp - 0x18]            
  0AD2  mov ax, word ptr [bp - 0x1a]            
  0AD5  push dx                                 
  0AD6  push ax                                 
  0AD7  lcall 0, 0xffff                         ; ConstructObject
  0ADC  add sp, 4                               
  0ADF  les bx, ptr [bp + 6]                    
  0AE2  mov word ptr es:[bx + 0x8e], dx         
  0AE7  mov word ptr es:[bx + 0x8c], ax         
  0AEC  push word ptr [bp + 0xc]                
  0AEF  push word ptr [bp + 0xa]                
  0AF2  push word ptr es:[bx + 0x32]            
  0AF6  push word ptr es:[bx + 0x30]            
  0AFA  push word ptr [bp + 8]                  
  0AFD  push bx                                 
  0AFE  push word ptr es:[bx + 0x8e]            
  0B03  push word ptr es:[bx + 0x8c]            
  0B08  lcall 0, 0xffff                         ; cGraphic::Attach
  0B0D  add sp, 0x10                            
  0B10  push 1                                  
  0B12  push 2                                  
  0B14  push word ptr [bp + 0x10]               
  0B17  push word ptr [bp + 0xe]                
  0B1A  push 0x3fc                              
  0B1D  les bx, ptr [bp + 6]                    
  0B20  push word ptr es:[bx + 0x8e]            
  0B25  push word ptr es:[bx + 0x8c]            
  0B2A  jmp 0x803                               
  0B2D  push 0x40                               
  0B2F  lcall 0, 0xffff                         ; operator_new
  0B34  pop cx                                  
  0B35  mov word ptr [bp - 0x1c], dx            
  0B38  mov word ptr [bp - 0x1e], ax            
  0B3B  or ax, dx                               
  0B3D  je 0xba0                                
  0B3F  mov word ptr [bp - 0x3c], 0x6e          ; "d Intl."
  0B44  les bx, ptr [bp - 0x1e]                 
  0B47  mov word ptr es:[bx + 2], 0x82c9        
  0B4D  add word ptr ss:[0x10], 1               
  0B53  adc word ptr ss:[0x12], 0               
  0B59  mov word ptr es:[bx + 2], 0x853a        
  0B5F  add word ptr ss:[0x10], 1               
  0B65  adc word ptr ss:[0x12], 0               
  0B6B  mov word ptr es:[bx + 2], 0x8616        
  0B71  add word ptr ss:[0x10], 1               
  0B77  adc word ptr ss:[0x12], 0               
  0B7D  mov word ptr es:[bx + 2], 0x86be        
  0B83  add word ptr ss:[0x10], 1               
  0B89  adc word ptr ss:[0x12], 0               
  0B8F  sub word ptr ss:[0x10], 4               
  0B95  sbb word ptr ss:[0x12], 0               
  0B9B  mov word ptr [bp - 0x3c], 0x66          ; "4 Borland Intl."
L_0BA0:
  0BA0  mov dx, word ptr [bp - 0x1c]            
  0BA3  mov ax, word ptr [bp - 0x1e]            
  0BA6  push dx                                 
  0BA7  push ax                                 
  0BA8  lcall 0, 0xffff                         ; ConstructObject
  0BAD  add sp, 4                               
  0BB0  les bx, ptr [bp + 6]                    
  0BB3  mov word ptr es:[bx + 0x86], dx         
  0BB8  mov word ptr es:[bx + 0x84], ax         
  0BBD  push word ptr [bp + 0xc]                
  0BC0  push word ptr [bp + 0xa]                
  0BC3  push word ptr es:[bx + 0x32]            
  0BC7  push word ptr es:[bx + 0x30]            
  0BCB  push word ptr [bp + 8]                  
  0BCE  push bx                                 
  0BCF  push word ptr es:[bx + 0x86]            
  0BD4  push word ptr es:[bx + 0x84]            
  0BD9  lcall 0, 0xffff                         ; cGraphic::Attach
  0BDE  add sp, 0x10                            
  0BE1  push 0xc0                               
  0BE4  push 0x47e                              
  0BE7  push 7                                  
  0BE9  push 0x47e                              
  0BEC  les bx, ptr [bp + 6]                    
  0BEF  push word ptr es:[bx + 0x86]            
  0BF4  push word ptr es:[bx + 0x84]            
  0BF9  lcall 0, 0xffff                         ; cSStar::Spawn
  0BFE  add sp, 0xc                             
  0C01  jmp 0xe61                               
  0C04  push 0x1c                               
  0C06  lcall 0, 0xffff                         ; operator_new
  0C0B  pop cx                                  
  0C0C  mov word ptr [bp - 0x20], dx            
  0C0F  mov word ptr [bp - 0x22], ax            
  0C12  or ax, dx                               
  0C14  je 0xc65                                
  0C16  mov word ptr [bp - 0x3c], 0x7e          
  0C1B  les bx, ptr [bp - 0x22]                 
  0C1E  mov word ptr es:[bx + 2], 0x82c9        
  0C24  add word ptr ss:[0x10], 1               
  0C2A  adc word ptr ss:[0x12], 0               
  0C30  mov word ptr es:[bx + 2], 0x853a        
  0C36  add word ptr ss:[0x10], 1               
  0C3C  adc word ptr ss:[0x12], 0               
  0C42  mov word ptr es:[bx + 2], 0x84f6        
  0C48  add word ptr ss:[0x10], 1               
  0C4E  adc word ptr ss:[0x12], 0               
  0C54  sub word ptr ss:[0x10], 3               
  0C5A  sbb word ptr ss:[0x12], 0               
  0C60  mov word ptr [bp - 0x3c], 0x76          
L_0C65:
  0C65  mov dx, word ptr [bp - 0x20]            
  0C68  mov ax, word ptr [bp - 0x22]            
  0C6B  push dx                                 
  0C6C  push ax                                 
  0C6D  lcall 0, 0xffff                         ; ConstructObject
  0C72  add sp, 4                               
  0C75  les bx, ptr [bp + 6]                    
  0C78  mov word ptr es:[bx + 0x8a], dx         
  0C7D  mov word ptr es:[bx + 0x88], ax         
  0C82  push word ptr [bp + 0xc]                
  0C85  push word ptr [bp + 0xa]                
  0C88  push word ptr es:[bx + 0x32]            
  0C8C  push word ptr es:[bx + 0x30]            
  0C90  push word ptr [bp + 8]                  
  0C93  push bx                                 
  0C94  push word ptr es:[bx + 0x8a]            
  0C99  push word ptr es:[bx + 0x88]            
  0C9E  lcall 0, 0xffff                         ; cGraphic::Attach
  0CA3  add sp, 0x10                            
  0CA6  push 1                                  
  0CA8  les bx, ptr [bp + 0xa]                  
  0CAB  push word ptr es:[bx + 0xe]             
  0CAF  les bx, ptr [bp + 6]                    
  0CB2  push word ptr es:[bx + 0x8a]            
  0CB7  push word ptr es:[bx + 0x88]            
  0CBC  les bx, ptr es:[bx + 0x88]              
L_0CC1:
  0CC1  mov bx, word ptr es:[bx + 2]            
  0CC5  lcall [bx + 0xc]                        
  0CC8  add sp, 8                               
  0CCB  jmp 0xe61                               
  0CCE  push 0x3e                               
  0CD0  lcall 0, 0xffff                         ; operator_new
  0CD5  pop cx                                  
  0CD6  mov word ptr [bp - 0x24], dx            
  0CD9  mov word ptr [bp - 0x26], ax            
  0CDC  or ax, dx                               
  0CDE  je 0xd2f                                
  0CE0  mov word ptr [bp - 0x3c], 0x8e          
  0CE5  les bx, ptr [bp - 0x26]                 
  0CE8  mov word ptr es:[bx + 2], 0x82c9        
  0CEE  add word ptr ss:[0x10], 1               
  0CF4  adc word ptr ss:[0x12], 0               
  0CFA  mov word ptr es:[bx + 2], 0x853a        
  0D00  add word ptr ss:[0x10], 1               
  0D06  adc word ptr ss:[0x12], 0               
  0D0C  mov word ptr es:[bx + 2], 0x8642        
  0D12  add word ptr ss:[0x10], 1               
  0D18  adc word ptr ss:[0x12], 0               
  0D1E  sub word ptr ss:[0x10], 3               
  0D24  sbb word ptr ss:[0x12], 0               
  0D2A  mov word ptr [bp - 0x3c], 0x86          
L_0D2F:
  0D2F  mov dx, word ptr [bp - 0x24]            
  0D32  mov ax, word ptr [bp - 0x26]            
  0D35  push dx                                 
  0D36  push ax                                 
  0D37  lcall 0, 0xffff                         ; ConstructObject
  0D3C  add sp, 4                               
  0D3F  les bx, ptr [bp + 6]                    
  0D42  mov word ptr es:[bx + 0x96], dx         
  0D47  mov word ptr es:[bx + 0x94], ax         
  0D4C  push word ptr [bp + 0xc]                
  0D4F  push word ptr [bp + 0xa]                
  0D52  push word ptr es:[bx + 0x32]            
  0D56  push word ptr es:[bx + 0x30]            
  0D5A  push word ptr [bp + 8]                  
  0D5D  push bx                                 
  0D5E  push word ptr es:[bx + 0x96]            
  0D63  push word ptr es:[bx + 0x94]            
  0D68  lcall 0, 0xffff                         ; cGraphic::Attach
  0D6D  add sp, 0x10                            
  0D70  push 0x4b0                              
  0D73  push word ptr [bp + 0x10]               
  0D76  push word ptr [bp + 0xe]                
  0D79  les bx, ptr [bp + 6]                    
  0D7C  push word ptr es:[bx + 0x96]            
  0D81  push word ptr es:[bx + 0x94]            
  0D86  jmp 0xe41                               
  0D89  push 0x3e                               
  0D8B  lcall 0, 0xffff                         ; operator_new
  0D90  pop cx                                  
  0D91  mov word ptr [bp - 0x28], dx            
  0D94  mov word ptr [bp - 0x2a], ax            
  0D97  or ax, dx                               
  0D99  je 0xdea                                
  0D9B  mov word ptr [bp - 0x3c], 0x9e          
  0DA0  les bx, ptr [bp - 0x2a]                 
  0DA3  mov word ptr es:[bx + 2], 0x82c9        
  0DA9  add word ptr ss:[0x10], 1               
  0DAF  adc word ptr ss:[0x12], 0               
  0DB5  mov word ptr es:[bx + 2], 0x853a        
  0DBB  add word ptr ss:[0x10], 1               
  0DC1  adc word ptr ss:[0x12], 0               
  0DC7  mov word ptr es:[bx + 2], 0x8642        
  0DCD  add word ptr ss:[0x10], 1               
  0DD3  adc word ptr ss:[0x12], 0               
  0DD9  sub word ptr ss:[0x10], 3               
  0DDF  sbb word ptr ss:[0x12], 0               
  0DE5  mov word ptr [bp - 0x3c], 0x96          
L_0DEA:
  0DEA  mov dx, word ptr [bp - 0x28]            
  0DED  mov ax, word ptr [bp - 0x2a]            
  0DF0  push dx                                 
  0DF1  push ax                                 
  0DF2  lcall 0, 0xffff                         ; ConstructObject
  0DF7  add sp, 4                               
  0DFA  les bx, ptr [bp + 6]                    
  0DFD  mov word ptr es:[bx + 0x9a], dx         
  0E02  mov word ptr es:[bx + 0x98], ax         
  0E07  push word ptr [bp + 0xc]                
  0E0A  push word ptr [bp + 0xa]                
  0E0D  push word ptr es:[bx + 0x32]            
  0E11  push word ptr es:[bx + 0x30]            
  0E15  push word ptr [bp + 8]                  
  0E18  push bx                                 
  0E19  push word ptr es:[bx + 0x9a]            
  0E1E  push word ptr es:[bx + 0x98]            
  0E23  lcall 0, 0xffff                         ; cGraphic::Attach
  0E28  add sp, 0x10                            
  0E2B  push 0x4b0                              
  0E2E  push word ptr [bp + 0x10]               
  0E31  push word ptr [bp + 0xe]                
  0E34  les bx, ptr [bp + 6]                    
  0E37  push word ptr es:[bx + 0x9a]            
  0E3C  push word ptr es:[bx + 0x98]            
L_0E41:
  0E41  lcall 0, 0xffff                         ; cMoon::Load
  0E46  add sp, 0xa                             
  0E49  jmp 0xe61                               
L_0E4B:
  0E4B  mov ax, word ptr [bp + 0xa]             
  0E4E  or ax, word ptr [bp + 0xc]              
  0E51  je 0xe61                                
  0E53  push word ptr [bp + 0xc]                
  0E56  push word ptr [bp + 0xa]                
  0E59  lcall 0, 0xffff                         ; operator_delete_far
  0E5E  add sp, 4                               
L_0E61:
  0E61  lcall 0, 0xffff                         ; PopErrorFrame
  0E66  jmp 0x1038                              
L_0E69:
  0E69  mov ax, word ptr [bp - 0x50]            ; "nd C++ - Copyright 1994 Borland Intl."
  0E6C  or ax, word ptr [bp - 0x4e]             ; "land C++ - Copyright 1994 Borland Intl."
  0E6F  je 0xe7f                                
  0E71  push word ptr [bp - 0x4e]               ; "land C++ - Copyright 1994 Borland Intl."
  0E74  push word ptr [bp - 0x50]               ; "nd C++ - Copyright 1994 Borland Intl."
  0E77  lcall 0, 0xffff                         ; operator_delete_far
  0E7C  add sp, 4                               
L_0E7F:
  0E7F  mov ax, word ptr [bp - 0x4c]            ; "orland C++ - Copyright 1994 Borland Intl."
  0E82  or ax, word ptr [bp - 0x4a]             
  0E85  je 0xe95                                
  0E87  push word ptr [bp - 0x4a]               
  0E8A  push word ptr [bp - 0x4c]               ; "orland C++ - Copyright 1994 Borland Intl."
  0E8D  lcall 0, 0xffff                         ; operator_delete_far
  0E92  add sp, 4                               
L_0E95:
  0E95  les bx, ptr [bp + 6]                    
  0E98  mov ax, word ptr es:[bx + 0x78]         
  0E9C  or ax, word ptr es:[bx + 0x7a]          
  0EA0  je 0xec1                                
  0EA2  push word ptr es:[bx + 0x7a]            
  0EA6  push word ptr es:[bx + 0x78]            
  0EAA  lcall 0, 0xffff                         ; operator_delete_far
  0EAF  add sp, 4                               
  0EB2  les bx, ptr [bp + 6]                    
  0EB5  mov word ptr es:[bx + 0x7a], 0          
  0EBB  mov word ptr es:[bx + 0x78], 0          
L_0EC1:
  0EC1  les bx, ptr [bp + 6]                    
  0EC4  mov ax, word ptr es:[bx + 0x74]         
  0EC8  or ax, word ptr es:[bx + 0x76]          
  0ECC  je 0xeed                                
  0ECE  push word ptr es:[bx + 0x76]            
  0ED2  push word ptr es:[bx + 0x74]            
  0ED6  lcall 0, 0xffff                         ; operator_delete_far
  0EDB  add sp, 4                               
  0EDE  les bx, ptr [bp + 6]                    
  0EE1  mov word ptr es:[bx + 0x76], 0          
  0EE7  mov word ptr es:[bx + 0x74], 0          
L_0EED:
  0EED  les bx, ptr [bp + 6]                    
  0EF0  mov ax, word ptr es:[bx + 0x84]         
  0EF5  or ax, word ptr es:[bx + 0x86]          
  0EFA  je 0xf1f                                
  0EFC  push word ptr es:[bx + 0x86]            
  0F01  push word ptr es:[bx + 0x84]            
  0F06  lcall 0, 0xffff                         ; operator_delete_far
  0F0B  add sp, 4                               
  0F0E  les bx, ptr [bp + 6]                    
  0F11  mov word ptr es:[bx + 0x86], 0          
  0F18  mov word ptr es:[bx + 0x84], 0          
L_0F1F:
  0F1F  les bx, ptr [bp + 6]                    
  0F22  mov ax, word ptr es:[bx + 0x88]         
  0F27  or ax, word ptr es:[bx + 0x8a]          
  0F2C  je 0xf51                                
  0F2E  push word ptr es:[bx + 0x8a]            
  0F33  push word ptr es:[bx + 0x88]            
  0F38  lcall 0, 0xffff                         ; operator_delete_far
  0F3D  add sp, 4                               
  0F40  les bx, ptr [bp + 6]                    
  0F43  mov word ptr es:[bx + 0x8a], 0          
  0F4A  mov word ptr es:[bx + 0x88], 0          
L_0F51:
  0F51  les bx, ptr [bp + 6]                    
  0F54  mov ax, word ptr es:[bx + 0x8c]         
  0F59  or ax, word ptr es:[bx + 0x8e]          
  0F5E  je 0xf83                                
  0F60  push word ptr es:[bx + 0x8e]            
  0F65  push word ptr es:[bx + 0x8c]            
  0F6A  lcall 0, 0xffff                         ; operator_delete_far
  0F6F  add sp, 4                               
  0F72  les bx, ptr [bp + 6]                    
  0F75  mov word ptr es:[bx + 0x8e], 0          
  0F7C  mov word ptr es:[bx + 0x8c], 0          
L_0F83:
  0F83  les bx, ptr [bp + 6]                    
  0F86  mov ax, word ptr es:[bx + 0x90]         
  0F8B  or ax, word ptr es:[bx + 0x92]          
  0F90  je 0xfb5                                
  0F92  push word ptr es:[bx + 0x92]            
  0F97  push word ptr es:[bx + 0x90]            
  0F9C  lcall 0, 0xffff                         ; operator_delete_far
  0FA1  add sp, 4                               
  0FA4  les bx, ptr [bp + 6]                    
  0FA7  mov word ptr es:[bx + 0x92], 0          
  0FAE  mov word ptr es:[bx + 0x90], 0          
L_0FB5:
  0FB5  les bx, ptr [bp + 6]                    
  0FB8  mov ax, word ptr es:[bx + 0x94]         
  0FBD  or ax, word ptr es:[bx + 0x96]          
  0FC2  je 0xfe7                                
  0FC4  push word ptr es:[bx + 0x96]            
  0FC9  push word ptr es:[bx + 0x94]            
  0FCE  lcall 0, 0xffff                         ; operator_delete_far
  0FD3  add sp, 4                               
  0FD6  les bx, ptr [bp + 6]                    
  0FD9  mov word ptr es:[bx + 0x96], 0          
  0FE0  mov word ptr es:[bx + 0x94], 0          
L_0FE7:
  0FE7  les bx, ptr [bp + 6]                    
  0FEA  mov ax, word ptr es:[bx + 0x98]         
  0FEF  or ax, word ptr es:[bx + 0x9a]          
  0FF4  je 0x1019                               
  0FF6  push word ptr es:[bx + 0x9a]            
  0FFB  push word ptr es:[bx + 0x98]            
  1000  lcall 0, 0xffff                         ; operator_delete_far
  1005  add sp, 4                               
  1008  les bx, ptr [bp + 6]                    
  100B  mov word ptr es:[bx + 0x9a], 0          
  1012  mov word ptr es:[bx + 0x98], 0          
L_1019:
  1019  cmp byte ptr [bp - 0x6f], 0             ; " Intl."
  101D  je 0x1038                               
  101F  lcall 0, 0xffff                         ; PopErrorFrame
  1024  push word ptr [0x9860]                  
  1028  push word ptr [0x985e]                  
  102C  push word ptr [0x985c]                  
  1030  lcall 0, 0xffff                         ; rtl_throw_helper
  1035  add sp, 6                               
L_1038:
  1038  mov ax, word ptr [bp - 0x48]            
  103B  mov word ptr ss:[0x14], ax              
  103F  pop di                                  
  1040  pop si                                  
  1041  lea sp, [bp - 2]                        
  1044  pop ds                                  
  1045  pop bp                                  
  1046  dec bp                                  
  1047  retf                                    
  1048  add ax, 0x900                           
  104B  add byte ptr [bp + di], cl              
  104D  add byte ptr [bp + di], dl              
  104F  add byte ptr [bx], dl                   
  1051  add byte ptr [bx + di], ah              
  1053  add byte ptr [bp + si], ah              
  1055  add byte ptr [si], ah                   
  1057  add byte ptr [di], ah                   
  1059  add byte ptr [0x3b00], ah               
  105D  pop es                                  
  105E  jle 0x1066                              
  1060  sbb al, 8                               
  1062  sub ax, 0xe20b                          
  1065  or byte ptr [bp + 0xa], ch              
  1068  add al, 0xc                             
  106A  mov dl, 9                               
  106C  into                                    
  106D  or al, 0x89                             
  106F  or ax, 0xd08c                           
  1072  nop                                     
  1073  inc bp                                  
  1074  push bp                                 
  1075  mov bp, sp                              
  1077  push ds                                 
  1078  mov ds, ax                              
  107A  sub sp, 8                               
  107D  push si                                 
  107E  push di                                 
  107F  les bx, ptr [bp + 6]                    
  1082  mov ax, word ptr es:[bx + 0x88]         
  1087  or ax, word ptr es:[bx + 0x8a]          
  108C  je 0x10a7                               
  108E  push word ptr es:[bx + 0x8a]            
  1093  push word ptr es:[bx + 0x88]            
  1098  les bx, ptr es:[bx + 0x88]              
  109D  mov bx, word ptr es:[bx + 2]            
  10A1  lcall [bx + 0x10]                       
  10A4  add sp, 4                               
L_10A7:
  10A7  les bx, ptr [bp + 6]                    
  10AA  push word ptr es:[bx + 0x82]            
  10AF  push word ptr es:[bx + 0x80]            
  10B4  lcall 0, 0xffff                         ; cList::Count
  10B9  add sp, 4                               
  10BC  mov word ptr [bp - 4], ax               
  10BF  mov word ptr [bp - 6], 0                
  10C4  jmp 0x10fd                              
L_10C6:
  10C6  push word ptr [bp - 6]                  
  10C9  les bx, ptr [bp + 6]                    
  10CC  push word ptr es:[bx + 0x82]            
  10D1  push word ptr es:[bx + 0x80]            
  10D6  les bx, ptr es:[bx + 0x80]              
  10DB  mov bx, word ptr es:[bx + 2]            
  10DF  lcall [bx + 0xc]                        
  10E2  add sp, 6                               
  10E5  mov word ptr [bp - 8], dx               
  10E8  mov word ptr [bp - 0xa], ax             
  10EB  push dx                                 
  10EC  push ax                                 
  10ED  les bx, ptr [bp - 0xa]                  
  10F0  mov bx, word ptr es:[bx + 2]            
  10F4  lcall [bx + 0x10]                       
  10F7  add sp, 4                               
  10FA  inc word ptr [bp - 6]                   
L_10FD:
  10FD  mov ax, word ptr [bp - 6]               
  1100  cmp ax, word ptr [bp - 4]               
  1103  jl 0x10c6                               
  1105  les bx, ptr [bp + 6]                    
  1108  mov ax, word ptr es:[bx + 0x98]         
  110D  or ax, word ptr es:[bx + 0x9a]          
  1112  je 0x1126                               
  1114  push word ptr es:[bx + 0x9a]            
  1119  push word ptr es:[bx + 0x98]            
  111E  lcall 0, 0xffff                         ; cMoon::Draw
  1123  add sp, 4                               
L_1126:
  1126  les bx, ptr [bp + 6]                    
  1129  mov ax, word ptr es:[bx + 0x78]         
  112D  or ax, word ptr es:[bx + 0x7a]          
  1131  je 0x1141                               
  1133  push word ptr es:[bx + 0x7a]            
  1137  push word ptr es:[bx + 0x78]            
  113B  les bx, ptr es:[bx + 0x78]              
  113F  jmp 0x115a                              
L_1141:
  1141  les bx, ptr [bp + 6]                    
  1144  mov ax, word ptr es:[bx + 0x74]         
  1148  or ax, word ptr es:[bx + 0x76]          
  114C  je 0x1164                               
  114E  push word ptr es:[bx + 0x76]            
  1152  push word ptr es:[bx + 0x74]            
  1156  les bx, ptr es:[bx + 0x74]              
L_115A:
  115A  mov bx, word ptr es:[bx + 2]            
  115E  lcall [bx + 0x10]                       
  1161  add sp, 4                               
L_1164:
  1164  les bx, ptr [bp + 6]                    
  1167  mov ax, word ptr es:[bx + 0x84]         
  116C  or ax, word ptr es:[bx + 0x86]          
  1171  je 0x118c                               
  1173  push word ptr es:[bx + 0x86]            
  1178  push word ptr es:[bx + 0x84]            
  117D  les bx, ptr es:[bx + 0x84]              
  1182  mov bx, word ptr es:[bx + 2]            
  1186  lcall [bx + 0x1c]                       
  1189  add sp, 4                               
L_118C:
  118C  les bx, ptr [bp + 6]                    
  118F  mov ax, word ptr es:[bx + 0x94]         
  1194  or ax, word ptr es:[bx + 0x96]          
  1199  je 0x11ad                               
  119B  push word ptr es:[bx + 0x96]            
  11A0  push word ptr es:[bx + 0x94]            
  11A5  lcall 0, 0xffff                         ; cMoon::Draw
  11AA  add sp, 4                               
L_11AD:
  11AD  les bx, ptr [bp + 6]                    
  11B0  mov ax, word ptr es:[bx + 0x8c]         
  11B5  or ax, word ptr es:[bx + 0x8e]          
  11BA  je 0x11d5                               
  11BC  push word ptr es:[bx + 0x8e]            
  11C1  push word ptr es:[bx + 0x8c]            
  11C6  les bx, ptr es:[bx + 0x8c]              
  11CB  mov bx, word ptr es:[bx + 2]            
  11CF  lcall [bx + 0x10]                       
  11D2  add sp, 4                               
L_11D5:
  11D5  les bx, ptr [bp + 6]                    
  11D8  mov ax, word ptr es:[bx + 0x90]         
  11DD  or ax, word ptr es:[bx + 0x92]          
  11E2  je 0x11fd                               
  11E4  push word ptr es:[bx + 0x92]            
  11E9  push word ptr es:[bx + 0x90]            
  11EE  les bx, ptr es:[bx + 0x90]              
  11F3  mov bx, word ptr es:[bx + 2]            
  11F7  lcall [bx + 0x10]                       
  11FA  add sp, 4                               
L_11FD:
  11FD  les bx, ptr [bp + 6]                    
  1200  push word ptr es:[bx + 0x7e]            
  1204  push word ptr es:[bx + 0x7c]            
  1208  lcall 0, 0xffff                         ; cList::Count
  120D  add sp, 4                               
  1210  mov word ptr [bp - 4], ax               
  1213  mov word ptr [bp - 6], 0                
  1218  jmp 0x1243                              
L_121A:
  121A  push word ptr [bp - 6]                  
  121D  les bx, ptr [bp + 6]                    
  1220  push word ptr es:[bx + 0x7e]            
  1224  push word ptr es:[bx + 0x7c]            
  1228  les bx, ptr es:[bx + 0x7c]              
  122C  mov bx, word ptr es:[bx + 2]            
  1230  lcall [bx + 0xc]                        
  1233  add sp, 6                               
  1236  push dx                                 
  1237  push ax                                 
  1238  lcall 0, 0xffff                         ; cCloud::Draw
  123D  add sp, 4                               
  1240  inc word ptr [bp - 6]                   
L_1243:
  1243  mov ax, word ptr [bp - 6]               
  1246  cmp ax, word ptr [bp - 4]               
  1249  jl 0x121a                               
  124B  les bx, ptr [bp + 6]                    
  124E  mov ax, word ptr es:[bx + 0x78]         
  1252  or ax, word ptr es:[bx + 0x7a]          
  1256  je 0x1266                               
  1258  push word ptr es:[bx + 0x7a]            
  125C  push word ptr es:[bx + 0x78]            
  1260  les bx, ptr es:[bx + 0x78]              
  1264  jmp 0x127f                              
L_1266:
  1266  les bx, ptr [bp + 6]                    
  1269  mov ax, word ptr es:[bx + 0x74]         
  126D  or ax, word ptr es:[bx + 0x76]          
  1271  je 0x1289                               
  1273  push word ptr es:[bx + 0x76]            
  1277  push word ptr es:[bx + 0x74]            
  127B  les bx, ptr es:[bx + 0x74]              
L_127F:
  127F  mov bx, word ptr es:[bx + 2]            
  1283  lcall [bx + 0x14]                       
  1286  add sp, 4                               
L_1289:
  1289  pop di                                  
  128A  pop si                                  
  128B  lea sp, [bp - 2]                        
  128E  pop ds                                  
  128F  pop bp                                  
  1290  dec bp                                  
  1291  retf                                    

;--- cJan::Reset (seg11:1292) ------------------------------
  1292  mov ax, ss                              
  1294  nop                                     
  1295  inc bp                                  
  1296  push bp                                 
  1297  mov bp, sp                              
  1299  push ds                                 
  129A  mov ds, ax                              
  129C  push si                                 
  129D  push di                                 
  129E  les bx, ptr [bp + 6]                    
  12A1  mov ax, word ptr es:[bx + 0x78]         
  12A5  or ax, word ptr es:[bx + 0x7a]          
  12A9  je 0x12ca                               
  12AB  push word ptr es:[bx + 0x7a]            
  12AF  push word ptr es:[bx + 0x78]            
  12B3  lcall 0, 0xffff                         ; operator_delete_far
  12B8  add sp, 4                               
  12BB  les bx, ptr [bp + 6]                    
  12BE  mov word ptr es:[bx + 0x7a], 0          
  12C4  mov word ptr es:[bx + 0x78], 0          
L_12CA:
  12CA  les bx, ptr [bp + 6]                    
  12CD  mov ax, word ptr es:[bx + 0x74]         
  12D1  or ax, word ptr es:[bx + 0x76]          
  12D5  je 0x12f6                               
  12D7  push word ptr es:[bx + 0x76]            
  12DB  push word ptr es:[bx + 0x74]            
  12DF  lcall 0, 0xffff                         ; operator_delete_far
  12E4  add sp, 4                               
  12E7  les bx, ptr [bp + 6]                    
  12EA  mov word ptr es:[bx + 0x76], 0          
  12F0  mov word ptr es:[bx + 0x74], 0          
L_12F6:
  12F6  les bx, ptr [bp + 6]                    
  12F9  push word ptr es:[bx + 0x7e]            
  12FD  push word ptr es:[bx + 0x7c]            
  1301  lcall 0, 0xffff                         ; cList::Clear
  1306  add sp, 4                               
  1309  les bx, ptr [bp + 6]                    
  130C  push word ptr es:[bx + 0x82]            
  1311  push word ptr es:[bx + 0x80]            
  1316  lcall 0, 0xffff                         ; cList::Clear
  131B  add sp, 4                               
  131E  les bx, ptr [bp + 6]                    
  1321  mov ax, word ptr es:[bx + 0x84]         
  1326  or ax, word ptr es:[bx + 0x86]          
  132B  je 0x1350                               
  132D  push word ptr es:[bx + 0x86]            
  1332  push word ptr es:[bx + 0x84]            
  1337  lcall 0, 0xffff                         ; operator_delete_far
  133C  add sp, 4                               
  133F  les bx, ptr [bp + 6]                    
  1342  mov word ptr es:[bx + 0x86], 0          
  1349  mov word ptr es:[bx + 0x84], 0          
L_1350:
  1350  les bx, ptr [bp + 6]                    
  1353  mov ax, word ptr es:[bx + 0x88]         
  1358  or ax, word ptr es:[bx + 0x8a]          
  135D  je 0x1382                               
  135F  push word ptr es:[bx + 0x8a]            
  1364  push word ptr es:[bx + 0x88]            
  1369  lcall 0, 0xffff                         ; operator_delete_far
  136E  add sp, 4                               
  1371  les bx, ptr [bp + 6]                    
  1374  mov word ptr es:[bx + 0x8a], 0          
  137B  mov word ptr es:[bx + 0x88], 0          
L_1382:
  1382  les bx, ptr [bp + 6]                    
  1385  mov ax, word ptr es:[bx + 0x8c]         
  138A  or ax, word ptr es:[bx + 0x8e]          
  138F  je 0x13b4                               
  1391  push word ptr es:[bx + 0x8e]            
  1396  push word ptr es:[bx + 0x8c]            
  139B  lcall 0, 0xffff                         ; operator_delete_far
  13A0  add sp, 4                               
  13A3  les bx, ptr [bp + 6]                    
  13A6  mov word ptr es:[bx + 0x8e], 0          
  13AD  mov word ptr es:[bx + 0x8c], 0          
L_13B4:
  13B4  les bx, ptr [bp + 6]                    
  13B7  mov ax, word ptr es:[bx + 0x90]         
  13BC  or ax, word ptr es:[bx + 0x92]          
  13C1  je 0x13e6                               
  13C3  push word ptr es:[bx + 0x92]            
  13C8  push word ptr es:[bx + 0x90]            
  13CD  lcall 0, 0xffff                         ; operator_delete_far
  13D2  add sp, 4                               
  13D5  les bx, ptr [bp + 6]                    
  13D8  mov word ptr es:[bx + 0x92], 0          
  13DF  mov word ptr es:[bx + 0x90], 0          
L_13E6:
  13E6  les bx, ptr [bp + 6]                    
  13E9  mov ax, word ptr es:[bx + 0x94]         
  13EE  or ax, word ptr es:[bx + 0x96]          
  13F3  je 0x1418                               
  13F5  push word ptr es:[bx + 0x96]            
  13FA  push word ptr es:[bx + 0x94]            
  13FF  lcall 0, 0xffff                         ; operator_delete_far
  1404  add sp, 4                               
  1407  les bx, ptr [bp + 6]                    
  140A  mov word ptr es:[bx + 0x96], 0          
  1411  mov word ptr es:[bx + 0x94], 0          
L_1418:
  1418  les bx, ptr [bp + 6]                    
  141B  mov ax, word ptr es:[bx + 0x98]         
  1420  or ax, word ptr es:[bx + 0x9a]          
  1425  je 0x144a                               
  1427  push word ptr es:[bx + 0x9a]            
  142C  push word ptr es:[bx + 0x98]            
  1431  lcall 0, 0xffff                         ; operator_delete_far
  1436  add sp, 4                               
  1439  les bx, ptr [bp + 6]                    
  143C  mov word ptr es:[bx + 0x9a], 0          
  1443  mov word ptr es:[bx + 0x98], 0          
L_144A:
  144A  push word ptr [bp + 8]                  
  144D  push word ptr [bp + 6]                  
  1450  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1455  add sp, 4                               
  1458  pop di                                  
  1459  pop si                                  
  145A  pop ds                                  
  145B  pop bp                                  
  145C  dec bp                                  
  145D  retf                                    

;--- cJan::Update (seg11:145E) ------------------------------
  145E  mov ax, ss                              
  1460  nop                                     
  1461  inc bp                                  
  1462  push bp                                 
  1463  mov bp, sp                              
  1465  push ds                                 
  1466  mov ds, ax                              
  1468  sub sp, 4                               
  146B  push si                                 
  146C  push di                                 
  146D  les bx, ptr [bp + 6]                    
  1470  mov ax, word ptr es:[bx + 0x78]         
  1474  or ax, word ptr es:[bx + 0x7a]          
  1478  je 0x14c5                               
  147A  push word ptr [bp + 0xc]                
  147D  push word ptr [bp + 0xa]                
  1480  push word ptr es:[bx + 0x7a]            
  1484  push word ptr es:[bx + 0x78]            
  1488  lcall 0, 0xffff                         ; cTDiss::Update
  148D  add sp, 8                               
  1490  or ax, ax                               
  1492  je 0x1497                               
  1494  jmp 0x1526                              
L_1497:
  1497  les bx, ptr [bp + 6]                    
  149A  mov ax, word ptr es:[bx + 0x78]         
  149E  or ax, word ptr es:[bx + 0x7a]          
  14A2  je 0x1518                               
  14A4  push word ptr es:[bx + 0x7a]            
  14A8  push word ptr es:[bx + 0x78]            
  14AC  lcall 0, 0xffff                         ; operator_delete_far
  14B1  add sp, 4                               
  14B4  les bx, ptr [bp + 6]                    
  14B7  mov word ptr es:[bx + 0x7a], 0          
  14BD  mov word ptr es:[bx + 0x78], 0          
  14C3  jmp 0x1518                              
L_14C5:
  14C5  les bx, ptr [bp + 6]                    
  14C8  mov ax, word ptr es:[bx + 0x74]         
  14CC  or ax, word ptr es:[bx + 0x76]          
  14D0  je 0x1526                               
  14D2  push word ptr [bp + 0xc]                
  14D5  push word ptr [bp + 0xa]                
  14D8  push word ptr es:[bx + 0x76]            
  14DC  push word ptr es:[bx + 0x74]            
  14E0  lcall 0, 0xffff                         ; cTDiss::Update
  14E5  add sp, 8                               
  14E8  or ax, ax                               
  14EA  jne 0x1526                              
  14EC  les bx, ptr [bp + 6]                    
  14EF  mov ax, word ptr es:[bx + 0x74]         
  14F3  or ax, word ptr es:[bx + 0x76]          
  14F7  je 0x1518                               
  14F9  push word ptr es:[bx + 0x76]            
  14FD  push word ptr es:[bx + 0x74]            
  1501  lcall 0, 0xffff                         ; operator_delete_far
  1506  add sp, 4                               
  1509  les bx, ptr [bp + 6]                    
  150C  mov word ptr es:[bx + 0x76], 0          
  1512  mov word ptr es:[bx + 0x74], 0          
L_1518:
  1518  push word ptr [bp + 8]                  
  151B  push word ptr [bp + 6]                  
  151E  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1523  add sp, 4                               
L_1526:
  1526  les bx, ptr [bp + 6]                    
  1529  push word ptr es:[bx + 0x82]            
  152E  push word ptr es:[bx + 0x80]            
  1533  lcall 0, 0xffff                         ; cList::Count
  1538  add sp, 4                               
  153B  mov word ptr [bp - 6], ax               
  153E  mov word ptr [bp - 4], 0                
  1543  jmp 0x1599                              
L_1545:
  1545  push word ptr [bp + 0xc]                
  1548  push word ptr [bp + 0xa]                
  154B  push word ptr [bp - 4]                  
  154E  les bx, ptr [bp + 6]                    
  1551  push word ptr es:[bx + 0x82]            
  1556  push word ptr es:[bx + 0x80]            
  155B  les bx, ptr es:[bx + 0x80]              
  1560  mov bx, word ptr es:[bx + 2]            
  1564  lcall [bx + 0xc]                        
  1567  add sp, 6                               
  156A  push dx                                 
  156B  push ax                                 
  156C  lcall 0, 0xffff                         ; cTOver::Update
  1571  add sp, 8                               
  1574  or ax, ax                               
  1576  jne 0x1596                              
  1578  push word ptr [bp - 4]                  
  157B  les bx, ptr [bp + 6]                    
  157E  push word ptr es:[bx + 0x82]            
  1583  push word ptr es:[bx + 0x80]            
  1588  lcall 0, 0xffff                         ; cList::RemoveAt
  158D  add sp, 6                               
  1590  dec word ptr [bp - 4]                   
  1593  dec word ptr [bp - 6]                   
L_1596:
  1596  inc word ptr [bp - 4]                   
L_1599:
  1599  mov ax, word ptr [bp - 4]               
  159C  cmp ax, word ptr [bp - 6]               
  159F  jl 0x1545                               
  15A1  les bx, ptr [bp + 6]                    
  15A4  mov ax, word ptr es:[bx + 0x84]         
  15A9  or ax, word ptr es:[bx + 0x86]          
  15AE  je 0x1605                               
  15B0  push word ptr [bp + 0xc]                
  15B3  push word ptr [bp + 0xa]                
  15B6  push word ptr es:[bx + 0x86]            
  15BB  push word ptr es:[bx + 0x84]            
  15C0  les bx, ptr es:[bx + 0x84]              
  15C5  mov bx, word ptr es:[bx + 2]            
  15C9  lcall [bx + 0x18]                       
  15CC  add sp, 8                               
  15CF  or ax, ax                               
  15D1  jne 0x1605                              
  15D3  les bx, ptr [bp + 6]                    
  15D6  mov ax, word ptr es:[bx + 0x84]         
  15DB  or ax, word ptr es:[bx + 0x86]          
  15E0  je 0x1605                               
  15E2  push word ptr es:[bx + 0x86]            
  15E7  push word ptr es:[bx + 0x84]            
  15EC  lcall 0, 0xffff                         ; operator_delete_far
  15F1  add sp, 4                               
  15F4  les bx, ptr [bp + 6]                    
  15F7  mov word ptr es:[bx + 0x86], 0          
  15FE  mov word ptr es:[bx + 0x84], 0          
L_1605:
  1605  les bx, ptr [bp + 6]                    
  1608  push word ptr es:[bx + 0x7e]            
  160C  push word ptr es:[bx + 0x7c]            
  1610  lcall 0, 0xffff                         ; cList::Count
  1615  add sp, 4                               
  1618  mov word ptr [bp - 6], ax               
  161B  mov word ptr [bp - 4], 0                
  1620  jmp 0x1671                              
L_1622:
  1622  push word ptr [bp + 0xc]                
  1625  push word ptr [bp + 0xa]                
  1628  push word ptr [bp - 4]                  
  162B  les bx, ptr [bp + 6]                    
  162E  push word ptr es:[bx + 0x7e]            
  1632  push word ptr es:[bx + 0x7c]            
  1636  les bx, ptr es:[bx + 0x7c]              
  163A  mov bx, word ptr es:[bx + 2]            
  163E  lcall [bx + 0xc]                        
  1641  add sp, 6                               
  1644  push dx                                 
  1645  push ax                                 
  1646  lcall 0, 0xffff                         ; cCloud::Tick
  164B  add sp, 8                               
  164E  or ax, ax                               
  1650  jne 0x166e                              
  1652  push word ptr [bp - 4]                  
  1655  les bx, ptr [bp + 6]                    
  1658  push word ptr es:[bx + 0x7e]            
  165C  push word ptr es:[bx + 0x7c]            
  1660  lcall 0, 0xffff                         ; cList::RemoveAt
  1665  add sp, 6                               
  1668  dec word ptr [bp - 4]                   
  166B  dec word ptr [bp - 6]                   
L_166E:
  166E  inc word ptr [bp - 4]                   
L_1671:
  1671  mov ax, word ptr [bp - 4]               
  1674  cmp ax, word ptr [bp - 6]               
  1677  jl 0x1622                               
  1679  les bx, ptr [bp + 6]                    
  167C  mov ax, word ptr es:[bx + 0x88]         
  1681  or ax, word ptr es:[bx + 0x8a]          
  1686  je 0x16d6                               
  1688  push word ptr [bp + 0xc]                
  168B  push word ptr [bp + 0xa]                
  168E  push word ptr es:[bx + 0x8a]            
  1693  push word ptr es:[bx + 0x88]            
  1698  lcall 0, 0xffff                         ; cTOver::Update
  169D  add sp, 8                               
  16A0  or ax, ax                               
  16A2  jne 0x16d6                              
  16A4  les bx, ptr [bp + 6]                    
  16A7  mov ax, word ptr es:[bx + 0x88]         
  16AC  or ax, word ptr es:[bx + 0x8a]          
  16B1  je 0x16d6                               
  16B3  push word ptr es:[bx + 0x8a]            
  16B8  push word ptr es:[bx + 0x88]            
  16BD  lcall 0, 0xffff                         ; operator_delete_far
  16C2  add sp, 4                               
  16C5  les bx, ptr [bp + 6]                    
  16C8  mov word ptr es:[bx + 0x8a], 0          
  16CF  mov word ptr es:[bx + 0x88], 0          
L_16D6:
  16D6  les bx, ptr [bp + 6]                    
  16D9  mov ax, word ptr es:[bx + 0x8c]         
  16DE  or ax, word ptr es:[bx + 0x8e]          
  16E3  je 0x1741                               
  16E5  push word ptr [bp + 0xc]                
  16E8  push word ptr [bp + 0xa]                
  16EB  push word ptr es:[bx + 0x8e]            
  16F0  push word ptr es:[bx + 0x8c]            
  16F5  lcall 0, 0xffff                         ; cTDiss::Update
  16FA  add sp, 8                               
  16FD  or ax, ax                               
  16FF  jne 0x1741                              
  1701  les bx, ptr [bp + 6]                    
  1704  mov ax, word ptr es:[bx + 0x8c]         
  1709  or ax, word ptr es:[bx + 0x8e]          
  170E  je 0x1733                               
  1710  push word ptr es:[bx + 0x8e]            
  1715  push word ptr es:[bx + 0x8c]            
  171A  lcall 0, 0xffff                         ; operator_delete_far
  171F  add sp, 4                               
  1722  les bx, ptr [bp + 6]                    
  1725  mov word ptr es:[bx + 0x8e], 0          
  172C  mov word ptr es:[bx + 0x8c], 0          
L_1733:
  1733  push word ptr [bp + 8]                  
  1736  push word ptr [bp + 6]                  
  1739  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  173E  add sp, 4                               
L_1741:
  1741  les bx, ptr [bp + 6]                    
  1744  mov ax, word ptr es:[bx + 0x90]         
  1749  or ax, word ptr es:[bx + 0x92]          
  174E  je 0x17ac                               
  1750  push word ptr [bp + 0xc]                
  1753  push word ptr [bp + 0xa]                
  1756  push word ptr es:[bx + 0x92]            
  175B  push word ptr es:[bx + 0x90]            
  1760  lcall 0, 0xffff                         ; cTOver::Update
  1765  add sp, 8                               
  1768  or ax, ax                               
  176A  jne 0x17ac                              
  176C  les bx, ptr [bp + 6]                    
  176F  mov ax, word ptr es:[bx + 0x90]         
  1774  or ax, word ptr es:[bx + 0x92]          
  1779  je 0x179e                               
  177B  push word ptr es:[bx + 0x92]            
  1780  push word ptr es:[bx + 0x90]            
  1785  lcall 0, 0xffff                         ; operator_delete_far
  178A  add sp, 4                               
  178D  les bx, ptr [bp + 6]                    
  1790  mov word ptr es:[bx + 0x92], 0          
  1797  mov word ptr es:[bx + 0x90], 0          
L_179E:
  179E  push word ptr [bp + 8]                  
  17A1  push word ptr [bp + 6]                  
  17A4  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  17A9  add sp, 4                               
L_17AC:
  17AC  les bx, ptr [bp + 6]                    
  17AF  mov ax, word ptr es:[bx + 0x94]         
  17B4  or ax, word ptr es:[bx + 0x96]          
  17B9  je 0x1809                               
  17BB  push word ptr [bp + 0xc]                
  17BE  push word ptr [bp + 0xa]                
  17C1  push word ptr es:[bx + 0x96]            
  17C6  push word ptr es:[bx + 0x94]            
  17CB  lcall 0, 0xffff                         ; cMoon::Tick
  17D0  add sp, 8                               
  17D3  or ax, ax                               
  17D5  jne 0x1809                              
  17D7  les bx, ptr [bp + 6]                    
  17DA  mov ax, word ptr es:[bx + 0x94]         
  17DF  or ax, word ptr es:[bx + 0x96]          
  17E4  je 0x1809                               
  17E6  push word ptr es:[bx + 0x96]            
  17EB  push word ptr es:[bx + 0x94]            
  17F0  lcall 0, 0xffff                         ; operator_delete_far
  17F5  add sp, 4                               
  17F8  les bx, ptr [bp + 6]                    
  17FB  mov word ptr es:[bx + 0x96], 0          
  1802  mov word ptr es:[bx + 0x94], 0          
L_1809:
  1809  les bx, ptr [bp + 6]                    
  180C  mov ax, word ptr es:[bx + 0x98]         
  1811  or ax, word ptr es:[bx + 0x9a]          
  1816  je 0x1866                               
  1818  push word ptr [bp + 0xc]                
  181B  push word ptr [bp + 0xa]                
  181E  push word ptr es:[bx + 0x9a]            
  1823  push word ptr es:[bx + 0x98]            
  1828  lcall 0, 0xffff                         ; cMoon::Tick
  182D  add sp, 8                               
  1830  or ax, ax                               
  1832  jne 0x1866                              
  1834  les bx, ptr [bp + 6]                    
  1837  mov ax, word ptr es:[bx + 0x98]         
  183C  or ax, word ptr es:[bx + 0x9a]          
  1841  je 0x1866                               
  1843  push word ptr es:[bx + 0x9a]            
  1848  push word ptr es:[bx + 0x98]            
  184D  lcall 0, 0xffff                         ; operator_delete_far
  1852  add sp, 4                               
  1855  les bx, ptr [bp + 6]                    
  1858  mov word ptr es:[bx + 0x9a], 0          
  185F  mov word ptr es:[bx + 0x98], 0          
L_1866:
  1866  pop di                                  
  1867  pop si                                  
  1868  pop cx                                  
  1869  pop cx                                  
  186A  pop ds                                  
  186B  pop bp                                  
  186C  dec bp                                  
  186D  retf                                    
