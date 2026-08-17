; ================ SEGMENT 24 (CODE) len=0x1EEC file=0x31400 ================

;--- cArtFile::Init (seg24:0000) ------------------------------
  0000  mov ax, ss                              
  0002  nop                                     
  0003  inc bp                                  
  0004  push bp                                 
  0005  mov bp, sp                              
  0007  push ds                                 
  0008  mov ds, ax                              
  000A  sub sp, 2                               
  000D  push si                                 
  000E  push di                                 
  000F  push word ptr [bp + 8]                  
  0012  push word ptr [bp + 6]                  
  0015  lcall 0, 0xffff                         ; cObject::vf0_nop
  001A  add sp, 4                               
  001D  les bx, ptr [bp + 6]                    
  0020  mov word ptr es:[bx + 0x44], 0          
  0026  mov word ptr es:[bx + 0x42], 0          
  002C  lcall 0, 0xffff                         ; cArtFile::RecordSize
  0031  les bx, ptr [bp + 6]                    
  0034  mov word ptr es:[bx + 0x48], dx         
  0038  mov word ptr es:[bx + 0x46], ax         
  003C  xor dx, dx                              
  003E  mov cx, word ptr [bp + 6]               
  0041  mov ax, word ptr [bp + 6]               
  0044  add ax, 0x2c                            
  0047  mov word ptr [bp - 4], ax               
L_004A:
  004A  mov es, word ptr [bp + 8]               
  004D  mov bx, cx                              
  004F  mov word ptr es:[bx + 6], 0             
  0055  mov word ptr es:[bx + 4], 0             
  005B  mov bx, word ptr [bp - 4]               
  005E  mov word ptr es:[bx], 0                 
  0063  add cx, 4                               
  0066  add word ptr [bp - 4], 2                
  006A  inc dx                                  
  006B  cmp dx, 0xa                             
  006E  jl 0x4a                                 
  0070  pop di                                  
  0071  pop si                                  
  0072  pop cx                                  
  0073  pop ds                                  
  0074  pop bp                                  
  0075  dec bp                                  
  0076  retf                                    

;--- sub_24_0077 (seg24:0077) ------------------------------
  0077  db 0xff                                 
  0078  inc word ptr [bx + si]                  
  007A  add byte ptr [bx - 0x5e0], al           
  007E  inc word ptr [bx + si]                  
  0080  add byte ptr [bx + si], al              
  0082  add byte ptr [bx + si], al              
  0084  add byte ptr [bx + si], al              
  0086  add byte ptr [bx + si], al              
  0088  add ah, bl                              
  008A  inc word ptr [bx + si]                  
  008C  add byte ptr [di], al                   
  008E  add byte ptr [bx + si], al              
  0090  add bh, bh                              
  0092  inc word ptr [0x500]                    
  0096  add byte ptr [bx + si], al              
  0098  add bh, bh                              ; seg24:0077
  009A  dec word ptr [si - 0x6f30]              
  009E  inc bp                                  
  009F  push bp                                 
  00A0  mov bp, sp                              
  00A2  push ds                                 
  00A3  mov ds, ax                              
  00A5  sub sp, 0x26                            
  00A8  push si                                 
  00A9  push di                                 
  00AA  mov ax, 0xffff                          ; SEG cArtFile::Init
  00AD  mov bx, 0xffff                          ; seg24:0085
  00B0  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  00B5  push word ptr [bp + 8]                  
  00B8  push word ptr [bp + 6]                  
  00BB  lcall 0, 0xffff                         ; cObject::vf1_nop
  00C0  add sp, 4                               
  00C3  mov word ptr [bp - 0x26], 0             
  00C8  mov ax, word ptr [bp + 6]               
  00CB  mov word ptr [bp - 0x28], ax            
L_00CE:
  00CE  push 0x10                               
  00D0  lcall 0, 0xffff                         ; operator_new
  00D5  pop cx                                  
  00D6  mov word ptr [bp - 4], dx               
  00D9  mov word ptr [bp - 6], ax               
  00DC  or ax, dx                               
  00DE  je 0x12f                                
  00E0  mov word ptr [bp - 0x18], 0xe           
  00E5  les bx, ptr [bp - 6]                    
  00E8  mov word ptr es:[bx + 2], 0x82c9        
  00EE  add word ptr ss:[0x10], 1               
  00F4  adc word ptr ss:[0x12], 0               
  00FA  mov word ptr es:[bx + 2], 0x8225        
  0100  add word ptr ss:[0x10], 1               
  0106  adc word ptr ss:[0x12], 0               
  010C  mov word ptr es:[bx + 2], 0x8482        
  0112  add word ptr ss:[0x10], 1               
  0118  adc word ptr ss:[0x12], 0               
  011E  sub word ptr ss:[0x10], 3               
  0124  sbb word ptr ss:[0x12], 0               
  012A  mov word ptr [bp - 0x18], 6             
L_012F:
  012F  mov dx, word ptr [bp - 4]               
  0132  mov ax, word ptr [bp - 6]               
  0135  push dx                                 
  0136  push ax                                 
  0137  lcall 0, 0xffff                         ; ConstructObject
  013C  add sp, 4                               
  013F  mov es, word ptr [bp + 8]               
  0142  mov bx, word ptr [bp - 0x28]            
  0145  mov word ptr es:[bx + 6], dx            
  0149  mov word ptr es:[bx + 4], ax            
  014D  add word ptr [bp - 0x28], 4             
  0151  inc word ptr [bp - 0x26]                
  0154  cmp word ptr [bp - 0x26], 0xa           
  0158  jge 0x15d                               
  015A  jmp 0xce                                
L_015D:
  015D  mov ax, word ptr [bp - 0x24]            
  0160  mov word ptr ss:[0x14], ax              
  0164  pop di                                  
  0165  pop si                                  
  0166  lea sp, [bp - 2]                        
  0169  pop ds                                  
  016A  pop bp                                  
  016B  dec bp                                  
  016C  retf                                    

;--- cArtFile::~cArtFile (seg24:016D) ------------------------------
  016D  mov ax, ss                              
  016F  nop                                     
  0170  inc bp                                  
  0171  push bp                                 
  0172  mov bp, sp                              
  0174  push ds                                 
  0175  mov ds, ax                              
  0177  sub sp, 4                               
  017A  push si                                 
  017B  push di                                 
  017C  sub word ptr ss:[0x10], 1               
  0182  sbb word ptr ss:[0x12], 0               
  0188  mov ax, word ptr [bp + 6]               
  018B  or ax, word ptr [bp + 8]                
  018E  jne 0x193                               
  0190  jmp 0x250                               
L_0193:
  0193  les bx, ptr [bp + 6]                    
  0196  mov word ptr es:[bx + 2], 0x829d        
  019C  mov ax, word ptr es:[bx + 0x42]         
  01A0  or ax, word ptr es:[bx + 0x44]          
  01A4  je 0x1e2                                
  01A6  push word ptr es:[bx + 0x44]            
  01AA  push word ptr es:[bx + 0x42]            
  01AE  lcall 0, 0xffff                         ; cFile::Close
  01B3  add sp, 4                               
  01B6  les bx, ptr [bp + 6]                    
  01B9  mov ax, word ptr es:[bx + 0x42]         
  01BD  or ax, word ptr es:[bx + 0x44]          
  01C1  je 0x1e2                                
  01C3  push word ptr es:[bx + 0x44]            
  01C7  push word ptr es:[bx + 0x42]            
  01CB  lcall 0, 0xffff                         ; operator_delete_far
  01D0  add sp, 4                               
  01D3  les bx, ptr [bp + 6]                    
  01D6  mov word ptr es:[bx + 0x44], 0          
  01DC  mov word ptr es:[bx + 0x42], 0          
L_01E2:
  01E2  mov word ptr [bp - 4], 0                
  01E7  mov ax, word ptr [bp + 6]               
  01EA  mov word ptr [bp - 6], ax               
L_01ED:
  01ED  mov es, word ptr [bp + 8]               
  01F0  mov bx, word ptr [bp - 6]               
  01F3  mov ax, word ptr es:[bx + 4]            
  01F7  or ax, word ptr es:[bx + 6]             
  01FB  je 0x21f                                
  01FD  push word ptr es:[bx + 6]               
  0201  push word ptr es:[bx + 4]               
  0205  lcall 0, 0xffff                         ; operator_delete_far
  020A  add sp, 4                               
  020D  mov es, word ptr [bp + 8]               
  0210  mov bx, word ptr [bp - 6]               
  0213  mov word ptr es:[bx + 6], 0             
  0219  mov word ptr es:[bx + 4], 0             
L_021F:
  021F  add word ptr [bp - 6], 4                
  0223  inc word ptr [bp - 4]                   
  0226  cmp word ptr [bp - 4], 0xa              
  022A  jl 0x1ed                                
  022C  push 0                                  
  022E  push word ptr [bp + 8]                  
  0231  push word ptr [bp + 6]                  
  0234  lcall 0, 0xffff                         ; cObject::~cObject
  0239  add sp, 6                               
  023C  test byte ptr [bp + 0xa], 1             
  0240  je 0x250                                
  0242  push word ptr [bp + 8]                  
  0245  push word ptr [bp + 6]                  
  0248  lcall 0, 0xffff                         ; operator_delete
  024D  add sp, 4                               
L_0250:
  0250  pop di                                  
  0251  pop si                                  
  0252  pop cx                                  
  0253  pop cx                                  
  0254  pop ds                                  
  0255  pop bp                                  
  0256  dec bp                                  
  0257  retf                                    

;--- cArtFile::Open (seg24:0258) ------------------------------
  0258  mov ax, ss                              
  025A  nop                                     
  025B  inc bp                                  
  025C  push bp                                 
  025D  mov bp, sp                              
  025F  push ds                                 
  0260  mov ds, ax                              
  0262  sub sp, 0x2a                            
  0265  push si                                 
  0266  push di                                 
  0267  push ss                                 
  0268  lea ax, [bp - 0x2c]                     
  026B  push ax                                 
  026C  lcall 0, 0xffff                         ; PushErrorFrame
  0271  add sp, 4                               
  0274  push ss                                 
  0275  lea ax, [bp - 0x2a]                     
  0278  push ax                                 
  0279  lcall 0, 0xffff                         ; rtl_setjmp
  027E  or ax, ax                               
  0280  je 0x285                                
  0282  jmp 0x4e6                               
L_0285:
  0285  les bx, ptr [bp + 6]                    
  0288  mov ax, word ptr es:[bx + 0x42]         
  028C  or ax, word ptr es:[bx + 0x44]          
  0290  je 0x2b1                                
  0292  push word ptr es:[bx + 0x44]            
  0296  push word ptr es:[bx + 0x42]            
  029A  lcall 0, 0xffff                         ; operator_delete_far
  029F  add sp, 4                               
  02A2  les bx, ptr [bp + 6]                    
  02A5  mov word ptr es:[bx + 0x44], 0          
  02AB  mov word ptr es:[bx + 0x42], 0          
L_02B1:
  02B1  les bx, ptr [bp + 6]                    
  02B4  mov dx, word ptr [bp + 0xc]             
  02B7  mov ax, word ptr [bp + 0xa]             
  02BA  mov word ptr es:[bx + 0x44], dx         
  02BE  mov word ptr es:[bx + 0x42], ax         
  02C2  push word ptr es:[bx + 0x44]            
  02C6  push word ptr es:[bx + 0x42]            
  02CA  lcall 0, 0xffff                         ; cStream::ReadU8
  02CF  add sp, 4                               
  02D2  cwde                                    
  02D3  cmp ax, 0x44                            
  02D6  jne 0x323                               
  02D8  les bx, ptr [bp + 6]                    
  02DB  push word ptr es:[bx + 0x44]            
  02DF  push word ptr es:[bx + 0x42]            
  02E3  lcall 0, 0xffff                         ; cStream::ReadU8
  02E8  add sp, 4                               
  02EB  cwde                                    
  02EC  cmp ax, 0x61                            ; "t 1994 Borland Intl."
  02EF  jne 0x323                               
  02F1  les bx, ptr [bp + 6]                    
  02F4  push word ptr es:[bx + 0x44]            
  02F8  push word ptr es:[bx + 0x42]            
  02FC  lcall 0, 0xffff                         ; cStream::ReadU8
  0301  add sp, 4                               
  0304  cwde                                    
  0305  cmp ax, 0x79                            
  0308  jne 0x323                               
  030A  les bx, ptr [bp + 6]                    
  030D  push word ptr es:[bx + 0x44]            
  0311  push word ptr es:[bx + 0x42]            
  0315  lcall 0, 0xffff                         ; cStream::ReadU8
  031A  add sp, 4                               
  031D  cwde                                    
  031E  cmp ax, 0x21                            
  0321  je 0x339                                
L_0323:
  0323  push 0x40                               
  0325  push ds                                 
  0326  push 0x8a86                             ; "This is not a Seize the Day art plug-in"
  0329  lcall 0, 0xffff                         ; ShowErrorBox
  032E  add sp, 6                               
  0331  push 0x10                               
  0333  lcall 0, 0xffff                         ; ThrowCode
  0338  pop cx                                  
L_0339:
  0339  les bx, ptr [bp + 6]                    
  033C  push word ptr es:[bx + 0x44]            
  0340  push word ptr es:[bx + 0x42]            
  0344  lcall 0, 0xffff                         ; cStream::ReadU8
  0349  add sp, 4                               
  034C  cwde                                    
  034D  cmp ax, 4                               
  0350  je 0x368                                
  0352  push 0x40                               
  0354  push ds                                 
  0355  push 0x8aae                             ; "This version of Seize the Day cannot use this kind of art plug-in"
  0358  lcall 0, 0xffff                         ; ShowErrorBox
  035D  add sp, 6                               
  0360  push 0x10                               
  0362  lcall 0, 0xffff                         ; ThrowCode
  0367  pop cx                                  
L_0368:
  0368  les bx, ptr [bp + 6]                    
  036B  push word ptr es:[bx + 0x44]            
  036F  push word ptr es:[bx + 0x42]            
  0373  lcall 0, 0xffff                         ; cStream::ReadU8
  0378  add sp, 4                               
  037B  cwde                                    
  037C  push ax                                 
  037D  les bx, ptr [bp + 6]                    
  0380  push word ptr es:[bx + 0x44]            
  0384  push word ptr es:[bx + 0x42]            
  0388  lcall 0, 0xffff                         ; cStream::SetByteOrder
  038D  add sp, 6                               
  0390  les bx, ptr [bp + 6]                    
  0393  push word ptr es:[bx + 0x44]            
  0397  push word ptr es:[bx + 0x42]            
  039B  lcall 0, 0xffff                         ; cStream::ReadU8
  03A0  add sp, 4                               
  03A3  cwde                                    
  03A4  les bx, ptr [bp + 6]                    
  03A7  mov word ptr es:[bx + 0x40], ax         
  03AB  push 0                                  
  03AD  push 8                                  
  03AF  push word ptr es:[bx + 0x44]            
  03B3  push word ptr es:[bx + 0x42]            
  03B7  lcall 0, 0xffff                         ; cStream::SeekRelative
  03BC  add sp, 8                               
  03BF  les bx, ptr [bp + 6]                    
  03C2  push word ptr es:[bx + 0x44]            
  03C6  push word ptr es:[bx + 0x42]            
  03CA  lcall 0, 0xffff                         ; cStream::ReadU16
  03CF  add sp, 4                               
  03D2  les bx, ptr [bp + 6]                    
  03D5  mov word ptr es:[bx + 0x4a], ax         
  03D9  mov word ptr [bp - 8], 0                
  03DE  mov ax, word ptr [bp + 6]               
  03E1  add ax, 0x2c                            
  03E4  mov word ptr [bp - 0xa], ax             
  03E7  mov ax, word ptr [bp + 6]               
  03EA  mov word ptr [bp - 0xc], ax             
L_03ED:
  03ED  les bx, ptr [bp + 6]                    
  03F0  push word ptr es:[bx + 0x44]            
  03F4  push word ptr es:[bx + 0x42]            
  03F8  lcall 0, 0xffff                         ; cStream::ReadU16
  03FD  add sp, 4                               
  0400  mov es, word ptr [bp + 8]               
  0403  mov bx, word ptr [bp - 0xa]             
  0406  mov word ptr es:[bx], ax                
  0409  mov ax, word ptr es:[bx]                
  040C  cdq                                     
  040D  mov bx, word ptr [bp + 6]               
  0410  push ax                                 
  0411  push dx                                 
  0412  mov dx, word ptr es:[bx + 0x48]         
  0416  mov ax, word ptr es:[bx + 0x46]         
  041A  pop cx                                  
  041B  pop bx                                  
  041C  lcall 0, 0xffff                         ; rtl_lmul
  0421  mov word ptr [bp - 4], dx               
  0424  mov word ptr [bp - 6], ax               
  0427  cmp word ptr [bp - 4], 0                
  042B  jge 0x430                               
  042D  jmp 0x4cb                               
L_0430:
  0430  jg 0x43b                                
  0432  cmp word ptr [bp - 6], 0                
  0436  ja 0x43b                                
  0438  jmp 0x4cb                               
L_043B:
  043B  push word ptr [bp - 4]                  
  043E  push word ptr [bp - 6]                  
  0441  mov es, word ptr [bp + 8]               
  0444  mov bx, word ptr [bp - 0xc]             
  0447  push word ptr es:[bx + 6]               
  044B  push word ptr es:[bx + 4]               
  044F  les bx, ptr es:[bx + 4]                 
  0453  mov bx, word ptr es:[bx + 2]            
  0457  lcall [bx + 0x2c]                       
  045A  add sp, 8                               
  045D  mov es, word ptr [bp + 8]               
  0460  mov bx, word ptr [bp - 0xc]             
  0463  push word ptr es:[bx + 6]               
  0467  push word ptr es:[bx + 4]               
  046B  lcall 0, 0xffff                         ; cHandle::Lock
  0470  add sp, 4                               
  0473  push dx                                 
  0474  push ax                                 
  0475  push word ptr [bp - 4]                  
  0478  push word ptr [bp - 6]                  
  047B  les bx, ptr [bp + 6]                    
  047E  push word ptr es:[bx + 0x44]            
  0482  push word ptr es:[bx + 0x42]            
  0486  les bx, ptr es:[bx + 0x42]              
  048A  mov bx, word ptr es:[bx + 2]            
  048E  lcall [bx + 0xc]                        
  0491  add sp, 0xc                             
  0494  mov es, word ptr [bp + 8]               
  0497  mov bx, word ptr [bp - 0xc]             
  049A  push word ptr es:[bx + 6]               
  049E  push word ptr es:[bx + 4]               
  04A2  lcall 0, 0xffff                         ; cHandle::Unlock
  04A7  add sp, 4                               
  04AA  les bx, ptr [bp + 6]                    
  04AD  les bx, ptr es:[bx + 0x42]              
  04B1  push word ptr es:[bx + 0xc]             
  04B5  mov es, word ptr [bp + 8]               
  04B8  mov bx, word ptr [bp - 0xc]             
  04BB  push word ptr es:[bx + 6]               
  04BF  push word ptr es:[bx + 4]               
  04C3  lcall 0, 0xffff                         ; cStream::SetByteOrder
  04C8  add sp, 6                               
L_04CB:
  04CB  add word ptr [bp - 0xa], 2              
  04CF  add word ptr [bp - 0xc], 4              
  04D3  inc word ptr [bp - 8]                   
  04D6  cmp word ptr [bp - 8], 0xa              
  04DA  jge 0x4df                               
  04DC  jmp 0x3ed                               
L_04DF:
  04DF  lcall 0, 0xffff                         ; PopErrorFrame
  04E4  jmp 0x542                               
L_04E6:
  04E6  les bx, ptr [bp + 6]                    
  04E9  mov word ptr es:[bx + 0x44], 0          
  04EF  mov word ptr es:[bx + 0x42], 0          
  04F5  mov word ptr [bp - 8], 0                
  04FA  mov ax, word ptr [bp + 6]               
  04FD  mov word ptr [bp - 0xe], ax             
L_0500:
  0500  mov es, word ptr [bp + 8]               
  0503  mov bx, word ptr [bp - 0xe]             
  0506  push word ptr es:[bx + 6]               
  050A  push word ptr es:[bx + 4]               
  050E  lcall 0, 0xffff                         ; cHandle::Unlock
  0513  add sp, 4                               
  0516  add word ptr [bp - 0xe], 4              
  051A  inc word ptr [bp - 8]                   
  051D  cmp word ptr [bp - 8], 0xa              
  0521  jl 0x500                                
  0523  cmp byte ptr [bp - 0x2b], 0             
  0527  je 0x542                                
  0529  lcall 0, 0xffff                         ; PopErrorFrame
  052E  push word ptr [0x9860]                  
  0532  push word ptr [0x985e]                  
  0536  push word ptr [0x985c]                  
  053A  lcall 0, 0xffff                         ; rtl_throw_helper
  053F  add sp, 6                               
L_0542:
  0542  pop di                                  
  0543  pop si                                  
  0544  lea sp, [bp - 2]                        
  0547  pop ds                                  
  0548  pop bp                                  
  0549  dec bp                                  
  054A  retf                                    

;--- sub_24_054B (seg24:054B) ------------------------------
  054B  db 0xff                                 
  054C  inc word ptr [bx + si]                  
  054E  add byte ptr [bx - 0x5e0], al           
  0552  inc word ptr [bx + si]                  
  0554  add byte ptr [bx + si], al              
  0556  add byte ptr [bx + si], al              
  0558  add byte ptr [bx + si], al              
  055A  add byte ptr [bx + si], al              
  055C  add ah, bl                              
  055E  inc word ptr [bx + si]                  
  0560  add byte ptr [di], al                   
  0562  add byte ptr [bx + si], al              
  0564  add bh, bh                              
  0566  inc word ptr [0x500]                    
  056A  add byte ptr [bx + si], al              
  056C  add bh, bh                              ; seg24:054B
  056E  dec word ptr [si - 0x6f30]              
  0572  inc bp                                  
  0573  push bp                                 
  0574  mov bp, sp                              
  0576  push ds                                 
  0577  mov ds, ax                              
  0579  sub sp, 0x58                            ; " Copyright 1994 Borland Intl."
  057C  push si                                 
  057D  push di                                 
  057E  mov ax, 0xffff                          ; SEG cArtFile::Init
  0581  mov bx, 0xffff                          ; seg24:0559
  0584  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0589  mov word ptr [bp - 0x36], 0             
  058E  mov word ptr [bp - 0x38], 0             
  0593  mov word ptr [bp - 0x2e], 0             
  0598  mov word ptr [bp - 0x30], 8             
  059D  mov word ptr [bp - 0x32], 0             
  05A2  mov ax, word ptr [bp + 0xa]             
  05A5  shl ax, 2                               
  05A8  les bx, ptr [bp + 6]                    
  05AB  add bx, ax                              
  05AD  push word ptr es:[bx + 6]               
  05B1  push word ptr es:[bx + 4]               
  05B5  les bx, ptr es:[bx + 4]                 
  05B9  mov bx, word ptr es:[bx + 2]            
  05BD  lcall [bx + 0x20]                       
  05C0  add sp, 4                               
  05C3  mov word ptr [bp - 0x34], 0             
  05C8  jmp 0x658                               
L_05CB:
  05CB  mov ax, word ptr [bp + 0xa]             
  05CE  shl ax, 2                               
  05D1  les bx, ptr [bp + 6]                    
  05D4  add bx, ax                              
  05D6  push word ptr es:[bx + 6]               
  05DA  push word ptr es:[bx + 4]               
  05DE  lcall 0, 0xffff                         ; cStream::ReadU16
  05E3  add sp, 4                               
  05E6  cmp ax, word ptr [bp + 0xc]             
  05E9  jne 0x634                               
  05EB  mov ax, word ptr [bp + 0xa]             
  05EE  shl ax, 2                               
  05F1  les bx, ptr [bp + 6]                    
  05F4  add bx, ax                              
  05F6  push word ptr es:[bx + 6]               
  05FA  push word ptr es:[bx + 4]               
  05FE  lcall 0, 0xffff                         ; cStream::ReadU32
  0603  add sp, 4                               
  0606  mov word ptr [bp - 0x26], dx            
  0609  mov word ptr [bp - 0x28], ax            
  060C  mov ax, word ptr [bp + 0xa]             
  060F  shl ax, 2                               
  0612  les bx, ptr [bp + 6]                    
  0615  add bx, ax                              
  0617  push word ptr es:[bx + 6]               
  061B  push word ptr es:[bx + 4]               
  061F  lcall 0, 0xffff                         ; cStream::ReadU32
  0624  add sp, 4                               
  0627  mov word ptr [bp - 0x2a], dx            
  062A  mov word ptr [bp - 0x2c], ax            
  062D  mov word ptr [bp - 0x32], 1             
  0632  jmp 0x66e                               
L_0634:
  0634  push word ptr [bp - 0x2e]               
  0637  push word ptr [bp - 0x30]               
  063A  mov ax, word ptr [bp + 0xa]             
  063D  shl ax, 2                               
  0640  les bx, ptr [bp + 6]                    
  0643  add bx, ax                              
  0645  push word ptr es:[bx + 6]               
  0649  push word ptr es:[bx + 4]               
  064D  lcall 0, 0xffff                         ; cStream::SeekRelative
  0652  add sp, 8                               
  0655  inc word ptr [bp - 0x34]                
L_0658:
  0658  mov ax, word ptr [bp + 0xa]             
  065B  add ax, ax                              
  065D  les bx, ptr [bp + 6]                    
  0660  add bx, ax                              
  0662  mov ax, word ptr es:[bx + 0x2c]         
  0666  cmp ax, word ptr [bp - 0x34]            
  0669  jle 0x66e                               
  066B  jmp 0x5cb                               
L_066E:
  066E  cmp word ptr [bp - 0x32], 0             
  0672  jne 0x67c                               
  0674  push 0xe                                
  0676  lcall 0, 0xffff                         ; ThrowCode
  067B  pop cx                                  
L_067C:
  067C  push ss                                 
  067D  lea ax, [bp - 0x5a]                     ; "opyright 1994 Borland Intl."
  0680  push ax                                 
  0681  lcall 0, 0xffff                         ; PushErrorFrame
  0686  add sp, 4                               
  0689  push ss                                 
  068A  lea ax, [bp - 0x58]                     ; " Copyright 1994 Borland Intl."
  068D  push ax                                 
  068E  lcall 0, 0xffff                         ; rtl_setjmp
  0693  or ax, ax                               
  0695  je 0x69a                                
  0697  jmp 0x7de                               
L_069A:
  069A  push word ptr [bp - 0x26]               
  069D  push word ptr [bp - 0x28]               
  06A0  les bx, ptr [bp + 6]                    
  06A3  push word ptr es:[bx + 0x44]            
  06A7  push word ptr es:[bx + 0x42]            
  06AB  les bx, ptr es:[bx + 0x42]              
  06AF  mov bx, word ptr es:[bx + 2]            
  06B3  lcall [bx + 0x1c]                       
  06B6  add sp, 8                               
  06B9  push 0x10                               
  06BB  lcall 0, 0xffff                         ; operator_new
  06C0  pop cx                                  
  06C1  mov word ptr [bp - 4], dx               
  06C4  mov word ptr [bp - 6], ax               
  06C7  or ax, dx                               
  06C9  je 0x71a                                
  06CB  mov word ptr [bp - 0x18], 0xe           
  06D0  les bx, ptr [bp - 6]                    
  06D3  mov word ptr es:[bx + 2], 0x82c9        
  06D9  add word ptr ss:[0x10], 1               
  06DF  adc word ptr ss:[0x12], 0               
  06E5  mov word ptr es:[bx + 2], 0x8225        
  06EB  add word ptr ss:[0x10], 1               
  06F1  adc word ptr ss:[0x12], 0               
  06F7  mov word ptr es:[bx + 2], 0x8482        
  06FD  add word ptr ss:[0x10], 1               
  0703  adc word ptr ss:[0x12], 0               
  0709  sub word ptr ss:[0x10], 3               
  070F  sbb word ptr ss:[0x12], 0               
  0715  mov word ptr [bp - 0x18], 6             
L_071A:
  071A  mov dx, word ptr [bp - 4]               
  071D  mov ax, word ptr [bp - 6]               
  0720  push dx                                 
  0721  push ax                                 
  0722  lcall 0, 0xffff                         ; ConstructObject
  0727  add sp, 4                               
  072A  mov word ptr [bp - 0x36], dx            
  072D  mov word ptr [bp - 0x38], ax            
  0730  les bx, ptr [bp + 6]                    
  0733  les bx, ptr es:[bx + 0x42]              
  0737  push word ptr es:[bx + 0xc]             
  073B  push dx                                 
  073C  push ax                                 
  073D  lcall 0, 0xffff                         ; cStream::SetByteOrder
  0742  add sp, 6                               
  0745  cmp word ptr [bp + 0xa], 9              
  0749  jne 0x759                               
  074B  mov dx, word ptr [bp - 0x2a]            
  074E  mov ax, word ptr [bp - 0x2c]            
  0751  add ax, 1                               
  0754  adc dx, 0                               
  0757  jmp 0x75f                               
L_0759:
  0759  mov dx, word ptr [bp - 0x2a]            
  075C  mov ax, word ptr [bp - 0x2c]            
L_075F:
  075F  push dx                                 
  0760  push ax                                 
  0761  push word ptr [bp - 0x36]               
  0764  push word ptr [bp - 0x38]               
  0767  les bx, ptr [bp - 0x38]                 
  076A  mov bx, word ptr es:[bx + 2]            
  076E  lcall [bx + 0x2c]                       
  0771  add sp, 8                               
  0774  push word ptr [bp - 0x36]               
  0777  push word ptr [bp - 0x38]               
  077A  lcall 0, 0xffff                         ; cHandle::Lock
  077F  add sp, 4                               
  0782  mov word ptr [bp - 0x3a], dx            
  0785  mov word ptr [bp - 0x3c], ax            
  0788  push dx                                 
  0789  push ax                                 
  078A  push word ptr [bp - 0x2a]               
  078D  push word ptr [bp - 0x2c]               
  0790  les bx, ptr [bp + 6]                    
  0793  push word ptr es:[bx + 0x44]            
  0797  push word ptr es:[bx + 0x42]            
  079B  les bx, ptr es:[bx + 0x42]              
  079F  mov bx, word ptr es:[bx + 2]            
  07A3  lcall [bx + 0xc]                        
  07A6  add sp, 0xc                             
  07A9  cmp word ptr [bp + 0xa], 9              
  07AD  jne 0x7c9                               
  07AF  mov dx, word ptr [bp - 0x2a]            
  07B2  mov bx, word ptr [bp - 0x2c]            
  07B5  add bx, word ptr [bp - 0x3c]            
  07B8  adc dx, 0                               
  07BB  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  07BE  shl dx, cl                              
  07C0  add dx, word ptr [bp - 0x3a]            
  07C3  mov es, dx                              
  07C5  mov byte ptr es:[bx], 0                 
L_07C9:
  07C9  push word ptr [bp - 0x36]               
  07CC  push word ptr [bp - 0x38]               
  07CF  lcall 0, 0xffff                         ; cHandle::Unlock
  07D4  add sp, 4                               
  07D7  lcall 0, 0xffff                         ; PopErrorFrame
  07DC  jmp 0x81d                               
L_07DE:
  07DE  mov ax, word ptr [bp - 0x38]            
  07E1  or ax, word ptr [bp - 0x36]             
  07E4  je 0x7fe                                
  07E6  push word ptr [bp - 0x36]               
  07E9  push word ptr [bp - 0x38]               
  07EC  lcall 0, 0xffff                         ; operator_delete_far
  07F1  add sp, 4                               
  07F4  mov word ptr [bp - 0x36], 0             
  07F9  mov word ptr [bp - 0x38], 0             
L_07FE:
  07FE  cmp byte ptr [bp - 0x59], 0             ; "Copyright 1994 Borland Intl."
  0802  je 0x81d                                
  0804  lcall 0, 0xffff                         ; PopErrorFrame
  0809  push word ptr [0x9860]                  
  080D  push word ptr [0x985e]                  
  0811  push word ptr [0x985c]                  
  0815  lcall 0, 0xffff                         ; rtl_throw_helper
  081A  add sp, 6                               
L_081D:
  081D  mov dx, word ptr [bp - 0x36]            
  0820  mov ax, word ptr [bp - 0x38]            
  0823  mov bx, word ptr [bp - 0x24]            
  0826  mov word ptr ss:[0x14], bx              
  082B  pop di                                  
  082C  pop si                                  
  082D  lea sp, [bp - 2]                        
  0830  pop ds                                  
  0831  pop bp                                  
  0832  dec bp                                  
  0833  retf                                    

;--- sub_24_0834 (seg24:0834) ------------------------------
  0834  db 0xff                                 
  0835  inc word ptr [bx + si]                  
  0837  add byte ptr [bx - 0x5e0], al           
  083B  inc word ptr [bx + si]                  
  083D  add byte ptr [bx + si], al              
  083F  add byte ptr [bx + si], al              
  0841  add byte ptr [bx + si], al              
  0843  add byte ptr [bx + si], al              
  0845  add ah, bl                              
  0847  inc word ptr [bx + si]                  
  0849  add byte ptr [di], al                   
  084B  add byte ptr [bx + si], al              
  084D  add bh, bh                              
  084F  inc word ptr [0x500]                    
  0853  add byte ptr [bx + si], al              
  0855  add bh, bh                              ; seg24:0834
  0857  dec word ptr [si - 0x6f30]              
  085B  inc bp                                  
  085C  push bp                                 
  085D  mov bp, sp                              
  085F  push ds                                 
  0860  mov ds, ax                              
  0862  sub sp, 0x44                            
  0865  push si                                 
  0866  push di                                 
  0867  mov ax, 0xffff                          ; SEG cArtFile::Init
  086A  mov bx, 0xffff                          ; seg24:0842
  086D  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0872  mov word ptr [bp - 0x26], 0             
  0877  mov word ptr [bp - 0x28], 0             
  087C  push ss                                 
  087D  lea ax, [bp - 0x46]                     
  0880  push ax                                 
  0881  lcall 0, 0xffff                         ; PushErrorFrame
  0886  add sp, 4                               
  0889  push ss                                 
  088A  lea ax, [bp - 0x44]                     
  088D  push ax                                 
  088E  lcall 0, 0xffff                         ; rtl_setjmp
  0893  or ax, ax                               
  0895  je 0x89a                                
  0897  jmp 0x919                               
L_089A:
  089A  push 0x16                               
  089C  lcall 0, 0xffff                         ; operator_new
  08A1  pop cx                                  
  08A2  mov word ptr [bp - 4], dx               
  08A5  mov word ptr [bp - 6], ax               
  08A8  or ax, dx                               
  08AA  je 0x8e9                                
  08AC  mov word ptr [bp - 0x18], 0xe           
  08B1  les bx, ptr [bp - 6]                    
  08B4  mov word ptr es:[bx + 2], 0x82c9        
  08BA  add word ptr ss:[0x10], 1               
  08C0  adc word ptr ss:[0x12], 0               
  08C6  mov word ptr es:[bx + 2], 0x89b2        
  08CC  add word ptr ss:[0x10], 1               
  08D2  adc word ptr ss:[0x12], 0               
  08D8  sub word ptr ss:[0x10], 2               
  08DE  sbb word ptr ss:[0x12], 0               
  08E4  mov word ptr [bp - 0x18], 6             
L_08E9:
  08E9  mov dx, word ptr [bp - 4]               
  08EC  mov ax, word ptr [bp - 6]               
  08EF  push dx                                 
  08F0  push ax                                 
  08F1  lcall 0, 0xffff                         ; ConstructObject
  08F6  add sp, 4                               
  08F9  mov word ptr [bp - 0x26], dx            
  08FC  mov word ptr [bp - 0x28], ax            
  08FF  push dx                                 
  0900  push ax                                 
  0901  push word ptr [bp + 0xa]                
  0904  push word ptr [bp + 8]                  
  0907  push word ptr [bp + 6]                  
  090A  nop                                     
  090B  push cs                                 
  090C  call 0x170c                             
  090F  add sp, 0xa                             
  0912  lcall 0, 0xffff                         ; PopErrorFrame
  0917  jmp 0x94e                               
L_0919:
  0919  mov ax, word ptr [bp - 0x28]            
  091C  or ax, word ptr [bp - 0x26]             
  091F  je 0x92f                                
  0921  push word ptr [bp - 0x26]               
  0924  push word ptr [bp - 0x28]               
  0927  lcall 0, 0xffff                         ; operator_delete_far
  092C  add sp, 4                               
L_092F:
  092F  cmp byte ptr [bp - 0x45], 0             
  0933  je 0x94e                                
  0935  lcall 0, 0xffff                         ; PopErrorFrame
  093A  push word ptr [0x9860]                  
  093E  push word ptr [0x985e]                  
  0942  push word ptr [0x985c]                  
  0946  lcall 0, 0xffff                         ; rtl_throw_helper
  094B  add sp, 6                               
L_094E:
  094E  mov dx, word ptr [bp - 0x26]            
  0951  mov ax, word ptr [bp - 0x28]            
  0954  mov bx, word ptr [bp - 0x24]            
  0957  mov word ptr ss:[0x14], bx              
  095C  pop di                                  
  095D  pop si                                  
  095E  lea sp, [bp - 2]                        
  0961  pop ds                                  
  0962  pop bp                                  
  0963  dec bp                                  
  0964  retf                                    

;--- sub_24_0965 (seg24:0965) ------------------------------
  0965  db 0xff                                 
  0966  inc word ptr [bx + si]                  
  0968  add byte ptr [bx - 0x5e0], al           
  096C  inc word ptr [bx + si]                  
  096E  add byte ptr [bx + si], al              
  0970  add byte ptr [bx + si], al              
  0972  add byte ptr [bx + si], al              
  0974  add byte ptr [bx + si], al              
  0976  add ah, bl                              
  0978  inc word ptr [bx + si]                  
  097A  add byte ptr [di], al                   
  097C  add byte ptr [bx + si], al              
  097E  add bh, bh                              
  0980  inc word ptr [0x500]                    
  0984  add byte ptr [bx + si], al              
  0986  add bh, bh                              ; seg24:0965
  0988  dec word ptr [si - 0x6f30]              
  098C  inc bp                                  
  098D  push bp                                 
  098E  mov bp, sp                              
  0990  push ds                                 
  0991  mov ds, ax                              
  0993  sub sp, 0x4e                            ; "land C++ - Copyright 1994 Borland Intl."
  0996  push si                                 
  0997  push di                                 
  0998  mov ax, 0xffff                          ; SEG cArtFile::Init
  099B  mov bx, 0xffff                          ; seg24:0973
  099E  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  09A3  mov word ptr [bp - 0x26], 0             
  09A8  mov word ptr [bp - 0x28], 0             
  09AD  mov word ptr [bp - 0x2a], 0             
  09B2  mov word ptr [bp - 0x2c], 0             
  09B7  push ss                                 
  09B8  lea ax, [bp - 0x50]                     ; "nd C++ - Copyright 1994 Borland Intl."
  09BB  push ax                                 
  09BC  lcall 0, 0xffff                         ; PushErrorFrame
  09C1  add sp, 4                               
  09C4  push ss                                 
  09C5  lea ax, [bp - 0x4e]                     ; "land C++ - Copyright 1994 Borland Intl."
  09C8  push ax                                 
  09C9  lcall 0, 0xffff                         ; rtl_setjmp
  09CE  or ax, ax                               
  09D0  je 0x9d5                                
  09D2  jmp 0xad1                               
L_09D5:
  09D5  push 8                                  
  09D7  lcall 0, 0xffff                         ; operator_new
  09DC  pop cx                                  
  09DD  mov word ptr [bp - 4], dx               
  09E0  mov word ptr [bp - 6], ax               
  09E3  or ax, dx                               
  09E5  je 0xa24                                
  09E7  mov word ptr [bp - 0x18], 0xe           
  09EC  les bx, ptr [bp - 6]                    
  09EF  mov word ptr es:[bx + 2], 0x82c9        
  09F5  add word ptr ss:[0x10], 1               
  09FB  adc word ptr ss:[0x12], 0               
  0A01  mov word ptr es:[bx + 2], 0x85ee        
  0A07  add word ptr ss:[0x10], 1               
  0A0D  adc word ptr ss:[0x12], 0               
  0A13  sub word ptr ss:[0x10], 2               
  0A19  sbb word ptr ss:[0x12], 0               
  0A1F  mov word ptr [bp - 0x18], 6             
L_0A24:
  0A24  mov dx, word ptr [bp - 4]               
  0A27  mov ax, word ptr [bp - 6]               
  0A2A  push dx                                 
  0A2B  push ax                                 
  0A2C  lcall 0, 0xffff                         ; ConstructObject
  0A31  add sp, 4                               
  0A34  mov word ptr [bp - 0x26], dx            
  0A37  mov word ptr [bp - 0x28], ax            
  0A3A  push word ptr [bp + 0xa]                
  0A3D  push 4                                  
  0A3F  push word ptr [bp + 8]                  
  0A42  push word ptr [bp + 6]                  
  0A45  les bx, ptr [bp + 6]                    
  0A48  mov bx, word ptr es:[bx + 2]            
  0A4C  lcall [bx + 0xc]                        
  0A4F  add sp, 8                               
  0A52  mov word ptr [bp - 0x2a], dx            
  0A55  mov word ptr [bp - 0x2c], ax            
  0A58  push dx                                 
  0A59  push ax                                 
  0A5A  lcall 0, 0xffff                         ; cStream::ReadU16
  0A5F  add sp, 4                               
  0A62  push ax                                 
  0A63  lcall 0, 0xffff                         ; RandomBelow
  0A68  pop cx                                  
  0A69  mov word ptr [bp - 0x2e], ax            
  0A6C  shl ax, 2                               
  0A6F  push 0                                  
  0A71  push ax                                 
  0A72  push word ptr [bp - 0x2a]               
  0A75  push word ptr [bp - 0x2c]               
  0A78  lcall 0, 0xffff                         ; cStream::SeekRelative
  0A7D  add sp, 8                               
  0A80  push word ptr [bp - 0x2a]               
  0A83  push word ptr [bp - 0x2c]               
  0A86  lcall 0, 0xffff                         ; cStream::ReadU16
  0A8B  add sp, 4                               
  0A8E  mov word ptr [bp - 0x30], ax            
  0A91  push word ptr [bp - 0x2a]               
  0A94  push word ptr [bp - 0x2c]               
  0A97  lcall 0, 0xffff                         ; cStream::ReadU16
  0A9C  add sp, 4                               
  0A9F  mov word ptr [bp - 0x32], ax            
  0AA2  push ax                                 
  0AA3  push word ptr [bp - 0x30]               
  0AA6  push word ptr [bp - 0x26]               
  0AA9  push word ptr [bp - 0x28]               
  0AAC  lcall 0, 0xffff                         ; cPoint::Set
  0AB1  add sp, 8                               
  0AB4  mov ax, word ptr [bp - 0x2c]            
  0AB7  or ax, word ptr [bp - 0x2a]             
  0ABA  je 0xaca                                
  0ABC  push word ptr [bp - 0x2a]               
  0ABF  push word ptr [bp - 0x2c]               
  0AC2  lcall 0, 0xffff                         ; operator_delete_far
  0AC7  add sp, 4                               
L_0ACA:
  0ACA  lcall 0, 0xffff                         ; PopErrorFrame
  0ACF  jmp 0xb26                               
L_0AD1:
  0AD1  mov ax, word ptr [bp - 0x2c]            
  0AD4  or ax, word ptr [bp - 0x2a]             
  0AD7  je 0xae7                                
  0AD9  push word ptr [bp - 0x2a]               
  0ADC  push word ptr [bp - 0x2c]               
  0ADF  lcall 0, 0xffff                         ; operator_delete_far
  0AE4  add sp, 4                               
L_0AE7:
  0AE7  mov ax, word ptr [bp - 0x28]            
  0AEA  or ax, word ptr [bp - 0x26]             
  0AED  je 0xb07                                
  0AEF  push word ptr [bp - 0x26]               
  0AF2  push word ptr [bp - 0x28]               
  0AF5  lcall 0, 0xffff                         ; operator_delete_far
  0AFA  add sp, 4                               
  0AFD  mov word ptr [bp - 0x26], 0             
  0B02  mov word ptr [bp - 0x28], 0             
L_0B07:
  0B07  cmp byte ptr [bp - 0x4f], 0             ; "and C++ - Copyright 1994 Borland Intl."
  0B0B  je 0xb26                                
  0B0D  lcall 0, 0xffff                         ; PopErrorFrame
  0B12  push word ptr [0x9860]                  
  0B16  push word ptr [0x985e]                  
  0B1A  push word ptr [0x985c]                  
  0B1E  lcall 0, 0xffff                         ; rtl_throw_helper
  0B23  add sp, 6                               
L_0B26:
  0B26  mov dx, word ptr [bp - 0x26]            
  0B29  mov ax, word ptr [bp - 0x28]            
  0B2C  mov bx, word ptr [bp - 0x24]            
  0B2F  mov word ptr ss:[0x14], bx              
  0B34  pop di                                  
  0B35  pop si                                  
  0B36  lea sp, [bp - 2]                        
  0B39  pop ds                                  
  0B3A  pop bp                                  
  0B3B  dec bp                                  
  0B3C  retf                                    

;--- sub_24_0B3D (seg24:0B3D) ------------------------------
  0B3D  db 0xff                                 
  0B3E  inc word ptr [bx + si]                  
  0B40  add byte ptr [bx - 0x5e0], al           
  0B44  inc word ptr [bx + si]                  
  0B46  add byte ptr [bx + si], al              
  0B48  add byte ptr [bx + si], al              
  0B4A  add byte ptr [bx + si], al              
  0B4C  add byte ptr [bx + si], al              
  0B4E  add ah, bl                              
  0B50  inc word ptr [bx + si]                  
  0B52  add byte ptr [di], al                   
  0B54  add byte ptr [bx + si], al              
  0B56  add bh, bh                              
  0B58  inc word ptr [0x500]                    
  0B5C  add byte ptr [bx + si], al              
  0B5E  add bh, bh                              ; seg24:0B3D
  0B60  dec word ptr [si - 0x6f30]              
  0B64  inc bp                                  
  0B65  push bp                                 
  0B66  mov bp, sp                              
  0B68  push ds                                 
  0B69  mov ds, ax                              
  0B6B  sub sp, 0x44                            
  0B6E  push si                                 
  0B6F  push di                                 
  0B70  mov ax, 0xffff                          ; SEG cArtFile::Init
  0B73  mov bx, 0xffff                          ; seg24:0B4B
  0B76  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0B7B  mov word ptr [bp - 0x26], 0             
  0B80  mov word ptr [bp - 0x28], 0             
  0B85  push ss                                 
  0B86  lea ax, [bp - 0x46]                     
  0B89  push ax                                 
  0B8A  lcall 0, 0xffff                         ; PushErrorFrame
  0B8F  add sp, 4                               
  0B92  push ss                                 
  0B93  lea ax, [bp - 0x44]                     
  0B96  push ax                                 
  0B97  lcall 0, 0xffff                         ; rtl_setjmp
  0B9C  or ax, ax                               
  0B9E  je 0xba3                                
  0BA0  jmp 0xc34                               
L_0BA3:
  0BA3  push 0xe                                
  0BA5  lcall 0, 0xffff                         ; operator_new
  0BAA  pop cx                                  
  0BAB  mov word ptr [bp - 4], dx               
  0BAE  mov word ptr [bp - 6], ax               
  0BB1  or ax, dx                               
  0BB3  je 0xc04                                
  0BB5  mov word ptr [bp - 0x18], 0xe           
  0BBA  les bx, ptr [bp - 6]                    
  0BBD  mov word ptr es:[bx + 2], 0x82c9        
  0BC3  add word ptr ss:[0x10], 1               
  0BC9  adc word ptr ss:[0x12], 0               
  0BCF  mov word ptr es:[bx + 2], 0x8966        
  0BD5  add word ptr ss:[0x10], 1               
  0BDB  adc word ptr ss:[0x12], 0               
  0BE1  mov word ptr es:[bx + 2], 0x89f2        
  0BE7  add word ptr ss:[0x10], 1               
  0BED  adc word ptr ss:[0x12], 0               
  0BF3  sub word ptr ss:[0x10], 3               
  0BF9  sbb word ptr ss:[0x12], 0               
  0BFF  mov word ptr [bp - 0x18], 6             
L_0C04:
  0C04  mov dx, word ptr [bp - 4]               
  0C07  mov ax, word ptr [bp - 6]               
  0C0A  push dx                                 
  0C0B  push ax                                 
  0C0C  lcall 0, 0xffff                         ; ConstructObject
  0C11  add sp, 4                               
  0C14  mov word ptr [bp - 0x26], dx            
  0C17  mov word ptr [bp - 0x28], ax            
  0C1A  push dx                                 
  0C1B  push ax                                 
  0C1C  push word ptr [bp + 0xa]                
  0C1F  push word ptr [bp + 8]                  
  0C22  push word ptr [bp + 6]                  
  0C25  nop                                     
  0C26  push cs                                 
  0C27  call 0x164f                             
  0C2A  add sp, 0xa                             
  0C2D  lcall 0, 0xffff                         ; PopErrorFrame
  0C32  jmp 0xc73                               
L_0C34:
  0C34  mov ax, word ptr [bp - 0x28]            
  0C37  or ax, word ptr [bp - 0x26]             
  0C3A  je 0xc54                                
  0C3C  push word ptr [bp - 0x26]               
  0C3F  push word ptr [bp - 0x28]               
  0C42  lcall 0, 0xffff                         ; operator_delete_far
  0C47  add sp, 4                               
  0C4A  mov word ptr [bp - 0x26], 0             
  0C4F  mov word ptr [bp - 0x28], 0             
L_0C54:
  0C54  cmp byte ptr [bp - 0x45], 0             
  0C58  je 0xc73                                
  0C5A  lcall 0, 0xffff                         ; PopErrorFrame
  0C5F  push word ptr [0x9860]                  
  0C63  push word ptr [0x985e]                  
  0C67  push word ptr [0x985c]                  
  0C6B  lcall 0, 0xffff                         ; rtl_throw_helper
  0C70  add sp, 6                               
L_0C73:
  0C73  mov dx, word ptr [bp - 0x26]            
  0C76  mov ax, word ptr [bp - 0x28]            
  0C79  mov bx, word ptr [bp - 0x24]            
  0C7C  mov word ptr ss:[0x14], bx              
  0C81  pop di                                  
  0C82  pop si                                  
  0C83  lea sp, [bp - 2]                        
  0C86  pop ds                                  
  0C87  pop bp                                  
  0C88  dec bp                                  
  0C89  retf                                    

;--- sub_24_0C8A (seg24:0C8A) ------------------------------
  0C8A  db 0xff                                 
  0C8B  inc word ptr [bx + si]                  
  0C8D  add byte ptr [bx - 0x5e0], al           
  0C91  inc word ptr [bx + si]                  
  0C93  add byte ptr [bx + si], al              
  0C95  add byte ptr [bx + si], al              
  0C97  add byte ptr [bx + si], al              
  0C99  add byte ptr [bx + si], al              
  0C9B  add ah, bl                              
  0C9D  inc word ptr [bx + si]                  
  0C9F  add byte ptr [di], al                   
  0CA1  add byte ptr [bx + si], al              
  0CA3  add bh, bh                              
  0CA5  inc word ptr [0x500]                    
  0CA9  add byte ptr [bx + si], al              
  0CAB  add bh, bh                              ; seg24:0C8A
  0CAD  dec word ptr [si - 0x6f30]              
  0CB1  inc bp                                  
  0CB2  push bp                                 
  0CB3  mov bp, sp                              
  0CB5  push ds                                 
  0CB6  mov ds, ax                              
  0CB8  sub sp, 0x44                            
  0CBB  push si                                 
  0CBC  push di                                 
  0CBD  mov ax, 0xffff                          ; SEG cArtFile::Init
  0CC0  mov bx, 0xffff                          ; seg24:0C98
  0CC3  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0CC8  mov word ptr [bp - 0x26], 0             
  0CCD  mov word ptr [bp - 0x28], 0             
  0CD2  push ss                                 
  0CD3  lea ax, [bp - 0x46]                     
  0CD6  push ax                                 
  0CD7  lcall 0, 0xffff                         ; PushErrorFrame
  0CDC  add sp, 4                               
  0CDF  push ss                                 
  0CE0  lea ax, [bp - 0x44]                     
  0CE3  push ax                                 
  0CE4  lcall 0, 0xffff                         ; rtl_setjmp
  0CE9  or ax, ax                               
  0CEB  je 0xcf0                                
  0CED  jmp 0xd6f                               
L_0CF0:
  0CF0  push 8                                  
  0CF2  lcall 0, 0xffff                         ; operator_new
  0CF7  pop cx                                  
  0CF8  mov word ptr [bp - 4], dx               
  0CFB  mov word ptr [bp - 6], ax               
  0CFE  or ax, dx                               
  0D00  je 0xd3f                                
  0D02  mov word ptr [bp - 0x18], 0xe           
  0D07  les bx, ptr [bp - 6]                    
  0D0A  mov word ptr es:[bx + 2], 0x82c9        
  0D10  add word ptr ss:[0x10], 1               
  0D16  adc word ptr ss:[0x12], 0               
  0D1C  mov word ptr es:[bx + 2], 0x89c6        
  0D22  add word ptr ss:[0x10], 1               
  0D28  adc word ptr ss:[0x12], 0               
  0D2E  sub word ptr ss:[0x10], 2               
  0D34  sbb word ptr ss:[0x12], 0               
  0D3A  mov word ptr [bp - 0x18], 6             
L_0D3F:
  0D3F  mov dx, word ptr [bp - 4]               
  0D42  mov ax, word ptr [bp - 6]               
  0D45  push dx                                 
  0D46  push ax                                 
  0D47  lcall 0, 0xffff                         ; ConstructObject
  0D4C  add sp, 4                               
  0D4F  mov word ptr [bp - 0x26], dx            
  0D52  mov word ptr [bp - 0x28], ax            
  0D55  push dx                                 
  0D56  push ax                                 
  0D57  push word ptr [bp + 0xa]                
  0D5A  push word ptr [bp + 8]                  
  0D5D  push word ptr [bp + 6]                  
  0D60  nop                                     
  0D61  push cs                                 
  0D62  call 0x17c9                             
  0D65  add sp, 0xa                             
  0D68  lcall 0, 0xffff                         ; PopErrorFrame
  0D6D  jmp 0xdae                               
L_0D6F:
  0D6F  mov ax, word ptr [bp - 0x28]            
  0D72  or ax, word ptr [bp - 0x26]             
  0D75  je 0xd8f                                
  0D77  push word ptr [bp - 0x26]               
  0D7A  push word ptr [bp - 0x28]               
  0D7D  lcall 0, 0xffff                         ; operator_delete_far
  0D82  add sp, 4                               
  0D85  mov word ptr [bp - 0x26], 0             
  0D8A  mov word ptr [bp - 0x28], 0             
L_0D8F:
  0D8F  cmp byte ptr [bp - 0x45], 0             
  0D93  je 0xdae                                
  0D95  lcall 0, 0xffff                         ; PopErrorFrame
  0D9A  push word ptr [0x9860]                  
  0D9E  push word ptr [0x985e]                  
  0DA2  push word ptr [0x985c]                  
  0DA6  lcall 0, 0xffff                         ; rtl_throw_helper
  0DAB  add sp, 6                               
L_0DAE:
  0DAE  mov dx, word ptr [bp - 0x26]            
  0DB1  mov ax, word ptr [bp - 0x28]            
  0DB4  mov bx, word ptr [bp - 0x24]            
  0DB7  mov word ptr ss:[0x14], bx              
  0DBC  pop di                                  
  0DBD  pop si                                  
  0DBE  lea sp, [bp - 2]                        
  0DC1  pop ds                                  
  0DC2  pop bp                                  
  0DC3  dec bp                                  
  0DC4  retf                                    

;--- sub_24_0DC5 (seg24:0DC5) ------------------------------
  0DC5  db 0xff                                 
  0DC6  inc word ptr [bx + si]                  
  0DC8  add byte ptr [bx - 0x5e0], al           
  0DCC  inc word ptr [bx + si]                  
  0DCE  add byte ptr [bx + si], al              
  0DD0  add byte ptr [bx + si], al              
  0DD2  add byte ptr [bx + si], al              
  0DD4  add byte ptr [bx + si], al              
  0DD6  add ah, bl                              
  0DD8  inc word ptr [bx + si]                  
  0DDA  add byte ptr [di], al                   
  0DDC  add byte ptr [bx + si], al              
  0DDE  add bh, bh                              
  0DE0  inc word ptr [0x500]                    
  0DE4  add byte ptr [bx + si], al              
  0DE6  add bh, bh                              ; seg24:0DC5
  0DE8  dec word ptr [si - 0x6f30]              
  0DEC  inc bp                                  
  0DED  push bp                                 
  0DEE  mov bp, sp                              
  0DF0  push ds                                 
  0DF1  mov ds, ax                              
  0DF3  sub sp, 0x44                            
  0DF6  push si                                 
  0DF7  push di                                 
  0DF8  mov ax, 0xffff                          ; SEG cArtFile::Init
  0DFB  mov bx, 0xffff                          ; cArtFile::NewImage
  0DFE  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0E03  mov word ptr [bp - 0x26], 0             
  0E08  mov word ptr [bp - 0x28], 0             
  0E0D  push ss                                 
  0E0E  lea ax, [bp - 0x46]                     
  0E11  push ax                                 
  0E12  lcall 0, 0xffff                         ; PushErrorFrame
  0E17  add sp, 4                               
  0E1A  push ss                                 
  0E1B  lea ax, [bp - 0x44]                     
  0E1E  push ax                                 
  0E1F  lcall 0, 0xffff                         ; rtl_setjmp
  0E24  or ax, ax                               
  0E26  je 0xe2b                                
  0E28  jmp 0xeaa                               
L_0E2B:
  0E2B  push 0x15                               
  0E2D  lcall 0, 0xffff                         ; operator_new
  0E32  pop cx                                  
  0E33  mov word ptr [bp - 4], dx               
  0E36  mov word ptr [bp - 6], ax               
  0E39  or ax, dx                               
  0E3B  je 0xe7a                                
  0E3D  mov word ptr [bp - 0x18], 0xe           
  0E42  les bx, ptr [bp - 6]                    
  0E45  mov word ptr es:[bx + 2], 0x82c9        
  0E4B  add word ptr ss:[0x10], 1               
  0E51  adc word ptr ss:[0x12], 0               
  0E57  mov word ptr es:[bx + 2], 0x82f4        
  0E5D  add word ptr ss:[0x10], 1               
  0E63  adc word ptr ss:[0x12], 0               
  0E69  sub word ptr ss:[0x10], 2               
  0E6F  sbb word ptr ss:[0x12], 0               
  0E75  mov word ptr [bp - 0x18], 6             
L_0E7A:
  0E7A  mov dx, word ptr [bp - 4]               
  0E7D  mov ax, word ptr [bp - 6]               
  0E80  push dx                                 
  0E81  push ax                                 
  0E82  lcall 0, 0xffff                         ; ConstructObject
  0E87  add sp, 4                               
  0E8A  mov word ptr [bp - 0x26], dx            
  0E8D  mov word ptr [bp - 0x28], ax            
  0E90  push dx                                 
  0E91  push ax                                 
  0E92  push word ptr [bp + 0xa]                
  0E95  push word ptr [bp + 8]                  
  0E98  push word ptr [bp + 6]                  
  0E9B  nop                                     
  0E9C  push cs                                 
  0E9D  call 0x124f                             
  0EA0  add sp, 0xa                             
  0EA3  lcall 0, 0xffff                         ; PopErrorFrame
  0EA8  jmp 0xee9                               
L_0EAA:
  0EAA  mov ax, word ptr [bp - 0x28]            
  0EAD  or ax, word ptr [bp - 0x26]             
  0EB0  je 0xeca                                
  0EB2  push word ptr [bp - 0x26]               
  0EB5  push word ptr [bp - 0x28]               
  0EB8  lcall 0, 0xffff                         ; operator_delete_far
  0EBD  add sp, 4                               
  0EC0  mov word ptr [bp - 0x26], 0             
  0EC5  mov word ptr [bp - 0x28], 0             
L_0ECA:
  0ECA  cmp byte ptr [bp - 0x45], 0             
  0ECE  je 0xee9                                
  0ED0  lcall 0, 0xffff                         ; PopErrorFrame
  0ED5  push word ptr [0x9860]                  
  0ED9  push word ptr [0x985e]                  
  0EDD  push word ptr [0x985c]                  
  0EE1  lcall 0, 0xffff                         ; rtl_throw_helper
  0EE6  add sp, 6                               
L_0EE9:
  0EE9  mov dx, word ptr [bp - 0x26]            
  0EEC  mov ax, word ptr [bp - 0x28]            
  0EEF  mov bx, word ptr [bp - 0x24]            
  0EF2  mov word ptr ss:[0x14], bx              
  0EF7  pop di                                  
  0EF8  pop si                                  
  0EF9  lea sp, [bp - 2]                        
  0EFC  pop ds                                  
  0EFD  pop bp                                  
  0EFE  dec bp                                  
  0EFF  retf                                    

;--- cArtFile::LoadAlmanacRecord (seg24:0F00) ------------------------------
  0F00  mov ax, ss                              
  0F02  nop                                     
  0F03  inc bp                                  
  0F04  push bp                                 
  0F05  mov bp, sp                              
  0F07  push ds                                 
  0F08  mov ds, ax                              
  0F0A  push si                                 
  0F0B  push di                                 
  0F0C  push word ptr [bp + 0xa]                
  0F0F  push 9                                  
  0F11  push word ptr [bp + 8]                  
  0F14  push word ptr [bp + 6]                  
  0F17  les bx, ptr [bp + 6]                    
  0F1A  mov bx, word ptr es:[bx + 2]            
  0F1E  lcall [bx + 0xc]                        
  0F21  add sp, 8                               
  0F24  pop di                                  
  0F25  pop si                                  
  0F26  pop ds                                  
  0F27  pop bp                                  
  0F28  dec bp                                  
  0F29  retf                                    

;--- sub_24_0F2A (seg24:0F2A) ------------------------------
  0F2A  db 0xff                                 
  0F2B  inc word ptr [bx + si]                  
  0F2D  add byte ptr [bx - 0x5e0], al           
  0F31  inc word ptr [bx + si]                  
  0F33  add byte ptr [bx + si], al              
  0F35  add byte ptr [bx + si], al              
  0F37  add bh, bh                              ; seg3:13C9
  0F39  inc word ptr [bx + si]                  
  0F3B  add byte ptr [bx - 0x9e0], al           
  0F3F  inc word ptr [bx + si]                  
  0F41  add byte ptr [bx + si], al              
  0F43  add byte ptr [bx + si], al              
  0F45  add byte ptr [bx + si], al              
  0F47  add byte ptr [bx + si], al              
  0F49  add al, bl                              
  0F4B  inc word ptr [bx + si]                  
  0F4D  add byte ptr [di], al                   
  0F4F  add byte ptr [bx + si], al              
  0F51  add bh, bh                              
  0F53  inc word ptr [0x500]                    
  0F57  add byte ptr [bx + si], al              
  0F59  add bh, bh                              ; seg24:0F2A
  0F5B  inc word ptr [bx + si]                  
  0F5D  add byte ptr [di], al                   
  0F5F  add byte ptr [bx + si], al              
  0F61  add bh, bh                              
  0F63  call word ptr [0x500]                   
  0F67  add byte ptr [bx + si], al              
  0F69  add bh, bh                              ; seg24:0F38
  0F6B  dec word ptr [si - 0x6f30]              
  0F6F  inc bp                                  
  0F70  push bp                                 
  0F71  mov bp, sp                              
  0F73  push ds                                 
  0F74  mov ds, ax                              
  0F76  sub sp, 0x54                            ; "++ - Copyright 1994 Borland Intl."
  0F79  push si                                 
  0F7A  push di                                 
  0F7B  mov ax, 0xffff                          ; SEG cArtFile::Init
  0F7E  mov bx, 0xffff                          ; cArtFile::LoadRectList
  0F81  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0F86  mov word ptr [bp - 0x2a], 0             
  0F8B  mov word ptr [bp - 0x2c], 0             
  0F90  mov word ptr [bp - 0x2e], 0             
  0F95  mov word ptr [bp - 0x30], 0             
  0F9A  mov word ptr [bp - 0x32], 0             
  0F9F  mov word ptr [bp - 0x34], 0             
  0FA4  push ss                                 
  0FA5  lea ax, [bp - 0x56]                     ; " - Copyright 1994 Borland Intl."
  0FA8  push ax                                 
  0FA9  lcall 0, 0xffff                         ; PushErrorFrame
  0FAE  add sp, 4                               
  0FB1  push ss                                 
  0FB2  lea ax, [bp - 0x54]                     ; "++ - Copyright 1994 Borland Intl."
  0FB5  push ax                                 
  0FB6  lcall 0, 0xffff                         ; rtl_setjmp
  0FBB  or ax, ax                               
  0FBD  je 0xfc2                                
  0FBF  jmp 0x1110                              
L_0FC2:
  0FC2  push 0xc                                
  0FC4  lcall 0, 0xffff                         ; operator_new
  0FC9  pop cx                                  
  0FCA  mov word ptr [bp - 4], dx               
  0FCD  mov word ptr [bp - 6], ax               
  0FD0  or ax, dx                               
  0FD2  je 0x1011                               
  0FD4  mov word ptr [bp - 0x1c], 0xe           
  0FD9  les bx, ptr [bp - 6]                    
  0FDC  mov word ptr es:[bx + 2], 0x82c9        
  0FE2  add word ptr ss:[0x10], 1               
  0FE8  adc word ptr ss:[0x12], 0               
  0FEE  mov word ptr es:[bx + 2], 0x85a2        
  0FF4  add word ptr ss:[0x10], 1               
  0FFA  adc word ptr ss:[0x12], 0               
  1000  sub word ptr ss:[0x10], 2               
  1006  sbb word ptr ss:[0x12], 0               
  100C  mov word ptr [bp - 0x1c], 6             
L_1011:
  1011  mov dx, word ptr [bp - 4]               
  1014  mov ax, word ptr [bp - 6]               
  1017  push dx                                 
  1018  push ax                                 
  1019  lcall 0, 0xffff                         ; ConstructObject
  101E  add sp, 4                               
  1021  mov word ptr [bp - 0x2a], dx            
  1024  mov word ptr [bp - 0x2c], ax            
  1027  push word ptr [bp + 0xa]                
  102A  push 5                                  
  102C  push word ptr [bp + 8]                  
  102F  push word ptr [bp + 6]                  
  1032  les bx, ptr [bp + 6]                    
  1035  mov bx, word ptr es:[bx + 2]            
  1039  lcall [bx + 0xc]                        
  103C  add sp, 8                               
  103F  mov word ptr [bp - 0x32], dx            
  1042  mov word ptr [bp - 0x34], ax            
  1045  push dx                                 
  1046  push ax                                 
  1047  lcall 0, 0xffff                         ; cStream::ReadU16
  104C  add sp, 4                               
  104F  mov word ptr [bp - 0x36], ax            
  1052  mov word ptr [bp - 0x38], 0             
  1057  jmp 0x10f0                              
L_105A:
  105A  push 0xc                                
  105C  lcall 0, 0xffff                         ; operator_new
  1061  pop cx                                  
  1062  mov word ptr [bp - 8], dx               
  1065  mov word ptr [bp - 0xa], ax             
  1068  or ax, dx                               
  106A  je 0x10a9                               
  106C  mov word ptr [bp - 0x1c], 0x1e          
  1071  les bx, ptr [bp - 0xa]                  
  1074  mov word ptr es:[bx + 2], 0x82c9        
  107A  add word ptr ss:[0x10], 1               
  1080  adc word ptr ss:[0x12], 0               
  1086  mov word ptr es:[bx + 2], 0x8308        
  108C  add word ptr ss:[0x10], 1               
  1092  adc word ptr ss:[0x12], 0               
  1098  sub word ptr ss:[0x10], 2               
  109E  sbb word ptr ss:[0x12], 0               
  10A4  mov word ptr [bp - 0x1c], 0x16          
L_10A9:
  10A9  mov dx, word ptr [bp - 8]               
  10AC  mov ax, word ptr [bp - 0xa]             
  10AF  push dx                                 
  10B0  push ax                                 
  10B1  lcall 0, 0xffff                         ; ConstructObject
  10B6  add sp, 4                               
  10B9  mov word ptr [bp - 0x2e], dx            
  10BC  mov word ptr [bp - 0x30], ax            
  10BF  push word ptr [bp - 0x32]               
  10C2  push word ptr [bp - 0x34]               
  10C5  push dx                                 
  10C6  push ax                                 
  10C7  lcall 0, 0xffff                         ; cRect::LoadFromStream
  10CC  add sp, 8                               
  10CF  push word ptr [bp - 0x2e]               
  10D2  push word ptr [bp - 0x30]               
  10D5  push word ptr [bp - 0x2a]               
  10D8  push word ptr [bp - 0x2c]               
  10DB  lcall 0, 0xffff                         ; cList::Append
  10E0  add sp, 8                               
  10E3  mov word ptr [bp - 0x2e], 0             
  10E8  mov word ptr [bp - 0x30], 0             
  10ED  inc word ptr [bp - 0x38]                
L_10F0:
  10F0  mov ax, word ptr [bp - 0x38]            
  10F3  cmp ax, word ptr [bp - 0x36]            
  10F6  jge 0x10fb                              
  10F8  jmp 0x105a                              
L_10FB:
  10FB  push word ptr [bp - 0x32]               
  10FE  push word ptr [bp - 0x34]               
  1101  lcall 0, 0xffff                         ; operator_delete_far
  1106  add sp, 4                               
  1109  lcall 0, 0xffff                         ; PopErrorFrame
  110E  jmp 0x117b                              
L_1110:
  1110  mov ax, word ptr [bp - 0x34]            
  1113  or ax, word ptr [bp - 0x32]             
  1116  je 0x1126                               
  1118  push word ptr [bp - 0x32]               
  111B  push word ptr [bp - 0x34]               
  111E  lcall 0, 0xffff                         ; operator_delete_far
  1123  add sp, 4                               
L_1126:
  1126  mov ax, word ptr [bp - 0x2c]            
  1129  or ax, word ptr [bp - 0x2a]             
  112C  je 0x1146                               
  112E  push word ptr [bp - 0x2a]               
  1131  push word ptr [bp - 0x2c]               
  1134  lcall 0, 0xffff                         ; operator_delete_far
  1139  add sp, 4                               
  113C  mov word ptr [bp - 0x2a], 0             
  1141  mov word ptr [bp - 0x2c], 0             
L_1146:
  1146  mov ax, word ptr [bp - 0x30]            
  1149  or ax, word ptr [bp - 0x2e]             
  114C  je 0x115c                               
  114E  push word ptr [bp - 0x2e]               
  1151  push word ptr [bp - 0x30]               
  1154  lcall 0, 0xffff                         ; operator_delete_far
  1159  add sp, 4                               
L_115C:
  115C  cmp byte ptr [bp - 0x55], 0             ; "+ - Copyright 1994 Borland Intl."
  1160  je 0x117b                               
  1162  lcall 0, 0xffff                         ; PopErrorFrame
  1167  push word ptr [0x9860]                  
  116B  push word ptr [0x985e]                  
  116F  push word ptr [0x985c]                  
  1173  lcall 0, 0xffff                         ; rtl_throw_helper
  1178  add sp, 6                               
L_117B:
  117B  mov dx, word ptr [bp - 0x2a]            
  117E  mov ax, word ptr [bp - 0x2c]            
  1181  mov bx, word ptr [bp - 0x28]            
  1184  mov word ptr ss:[0x14], bx              
  1189  pop di                                  
  118A  pop si                                  
  118B  lea sp, [bp - 2]                        
  118E  pop ds                                  
  118F  pop bp                                  
  1190  dec bp                                  
  1191  retf                                    

;--- cArtFile::LoadColorList (seg24:1192) ------------------------------
  1192  mov ax, ss                              
  1194  nop                                     
  1195  inc bp                                  
  1196  push bp                                 
  1197  mov bp, sp                              
  1199  push ds                                 
  119A  mov ds, ax                              
  119C  sub sp, 0x22                            
  119F  push si                                 
  11A0  push di                                 
  11A1  mov word ptr [bp - 4], 0                
  11A6  mov word ptr [bp - 6], 0                
  11AB  push ss                                 
  11AC  lea ax, [bp - 0x24]                     
  11AF  push ax                                 
  11B0  lcall 0, 0xffff                         ; PushErrorFrame
  11B5  add sp, 4                               
  11B8  push ss                                 
  11B9  lea ax, [bp - 0x22]                     
  11BC  push ax                                 
  11BD  lcall 0, 0xffff                         ; rtl_setjmp
  11C2  or ax, ax                               
  11C4  jne 0x1211                              
  11C6  push word ptr [bp + 0xa]                
  11C9  push 3                                  
  11CB  push word ptr [bp + 8]                  
  11CE  push word ptr [bp + 6]                  
  11D1  les bx, ptr [bp + 6]                    
  11D4  mov bx, word ptr es:[bx + 2]            
  11D8  lcall [bx + 0xc]                        
  11DB  add sp, 8                               
  11DE  mov word ptr [bp - 4], dx               
  11E1  mov word ptr [bp - 6], ax               
  11E4  push dx                                 
  11E5  push ax                                 
  11E6  push word ptr [bp + 0xe]                
  11E9  push word ptr [bp + 0xc]                
  11EC  lcall 0, 0xffff                         ; cColorList::LoadFromStream
  11F1  add sp, 8                               
  11F4  mov ax, word ptr [bp - 6]               
  11F7  or ax, word ptr [bp - 4]                
  11FA  je 0x120a                               
  11FC  push word ptr [bp - 4]                  
  11FF  push word ptr [bp - 6]                  
  1202  lcall 0, 0xffff                         ; operator_delete_far
  1207  add sp, 4                               
L_120A:
  120A  lcall 0, 0xffff                         ; PopErrorFrame
  120F  jmp 0x1246                              
L_1211:
  1211  mov ax, word ptr [bp - 6]               
  1214  or ax, word ptr [bp - 4]                
  1217  je 0x1227                               
  1219  push word ptr [bp - 4]                  
  121C  push word ptr [bp - 6]                  
  121F  lcall 0, 0xffff                         ; operator_delete_far
  1224  add sp, 4                               
L_1227:
  1227  cmp byte ptr [bp - 0x23], 0             
  122B  je 0x1246                               
  122D  lcall 0, 0xffff                         ; PopErrorFrame
  1232  push word ptr [0x9860]                  
  1236  push word ptr [0x985e]                  
  123A  push word ptr [0x985c]                  
  123E  lcall 0, 0xffff                         ; rtl_throw_helper
  1243  add sp, 6                               
L_1246:
  1246  pop di                                  
  1247  pop si                                  
  1248  lea sp, [bp - 2]                        
  124B  pop ds                                  
  124C  pop bp                                  
  124D  dec bp                                  
  124E  retf                                    

;--- cArtFile::LoadImage (seg24:124F) ------------------------------
  124F  mov ax, ss                              
  1251  nop                                     
  1252  inc bp                                  
  1253  push bp                                 
  1254  mov bp, sp                              
  1256  push ds                                 
  1257  mov ds, ax                              
  1259  sub sp, 0x22                            
  125C  push si                                 
  125D  push di                                 
  125E  mov word ptr [bp - 4], 0                
  1263  mov word ptr [bp - 6], 0                
  1268  push ss                                 
  1269  lea ax, [bp - 0x24]                     
  126C  push ax                                 
  126D  lcall 0, 0xffff                         ; PushErrorFrame
  1272  add sp, 4                               
  1275  push ss                                 
  1276  lea ax, [bp - 0x22]                     
  1279  push ax                                 
  127A  lcall 0, 0xffff                         ; rtl_setjmp
  127F  or ax, ax                               
  1281  jne 0x12ce                              
  1283  push word ptr [bp + 0xa]                
  1286  push 0                                  
  1288  push word ptr [bp + 8]                  
  128B  push word ptr [bp + 6]                  
  128E  les bx, ptr [bp + 6]                    
  1291  mov bx, word ptr es:[bx + 2]            
  1295  lcall [bx + 0xc]                        
  1298  add sp, 8                               
  129B  mov word ptr [bp - 4], dx               
  129E  mov word ptr [bp - 6], ax               
  12A1  push dx                                 
  12A2  push ax                                 
  12A3  push word ptr [bp + 0xe]                
  12A6  push word ptr [bp + 0xc]                
  12A9  lcall 0, 0xffff                         ; cImage::LoadFromStream
  12AE  add sp, 8                               
  12B1  mov ax, word ptr [bp - 6]               
  12B4  or ax, word ptr [bp - 4]                
  12B7  je 0x12c7                               
  12B9  push word ptr [bp - 4]                  
  12BC  push word ptr [bp - 6]                  
  12BF  lcall 0, 0xffff                         ; operator_delete_far
  12C4  add sp, 4                               
L_12C7:
  12C7  lcall 0, 0xffff                         ; PopErrorFrame
  12CC  jmp 0x1303                              
L_12CE:
  12CE  mov ax, word ptr [bp - 6]               
  12D1  or ax, word ptr [bp - 4]                
  12D4  je 0x12e4                               
  12D6  push word ptr [bp - 4]                  
  12D9  push word ptr [bp - 6]                  
  12DC  lcall 0, 0xffff                         ; operator_delete_far
  12E1  add sp, 4                               
L_12E4:
  12E4  cmp byte ptr [bp - 0x23], 0             
  12E8  je 0x1303                               
  12EA  lcall 0, 0xffff                         ; PopErrorFrame
  12EF  push word ptr [0x9860]                  
  12F3  push word ptr [0x985e]                  
  12F7  push word ptr [0x985c]                  
  12FB  lcall 0, 0xffff                         ; rtl_throw_helper
  1300  add sp, 6                               
L_1303:
  1303  pop di                                  
  1304  pop si                                  
  1305  lea sp, [bp - 2]                        
  1308  pop ds                                  
  1309  pop bp                                  
  130A  dec bp                                  
  130B  retf                                    

;--- cArtFile::LoadCycleEvents (seg24:130C) ------------------------------
  130C  mov ax, ss                              
  130E  nop                                     
  130F  inc bp                                  
  1310  push bp                                 
  1311  mov bp, sp                              
  1313  push ds                                 
  1314  mov ds, ax                              
  1316  sub sp, 0x22                            
  1319  push si                                 
  131A  push di                                 
  131B  mov word ptr [bp - 4], 0                
  1320  mov word ptr [bp - 6], 0                
  1325  push ss                                 
  1326  lea ax, [bp - 0x24]                     
  1329  push ax                                 
  132A  lcall 0, 0xffff                         ; PushErrorFrame
  132F  add sp, 4                               
  1332  push ss                                 
  1333  lea ax, [bp - 0x22]                     
  1336  push ax                                 
  1337  lcall 0, 0xffff                         ; rtl_setjmp
  133C  or ax, ax                               
  133E  jne 0x138b                              
  1340  push word ptr [bp + 0xa]                
  1343  push 7                                  
  1345  push word ptr [bp + 8]                  
  1348  push word ptr [bp + 6]                  
  134B  les bx, ptr [bp + 6]                    
  134E  mov bx, word ptr es:[bx + 2]            
  1352  lcall [bx + 0xc]                        
  1355  add sp, 8                               
  1358  mov word ptr [bp - 4], dx               
  135B  mov word ptr [bp - 6], ax               
  135E  push dx                                 
  135F  push ax                                 
  1360  push word ptr [bp + 0xe]                
  1363  push word ptr [bp + 0xc]                
  1366  lcall 0, 0xffff                         ; cCycleEventList::LoadFromStream
  136B  add sp, 8                               
  136E  mov ax, word ptr [bp - 6]               
  1371  or ax, word ptr [bp - 4]                
  1374  je 0x1384                               
  1376  push word ptr [bp - 4]                  
  1379  push word ptr [bp - 6]                  
  137C  lcall 0, 0xffff                         ; operator_delete_far
  1381  add sp, 4                               
L_1384:
  1384  lcall 0, 0xffff                         ; PopErrorFrame
  1389  jmp 0x13c0                              
L_138B:
  138B  mov ax, word ptr [bp - 6]               
  138E  or ax, word ptr [bp - 4]                
  1391  je 0x13a1                               
  1393  push word ptr [bp - 4]                  
  1396  push word ptr [bp - 6]                  
  1399  lcall 0, 0xffff                         ; operator_delete_far
  139E  add sp, 4                               
L_13A1:
  13A1  cmp byte ptr [bp - 0x23], 0             
  13A5  je 0x13c0                               
  13A7  lcall 0, 0xffff                         ; PopErrorFrame
  13AC  push word ptr [0x9860]                  
  13B0  push word ptr [0x985e]                  
  13B4  push word ptr [0x985c]                  
  13B8  lcall 0, 0xffff                         ; rtl_throw_helper
  13BD  add sp, 6                               
L_13C0:
  13C0  pop di                                  
  13C1  pop si                                  
  13C2  lea sp, [bp - 2]                        
  13C5  pop ds                                  
  13C6  pop bp                                  
  13C7  dec bp                                  
  13C8  retf                                    

;--- cArtFile::LoadEventList (seg24:13C9) ------------------------------
  13C9  mov ax, ss                              
  13CB  nop                                     
  13CC  inc bp                                  
  13CD  push bp                                 
  13CE  mov bp, sp                              
  13D0  push ds                                 
  13D1  mov ds, ax                              
  13D3  sub sp, 0x22                            
  13D6  push si                                 
  13D7  push di                                 
  13D8  mov word ptr [bp - 4], 0                
  13DD  mov word ptr [bp - 6], 0                
  13E2  push ss                                 
  13E3  lea ax, [bp - 0x24]                     
  13E6  push ax                                 
  13E7  lcall 0, 0xffff                         ; PushErrorFrame
  13EC  add sp, 4                               
  13EF  push ss                                 
  13F0  lea ax, [bp - 0x22]                     
  13F3  push ax                                 
  13F4  lcall 0, 0xffff                         ; rtl_setjmp
  13F9  or ax, ax                               
  13FB  jne 0x1448                              
  13FD  push word ptr [bp + 0xa]                
  1400  push 6                                  
  1402  push word ptr [bp + 8]                  
  1405  push word ptr [bp + 6]                  
  1408  les bx, ptr [bp + 6]                    
  140B  mov bx, word ptr es:[bx + 2]            
  140F  lcall [bx + 0xc]                        
  1412  add sp, 8                               
  1415  mov word ptr [bp - 4], dx               
  1418  mov word ptr [bp - 6], ax               
  141B  push dx                                 
  141C  push ax                                 
  141D  push word ptr [bp + 0xe]                
  1420  push word ptr [bp + 0xc]                
  1423  lcall 0, 0xffff                         ; cWorkList::LoadFromStream
  1428  add sp, 8                               
  142B  mov ax, word ptr [bp - 6]               
  142E  or ax, word ptr [bp - 4]                
  1431  je 0x1441                               
  1433  push word ptr [bp - 4]                  
  1436  push word ptr [bp - 6]                  
  1439  lcall 0, 0xffff                         ; operator_delete_far
  143E  add sp, 4                               
L_1441:
  1441  lcall 0, 0xffff                         ; PopErrorFrame
  1446  jmp 0x147d                              
L_1448:
  1448  mov ax, word ptr [bp - 6]               
  144B  or ax, word ptr [bp - 4]                
  144E  je 0x145e                               
  1450  push word ptr [bp - 4]                  
  1453  push word ptr [bp - 6]                  
  1456  lcall 0, 0xffff                         ; operator_delete_far
  145B  add sp, 4                               
L_145E:
  145E  cmp byte ptr [bp - 0x23], 0             
  1462  je 0x147d                               
  1464  lcall 0, 0xffff                         ; PopErrorFrame
  1469  push word ptr [0x9860]                  
  146D  push word ptr [0x985e]                  
  1471  push word ptr [0x985c]                  
  1475  lcall 0, 0xffff                         ; rtl_throw_helper
  147A  add sp, 6                               
L_147D:
  147D  pop di                                  
  147E  pop si                                  
  147F  lea sp, [bp - 2]                        
  1482  pop ds                                  
  1483  pop bp                                  
  1484  dec bp                                  
  1485  retf                                    

;--- cArtFile::LoadPoint (seg24:1486) ------------------------------
  1486  mov ax, ss                              
  1488  nop                                     
  1489  inc bp                                  
  148A  push bp                                 
  148B  mov bp, sp                              
  148D  push ds                                 
  148E  mov ds, ax                              
  1490  sub sp, 0x22                            
  1493  push si                                 
  1494  push di                                 
  1495  mov word ptr [bp - 4], 0                
  149A  mov word ptr [bp - 6], 0                
  149F  push ss                                 
  14A0  lea ax, [bp - 0x24]                     
  14A3  push ax                                 
  14A4  lcall 0, 0xffff                         ; PushErrorFrame
  14A9  add sp, 4                               
  14AC  push ss                                 
  14AD  lea ax, [bp - 0x22]                     
  14B0  push ax                                 
  14B1  lcall 0, 0xffff                         ; rtl_setjmp
  14B6  or ax, ax                               
  14B8  jne 0x1505                              
  14BA  push word ptr [bp + 0xa]                
  14BD  push 8                                  
  14BF  push word ptr [bp + 8]                  
  14C2  push word ptr [bp + 6]                  
  14C5  les bx, ptr [bp + 6]                    
  14C8  mov bx, word ptr es:[bx + 2]            
  14CC  lcall [bx + 0xc]                        
  14CF  add sp, 8                               
  14D2  mov word ptr [bp - 4], dx               
  14D5  mov word ptr [bp - 6], ax               
  14D8  push dx                                 
  14D9  push ax                                 
  14DA  push word ptr [bp + 0xe]                
  14DD  push word ptr [bp + 0xc]                
  14E0  lcall 0, 0xffff                         ; cPoint::LoadFromStream
  14E5  add sp, 8                               
  14E8  mov ax, word ptr [bp - 6]               
  14EB  or ax, word ptr [bp - 4]                
  14EE  je 0x14fe                               
  14F0  push word ptr [bp - 4]                  
  14F3  push word ptr [bp - 6]                  
  14F6  lcall 0, 0xffff                         ; operator_delete_far
  14FB  add sp, 4                               
L_14FE:
  14FE  lcall 0, 0xffff                         ; PopErrorFrame
  1503  jmp 0x153a                              
L_1505:
  1505  mov ax, word ptr [bp - 6]               
  1508  or ax, word ptr [bp - 4]                
  150B  je 0x151b                               
  150D  push word ptr [bp - 4]                  
  1510  push word ptr [bp - 6]                  
  1513  lcall 0, 0xffff                         ; operator_delete_far
  1518  add sp, 4                               
L_151B:
  151B  cmp byte ptr [bp - 0x23], 0             
  151F  je 0x153a                               
  1521  lcall 0, 0xffff                         ; PopErrorFrame
  1526  push word ptr [0x9860]                  
  152A  push word ptr [0x985e]                  
  152E  push word ptr [0x985c]                  
  1532  lcall 0, 0xffff                         ; rtl_throw_helper
  1537  add sp, 6                               
L_153A:
  153A  pop di                                  
  153B  pop si                                  
  153C  lea sp, [bp - 2]                        
  153F  pop ds                                  
  1540  pop bp                                  
  1541  dec bp                                  
  1542  retf                                    

;--- cArtFile::LoadRandomPointInto (seg24:1543) ------------------------------
  1543  mov ax, ss                              
  1545  nop                                     
  1546  inc bp                                  
  1547  push bp                                 
  1548  mov bp, sp                              
  154A  push ds                                 
  154B  mov ds, ax                              
  154D  sub sp, 0x28                            
  1550  push si                                 
  1551  push di                                 
  1552  mov word ptr [bp - 4], 0                
  1557  mov word ptr [bp - 6], 0                
  155C  push ss                                 
  155D  lea ax, [bp - 0x2a]                     
  1560  push ax                                 
  1561  lcall 0, 0xffff                         ; PushErrorFrame
  1566  add sp, 4                               
  1569  push ss                                 
  156A  lea ax, [bp - 0x28]                     
  156D  push ax                                 
  156E  lcall 0, 0xffff                         ; rtl_setjmp
  1573  or ax, ax                               
  1575  je 0x157a                               
  1577  jmp 0x1611                              
L_157A:
  157A  push word ptr [bp + 0xa]                
  157D  push 4                                  
  157F  push word ptr [bp + 8]                  
  1582  push word ptr [bp + 6]                  
  1585  les bx, ptr [bp + 6]                    
  1588  mov bx, word ptr es:[bx + 2]            
  158C  lcall [bx + 0xc]                        
  158F  add sp, 8                               
  1592  mov word ptr [bp - 4], dx               
  1595  mov word ptr [bp - 6], ax               
  1598  push dx                                 
  1599  push ax                                 
  159A  lcall 0, 0xffff                         ; cStream::ReadU16
  159F  add sp, 4                               
  15A2  push ax                                 
  15A3  lcall 0, 0xffff                         ; RandomBelow
  15A8  pop cx                                  
  15A9  mov word ptr [bp - 8], ax               
  15AC  shl ax, 2                               
  15AF  push 0                                  
  15B1  push ax                                 
  15B2  push word ptr [bp - 4]                  
  15B5  push word ptr [bp - 6]                  
  15B8  lcall 0, 0xffff                         ; cStream::SeekRelative
  15BD  add sp, 8                               
  15C0  push word ptr [bp - 4]                  
  15C3  push word ptr [bp - 6]                  
  15C6  lcall 0, 0xffff                         ; cStream::ReadU16
  15CB  add sp, 4                               
  15CE  mov word ptr [bp - 0xa], ax             
  15D1  push word ptr [bp - 4]                  
  15D4  push word ptr [bp - 6]                  
  15D7  lcall 0, 0xffff                         ; cStream::ReadU16
  15DC  add sp, 4                               
  15DF  mov word ptr [bp - 0xc], ax             
  15E2  push ax                                 
  15E3  push word ptr [bp - 0xa]                
  15E6  push word ptr [bp + 0xe]                
  15E9  push word ptr [bp + 0xc]                
  15EC  lcall 0, 0xffff                         ; cPoint::Set
  15F1  add sp, 8                               
  15F4  mov ax, word ptr [bp - 6]               
  15F7  or ax, word ptr [bp - 4]                
  15FA  je 0x160a                               
  15FC  push word ptr [bp - 4]                  
  15FF  push word ptr [bp - 6]                  
  1602  lcall 0, 0xffff                         ; operator_delete_far
  1607  add sp, 4                               
L_160A:
  160A  lcall 0, 0xffff                         ; PopErrorFrame
  160F  jmp 0x1646                              
L_1611:
  1611  mov ax, word ptr [bp - 6]               
  1614  or ax, word ptr [bp - 4]                
  1617  je 0x1627                               
  1619  push word ptr [bp - 4]                  
  161C  push word ptr [bp - 6]                  
  161F  lcall 0, 0xffff                         ; operator_delete_far
  1624  add sp, 4                               
L_1627:
  1627  cmp byte ptr [bp - 0x29], 0             
  162B  je 0x1646                               
  162D  lcall 0, 0xffff                         ; PopErrorFrame
  1632  push word ptr [0x9860]                  
  1636  push word ptr [0x985e]                  
  163A  push word ptr [0x985c]                  
  163E  lcall 0, 0xffff                         ; rtl_throw_helper
  1643  add sp, 6                               
L_1646:
  1646  pop di                                  
  1647  pop si                                  
  1648  lea sp, [bp - 2]                        
  164B  pop ds                                  
  164C  pop bp                                  
  164D  dec bp                                  
  164E  retf                                    

;--- cArtFile::LoadPointList (seg24:164F) ------------------------------
  164F  mov ax, ss                              
  1651  nop                                     
  1652  inc bp                                  
  1653  push bp                                 
  1654  mov bp, sp                              
  1656  push ds                                 
  1657  mov ds, ax                              
  1659  sub sp, 0x22                            
  165C  push si                                 
  165D  push di                                 
  165E  mov word ptr [bp - 4], 0                
  1663  mov word ptr [bp - 6], 0                
  1668  push ss                                 
  1669  lea ax, [bp - 0x24]                     
  166C  push ax                                 
  166D  lcall 0, 0xffff                         ; PushErrorFrame
  1672  add sp, 4                               
  1675  push ss                                 
  1676  lea ax, [bp - 0x22]                     
  1679  push ax                                 
  167A  lcall 0, 0xffff                         ; rtl_setjmp
  167F  or ax, ax                               
  1681  jne 0x16ce                              
  1683  push word ptr [bp + 0xa]                
  1686  push 4                                  
  1688  push word ptr [bp + 8]                  
  168B  push word ptr [bp + 6]                  
  168E  les bx, ptr [bp + 6]                    
  1691  mov bx, word ptr es:[bx + 2]            
  1695  lcall [bx + 0xc]                        
  1698  add sp, 8                               
  169B  mov word ptr [bp - 4], dx               
  169E  mov word ptr [bp - 6], ax               
  16A1  push dx                                 
  16A2  push ax                                 
  16A3  push word ptr [bp + 0xe]                
  16A6  push word ptr [bp + 0xc]                
  16A9  lcall 0, 0xffff                         ; cWorkList::LoadFromStream
  16AE  add sp, 8                               
  16B1  mov ax, word ptr [bp - 6]               
  16B4  or ax, word ptr [bp - 4]                
  16B7  je 0x16c7                               
  16B9  push word ptr [bp - 4]                  
  16BC  push word ptr [bp - 6]                  
  16BF  lcall 0, 0xffff                         ; operator_delete_far
  16C4  add sp, 4                               
L_16C7:
  16C7  lcall 0, 0xffff                         ; PopErrorFrame
  16CC  jmp 0x1703                              
L_16CE:
  16CE  mov ax, word ptr [bp - 6]               
  16D1  or ax, word ptr [bp - 4]                
  16D4  je 0x16e4                               
  16D6  push word ptr [bp - 4]                  
  16D9  push word ptr [bp - 6]                  
  16DC  lcall 0, 0xffff                         ; operator_delete_far
  16E1  add sp, 4                               
L_16E4:
  16E4  cmp byte ptr [bp - 0x23], 0             
  16E8  je 0x1703                               
  16EA  lcall 0, 0xffff                         ; PopErrorFrame
  16EF  push word ptr [0x9860]                  
  16F3  push word ptr [0x985e]                  
  16F7  push word ptr [0x985c]                  
  16FB  lcall 0, 0xffff                         ; rtl_throw_helper
  1700  add sp, 6                               
L_1703:
  1703  pop di                                  
  1704  pop si                                  
  1705  lea sp, [bp - 2]                        
  1708  pop ds                                  
  1709  pop bp                                  
  170A  dec bp                                  
  170B  retf                                    

;--- cArtFile::LoadCycleList (seg24:170C) ------------------------------
  170C  mov ax, ss                              
  170E  nop                                     
  170F  inc bp                                  
  1710  push bp                                 
  1711  mov bp, sp                              
  1713  push ds                                 
  1714  mov ds, ax                              
  1716  sub sp, 0x22                            
  1719  push si                                 
  171A  push di                                 
  171B  mov word ptr [bp - 4], 0                
  1720  mov word ptr [bp - 6], 0                
  1725  push ss                                 
  1726  lea ax, [bp - 0x24]                     
  1729  push ax                                 
  172A  lcall 0, 0xffff                         ; PushErrorFrame
  172F  add sp, 4                               
  1732  push ss                                 
  1733  lea ax, [bp - 0x22]                     
  1736  push ax                                 
  1737  lcall 0, 0xffff                         ; rtl_setjmp
  173C  or ax, ax                               
  173E  jne 0x178b                              
  1740  push word ptr [bp + 0xa]                
  1743  push 2                                  
  1745  push word ptr [bp + 8]                  
  1748  push word ptr [bp + 6]                  
  174B  les bx, ptr [bp + 6]                    
  174E  mov bx, word ptr es:[bx + 2]            
  1752  lcall [bx + 0xc]                        
  1755  add sp, 8                               
  1758  mov word ptr [bp - 4], dx               
  175B  mov word ptr [bp - 6], ax               
  175E  push dx                                 
  175F  push ax                                 
  1760  push word ptr [bp + 0xe]                
  1763  push word ptr [bp + 0xc]                
  1766  lcall 0, 0xffff                         ; cColorCycleList::LoadFromStream
  176B  add sp, 8                               
  176E  mov ax, word ptr [bp - 6]               
  1771  or ax, word ptr [bp - 4]                
  1774  je 0x1784                               
  1776  push word ptr [bp - 4]                  
  1779  push word ptr [bp - 6]                  
  177C  lcall 0, 0xffff                         ; operator_delete_far
  1781  add sp, 4                               
L_1784:
  1784  lcall 0, 0xffff                         ; PopErrorFrame
  1789  jmp 0x17c0                              
L_178B:
  178B  mov ax, word ptr [bp - 6]               
  178E  or ax, word ptr [bp - 4]                
  1791  je 0x17a1                               
  1793  push word ptr [bp - 4]                  
  1796  push word ptr [bp - 6]                  
  1799  lcall 0, 0xffff                         ; operator_delete_far
  179E  add sp, 4                               
L_17A1:
  17A1  cmp byte ptr [bp - 0x23], 0             
  17A5  je 0x17c0                               
  17A7  lcall 0, 0xffff                         ; PopErrorFrame
  17AC  push word ptr [0x9860]                  
  17B0  push word ptr [0x985e]                  
  17B4  push word ptr [0x985c]                  
  17B8  lcall 0, 0xffff                         ; rtl_throw_helper
  17BD  add sp, 6                               
L_17C0:
  17C0  pop di                                  
  17C1  pop si                                  
  17C2  lea sp, [bp - 2]                        
  17C5  pop ds                                  
  17C6  pop bp                                  
  17C7  dec bp                                  
  17C8  retf                                    

;--- cArtFile::LoadPalette (seg24:17C9) ------------------------------
  17C9  mov ax, ss                              
  17CB  nop                                     
  17CC  inc bp                                  
  17CD  push bp                                 
  17CE  mov bp, sp                              
  17D0  push ds                                 
  17D1  mov ds, ax                              
  17D3  sub sp, 0x22                            
  17D6  push si                                 
  17D7  push di                                 
  17D8  mov word ptr [bp - 4], 0                
  17DD  mov word ptr [bp - 6], 0                
  17E2  push ss                                 
  17E3  lea ax, [bp - 0x24]                     
  17E6  push ax                                 
  17E7  lcall 0, 0xffff                         ; PushErrorFrame
  17EC  add sp, 4                               
  17EF  push ss                                 
  17F0  lea ax, [bp - 0x22]                     
  17F3  push ax                                 
  17F4  lcall 0, 0xffff                         ; rtl_setjmp
  17F9  or ax, ax                               
  17FB  jne 0x184c                              
  17FD  push word ptr [bp + 0xa]                
  1800  push 1                                  
  1802  push word ptr [bp + 8]                  
  1805  push word ptr [bp + 6]                  
  1808  les bx, ptr [bp + 6]                    
  180B  mov bx, word ptr es:[bx + 2]            
  180F  lcall [bx + 0xc]                        
  1812  add sp, 8                               
  1815  mov word ptr [bp - 4], dx               
  1818  mov word ptr [bp - 6], ax               
  181B  push 0                                  
  181D  push 0                                  
  181F  push dx                                 
  1820  push ax                                 
  1821  push word ptr [bp + 0xe]                
  1824  push word ptr [bp + 0xc]                
  1827  lcall 0, 0xffff                         ; cColorTable::LoadFromStream
  182C  add sp, 0xc                             
  182F  mov ax, word ptr [bp - 6]               
  1832  or ax, word ptr [bp - 4]                
  1835  je 0x1845                               
  1837  push word ptr [bp - 4]                  
  183A  push word ptr [bp - 6]                  
  183D  lcall 0, 0xffff                         ; operator_delete_far
  1842  add sp, 4                               
L_1845:
  1845  lcall 0, 0xffff                         ; PopErrorFrame
  184A  jmp 0x1881                              
L_184C:
  184C  mov ax, word ptr [bp - 6]               
  184F  or ax, word ptr [bp - 4]                
  1852  je 0x1862                               
  1854  push word ptr [bp - 4]                  
  1857  push word ptr [bp - 6]                  
  185A  lcall 0, 0xffff                         ; operator_delete_far
  185F  add sp, 4                               
L_1862:
  1862  cmp byte ptr [bp - 0x23], 0             
  1866  je 0x1881                               
  1868  lcall 0, 0xffff                         ; PopErrorFrame
  186D  push word ptr [0x9860]                  
  1871  push word ptr [0x985e]                  
  1875  push word ptr [0x985c]                  
  1879  lcall 0, 0xffff                         ; rtl_throw_helper
  187E  add sp, 6                               
L_1881:
  1881  pop di                                  
  1882  pop si                                  
  1883  lea sp, [bp - 2]                        
  1886  pop ds                                  
  1887  pop bp                                  
  1888  dec bp                                  
  1889  retf                                    

;--- dead_cArtFile_InitDefaults (seg24:188A) ------------------------------
  188A  mov ax, ss                              
  188C  nop                                     
  188D  inc bp                                  
  188E  push bp                                 
  188F  mov bp, sp                              
  1891  push ds                                 
  1892  mov ds, ax                              
  1894  push si                                 
  1895  push di                                 
  1896  push word ptr [bp + 8]                  
  1899  push word ptr [bp + 6]                  
  189C  nop                                     
  189D  push cs                                 
  189E  call 0                                  
  18A1  add sp, 4                               
  18A4  les bx, ptr [bp + 6]                    
  18A7  mov word ptr es:[bx + 0x40], 1          
  18AD  mov word ptr es:[bx + 0x4a], 0xc        
  18B3  pop di                                  
  18B4  pop si                                  
  18B5  pop ds                                  
  18B6  pop bp                                  
  18B7  dec bp                                  
  18B8  retf                                    
  18B9  add byte ptr [si - 0x6f30], cl          
  18BD  inc bp                                  
  18BE  push bp                                 
  18BF  mov bp, sp                              
  18C1  push ds                                 
  18C2  mov ds, ax                              
  18C4  push si                                 
  18C5  push di                                 
  18C6  push word ptr [bp + 8]                  
  18C9  push word ptr [bp + 6]                  
  18CC  lcall 0, 0xffff                         ; cObject::vf0_nop
  18D1  add sp, 4                               
  18D4  les bx, ptr [bp + 6]                    
  18D7  mov word ptr es:[bx + 4], 0             
  18DD  mov word ptr es:[bx + 6], 0x100         
  18E3  pop di                                  
  18E4  pop si                                  
  18E5  pop ds                                  
  18E6  pop bp                                  
  18E7  dec bp                                  
  18E8  retf                                    

;--- cColorTable::Construct (seg24:18E9) ------------------------------
  18E9  mov ax, ss                              
  18EB  nop                                     
  18EC  inc bp                                  
  18ED  push bp                                 
  18EE  mov bp, sp                              
  18F0  push ds                                 
  18F1  mov ds, ax                              
  18F3  push si                                 
  18F4  push di                                 
  18F5  push word ptr [bp + 8]                  
  18F8  push word ptr [bp + 6]                  
  18FB  lcall 0, 0xffff                         ; cObject::vf1_nop
  1900  add sp, 4                               
  1903  push word ptr [bp + 8]                  
  1906  push word ptr [bp + 6]                  
  1909  lcall 0, 0xffff                         ; cColorTable::Allocate
  190E  add sp, 4                               
  1911  pop di                                  
  1912  pop si                                  
  1913  pop ds                                  
  1914  pop bp                                  
  1915  dec bp                                  
  1916  retf                                    

;--- cColorTable::~cColorTable (seg24:1917) ------------------------------
  1917  mov ax, ss                              
  1919  nop                                     
  191A  inc bp                                  
  191B  push bp                                 
  191C  mov bp, sp                              
  191E  push ds                                 
  191F  mov ds, ax                              
  1921  push si                                 
  1922  push di                                 
  1923  sub word ptr ss:[0x10], 1               
  1929  sbb word ptr ss:[0x12], 0               
  192F  mov ax, word ptr [bp + 6]               
  1932  or ax, word ptr [bp + 8]                
  1935  je 0x1970                               
  1937  les bx, ptr [bp + 6]                    
  193A  mov word ptr es:[bx + 2], 0x89c6        
  1940  push word ptr [bp + 8]                  
  1943  push bx                                 
  1944  lcall 0, 0xffff                         ; cColorTable::Free
  1949  add sp, 4                               
  194C  push 0                                  
  194E  push word ptr [bp + 8]                  
  1951  push word ptr [bp + 6]                  
  1954  lcall 0, 0xffff                         ; cObject::~cObject
  1959  add sp, 6                               
  195C  test byte ptr [bp + 0xa], 1             
  1960  je 0x1970                               
  1962  push word ptr [bp + 8]                  
  1965  push word ptr [bp + 6]                  
  1968  lcall 0, 0xffff                         ; operator_delete
  196D  add sp, 4                               
L_1970:
  1970  pop di                                  
  1971  pop si                                  
  1972  pop ds                                  
  1973  pop bp                                  
  1974  dec bp                                  
  1975  retf                                    

;--- cColorTable::Resize (seg24:1976) ------------------------------
  1976  mov ax, ss                              
  1978  nop                                     
  1979  inc bp                                  
  197A  push bp                                 
  197B  mov bp, sp                              
  197D  push ds                                 
  197E  mov ds, ax                              
  1980  push si                                 
  1981  push di                                 
  1982  mov dx, word ptr [bp + 0xa]             
  1985  les bx, ptr [bp + 6]                    
  1988  cmp word ptr es:[bx + 6], dx            
  198C  je 0x199e                               
  198E  mov word ptr es:[bx + 6], dx            
  1992  push word ptr [bp + 8]                  
  1995  push bx                                 
  1996  lcall 0, 0xffff                         ; cColorTable::Allocate
  199B  add sp, 4                               
L_199E:
  199E  pop di                                  
  199F  pop si                                  
  19A0  pop ds                                  
  19A1  pop bp                                  
  19A2  dec bp                                  
  19A3  retf                                    

;--- cColorTable::Allocate (seg24:19A4) ------------------------------
  19A4  mov ax, ss                              
  19A6  nop                                     
  19A7  inc bp                                  
  19A8  push bp                                 
  19A9  mov bp, sp                              
  19AB  push ds                                 
  19AC  mov ds, ax                              
  19AE  push si                                 
  19AF  push di                                 
  19B0  push word ptr [bp + 8]                  
  19B3  push word ptr [bp + 6]                  
  19B6  lcall 0, 0xffff                         ; cColorTable::Free
  19BB  add sp, 4                               
  19BE  push 0x40                               
  19C0  les bx, ptr [bp + 6]                    
  19C3  mov ax, word ptr es:[bx + 6]            
  19C7  shl ax, 2                               
  19CA  push ax                                 
  19CB  lcall 0, 0xffff                         ; KERNEL.LocalAlloc
  19D0  les bx, ptr [bp + 6]                    
  19D3  mov word ptr es:[bx + 4], ax            
  19D7  push word ptr es:[bx + 4]               
  19DB  lcall 0, 0xffff                         ; CheckHandle
  19E0  pop cx                                  
  19E1  pop di                                  
  19E2  pop si                                  
  19E3  pop ds                                  
  19E4  pop bp                                  
  19E5  dec bp                                  
  19E6  retf                                    

;--- cColorTable::Free (seg24:19E7) ------------------------------
  19E7  mov ax, ss                              
  19E9  nop                                     
  19EA  inc bp                                  
  19EB  push bp                                 
  19EC  mov bp, sp                              
  19EE  push ds                                 
  19EF  mov ds, ax                              
  19F1  push si                                 
  19F2  push di                                 
  19F3  les bx, ptr [bp + 6]                    
  19F6  cmp word ptr es:[bx + 4], 0             
  19FB  je 0x1a0f                               
  19FD  push word ptr es:[bx + 4]               
  1A01  lcall 0, 0xffff                         ; KERNEL.LocalFree
  1A06  les bx, ptr [bp + 6]                    
  1A09  mov word ptr es:[bx + 4], 0             
L_1A0F:
  1A0F  pop di                                  
  1A10  pop si                                  
  1A11  pop ds                                  
  1A12  pop bp                                  
  1A13  dec bp                                  
  1A14  retf                                    

;--- cColorTable::Commit (seg24:1A15) ------------------------------
  1A15  mov ax, ss                              
  1A17  nop                                     
  1A18  inc bp                                  
  1A19  push bp                                 
  1A1A  mov bp, sp                              
  1A1C  push ds                                 
  1A1D  mov ds, ax                              
  1A1F  push si                                 
  1A20  push di                                 
  1A21  mov ax, word ptr [0x8f9c]               
  1A24  or ax, word ptr [0x8f9e]                
  1A28  je 0x1a51                               
  1A2A  push 0xec                               
  1A2D  push 1                                  
  1A2F  push ds                                 
  1A30  les bx, ptr [bp + 6]                    
  1A33  mov ax, word ptr es:[bx + 4]            
  1A37  add ax, 4                               
  1A3A  push ax                                 
  1A3B  push word ptr [0x8f9e]                  
  1A3F  push word ptr [0x8f9c]                  
  1A43  les bx, ptr [0x8f9c]                    
  1A47  mov bx, word ptr es:[bx + 2]            
  1A4B  lcall [bx + 0xc]                        
  1A4E  add sp, 0xc                             
L_1A51:
  1A51  pop di                                  
  1A52  pop si                                  
  1A53  pop ds                                  
  1A54  pop bp                                  
  1A55  dec bp                                  
  1A56  retf                                    

;--- cColorTable::RotateBandByOne (seg24:1A57) ------------------------------
  1A57  mov ax, ss                              
  1A59  nop                                     
  1A5A  inc bp                                  
  1A5B  push bp                                 
  1A5C  mov bp, sp                              
  1A5E  push ds                                 
  1A5F  mov ds, ax                              
  1A61  sub sp, 8                               
  1A64  push si                                 
  1A65  push di                                 
  1A66  mov cx, word ptr [bp + 0xc]             
  1A69  les bx, ptr [bp + 6]                    
  1A6C  mov ax, word ptr es:[bx + 4]            
  1A70  mov word ptr [bp - 8], ds               
  1A73  mov word ptr [bp - 0xa], ax             
  1A76  mov ax, cx                              
  1A78  shl ax, 2                               
  1A7B  les bx, ptr [bp - 0xa]                  
  1A7E  add bx, ax                              
  1A80  mov dx, word ptr es:[bx + 2]            
  1A84  mov ax, word ptr es:[bx]                
  1A87  mov word ptr [bp - 4], dx               
  1A8A  mov word ptr [bp - 6], ax               
  1A8D  cmp word ptr [bp + 0xa], cx             
  1A90  jge 0x1abc                              
  1A92  mov dx, cx                              
  1A94  sub dx, word ptr [bp + 0xa]             
  1A97  mov ax, dx                              
  1A99  shl ax, 2                               
  1A9C  push ax                                 
  1A9D  mov ax, word ptr [bp + 0xa]             
  1AA0  shl ax, 2                               
  1AA3  mov dx, word ptr [bp - 0xa]             
  1AA6  add dx, ax                              
  1AA8  push word ptr [bp - 8]                  
  1AAB  push dx                                 
  1AAC  mov ax, word ptr [bp + 0xa]             
  1AAF  shl ax, 2                               
  1AB2  mov dx, word ptr [bp - 0xa]             
  1AB5  add dx, ax                              
  1AB7  add dx, 4                               
  1ABA  jmp 0x1ae2                              
L_1ABC:
  1ABC  mov dx, word ptr [bp + 0xa]             
  1ABF  sub dx, cx                              
  1AC1  mov ax, dx                              
  1AC3  shl ax, 2                               
  1AC6  push ax                                 
  1AC7  mov ax, cx                              
  1AC9  shl ax, 2                               
  1ACC  mov dx, word ptr [bp - 0xa]             
  1ACF  add dx, ax                              
  1AD1  add dx, 4                               
  1AD4  push word ptr [bp - 8]                  
  1AD7  push dx                                 
  1AD8  mov ax, cx                              
  1ADA  shl ax, 2                               
  1ADD  mov dx, word ptr [bp - 0xa]             
  1AE0  add dx, ax                              
L_1AE2:
  1AE2  push word ptr [bp - 8]                  
  1AE5  push dx                                 
  1AE6  lcall 0, 0xffff                         ; BC450RTL.#151
  1AEB  add sp, 0xa                             
  1AEE  mov ax, word ptr [bp + 0xa]             
  1AF1  shl ax, 2                               
  1AF4  les bx, ptr [bp - 0xa]                  
  1AF7  add bx, ax                              
  1AF9  mov dx, word ptr [bp - 4]               
  1AFC  mov ax, word ptr [bp - 6]               
  1AFF  mov word ptr es:[bx + 2], dx            
  1B03  mov word ptr es:[bx], ax                
  1B06  pop di                                  
  1B07  pop si                                  
  1B08  lea sp, [bp - 2]                        
  1B0B  pop ds                                  
  1B0C  pop bp                                  
  1B0D  dec bp                                  
  1B0E  retf                                    

;--- cColorTable::RotateBand (seg24:1B0F) ------------------------------
  1B0F  mov ax, ss                              
  1B11  nop                                     
  1B12  inc bp                                  
  1B13  push bp                                 
  1B14  mov bp, sp                              
  1B16  push ds                                 
  1B17  mov ds, ax                              
  1B19  sub sp, 0x40e                           
  1B1D  push si                                 
  1B1E  push di                                 
  1B1F  mov dx, word ptr [bp + 0xa]             
  1B22  mov cx, word ptr [bp + 0xc]             
  1B25  les bx, ptr [bp + 6]                    
  1B28  mov ax, word ptr es:[bx + 4]            
  1B2C  mov word ptr [bp - 4], ds               
  1B2F  mov word ptr [bp - 6], ax               
  1B32  cmp word ptr [bp + 0xe], 0              
  1B36  jne 0x1b3b                              
  1B38  jmp 0x1c06                              
L_1B3B:
  1B3B  cmp word ptr [bp + 0xe], 1              
  1B3F  jne 0x1b53                              
  1B41  push cx                                 
  1B42  push dx                                 
  1B43  push word ptr [bp + 8]                  
  1B46  push word ptr [bp + 6]                  
  1B49  push cs                                 
  1B4A  call 0x1a57                             
  1B4D  add sp, 8                               
  1B50  jmp 0x1c06                              
L_1B53:
  1B53  cmp dx, cx                              
  1B55  jge 0x1b6c                              
  1B57  mov ax, cx                              
  1B59  sub ax, dx                              
  1B5B  inc ax                                  
  1B5C  mov word ptr [bp - 0xc], ax             
  1B5F  sub ax, word ptr [bp + 0xe]             
  1B62  mov word ptr [bp - 0xa], ax             
  1B65  mov bx, dx                              
  1B67  mov word ptr [bp - 8], cx               
  1B6A  jmp 0x1b7f                              
L_1B6C:
  1B6C  mov ax, dx                              
  1B6E  sub ax, cx                              
  1B70  inc ax                                  
  1B71  mov word ptr [bp - 0xc], ax             
  1B74  mov ax, word ptr [bp + 0xe]             
  1B77  mov word ptr [bp - 0xa], ax             
  1B7A  mov bx, cx                              
  1B7C  mov word ptr [bp - 8], dx               
L_1B7F:
  1B7F  push ss                                 
  1B80  pop es                                  
  1B81  mov di, bx                              
  1B83  shl di, 2                               
  1B86  lea ax, [bp - 0x410]                    
  1B8A  add di, ax                              
  1B8C  mov ax, bx                              
  1B8E  shl ax, 2                               
  1B91  mov dx, word ptr [bp - 4]               
  1B94  mov si, word ptr [bp - 6]               
  1B97  add si, ax                              
  1B99  mov ax, word ptr [bp - 0xc]             
  1B9C  shl ax, 2                               
  1B9F  cld                                     
  1BA0  mov cx, ax                              
  1BA2  shr cx, 1                               
  1BA4  push ds                                 
  1BA5  mov ds, dx                              
  1BA7  rep movsw word ptr es:[di], word ptr [si]
  1BA9  adc cx, cx                              
  1BAB  rep movsb byte ptr es:[di], byte ptr [si]
  1BAD  pop ds                                  
  1BAE  mov cx, bx                              
  1BB0  mov ax, cx                              
  1BB2  add ax, word ptr [bp - 0xa]             
  1BB5  mov word ptr [bp - 0xe], ax             
  1BB8  mov ax, word ptr [bp - 6]               
  1BBB  mov dx, cx                              
  1BBD  shl dx, 2                               
  1BC0  add ax, dx                              
  1BC2  mov word ptr [bp - 0x10], ax            
  1BC5  jmp 0x1c01                              
L_1BC7:
  1BC7  mov dx, word ptr [bp - 0xe]             
  1BCA  mov ax, dx                              
  1BCC  cmp ax, word ptr [bp - 8]               
  1BCF  jle 0x1bd8                              
  1BD1  mov ax, dx                              
  1BD3  sub ax, word ptr [bp - 0xc]             
  1BD6  jmp 0x1bda                              
L_1BD8:
  1BD8  mov ax, dx                              
L_1BDA:
  1BDA  shl ax, 2                               
  1BDD  lea dx, [bp - 0x410]                    
  1BE1  add ax, dx                              
  1BE3  mov bx, ax                              
  1BE5  mov dx, word ptr ss:[bx + 2]            
  1BE9  mov ax, word ptr ss:[bx]                
  1BEC  mov es, word ptr [bp - 4]               
  1BEF  mov bx, word ptr [bp - 0x10]            
  1BF2  mov word ptr es:[bx + 2], dx            
  1BF6  mov word ptr es:[bx], ax                
  1BF9  inc word ptr [bp - 0xe]                 
  1BFC  add word ptr [bp - 0x10], 4             
  1C00  inc cx                                  
L_1C01:
  1C01  cmp cx, word ptr [bp - 8]               
  1C04  jle 0x1bc7                              
L_1C06:
  1C06  pop di                                  
  1C07  pop si                                  
  1C08  lea sp, [bp - 2]                        
  1C0B  pop ds                                  
  1C0C  pop bp                                  
  1C0D  dec bp                                  
  1C0E  retf                                    

;--- cColorTable::LoadFromStream (seg24:1C0F) ------------------------------
  1C0F  mov ax, ss                              
  1C11  nop                                     
  1C12  inc bp                                  
  1C13  push bp                                 
  1C14  mov bp, sp                              
  1C16  push ds                                 
  1C17  mov ds, ax                              
  1C19  sub sp, 0xa                             
  1C1C  push si                                 
  1C1D  push di                                 
  1C1E  les bx, ptr [bp + 6]                    
  1C21  mov ax, word ptr es:[bx + 4]            
  1C25  mov word ptr [bp - 8], ds               
  1C28  mov word ptr [bp - 0xa], ax             
  1C2B  push word ptr [bp + 0xc]                
  1C2E  push word ptr [bp + 0xa]                
  1C31  lcall 0, 0xffff                         ; cStream::ReadU16
  1C36  add sp, 4                               
  1C39  push word ptr [bp + 0xc]                
  1C3C  push word ptr [bp + 0xa]                
  1C3F  lcall 0, 0xffff                         ; cStream::ReadU16
  1C44  add sp, 4                               
  1C47  mov word ptr [bp - 6], ax               
  1C4A  les bx, ptr [bp + 6]                    
  1C4D  mov ax, word ptr es:[bx + 6]            
  1C51  cmp ax, word ptr [bp - 6]               
  1C54  je 0x1c64                               
  1C56  push word ptr [bp - 6]                  
  1C59  push word ptr [bp + 8]                  
  1C5C  push bx                                 
  1C5D  push cs                                 
  1C5E  call 0x1976                             
  1C61  add sp, 6                               
L_1C64:
  1C64  mov word ptr [bp - 4], 0                
  1C69  mov ax, word ptr [bp - 0xa]             
  1C6C  mov word ptr [bp - 0xc], ax             
  1C6F  jmp 0x1ca0                              
L_1C71:
  1C71  push word ptr [bp - 8]                  
  1C74  push word ptr [bp - 0xc]                
  1C77  push 0                                  
  1C79  push 3                                  
  1C7B  push word ptr [bp + 0xc]                
  1C7E  push word ptr [bp + 0xa]                
  1C81  les bx, ptr [bp + 0xa]                  
  1C84  mov bx, word ptr es:[bx + 2]            
  1C88  lcall [bx + 0xc]                        
  1C8B  add sp, 0xc                             
  1C8E  mov es, word ptr [bp - 8]               
  1C91  mov bx, word ptr [bp - 0xc]             
  1C94  mov byte ptr es:[bx + 3], 1             
  1C99  add word ptr [bp - 0xc], 4              
  1C9D  inc word ptr [bp - 4]                   
L_1CA0:
  1CA0  mov ax, word ptr [bp - 4]               
  1CA3  cmp ax, word ptr [bp - 6]               
  1CA6  jl 0x1c71                               
  1CA8  pop di                                  
  1CA9  pop si                                  
  1CAA  lea sp, [bp - 2]                        
  1CAD  pop ds                                  
  1CAE  pop bp                                  
  1CAF  dec bp                                  
  1CB0  retf                                    

;--- cColorTable::GetCount (seg24:1CB1) ------------------------------
  1CB1  mov ax, ss                              
  1CB3  nop                                     
  1CB4  inc bp                                  
  1CB5  push bp                                 
  1CB6  mov bp, sp                              
  1CB8  push ds                                 
  1CB9  mov ds, ax                              
  1CBB  push si                                 
  1CBC  push di                                 
  1CBD  les bx, ptr [bp + 6]                    
  1CC0  mov ax, word ptr es:[bx + 6]            
  1CC4  pop di                                  
  1CC5  pop si                                  
  1CC6  pop ds                                  
  1CC7  pop bp                                  
  1CC8  dec bp                                  
  1CC9  retf                                    

;--- cColorTable::CopyFrom (seg24:1CCA) ------------------------------
  1CCA  mov ax, ss                              
  1CCC  nop                                     
  1CCD  inc bp                                  
  1CCE  push bp                                 
  1CCF  mov bp, sp                              
  1CD1  push ds                                 
  1CD2  mov ds, ax                              
  1CD4  push si                                 
  1CD5  push di                                 
  1CD6  mov ax, word ptr [bp + 0xa]             
  1CD9  or ax, word ptr [bp + 0xc]              
  1CDC  jne 0x1ce6                              
  1CDE  push 0xf                                
  1CE0  lcall 0, 0xffff                         ; ThrowCode
  1CE5  pop cx                                  
L_1CE6:
  1CE6  push word ptr [bp + 8]                  
  1CE9  push word ptr [bp + 6]                  
  1CEC  push cs                                 
  1CED  call 0x1cb1                             
  1CF0  add sp, 4                               
  1CF3  push ax                                 
  1CF4  push word ptr [bp + 0xc]                
  1CF7  push word ptr [bp + 0xa]                
  1CFA  push cs                                 
  1CFB  call 0x1976                             
  1CFE  add sp, 6                               
  1D01  push word ptr [bp + 8]                  
  1D04  push word ptr [bp + 6]                  
  1D07  push cs                                 
  1D08  call 0x1cb1                             
  1D0B  add sp, 4                               
  1D0E  dec ax                                  
  1D0F  push ax                                 
  1D10  push 0                                  
  1D12  push word ptr [bp + 0xc]                
  1D15  push word ptr [bp + 0xa]                
  1D18  push word ptr [bp + 8]                  
  1D1B  push word ptr [bp + 6]                  
  1D1E  lcall 0, 0xffff                         ; cColorTable::CopyRange
  1D23  add sp, 0xc                             
  1D26  pop di                                  
  1D27  pop si                                  
  1D28  pop ds                                  
  1D29  pop bp                                  
  1D2A  dec bp                                  
  1D2B  retf                                    

;--- cColorTable::CopyRange (seg24:1D2C) ------------------------------
  1D2C  mov ax, ss                              
  1D2E  nop                                     
  1D2F  inc bp                                  
  1D30  push bp                                 
  1D31  mov bp, sp                              
  1D33  push ds                                 
  1D34  mov ds, ax                              
  1D36  sub sp, 0xc                             
  1D39  push si                                 
  1D3A  push di                                 
  1D3B  les bx, ptr [bp + 6]                    
  1D3E  mov ax, word ptr es:[bx + 4]            
  1D42  mov word ptr [bp - 8], ds               
  1D45  mov word ptr [bp - 0xa], ax             
  1D48  mov ax, word ptr [bp + 0xa]             
  1D4B  or ax, word ptr [bp + 0xc]              
  1D4E  jne 0x1d58                              
  1D50  push 0xf                                
  1D52  lcall 0, 0xffff                         ; ThrowCode
  1D57  pop cx                                  
L_1D58:
  1D58  push word ptr [bp + 0xc]                
  1D5B  push word ptr [bp + 0xa]                
  1D5E  push cs                                 
  1D5F  call 0x1cb1                             
  1D62  add sp, 4                               
  1D65  mov word ptr [bp - 4], ax               
  1D68  mov ax, word ptr [bp + 0xe]             
  1D6B  cmp ax, word ptr [bp - 4]               
  1D6E  jl 0x1d78                               
  1D70  push 0xf                                
  1D72  lcall 0, 0xffff                         ; ThrowCode
  1D77  pop cx                                  
L_1D78:
  1D78  mov ax, word ptr [bp + 0xe]             
  1D7B  add ax, word ptr [bp + 0x10]            
  1D7E  mov word ptr [bp - 6], ax               
  1D81  cmp ax, word ptr [bp - 4]               
  1D84  jl 0x1d8d                               
  1D86  mov ax, word ptr [bp - 4]               
  1D89  dec ax                                  
  1D8A  mov word ptr [bp - 6], ax               
L_1D8D:
  1D8D  mov cx, word ptr [bp + 0xe]             
  1D90  mov ax, cx                              
  1D92  shl ax, 2                               
  1D95  mov word ptr [bp - 0xc], ax             
  1D98  mov ax, word ptr [bp - 0xa]             
  1D9B  mov dx, cx                              
  1D9D  shl dx, 2                               
  1DA0  add ax, dx                              
  1DA2  mov word ptr [bp - 0xe], ax             
  1DA5  jmp 0x1dcc                              
L_1DA7:
  1DA7  les bx, ptr [bp + 0xa]                  
  1DAA  mov bx, word ptr es:[bx + 4]            
  1DAE  add bx, word ptr [bp - 0xc]             
  1DB1  mov es, word ptr [bp - 8]               
  1DB4  mov si, word ptr [bp - 0xe]             
  1DB7  mov dx, word ptr es:[si + 2]            
  1DBB  mov ax, word ptr es:[si]                
  1DBE  mov word ptr [bx + 2], dx               
  1DC1  mov word ptr [bx], ax                   
  1DC3  add word ptr [bp - 0xc], 4              
  1DC7  add word ptr [bp - 0xe], 4              
  1DCB  inc cx                                  
L_1DCC:
  1DCC  cmp cx, word ptr [bp - 6]               
  1DCF  jle 0x1da7                              
  1DD1  pop di                                  
  1DD2  pop si                                  
  1DD3  lea sp, [bp - 2]                        
  1DD6  pop ds                                  
  1DD7  pop bp                                  
  1DD8  dec bp                                  
  1DD9  retf                                    

;--- cColorTable::SetEntry (seg24:1DDA) ------------------------------
  1DDA  mov ax, ss                              
  1DDC  nop                                     
  1DDD  inc bp                                  
  1DDE  push bp                                 
  1DDF  mov bp, sp                              
  1DE1  push ds                                 
  1DE2  mov ds, ax                              
  1DE4  sub sp, 4                               
  1DE7  push si                                 
  1DE8  push di                                 
  1DE9  les bx, ptr [bp + 6]                    
  1DEC  mov ax, word ptr es:[bx + 4]            
  1DF0  mov dx, word ptr [bp + 0xa]             
  1DF3  shl dx, 2                               
  1DF6  add ax, dx                              
  1DF8  mov word ptr [bp - 4], ds               
  1DFB  mov word ptr [bp - 6], ax               
  1DFE  push word ptr [bp + 0xc]                
  1E01  lcall 0, 0xffff                         ; Shrink16to8
  1E06  pop cx                                  
  1E07  les bx, ptr [bp - 6]                    
  1E0A  mov byte ptr es:[bx], al                
  1E0D  push word ptr [bp + 0xe]                
  1E10  lcall 0, 0xffff                         ; Shrink16to8
  1E15  pop cx                                  
  1E16  les bx, ptr [bp - 6]                    
  1E19  mov byte ptr es:[bx + 1], al            
  1E1D  push word ptr [bp + 0x10]               
  1E20  lcall 0, 0xffff                         ; Shrink16to8
  1E25  pop cx                                  
  1E26  les bx, ptr [bp - 6]                    
  1E29  mov byte ptr es:[bx + 2], al            
  1E2D  mov byte ptr es:[bx + 3], 1             
  1E32  pop di                                  
  1E33  pop si                                  
  1E34  pop cx                                  
  1E35  pop cx                                  
  1E36  pop ds                                  
  1E37  pop bp                                  
  1E38  dec bp                                  
  1E39  retf                                    

;--- cColorTable::GetEntry (seg24:1E3A) ------------------------------
  1E3A  mov ax, ss                              
  1E3C  nop                                     
  1E3D  inc bp                                  
  1E3E  push bp                                 
  1E3F  mov bp, sp                              
  1E41  push ds                                 
  1E42  mov ds, ax                              
  1E44  sub sp, 0xa                             
  1E47  push si                                 
  1E48  push di                                 
  1E49  les bx, ptr [bp + 0xa]                  
  1E4C  mov ax, word ptr es:[bx + 4]            
  1E50  mov dx, word ptr [bp + 0xe]             
  1E53  shl dx, 2                               
  1E56  add ax, dx                              
  1E58  mov word ptr [bp - 0xa], ds             
  1E5B  mov word ptr [bp - 0xc], ax             
  1E5E  les bx, ptr [bp - 0xc]                  
  1E61  mov al, byte ptr es:[bx]                
  1E64  push ax                                 
  1E65  lcall 0, 0xffff                         ; Expand8to16
  1E6A  pop cx                                  
  1E6B  mov word ptr [bp - 8], ax               
  1E6E  les bx, ptr [bp - 0xc]                  
  1E71  mov al, byte ptr es:[bx + 1]            
  1E75  push ax                                 
  1E76  lcall 0, 0xffff                         ; Expand8to16
  1E7B  pop cx                                  
  1E7C  mov word ptr [bp - 6], ax               
  1E7F  les bx, ptr [bp - 0xc]                  
  1E82  mov al, byte ptr es:[bx + 2]            
  1E86  push ax                                 
  1E87  lcall 0, 0xffff                         ; Expand8to16
  1E8C  pop cx                                  
  1E8D  mov word ptr [bp - 4], ax               
  1E90  push word ptr [bp + 8]                  
  1E93  push word ptr [bp + 6]                  
  1E96  lea ax, [bp - 8]                        
  1E99  push ss                                 
  1E9A  push ax                                 
  1E9B  mov cx, 6                               
  1E9E  lcall 0, 0xffff                         ; rtl_memcpy
  1EA3  mov dx, word ptr [bp + 8]               
  1EA6  mov ax, word ptr [bp + 6]               
  1EA9  pop di                                  
  1EAA  pop si                                  
  1EAB  lea sp, [bp - 2]                        
  1EAE  pop ds                                  
  1EAF  pop bp                                  
  1EB0  dec bp                                  
  1EB1  retf                                    

;--- Shrink16to8 (seg24:1EB2) ------------------------------
  1EB2  mov ax, ss                              
  1EB4  nop                                     
  1EB5  inc bp                                  
  1EB6  push bp                                 
  1EB7  mov bp, sp                              
  1EB9  push ds                                 
  1EBA  mov ds, ax                              
  1EBC  push si                                 
  1EBD  push di                                 
  1EBE  mov ax, word ptr [bp + 6]               
  1EC1  shr ax, 8                               
  1EC4  pop di                                  
  1EC5  pop si                                  
  1EC6  pop ds                                  
  1EC7  pop bp                                  
  1EC8  dec bp                                  
  1EC9  retf                                    

;--- Expand8to16 (seg24:1ECA) ------------------------------
  1ECA  mov ax, ss                              
  1ECC  nop                                     
  1ECD  inc bp                                  
  1ECE  push bp                                 
  1ECF  mov bp, sp                              
  1ED1  push ds                                 
  1ED2  mov ds, ax                              
  1ED4  push si                                 
  1ED5  push di                                 
  1ED6  mov bl, byte ptr [bp + 6]               
  1ED9  mov al, bl                              
  1EDB  mov ah, 0                               
  1EDD  shl ax, 8                               
  1EE0  mov dl, bl                              
  1EE2  mov dh, 0                               
  1EE4  add ax, dx                              
  1EE6  pop di                                  
  1EE7  pop si                                  
  1EE8  pop ds                                  
  1EE9  pop bp                                  
  1EEA  dec bp                                  
  1EEB  retf                                    
