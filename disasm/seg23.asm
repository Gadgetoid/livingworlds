; ================ SEGMENT 23 (CODE) len=0x1588 file=0x2FA00 ================

;--- sub_23_0000 (seg23:0000) ------------------------------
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
  0021  add bh, bh                              ; seg23:0000
  0023  dec word ptr [si - 0x6f30]              
  0027  inc bp                                  
  0028  push bp                                 
  0029  mov bp, sp                              
  002B  push ds                                 
  002C  mov ds, ax                              
  002E  sub sp, 0x46                            
  0031  push si                                 
  0032  push di                                 
  0033  mov ax, 0xffff                          ; SEG seg23:0000
  0036  mov bx, 0xffff                          ; seg23:000E
  0039  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  003E  mov word ptr [bp - 0x26], 0             
  0043  mov word ptr [bp - 0x28], 0             
  0048  push ss                                 
  0049  lea ax, [bp - 0x48]                     
  004C  push ax                                 
  004D  lcall 0, 0xffff                         ; PushErrorFrame
  0052  add sp, 4                               
  0055  push ss                                 
  0056  lea ax, [bp - 0x46]                     
  0059  push ax                                 
  005A  lcall 0, 0xffff                         ; rtl_setjmp
  005F  or ax, ax                               
  0061  je 0x66                                 ; "4 Borland Intl."
  0063  jmp 0x166                               
L_0066:
  0066  push 0x12                               
  0068  lcall 0, 0xffff                         ; operator_new
  006D  pop cx                                  
  006E  mov word ptr [bp - 4], dx               
  0071  mov word ptr [bp - 6], ax               
  0074  or ax, dx                               
  0076  je 0xb5                                 
  0078  mov word ptr [bp - 0x18], 0xe           
  007D  les bx, ptr [bp - 6]                    
  0080  mov word ptr es:[bx + 2], 0x82c9        
  0086  add word ptr ss:[0x10], 1               
  008C  adc word ptr ss:[0x12], 0               
  0092  mov word ptr es:[bx + 2], 0x86aa        
  0098  add word ptr ss:[0x10], 1               
  009E  adc word ptr ss:[0x12], 0               
  00A4  sub word ptr ss:[0x10], 2               
  00AA  sbb word ptr ss:[0x12], 0               
  00B0  mov word ptr [bp - 0x18], 6             
L_00B5:
  00B5  mov dx, word ptr [bp - 4]               
  00B8  mov ax, word ptr [bp - 6]               
  00BB  push dx                                 
  00BC  push ax                                 
  00BD  lcall 0, 0xffff                         ; ConstructObject
  00C2  add sp, 4                               
  00C5  mov word ptr [bp - 0x26], dx            
  00C8  mov word ptr [bp - 0x28], ax            
  00CB  push word ptr [bp + 0xc]                
  00CE  push word ptr [bp + 0xa]                
  00D1  push dx                                 
  00D2  push ax                                 
  00D3  lcall 0, 0xffff                         ; cArtEvent::SetTime
  00D8  add sp, 8                               
  00DB  push word ptr [bp + 0xe]                
  00DE  push word ptr [bp - 0x26]               
  00E1  push word ptr [bp - 0x28]               
  00E4  lcall 0, 0xffff                         ; cArtEvent::SetKind
  00E9  add sp, 6                               
  00EC  push word ptr [bp + 0x12]               
  00EF  push word ptr [bp + 0x10]               
  00F2  push word ptr [bp - 0x26]               
  00F5  push word ptr [bp - 0x28]               
  00F8  lcall 0, 0xffff                         ; cArtEvent::SetArg
  00FD  add sp, 8                               
  0100  push word ptr [bp + 0x14]               
  0103  push word ptr [bp - 0x26]               
  0106  push word ptr [bp - 0x28]               
  0109  lcall 0, 0xffff                         ; cArtEvent::SetObj
  010E  add sp, 6                               
  0111  push word ptr [bp + 0x16]               
  0114  push word ptr [bp - 0x26]               
  0117  push word ptr [bp - 0x28]               
  011A  lcall 0, 0xffff                         ; cArtEvent::SetParam
  011F  add sp, 6                               
  0122  push word ptr [bp + 0xc]                
  0125  push word ptr [bp + 0xa]                
  0128  push word ptr [bp + 8]                  
  012B  push word ptr [bp + 6]                  
  012E  nop                                     
  012F  push cs                                 
  0130  call 0x4f2                              
  0133  add sp, 8                               
  0136  mov word ptr [bp - 0x2a], ax            
  0139  push ax                                 
  013A  push word ptr [bp + 8]                  
  013D  push word ptr [bp + 6]                  
  0140  lcall 0, 0xffff                         ; cList::InsertGap
  0145  add sp, 6                               
  0148  push word ptr [bp - 0x26]               
  014B  push word ptr [bp - 0x28]               
  014E  push word ptr [bp - 0x2a]               
  0151  push word ptr [bp + 8]                  
  0154  push word ptr [bp + 6]                  
  0157  lcall 0, 0xffff                         ; cList::SetAt
  015C  add sp, 0xa                             
  015F  lcall 0, 0xffff                         ; PopErrorFrame
  0164  jmp 0x1a5                               
L_0166:
  0166  mov ax, word ptr [bp - 0x28]            
  0169  or ax, word ptr [bp - 0x26]             
  016C  je 0x186                                
  016E  push word ptr [bp - 0x26]               
  0171  push word ptr [bp - 0x28]               
  0174  lcall 0, 0xffff                         ; operator_delete_far
  0179  add sp, 4                               
  017C  mov word ptr [bp - 0x26], 0             
  0181  mov word ptr [bp - 0x28], 0             
L_0186:
  0186  cmp byte ptr [bp - 0x47], 0             
  018A  je 0x1a5                                
  018C  lcall 0, 0xffff                         ; PopErrorFrame
  0191  push word ptr [0x9860]                  
  0195  push word ptr [0x985e]                  
  0199  push word ptr [0x985c]                  
  019D  lcall 0, 0xffff                         ; rtl_throw_helper
  01A2  add sp, 6                               
L_01A5:
  01A5  mov dx, word ptr [bp - 0x26]            
  01A8  mov ax, word ptr [bp - 0x28]            
  01AB  mov bx, word ptr [bp - 0x24]            
  01AE  mov word ptr ss:[0x14], bx              
  01B3  pop di                                  
  01B4  pop si                                  
  01B5  lea sp, [bp - 2]                        
  01B8  pop ds                                  
  01B9  pop bp                                  
  01BA  dec bp                                  
  01BB  retf                                    

;--- dead_cEventList_FindAtTime (seg23:01BC) ------------------------------
  01BC  mov ax, ss                              
  01BE  nop                                     
  01BF  inc bp                                  
  01C0  push bp                                 
  01C1  mov bp, sp                              
  01C3  push ds                                 
  01C4  mov ds, ax                              
  01C6  sub sp, 8                               
  01C9  push si                                 
  01CA  push di                                 
  01CB  push word ptr [bp + 8]                  
  01CE  push word ptr [bp + 6]                  
  01D1  lcall 0, 0xffff                         ; cList::Count
  01D6  add sp, 4                               
  01D9  mov word ptr [bp - 0xa], ax             
  01DC  mov word ptr [bp - 8], 0                
  01E1  jmp 0x21e                               
L_01E3:
  01E3  push word ptr [bp - 8]                  
  01E6  push word ptr [bp + 8]                  
  01E9  push word ptr [bp + 6]                  
  01EC  les bx, ptr [bp + 6]                    
  01EF  mov bx, word ptr es:[bx + 2]            
  01F3  lcall [bx + 0xc]                        
  01F6  add sp, 6                               
  01F9  mov word ptr [bp - 4], dx               
  01FC  mov word ptr [bp - 6], ax               
  01FF  push dx                                 
  0200  push ax                                 
  0201  lcall 0, 0xffff                         ; cArtEvent::Time
  0206  add sp, 4                               
  0209  cmp dx, word ptr [bp + 0xc]             
  020C  jne 0x21b                               
  020E  cmp ax, word ptr [bp + 0xa]             
  0211  jne 0x21b                               
  0213  mov dx, word ptr [bp - 4]               
  0216  mov ax, word ptr [bp - 6]               
  0219  jmp 0x22a                               
L_021B:
  021B  inc word ptr [bp - 8]                   
L_021E:
  021E  mov ax, word ptr [bp - 8]               
  0221  cmp ax, word ptr [bp - 0xa]             
  0224  jl 0x1e3                                
  0226  xor dx, dx                              
  0228  xor ax, ax                              
L_022A:
  022A  pop di                                  
  022B  pop si                                  
  022C  lea sp, [bp - 2]                        
  022F  pop ds                                  
  0230  pop bp                                  
  0231  dec bp                                  
  0232  retf                                    

;--- dead_cEventList_NextTimeAfter (seg23:0233) ------------------------------
  0233  mov ax, ss                              
  0235  nop                                     
  0236  inc bp                                  
  0237  push bp                                 
  0238  mov bp, sp                              
  023A  push ds                                 
  023B  mov ds, ax                              
  023D  sub sp, 8                               
  0240  push si                                 
  0241  push di                                 
  0242  push word ptr [bp + 8]                  
  0245  push word ptr [bp + 6]                  
  0248  lcall 0, 0xffff                         ; cList::Count
  024D  add sp, 4                               
  0250  mov word ptr [bp - 0xa], ax             
  0253  mov word ptr [bp - 8], 0                
  0258  jmp 0x29f                               
L_025A:
  025A  push word ptr [bp - 8]                  
  025D  push word ptr [bp + 8]                  
  0260  push word ptr [bp + 6]                  
  0263  les bx, ptr [bp + 6]                    
  0266  mov bx, word ptr es:[bx + 2]            
  026A  lcall [bx + 0xc]                        
  026D  add sp, 6                               
  0270  mov word ptr [bp - 4], dx               
  0273  mov word ptr [bp - 6], ax               
  0276  push dx                                 
  0277  push ax                                 
  0278  lcall 0, 0xffff                         ; cArtEvent::Time
  027D  add sp, 4                               
  0280  cmp dx, word ptr [bp + 0xc]             
  0283  jl 0x29c                                
  0285  jg 0x28c                                
  0287  cmp ax, word ptr [bp + 0xa]             
  028A  jbe 0x29c                               
L_028C:
  028C  push word ptr [bp - 4]                  
  028F  push word ptr [bp - 6]                  
  0292  lcall 0, 0xffff                         ; cArtEvent::Time
  0297  add sp, 4                               
  029A  jmp 0x2ad                               
L_029C:
  029C  inc word ptr [bp - 8]                   
L_029F:
  029F  mov ax, word ptr [bp - 8]               
  02A2  cmp ax, word ptr [bp - 0xa]             
  02A5  jl 0x25a                                
  02A7  mov dx, 0x7fff                          ; "ow Creation Failed"
  02AA  mov ax, 0xffff                          
L_02AD:
  02AD  pop di                                  
  02AE  pop si                                  
  02AF  lea sp, [bp - 2]                        
  02B2  pop ds                                  
  02B3  pop bp                                  
  02B4  dec bp                                  
  02B5  retf                                    

;--- dead_cEventList_SaveToStream (seg23:02B6) ------------------------------
  02B6  mov ax, ss                              
  02B8  nop                                     
  02B9  inc bp                                  
  02BA  push bp                                 
  02BB  mov bp, sp                              
  02BD  push ds                                 
  02BE  mov ds, ax                              
  02C0  sub sp, 8                               
  02C3  push si                                 
  02C4  push di                                 
  02C5  push word ptr [bp + 8]                  
  02C8  push word ptr [bp + 6]                  
  02CB  lcall 0, 0xffff                         ; cList::Count
  02D0  add sp, 4                               
  02D3  mov word ptr [bp - 6], ax               
  02D6  push ax                                 
  02D7  push word ptr [bp + 0xc]                
  02DA  push word ptr [bp + 0xa]                
  02DD  lcall 0, 0xffff                         ; cStream::WriteU16
  02E2  add sp, 6                               
  02E5  mov word ptr [bp - 4], 0                
  02EA  jmp 0x31b                               
L_02EC:
  02EC  push word ptr [bp - 4]                  
  02EF  push word ptr [bp + 8]                  
  02F2  push word ptr [bp + 6]                  
  02F5  les bx, ptr [bp + 6]                    
  02F8  mov bx, word ptr es:[bx + 2]            
  02FC  lcall [bx + 0xc]                        
  02FF  add sp, 6                               
  0302  mov word ptr [bp - 8], dx               
  0305  mov word ptr [bp - 0xa], ax             
  0308  push word ptr [bp + 0xc]                
  030B  push word ptr [bp + 0xa]                
  030E  push dx                                 
  030F  push ax                                 
  0310  lcall 0, 0xffff                         ; cArtEvent::SaveToStream
  0315  add sp, 8                               
  0318  inc word ptr [bp - 4]                   
L_031B:
  031B  mov ax, word ptr [bp - 4]               
  031E  cmp ax, word ptr [bp - 6]               
  0321  jl 0x2ec                                
  0323  pop di                                  
  0324  pop si                                  
  0325  lea sp, [bp - 2]                        
  0328  pop ds                                  
  0329  pop bp                                  
  032A  dec bp                                  
  032B  retf                                    

;--- sub_23_032C (seg23:032C) ------------------------------
  032C  db 0xff                                 
  032D  inc word ptr [bx + si]                  
  032F  add byte ptr [bx - 0x5e0], al           
  0333  inc word ptr [bx + si]                  
  0335  add byte ptr [bx + si], al              
  0337  add byte ptr [bx + si], al              
  0339  add byte ptr [bx + si], al              
  033B  add byte ptr [bx + si], al              
  033D  add ah, bl                              
  033F  inc word ptr [bx + si]                  
  0341  add byte ptr [di], al                   
  0343  add byte ptr [bx + si], al              
  0345  add bh, bh                              
  0347  inc word ptr [0x500]                    
  034B  add byte ptr [bx + si], al              
  034D  add bh, bh                              ; seg23:032C
  034F  dec word ptr [si - 0x6f30]              
  0353  inc bp                                  
  0354  push bp                                 
  0355  mov bp, sp                              
  0357  push ds                                 
  0358  mov ds, ax                              
  035A  sub sp, 0x4a                            
  035D  push si                                 
  035E  push di                                 
  035F  mov ax, 0xffff                          ; SEG seg23:0000
  0362  mov bx, 0xffff                          ; seg23:033A
  0365  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  036A  mov word ptr [bp - 0x26], 0xffff        
  036F  push ss                                 
  0370  lea ax, [bp - 0x4c]                     ; "orland C++ - Copyright 1994 Borland Intl."
  0373  push ax                                 
  0374  lcall 0, 0xffff                         ; PushErrorFrame
  0379  add sp, 4                               
  037C  push ss                                 
  037D  lea ax, [bp - 0x4a]                     
  0380  push ax                                 
  0381  lcall 0, 0xffff                         ; rtl_setjmp
  0386  or ax, ax                               
  0388  je 0x38d                                
  038A  jmp 0x464                               
L_038D:
  038D  push word ptr [bp + 8]                  
  0390  push word ptr [bp + 6]                  
  0393  lcall 0, 0xffff                         ; cList::Clear
  0398  add sp, 4                               
  039B  push word ptr [bp + 0xc]                
  039E  push word ptr [bp + 0xa]                
  03A1  lcall 0, 0xffff                         ; cStream::ReadU16
  03A6  add sp, 4                               
  03A9  mov word ptr [bp - 0x28], ax            
  03AC  push ax                                 
  03AD  push word ptr [bp + 8]                  
  03B0  push word ptr [bp + 6]                  
  03B3  lcall 0, 0xffff                         ; cList::Resize
  03B8  add sp, 6                               
  03BB  mov word ptr [bp - 0x26], 0             
  03C0  jmp 0x452                               
L_03C3:
  03C3  push 0x12                               
  03C5  lcall 0, 0xffff                         ; operator_new
  03CA  pop cx                                  
  03CB  mov word ptr [bp - 4], dx               
  03CE  mov word ptr [bp - 6], ax               
  03D1  or ax, dx                               
  03D3  je 0x412                                
  03D5  mov word ptr [bp - 0x18], 0xe           
  03DA  les bx, ptr [bp - 6]                    
  03DD  mov word ptr es:[bx + 2], 0x82c9        
  03E3  add word ptr ss:[0x10], 1               
  03E9  adc word ptr ss:[0x12], 0               
  03EF  mov word ptr es:[bx + 2], 0x86aa        
  03F5  add word ptr ss:[0x10], 1               
  03FB  adc word ptr ss:[0x12], 0               
  0401  sub word ptr ss:[0x10], 2               
  0407  sbb word ptr ss:[0x12], 0               
  040D  mov word ptr [bp - 0x18], 6             
L_0412:
  0412  mov dx, word ptr [bp - 4]               
  0415  mov ax, word ptr [bp - 6]               
  0418  push dx                                 
  0419  push ax                                 
  041A  lcall 0, 0xffff                         ; ConstructObject
  041F  add sp, 4                               
  0422  mov word ptr [bp - 0x2c], dx            
  0425  mov word ptr [bp - 0x2e], ax            
  0428  push word ptr [bp + 0xc]                
  042B  push word ptr [bp + 0xa]                
  042E  push dx                                 
  042F  push ax                                 
  0430  lcall 0, 0xffff                         ; cArtEvent::LoadFromStream
  0435  add sp, 8                               
  0438  push word ptr [bp - 0x2c]               
  043B  push word ptr [bp - 0x2e]               
  043E  push word ptr [bp - 0x26]               
  0441  push word ptr [bp + 8]                  
  0444  push word ptr [bp + 6]                  
  0447  lcall 0, 0xffff                         ; cList::SetAt
  044C  add sp, 0xa                             
  044F  inc word ptr [bp - 0x26]                
L_0452:
  0452  mov ax, word ptr [bp - 0x26]            
  0455  cmp ax, word ptr [bp - 0x28]            
  0458  jge 0x45d                               
  045A  jmp 0x3c3                               
L_045D:
  045D  lcall 0, 0xffff                         ; PopErrorFrame
  0462  jmp 0x4e2                               
L_0464:
  0464  cmp word ptr [bp - 0x26], 0             
  0468  jl 0x4b3                                
  046A  mov word ptr [bp - 0x2a], 0             
  046F  jmp 0x4ab                               
L_0471:
  0471  push word ptr [bp - 0x2a]               
  0474  push word ptr [bp + 8]                  
  0477  push word ptr [bp + 6]                  
  047A  les bx, ptr [bp + 6]                    
  047D  mov bx, word ptr es:[bx + 2]            
  0481  lcall [bx + 0xc]                        
  0484  add sp, 6                               
  0487  mov word ptr [bp - 0x2c], dx            
  048A  mov word ptr [bp - 0x2e], ax            
  048D  or ax, word ptr [bp - 0x2c]             
  0490  je 0x4a8                                
  0492  push dx                                 
  0493  push word ptr [bp - 0x2e]               
  0496  lcall 0, 0xffff                         ; operator_delete_far
  049B  add sp, 4                               
  049E  mov word ptr [bp - 0x2c], 0             
  04A3  mov word ptr [bp - 0x2e], 0             
L_04A8:
  04A8  inc word ptr [bp - 0x2a]                
L_04AB:
  04AB  mov ax, word ptr [bp - 0x2a]            
  04AE  cmp ax, word ptr [bp - 0x26]            
  04B1  jl 0x471                                
L_04B3:
  04B3  push 0                                  
  04B5  push word ptr [bp + 8]                  
  04B8  push word ptr [bp + 6]                  
  04BB  lcall 0, 0xffff                         ; cList::Resize
  04C0  add sp, 6                               
  04C3  cmp byte ptr [bp - 0x4b], 0             ; "Borland C++ - Copyright 1994 Borland Intl."
  04C7  je 0x4e2                                
  04C9  lcall 0, 0xffff                         ; PopErrorFrame
  04CE  push word ptr [0x9860]                  
  04D2  push word ptr [0x985e]                  
  04D6  push word ptr [0x985c]                  
  04DA  lcall 0, 0xffff                         ; rtl_throw_helper
  04DF  add sp, 6                               
L_04E2:
  04E2  mov ax, word ptr [bp - 0x24]            
  04E5  mov word ptr ss:[0x14], ax              
  04E9  pop di                                  
  04EA  pop si                                  
  04EB  lea sp, [bp - 2]                        
  04EE  pop ds                                  
  04EF  pop bp                                  
  04F0  dec bp                                  
  04F1  retf                                    

;--- dead_cEventList_IndexAfterTime (seg23:04F2) ------------------------------
  04F2  mov ax, ss                              
  04F4  nop                                     
  04F5  inc bp                                  
  04F6  push bp                                 
  04F7  mov bp, sp                              
  04F9  push ds                                 
  04FA  mov ds, ax                              
  04FC  sub sp, 8                               
  04FF  push si                                 
  0500  push di                                 
  0501  push word ptr [bp + 8]                  
  0504  push word ptr [bp + 6]                  
  0507  lcall 0, 0xffff                         ; cList::Count
  050C  add sp, 4                               
  050F  mov word ptr [bp - 0xa], ax             
  0512  mov word ptr [bp - 8], 0                
  0517  jmp 0x554                               
L_0519:
  0519  push word ptr [bp - 8]                  
  051C  push word ptr [bp + 8]                  
  051F  push word ptr [bp + 6]                  
  0522  les bx, ptr [bp + 6]                    
  0525  mov bx, word ptr es:[bx + 2]            
  0529  lcall [bx + 0xc]                        
  052C  add sp, 6                               
  052F  mov word ptr [bp - 4], dx               
  0532  mov word ptr [bp - 6], ax               
  0535  les bx, ptr [bp - 6]                    
  0538  mov dx, word ptr es:[bx + 6]            
  053C  mov ax, word ptr es:[bx + 4]            
  0540  cmp dx, word ptr [bp + 0xc]             
  0543  jl 0x551                                
  0545  jg 0x54c                                
  0547  cmp ax, word ptr [bp + 0xa]             
  054A  jbe 0x551                               
L_054C:
  054C  mov ax, word ptr [bp - 8]               
  054F  jmp 0x55f                               
L_0551:
  0551  inc word ptr [bp - 8]                   
L_0554:
  0554  mov ax, word ptr [bp - 8]               
  0557  cmp ax, word ptr [bp - 0xa]             
  055A  jl 0x519                                
  055C  mov ax, word ptr [bp - 0xa]             
L_055F:
  055F  pop di                                  
  0560  pop si                                  
  0561  lea sp, [bp - 2]                        
  0564  pop ds                                  
  0565  pop bp                                  
  0566  dec bp                                  
  0567  retf                                    

;--- sub_23_0568 (seg23:0568) ------------------------------
  0568  db 0xff                                 
  0569  inc word ptr [bx + si]                  
  056B  add byte ptr [bx - 0x5e0], al           
  056F  inc word ptr [bx + si]                  
  0571  add byte ptr [bx + si], al              
  0573  add byte ptr [bx + si], al              
  0575  add byte ptr [bx + si], al              
  0577  add byte ptr [bx + si], al              
  0579  add ah, bl                              
  057B  inc word ptr [bx + si]                  
  057D  add byte ptr [di], al                   
  057F  add byte ptr [bx + si], al              
  0581  add bh, bh                              
  0583  inc word ptr [0x500]                    
  0587  add byte ptr [bx + si], al              
  0589  add bh, bh                              ; seg23:0568
  058B  dec word ptr [si - 0x6f30]              
  058F  inc bp                                  
  0590  push bp                                 
  0591  mov bp, sp                              
  0593  push ds                                 
  0594  mov ds, ax                              
  0596  sub sp, 0x46                            
  0599  push si                                 
  059A  push di                                 
  059B  mov ax, 0xffff                          ; SEG seg23:0000
  059E  mov bx, 0xffff                          ; seg23:0576
  05A1  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  05A6  mov word ptr [bp - 0x26], 0             
  05AB  mov word ptr [bp - 0x28], 0             
  05B0  push ss                                 
  05B1  lea ax, [bp - 0x48]                     
  05B4  push ax                                 
  05B5  lcall 0, 0xffff                         ; PushErrorFrame
  05BA  add sp, 4                               
  05BD  push ss                                 
  05BE  lea ax, [bp - 0x46]                     
  05C1  push ax                                 
  05C2  lcall 0, 0xffff                         ; rtl_setjmp
  05C7  or ax, ax                               
  05C9  je 0x5ce                                
  05CB  jmp 0x732                               
L_05CE:
  05CE  push 0x12                               
  05D0  lcall 0, 0xffff                         ; operator_new
  05D5  pop cx                                  
  05D6  mov word ptr [bp - 4], dx               
  05D9  mov word ptr [bp - 6], ax               
  05DC  or ax, dx                               
  05DE  je 0x61d                                
  05E0  mov word ptr [bp - 0x18], 0xe           
  05E5  les bx, ptr [bp - 6]                    
  05E8  mov word ptr es:[bx + 2], 0x82c9        
  05EE  add word ptr ss:[0x10], 1               
  05F4  adc word ptr ss:[0x12], 0               
  05FA  mov word ptr es:[bx + 2], 0x86aa        
  0600  add word ptr ss:[0x10], 1               
  0606  adc word ptr ss:[0x12], 0               
  060C  sub word ptr ss:[0x10], 2               
  0612  sbb word ptr ss:[0x12], 0               
  0618  mov word ptr [bp - 0x18], 6             
L_061D:
  061D  mov dx, word ptr [bp - 4]               
  0620  mov ax, word ptr [bp - 6]               
  0623  push dx                                 
  0624  push ax                                 
  0625  lcall 0, 0xffff                         ; ConstructObject
  062A  add sp, 4                               
  062D  mov word ptr [bp - 0x26], dx            
  0630  mov word ptr [bp - 0x28], ax            
  0633  push dx                                 
  0634  push ax                                 
  0635  push word ptr [bp + 0xc]                
  0638  push word ptr [bp + 0xa]                
  063B  lcall 0, 0xffff                         ; cArtEvent::CopyTo
  0640  add sp, 8                               
  0643  cmp word ptr [bp + 0x10], -1            
  0647  jne 0x674                               
  0649  cmp word ptr [bp + 0xe], -1             
  064D  jne 0x674                               
  064F  mov dx, word ptr [bp + 0x14]            
  0652  mov ax, word ptr [bp + 0x12]            
  0655  mov word ptr [bp + 0x10], dx            
  0658  mov word ptr [bp + 0xe], ax             
  065B  mov dx, word ptr [bp + 0x18]            
  065E  mov ax, word ptr [bp + 0x16]            
  0661  sub ax, word ptr [bp + 0x12]            
  0664  sbb dx, word ptr [bp + 0x14]            
  0667  les bx, ptr [bp - 0x28]                 
  066A  mov word ptr es:[bx + 0xc], dx          
  066E  mov word ptr es:[bx + 0xa], ax          
  0672  jmp 0x6a9                               
L_0674:
  0674  mov dx, word ptr [bp + 0x10]            
  0677  mov ax, word ptr [bp + 0xe]             
  067A  cmp dx, word ptr [bp + 0x14]            
  067D  jg 0x6a9                                
  067F  jl 0x686                                
  0681  cmp ax, word ptr [bp + 0x12]            
  0684  jae 0x6a9                               
L_0686:
  0686  mov dx, word ptr [bp + 0x14]            
  0689  mov ax, word ptr [bp + 0x12]            
  068C  sub ax, word ptr [bp + 0xe]             
  068F  sbb dx, word ptr [bp + 0x10]            
  0692  les bx, ptr [bp - 0x28]                 
  0695  sub word ptr es:[bx + 0xa], ax          
  0699  sbb word ptr es:[bx + 0xc], dx          
  069D  mov dx, word ptr [bp + 0x14]            
  06A0  mov ax, word ptr [bp + 0x12]            
  06A3  mov word ptr [bp + 0x10], dx            
  06A6  mov word ptr [bp + 0xe], ax             
L_06A9:
  06A9  les bx, ptr [bp - 0x28]                 
  06AC  mov dx, word ptr [bp + 0x10]            
  06AF  mov ax, word ptr [bp + 0xe]             
  06B2  mov word ptr es:[bx + 6], dx            
  06B6  mov word ptr es:[bx + 4], ax            
  06BA  mov dx, word ptr es:[bx + 6]            
  06BE  mov ax, word ptr es:[bx + 4]            
  06C2  add ax, word ptr es:[bx + 0xa]          
  06C6  adc dx, word ptr es:[bx + 0xc]          
  06CA  cmp dx, word ptr [bp + 0x18]            
  06CD  jl 0x6ef                                
  06CF  jg 0x6d6                                
  06D1  cmp ax, word ptr [bp + 0x16]            
  06D4  jbe 0x6ef                               
L_06D6:
  06D6  les bx, ptr [bp - 0x28]                 
  06D9  mov dx, word ptr [bp + 0x18]            
  06DC  mov ax, word ptr [bp + 0x16]            
  06DF  sub ax, word ptr es:[bx + 4]            
  06E3  sbb dx, word ptr es:[bx + 6]            
  06E7  mov word ptr es:[bx + 0xc], dx          
  06EB  mov word ptr es:[bx + 0xa], ax          
L_06EF:
  06EF  push word ptr [bp + 0x10]               
  06F2  push word ptr [bp + 0xe]                
  06F5  push word ptr [bp + 8]                  
  06F8  push word ptr [bp + 6]                  
  06FB  push cs                                 
  06FC  call 0x4f2                              
  06FF  add sp, 8                               
  0702  mov word ptr [bp - 0x2a], ax            
  0705  push ax                                 
  0706  push word ptr [bp + 8]                  
  0709  push word ptr [bp + 6]                  
  070C  lcall 0, 0xffff                         ; cList::InsertGap
  0711  add sp, 6                               
  0714  push word ptr [bp - 0x26]               
  0717  push word ptr [bp - 0x28]               
  071A  push word ptr [bp - 0x2a]               
  071D  push word ptr [bp + 8]                  
  0720  push word ptr [bp + 6]                  
  0723  lcall 0, 0xffff                         ; cList::SetAt
  0728  add sp, 0xa                             
  072B  lcall 0, 0xffff                         ; PopErrorFrame
  0730  jmp 0x767                               
L_0732:
  0732  mov ax, word ptr [bp - 0x28]            
  0735  or ax, word ptr [bp - 0x26]             
  0738  je 0x748                                
  073A  push word ptr [bp - 0x26]               
  073D  push word ptr [bp - 0x28]               
  0740  lcall 0, 0xffff                         ; operator_delete_far
  0745  add sp, 4                               
L_0748:
  0748  cmp byte ptr [bp - 0x47], 0             
  074C  je 0x767                                
  074E  lcall 0, 0xffff                         ; PopErrorFrame
  0753  push word ptr [0x9860]                  
  0757  push word ptr [0x985e]                  
  075B  push word ptr [0x985c]                  
  075F  lcall 0, 0xffff                         ; rtl_throw_helper
  0764  add sp, 6                               
L_0767:
  0767  mov ax, word ptr [bp - 0x24]            
  076A  mov word ptr ss:[0x14], ax              
  076E  pop di                                  
  076F  pop si                                  
  0770  lea sp, [bp - 2]                        
  0773  pop ds                                  
  0774  pop bp                                  
  0775  dec bp                                  
  0776  retf                                    
  0777  add byte ptr [si - 0x6f30], cl          
  077B  inc bp                                  
  077C  push bp                                 
  077D  mov bp, sp                              
  077F  push ds                                 
  0780  mov ds, ax                              
  0782  push si                                 
  0783  push di                                 
  0784  les bx, ptr [bp + 6]                    
  0787  mov dx, word ptr es:[bx + 6]            
  078B  mov ax, word ptr es:[bx + 4]            
  078F  pop di                                  
  0790  pop si                                  
  0791  pop ds                                  
  0792  pop bp                                  
  0793  dec bp                                  
  0794  retf                                    

;--- cArtEvent::Kind (seg23:0795) ------------------------------
  0795  mov ax, ss                              
  0797  nop                                     
  0798  inc bp                                  
  0799  push bp                                 
  079A  mov bp, sp                              
  079C  push ds                                 
  079D  mov ds, ax                              
  079F  push si                                 
  07A0  push di                                 
  07A1  les bx, ptr [bp + 6]                    
  07A4  mov ax, word ptr es:[bx + 8]            
  07A8  pop di                                  
  07A9  pop si                                  
  07AA  pop ds                                  
  07AB  pop bp                                  
  07AC  dec bp                                  
  07AD  retf                                    

;--- cArtEvent::ArgLow (seg23:07AE) ------------------------------
  07AE  mov ax, ss                              
  07B0  nop                                     
  07B1  inc bp                                  
  07B2  push bp                                 
  07B3  mov bp, sp                              
  07B5  push ds                                 
  07B6  mov ds, ax                              
  07B8  push si                                 
  07B9  push di                                 
  07BA  les bx, ptr [bp + 6]                    
  07BD  mov ax, word ptr es:[bx + 0xa]          
  07C1  pop di                                  
  07C2  pop si                                  
  07C3  pop ds                                  
  07C4  pop bp                                  
  07C5  dec bp                                  
  07C6  retf                                    

;--- cArtEvent::Obj (seg23:07C7) ------------------------------
  07C7  mov ax, ss                              
  07C9  nop                                     
  07CA  inc bp                                  
  07CB  push bp                                 
  07CC  mov bp, sp                              
  07CE  push ds                                 
  07CF  mov ds, ax                              
  07D1  push si                                 
  07D2  push di                                 
  07D3  les bx, ptr [bp + 6]                    
  07D6  mov ax, word ptr es:[bx + 0xe]          
  07DA  pop di                                  
  07DB  pop si                                  
  07DC  pop ds                                  
  07DD  pop bp                                  
  07DE  dec bp                                  
  07DF  retf                                    

;--- cArtEvent::Param (seg23:07E0) ------------------------------
  07E0  mov ax, ss                              
  07E2  nop                                     
  07E3  inc bp                                  
  07E4  push bp                                 
  07E5  mov bp, sp                              
  07E7  push ds                                 
  07E8  mov ds, ax                              
  07EA  push si                                 
  07EB  push di                                 
  07EC  les bx, ptr [bp + 6]                    
  07EF  mov ax, word ptr es:[bx + 0x10]         
  07F3  pop di                                  
  07F4  pop si                                  
  07F5  pop ds                                  
  07F6  pop bp                                  
  07F7  dec bp                                  
  07F8  retf                                    

;--- cArtEvent::SetTimeFromDayHMS (seg23:07F9) ------------------------------
  07F9  mov ax, ss                              
  07FB  nop                                     
  07FC  inc bp                                  
  07FD  push bp                                 
  07FE  mov bp, sp                              
  0800  push ds                                 
  0801  mov ds, ax                              
  0803  push si                                 
  0804  push di                                 
  0805  push word ptr [bp + 0x10]               
  0808  push word ptr [bp + 0xe]                
  080B  push word ptr [bp + 0xc]                
  080E  push word ptr [bp + 0xa]                
  0811  lcall 0, 0xffff                         ; SecondsOfMonth
  0816  add sp, 8                               
  0819  les bx, ptr [bp + 6]                    
  081C  mov word ptr es:[bx + 6], dx            
  0820  mov word ptr es:[bx + 4], ax            
  0824  pop di                                  
  0825  pop si                                  
  0826  pop ds                                  
  0827  pop bp                                  
  0828  dec bp                                  
  0829  retf                                    

;--- cArtEvent::SetKind (seg23:082A) ------------------------------
  082A  mov ax, ss                              
  082C  nop                                     
  082D  inc bp                                  
  082E  push bp                                 
  082F  mov bp, sp                              
  0831  push ds                                 
  0832  mov ds, ax                              
  0834  push si                                 
  0835  push di                                 
  0836  les bx, ptr [bp + 6]                    
  0839  mov ax, word ptr [bp + 0xa]             
  083C  mov word ptr es:[bx + 8], ax            
  0840  pop di                                  
  0841  pop si                                  
  0842  pop ds                                  
  0843  pop bp                                  
  0844  dec bp                                  
  0845  retf                                    

;--- cArtEvent::SetArg (seg23:0846) ------------------------------
  0846  mov ax, ss                              
  0848  nop                                     
  0849  inc bp                                  
  084A  push bp                                 
  084B  mov bp, sp                              
  084D  push ds                                 
  084E  mov ds, ax                              
  0850  push si                                 
  0851  push di                                 
  0852  les bx, ptr [bp + 6]                    
  0855  mov dx, word ptr [bp + 0xc]             
  0858  mov ax, word ptr [bp + 0xa]             
  085B  mov word ptr es:[bx + 0xc], dx          
  085F  mov word ptr es:[bx + 0xa], ax          
  0863  pop di                                  
  0864  pop si                                  
  0865  pop ds                                  
  0866  pop bp                                  
  0867  dec bp                                  
  0868  retf                                    

;--- cArtEvent::SetObj (seg23:0869) ------------------------------
  0869  mov ax, ss                              
  086B  nop                                     
  086C  inc bp                                  
  086D  push bp                                 
  086E  mov bp, sp                              
  0870  push ds                                 
  0871  mov ds, ax                              
  0873  push si                                 
  0874  push di                                 
  0875  les bx, ptr [bp + 6]                    
  0878  mov ax, word ptr [bp + 0xa]             
  087B  mov word ptr es:[bx + 0xe], ax          
  087F  pop di                                  
  0880  pop si                                  
  0881  pop ds                                  
  0882  pop bp                                  
  0883  dec bp                                  
  0884  retf                                    

;--- cArtEvent::SetParam (seg23:0885) ------------------------------
  0885  mov ax, ss                              
  0887  nop                                     
  0888  inc bp                                  
  0889  push bp                                 
  088A  mov bp, sp                              
  088C  push ds                                 
  088D  mov ds, ax                              
  088F  push si                                 
  0890  push di                                 
  0891  les bx, ptr [bp + 6]                    
  0894  mov ax, word ptr [bp + 0xa]             
  0897  mov word ptr es:[bx + 0x10], ax         
  089B  pop di                                  
  089C  pop si                                  
  089D  pop ds                                  
  089E  pop bp                                  
  089F  dec bp                                  
  08A0  retf                                    

;--- cArtEvent::SaveToStream (seg23:08A1) ------------------------------
  08A1  mov ax, ss                              
  08A3  nop                                     
  08A4  inc bp                                  
  08A5  push bp                                 
  08A6  mov bp, sp                              
  08A8  push ds                                 
  08A9  mov ds, ax                              
  08AB  push si                                 
  08AC  push di                                 
  08AD  les bx, ptr [bp + 6]                    
  08B0  push word ptr es:[bx + 6]               
  08B4  push word ptr es:[bx + 4]               
  08B8  push word ptr [bp + 0xc]                
  08BB  push word ptr [bp + 0xa]                
  08BE  lcall 0, 0xffff                         ; cStream::WriteU32
  08C3  add sp, 8                               
  08C6  les bx, ptr [bp + 6]                    
  08C9  push word ptr es:[bx + 8]               
  08CD  push word ptr [bp + 0xc]                
  08D0  push word ptr [bp + 0xa]                
  08D3  lcall 0, 0xffff                         ; cStream::WriteU16
  08D8  add sp, 6                               
  08DB  les bx, ptr [bp + 6]                    
  08DE  push word ptr es:[bx + 0xc]             
  08E2  push word ptr es:[bx + 0xa]             
  08E6  push word ptr [bp + 0xc]                
  08E9  push word ptr [bp + 0xa]                
  08EC  lcall 0, 0xffff                         ; cStream::WriteU32
  08F1  add sp, 8                               
  08F4  les bx, ptr [bp + 6]                    
  08F7  push word ptr es:[bx + 0xe]             
  08FB  push word ptr [bp + 0xc]                
  08FE  push word ptr [bp + 0xa]                
  0901  lcall 0, 0xffff                         ; cStream::WriteU16
  0906  add sp, 6                               
  0909  les bx, ptr [bp + 6]                    
  090C  push word ptr es:[bx + 0x10]            
  0910  push word ptr [bp + 0xc]                
  0913  push word ptr [bp + 0xa]                
  0916  lcall 0, 0xffff                         ; cStream::WriteU16
  091B  add sp, 6                               
  091E  pop di                                  
  091F  pop si                                  
  0920  pop ds                                  
  0921  pop bp                                  
  0922  dec bp                                  
  0923  retf                                    

;--- cArtEvent::LoadFromStream (seg23:0924) ------------------------------
  0924  mov ax, ss                              
  0926  nop                                     
  0927  inc bp                                  
  0928  push bp                                 
  0929  mov bp, sp                              
  092B  push ds                                 
  092C  mov ds, ax                              
  092E  push si                                 
  092F  push di                                 
  0930  push word ptr [bp + 0xc]                
  0933  push word ptr [bp + 0xa]                
  0936  lcall 0, 0xffff                         ; cStream::ReadU32
  093B  add sp, 4                               
  093E  les bx, ptr [bp + 6]                    
  0941  mov word ptr es:[bx + 6], dx            
  0945  mov word ptr es:[bx + 4], ax            
  0949  push word ptr [bp + 0xc]                
  094C  push word ptr [bp + 0xa]                
  094F  lcall 0, 0xffff                         ; cStream::ReadU16
  0954  add sp, 4                               
  0957  les bx, ptr [bp + 6]                    
  095A  mov word ptr es:[bx + 8], ax            
  095E  push word ptr [bp + 0xc]                
  0961  push word ptr [bp + 0xa]                
  0964  lcall 0, 0xffff                         ; cStream::ReadU32
  0969  add sp, 4                               
  096C  les bx, ptr [bp + 6]                    
  096F  mov word ptr es:[bx + 0xc], dx          
  0973  mov word ptr es:[bx + 0xa], ax          
  0977  push word ptr [bp + 0xc]                
  097A  push word ptr [bp + 0xa]                
  097D  lcall 0, 0xffff                         ; cStream::ReadU16
  0982  add sp, 4                               
  0985  les bx, ptr [bp + 6]                    
  0988  mov word ptr es:[bx + 0xe], ax          
  098C  push word ptr [bp + 0xc]                
  098F  push word ptr [bp + 0xa]                
  0992  lcall 0, 0xffff                         ; cStream::ReadU16
  0997  add sp, 4                               
  099A  les bx, ptr [bp + 6]                    
  099D  mov word ptr es:[bx + 0x10], ax         
  09A1  pop di                                  
  09A2  pop si                                  
  09A3  pop ds                                  
  09A4  pop bp                                  
  09A5  dec bp                                  
  09A6  retf                                    

;--- cArtEvent::CopyTo (seg23:09A7) ------------------------------
  09A7  mov ax, ss                              
  09A9  nop                                     
  09AA  inc bp                                  
  09AB  push bp                                 
  09AC  mov bp, sp                              
  09AE  push ds                                 
  09AF  mov ds, ax                              
  09B1  push si                                 
  09B2  push di                                 
  09B3  les bx, ptr [bp + 6]                    
  09B6  mov dx, word ptr es:[bx + 6]            
  09BA  mov ax, word ptr es:[bx + 4]            
  09BE  les bx, ptr [bp + 0xa]                  
  09C1  mov word ptr es:[bx + 6], dx            
  09C5  mov word ptr es:[bx + 4], ax            
  09C9  les bx, ptr [bp + 6]                    
  09CC  mov ax, word ptr es:[bx + 8]            
  09D0  les bx, ptr [bp + 0xa]                  
  09D3  mov word ptr es:[bx + 8], ax            
  09D7  les bx, ptr [bp + 6]                    
  09DA  mov dx, word ptr es:[bx + 0xc]          
  09DE  mov ax, word ptr es:[bx + 0xa]          
  09E2  les bx, ptr [bp + 0xa]                  
  09E5  mov word ptr es:[bx + 0xc], dx          
  09E9  mov word ptr es:[bx + 0xa], ax          
  09ED  les bx, ptr [bp + 6]                    
  09F0  mov ax, word ptr es:[bx + 0xe]          
  09F4  les bx, ptr [bp + 0xa]                  
  09F7  mov word ptr es:[bx + 0xe], ax          
  09FB  les bx, ptr [bp + 6]                    
  09FE  mov ax, word ptr es:[bx + 0x10]         
  0A02  les bx, ptr [bp + 0xa]                  
  0A05  mov word ptr es:[bx + 0x10], ax         
  0A09  pop di                                  
  0A0A  pop si                                  
  0A0B  pop ds                                  
  0A0C  pop bp                                  
  0A0D  dec bp                                  
  0A0E  retf                                    

;--- cArtEvent::SetTime (seg23:0A0F) ------------------------------
  0A0F  mov ax, ss                              
  0A11  nop                                     
  0A12  inc bp                                  
  0A13  push bp                                 
  0A14  mov bp, sp                              
  0A16  push ds                                 
  0A17  mov ds, ax                              
  0A19  push si                                 
  0A1A  push di                                 
  0A1B  les bx, ptr [bp + 6]                    
  0A1E  mov dx, word ptr [bp + 0xc]             
  0A21  mov ax, word ptr [bp + 0xa]             
  0A24  mov word ptr es:[bx + 6], dx            
  0A28  mov word ptr es:[bx + 4], ax            
  0A2C  pop di                                  
  0A2D  pop si                                  
  0A2E  pop ds                                  
  0A2F  pop bp                                  
  0A30  dec bp                                  
  0A31  retf                                    

;--- EventRecordSize (seg23:0A32) ------------------------------
  0A32  mov ax, ss                              
  0A34  nop                                     
  0A35  push ds                                 
  0A36  mov ds, ax                              
  0A38  push si                                 
  0A39  push di                                 
  0A3A  xor dx, dx                              
  0A3C  mov ax, 0xe                             
  0A3F  pop di                                  
  0A40  pop si                                  
  0A41  pop ds                                  
  0A42  retf                                    
  0A43  add byte ptr [si - 0x6f30], cl          
  0A47  inc bp                                  
  0A48  push bp                                 
  0A49  mov bp, sp                              
  0A4B  push ds                                 
  0A4C  mov ds, ax                              
  0A4E  push si                                 
  0A4F  push di                                 
  0A50  mov cx, word ptr [bp + 6]               
  0A53  mov ax, cx                              
  0A55  mov bx, 0x80                            
  0A58  cdq                                     
  0A59  idiv bx                                 
  0A5B  add ax, cx                              
  0A5D  inc ax                                  
  0A5E  pop di                                  
  0A5F  pop si                                  
  0A60  pop ds                                  
  0A61  pop bp                                  
  0A62  dec bp                                  
  0A63  retf                                    

;--- RleEmitLiteralRun (seg23:0A64) ------------------------------
  0A64  mov ax, ss                              
  0A66  nop                                     
  0A67  inc bp                                  
  0A68  push bp                                 
  0A69  mov bp, sp                              
  0A6B  push ds                                 
  0A6C  mov ds, ax                              
  0A6E  push si                                 
  0A6F  push di                                 
  0A70  les bx, ptr [bp + 0xe]                  
  0A73  les bx, ptr es:[bx]                     
  0A76  push es                                 
  0A77  les si, ptr [bp + 0xa]                  
  0A7A  mov al, byte ptr es:[si]                
  0A7D  dec al                                  
  0A7F  pop es                                  
  0A80  mov byte ptr es:[bx], al                
  0A83  les bx, ptr [bp + 0xe]                  
  0A86  inc word ptr es:[bx]                    
  0A89  xor dx, dx                              
  0A8B  jmp 0xaa8                               
L_0A8D:
  0A8D  les bx, ptr [bp + 0xe]                  
  0A90  les bx, ptr es:[bx]                     
  0A93  push es                                 
  0A94  les si, ptr [bp + 6]                    
  0A97  mov al, byte ptr es:[si]                
  0A9A  pop es                                  
  0A9B  mov byte ptr es:[bx], al                
  0A9E  les bx, ptr [bp + 0xe]                  
  0AA1  inc word ptr es:[bx]                    
  0AA4  inc word ptr [bp + 6]                   
  0AA7  inc dx                                  
L_0AA8:
  0AA8  les bx, ptr [bp + 0xa]                  
  0AAB  cmp word ptr es:[bx], dx                
  0AAE  jg 0xa8d                                
  0AB0  mov word ptr es:[bx], 0                 
  0AB5  pop di                                  
  0AB6  pop si                                  
  0AB7  pop ds                                  
  0AB8  pop bp                                  
  0AB9  dec bp                                  
  0ABA  retf                                    

;--- RleEmitRepeatRun (seg23:0ABB) ------------------------------
  0ABB  mov ax, ss                              
  0ABD  nop                                     
  0ABE  inc bp                                  
  0ABF  push bp                                 
  0AC0  mov bp, sp                              
  0AC2  push ds                                 
  0AC3  mov ds, ax                              
  0AC5  push si                                 
  0AC6  push di                                 
  0AC7  les bx, ptr [bp + 0xe]                  
  0ACA  les bx, ptr es:[bx]                     
  0ACD  push es                                 
  0ACE  les si, ptr [bp + 0xa]                  
  0AD1  mov al, byte ptr es:[si]                
  0AD4  add al, 0xfe                            
  0AD6  neg al                                  
  0AD8  pop es                                  
  0AD9  mov byte ptr es:[bx], al                
  0ADC  les bx, ptr [bp + 0xe]                  
  0ADF  inc word ptr es:[bx]                    
  0AE2  les bx, ptr es:[bx]                     
  0AE5  push es                                 
  0AE6  les si, ptr [bp + 6]                    
  0AE9  mov al, byte ptr es:[si]                
  0AEC  pop es                                  
  0AED  mov byte ptr es:[bx], al                
  0AF0  les bx, ptr [bp + 0xe]                  
  0AF3  inc word ptr es:[bx]                    
  0AF6  les bx, ptr [bp + 0xa]                  
  0AF9  mov word ptr es:[bx], 0                 
  0AFE  pop di                                  
  0AFF  pop si                                  
  0B00  pop ds                                  
  0B01  pop bp                                  
  0B02  dec bp                                  
  0B03  retf                                    

;--- dead_RleEncode (seg23:0B04) ------------------------------
  0B04  mov ax, ss                              
  0B06  nop                                     
  0B07  inc bp                                  
  0B08  push bp                                 
  0B09  mov bp, sp                              
  0B0B  push ds                                 
  0B0C  mov ds, ax                              
  0B0E  sub sp, 0x1a                            
  0B11  push si                                 
  0B12  push di                                 
  0B13  mov bx, word ptr [bp + 0xe]             
  0B16  or bx, bx                               
  0B18  jg 0xb1f                                
  0B1A  xor ax, ax                              
  0B1C  jmp 0xd3e                               
L_0B1F:
  0B1F  mov dx, word ptr [bp + 8]               
  0B22  mov ax, word ptr [bp + 6]               
  0B25  add ax, bx                              
  0B27  mov word ptr [bp - 4], dx               
  0B2A  mov word ptr [bp - 6], ax               
  0B2D  mov ax, word ptr [bp + 6]               
  0B30  mov word ptr [bp - 0xc], dx             
  0B33  mov word ptr [bp - 0xe], ax             
  0B36  mov word ptr [bp - 0x1a], 0             
  0B3B  mov word ptr [bp - 0x1c], 1             
  0B40  mov word ptr [bp - 0x10], dx            
  0B43  mov word ptr [bp - 0x12], ax            
  0B46  les bx, ptr [bp - 0xe]                  
  0B49  mov cl, byte ptr es:[bx]                
  0B4C  inc word ptr [bp - 0xe]                 
  0B4F  mov dx, word ptr [bp + 0xc]             
  0B52  mov ax, word ptr [bp + 0xa]             
  0B55  mov word ptr [bp - 8], dx               
  0B58  mov word ptr [bp - 0xa], ax             
  0B5B  jmp 0xcae                               
L_0B5E:
  0B5E  les bx, ptr [bp - 0xe]                  
  0B61  mov al, byte ptr es:[bx]                
  0B64  mov byte ptr [bp - 0x17], al            
  0B67  cmp al, cl                              
  0B69  je 0xb6e                                
  0B6B  jmp 0xbf0                               
L_0B6E:
  0B6E  cmp word ptr [bp - 0x1a], 0             
  0B72  jne 0xb95                               
  0B74  mov word ptr [bp - 0x1a], 2             
  0B79  mov dx, word ptr [bp - 0xc]             
  0B7C  mov ax, word ptr [bp - 0xe]             
  0B7F  dec ax                                  
  0B80  mov word ptr [bp - 0x14], dx            
  0B83  mov word ptr [bp - 0x16], ax            
  0B86  cmp word ptr [bp - 0x1c], 0             
  0B8A  jg 0xb8f                                
  0B8C  jmp 0xca8                               
L_0B8F:
  0B8F  dec word ptr [bp - 0x1c]                
  0B92  jmp 0xca8                               
L_0B95:
  0B95  inc word ptr [bp - 0x1a]                
  0B98  cmp word ptr [bp - 0x1a], 3             
  0B9C  jne 0xbbe                               
  0B9E  cmp word ptr [bp - 0x1c], 0             
  0BA2  jle 0xbbe                               
  0BA4  push ss                                 
  0BA5  lea ax, [bp - 0xa]                      
  0BA8  push ax                                 
  0BA9  push ss                                 
  0BAA  lea ax, [bp - 0x1c]                     
  0BAD  push ax                                 
  0BAE  push word ptr [bp - 0x10]               
  0BB1  push word ptr [bp - 0x12]               
  0BB4  push cs                                 
  0BB5  call 0xa64                              
  0BB8  add sp, 0xc                             
  0BBB  jmp 0xca8                               
L_0BBE:
  0BBE  cmp word ptr [bp - 0x1a], 0x82          
  0BC3  jge 0xbc8                               
  0BC5  jmp 0xca8                               
L_0BC8:
  0BC8  push ss                                 
  0BC9  lea ax, [bp - 0xa]                      
  0BCC  push ax                                 
  0BCD  push ss                                 
  0BCE  lea ax, [bp - 0x1a]                     
  0BD1  push ax                                 
  0BD2  push word ptr [bp - 0x14]               
  0BD5  push word ptr [bp - 0x16]               
  0BD8  push cs                                 
  0BD9  call 0xabb                              
  0BDC  add sp, 0xc                             
  0BDF  inc word ptr [bp - 0xe]                 
  0BE2  mov ax, word ptr [bp - 0xe]             
  0BE5  cmp ax, word ptr [bp - 6]               
  0BE8  jb 0xbed                                
  0BEA  jmp 0xca8                               
L_0BED:
  0BED  jmp 0xc8f                               
L_0BF0:
  0BF0  cmp word ptr [bp - 0x1a], 0             
  0BF4  jle 0xc51                               
  0BF6  cmp word ptr [bp - 0x1a], 3             
  0BFA  jge 0xc3a                               
  0BFC  cmp word ptr [bp - 0x1c], 0x7e          
  0C00  jl 0xc2d                                
  0C02  push ss                                 
  0C03  lea ax, [bp - 0xa]                      
  0C06  push ax                                 
  0C07  push ss                                 
  0C08  lea ax, [bp - 0x1c]                     
  0C0B  push ax                                 
  0C0C  push word ptr [bp - 0x10]               
  0C0F  push word ptr [bp - 0x12]               
  0C12  push cs                                 
  0C13  call 0xa64                              
  0C16  add sp, 0xc                             
  0C19  mov dx, word ptr [bp - 0x14]            
  0C1C  mov ax, word ptr [bp - 0x16]            
  0C1F  mov word ptr [bp - 0x10], dx            
  0C22  mov word ptr [bp - 0x12], ax            
  0C25  mov ax, word ptr [bp - 0x1a]            
  0C28  mov word ptr [bp - 0x1c], ax            
  0C2B  jmp 0xc33                               
L_0C2D:
  0C2D  mov ax, word ptr [bp - 0x1a]            
  0C30  add word ptr [bp - 0x1c], ax            
L_0C33:
  0C33  mov word ptr [bp - 0x1a], 0             
  0C38  jmp 0xc51                               
L_0C3A:
  0C3A  push ss                                 
  0C3B  lea ax, [bp - 0xa]                      
  0C3E  push ax                                 
  0C3F  push ss                                 
  0C40  lea ax, [bp - 0x1a]                     
  0C43  push ax                                 
  0C44  push word ptr [bp - 0x14]               
  0C47  push word ptr [bp - 0x16]               
  0C4A  push cs                                 
  0C4B  call 0xabb                              
  0C4E  add sp, 0xc                             
L_0C51:
  0C51  cmp word ptr [bp - 0x1c], 0             
  0C55  jne 0xc63                               
  0C57  mov dx, word ptr [bp - 0xc]             
  0C5A  mov ax, word ptr [bp - 0xe]             
  0C5D  mov word ptr [bp - 0x10], dx            
  0C60  mov word ptr [bp - 0x12], ax            
L_0C63:
  0C63  inc word ptr [bp - 0x1c]                
  0C66  cmp word ptr [bp - 0x1c], 0x80          
  0C6B  jl 0xca8                                
  0C6D  push ss                                 
  0C6E  lea ax, [bp - 0xa]                      
  0C71  push ax                                 
  0C72  push ss                                 
  0C73  lea ax, [bp - 0x1c]                     
  0C76  push ax                                 
  0C77  push word ptr [bp - 0x10]               
  0C7A  push word ptr [bp - 0x12]               
  0C7D  push cs                                 
  0C7E  call 0xa64                              
  0C81  add sp, 0xc                             
  0C84  inc word ptr [bp - 0xe]                 
  0C87  mov ax, word ptr [bp - 0xe]             
  0C8A  cmp ax, word ptr [bp - 6]               
  0C8D  jae 0xca8                               
L_0C8F:
  0C8F  mov word ptr [bp - 0x1c], 1             
  0C94  mov dx, word ptr [bp - 0xc]             
  0C97  mov ax, word ptr [bp - 0xe]             
  0C9A  mov word ptr [bp - 0x10], dx            
  0C9D  mov word ptr [bp - 0x12], ax            
  0CA0  les bx, ptr [bp - 0xe]                  
  0CA3  mov cl, byte ptr es:[bx]                
  0CA6  jmp 0xcab                               
L_0CA8:
  0CA8  mov cl, byte ptr [bp - 0x17]            
L_0CAB:
  0CAB  inc word ptr [bp - 0xe]                 
L_0CAE:
  0CAE  mov ax, word ptr [bp - 0xe]             
  0CB1  cmp ax, word ptr [bp - 6]               
  0CB4  jae 0xcb9                               
  0CB6  jmp 0xb5e                               
L_0CB9:
  0CB9  cmp word ptr [bp - 0x1c], 0             
  0CBD  je 0xd10                                
  0CBF  cmp word ptr [bp - 0x1a], 0             
  0CC3  je 0xcfe                                
  0CC5  cmp word ptr [bp - 0x1c], 0x7f          
  0CC9  jl 0xcf8                                
  0CCB  push ss                                 
  0CCC  lea ax, [bp - 0xa]                      
  0CCF  push ax                                 
  0CD0  push ss                                 
  0CD1  lea ax, [bp - 0x1c]                     
  0CD4  push ax                                 
  0CD5  push word ptr [bp - 0x10]               
  0CD8  push word ptr [bp - 0x12]               
  0CDB  push cs                                 
  0CDC  call 0xa64                              
  0CDF  add sp, 0xc                             
L_0CE2:
  0CE2  push ss                                 
  0CE3  lea ax, [bp - 0xa]                      
  0CE6  push ax                                 
  0CE7  push ss                                 
  0CE8  lea ax, [bp - 0x1a]                     
  0CEB  push ax                                 
  0CEC  push word ptr [bp - 0x14]               
  0CEF  push word ptr [bp - 0x16]               
L_0CF2:
  0CF2  push cs                                 
  0CF3  call 0xa64                              
  0CF6  jmp 0xd30                               
L_0CF8:
  0CF8  mov ax, word ptr [bp - 0x1a]            
  0CFB  add word ptr [bp - 0x1c], ax            
L_0CFE:
  0CFE  push ss                                 
  0CFF  lea ax, [bp - 0xa]                      
  0D02  push ax                                 
  0D03  push ss                                 
  0D04  lea ax, [bp - 0x1c]                     
  0D07  push ax                                 
  0D08  push word ptr [bp - 0x10]               
  0D0B  push word ptr [bp - 0x12]               
  0D0E  jmp 0xcf2                               
L_0D10:
  0D10  cmp word ptr [bp - 0x1a], 0             
  0D14  je 0xd33                                
  0D16  cmp word ptr [bp - 0x1a], 2             
  0D1A  jle 0xce2                               
  0D1C  push ss                                 
  0D1D  lea ax, [bp - 0xa]                      
  0D20  push ax                                 
  0D21  push ss                                 
  0D22  lea ax, [bp - 0x1a]                     
  0D25  push ax                                 
  0D26  push word ptr [bp - 0x14]               
  0D29  push word ptr [bp - 0x16]               
  0D2C  push cs                                 
  0D2D  call 0xabb                              
L_0D30:
  0D30  add sp, 0xc                             
L_0D33:
  0D33  mov ax, word ptr [bp - 0xa]             
  0D36  xor dx, dx                              
  0D38  sub ax, word ptr [bp + 0xa]             
  0D3B  sbb dx, 0                               
L_0D3E:
  0D3E  pop di                                  
  0D3F  pop si                                  
  0D40  lea sp, [bp - 2]                        
  0D43  pop ds                                  
  0D44  pop bp                                  
  0D45  dec bp                                  
  0D46  retf                                    

;--- RleDecode (seg23:0D47) ------------------------------
  0D47  mov ax, ss                              
  0D49  nop                                     
  0D4A  inc bp                                  
  0D4B  push bp                                 
  0D4C  mov bp, sp                              
  0D4E  push ds                                 
  0D4F  mov ds, ax                              
  0D51  sub sp, 0xe                             
  0D54  push si                                 
  0D55  push di                                 
  0D56  mov ax, word ptr [bp + 0xe]             
  0D59  cdq                                     
  0D5A  add ax, word ptr [bp + 0xa]             
  0D5D  adc dx, 0                               
  0D60  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  0D63  shl dx, cl                              
  0D65  add dx, word ptr [bp + 0xc]             
  0D68  mov word ptr [bp - 8], dx               
  0D6B  mov word ptr [bp - 0xa], ax             
  0D6E  les bx, ptr [bp + 6]                    
  0D71  mov dx, word ptr es:[bx + 2]            
  0D75  mov ax, word ptr es:[bx]                
  0D78  mov word ptr [bp - 4], dx               
  0D7B  mov word ptr [bp - 6], ax               
  0D7E  jmp 0xe65                               
L_0D81:
  0D81  les bx, ptr [bp - 6]                    
  0D84  mov al, byte ptr es:[bx]                
  0D87  mov byte ptr [bp - 0xb], al             
  0D8A  xor ax, ax                              
  0D8C  add word ptr [bp - 6], 1                
  0D90  adc ax, 0                               
  0D93  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  0D96  shl ax, cl                              
  0D98  add word ptr [bp - 4], ax               
  0D9B  mov al, byte ptr [bp - 0xb]             
  0D9E  cwde                                    
  0D9F  or ax, ax                               
  0DA1  jge 0xe0a                               
  0DA3  mov al, byte ptr [bp - 0xb]             
  0DA6  cwde                                    
  0DA7  neg ax                                  
  0DA9  add ax, 2                               
  0DAC  mov word ptr [bp - 0xe], ax             
  0DAF  les bx, ptr [bp - 6]                    
  0DB2  mov al, byte ptr es:[bx]                
  0DB5  mov byte ptr [bp - 0xb], al             
  0DB8  xor ax, ax                              
  0DBA  add word ptr [bp - 6], 1                
  0DBE  adc ax, 0                               
  0DC1  shl ax, cl                              
  0DC3  add word ptr [bp - 4], ax               
  0DC6  mov word ptr [bp - 0x10], 0             
  0DCB  jmp 0xdea                               
L_0DCD:
  0DCD  les bx, ptr [bp + 0xa]                  
  0DD0  mov al, byte ptr [bp - 0xb]             
  0DD3  mov byte ptr es:[bx], al                
  0DD6  xor ax, ax                              
  0DD8  add word ptr [bp + 0xa], 1              
  0DDC  adc ax, 0                               
  0DDF  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  0DE2  shl ax, cl                              
  0DE4  add word ptr [bp + 0xc], ax             
  0DE7  inc word ptr [bp - 0x10]                
L_0DEA:
  0DEA  mov ax, word ptr [bp - 0x10]            
  0DED  cmp ax, word ptr [bp - 0xe]             
  0DF0  jge 0xe65                               
  0DF2  mov cx, word ptr [bp - 8]               
  0DF5  mov bx, word ptr [bp - 0xa]             
  0DF8  mov dx, word ptr [bp + 0xc]             
  0DFB  mov ax, word ptr [bp + 0xa]             
  0DFE  cmp dx, cx                              
  0E00  jb 0xdcd                                
  0E02  jne 0xe65                               
  0E04  cmp ax, bx                              
  0E06  jb 0xdcd                                
  0E08  jmp 0xe65                               
L_0E0A:
  0E0A  mov al, byte ptr [bp - 0xb]             
  0E0D  cwde                                    
  0E0E  inc ax                                  
  0E0F  mov word ptr [bp - 0xe], ax             
  0E12  mov word ptr [bp - 0x10], 0             
  0E17  jmp 0xe47                               
L_0E19:
  0E19  les bx, ptr [bp - 6]                    
  0E1C  mov al, byte ptr es:[bx]                
  0E1F  les bx, ptr [bp + 0xa]                  
  0E22  mov byte ptr es:[bx], al                
  0E25  xor ax, ax                              
  0E27  add word ptr [bp + 0xa], 1              
  0E2B  adc ax, 0                               
  0E2E  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  0E31  shl ax, cl                              
  0E33  add word ptr [bp + 0xc], ax             
  0E36  xor ax, ax                              
  0E38  add word ptr [bp - 6], 1                
  0E3C  adc ax, 0                               
  0E3F  shl ax, cl                              
  0E41  add word ptr [bp - 4], ax               
  0E44  inc word ptr [bp - 0x10]                
L_0E47:
  0E47  mov ax, word ptr [bp - 0x10]            
  0E4A  cmp ax, word ptr [bp - 0xe]             
  0E4D  jge 0xe65                               
  0E4F  mov cx, word ptr [bp - 8]               
  0E52  mov bx, word ptr [bp - 0xa]             
  0E55  mov dx, word ptr [bp + 0xc]             
  0E58  mov ax, word ptr [bp + 0xa]             
  0E5B  cmp dx, cx                              
  0E5D  jb 0xe19                                
  0E5F  jne 0xe65                               
  0E61  cmp ax, bx                              
  0E63  jb 0xe19                                
L_0E65:
  0E65  mov cx, word ptr [bp - 8]               
  0E68  mov bx, word ptr [bp - 0xa]             
  0E6B  mov dx, word ptr [bp + 0xc]             
  0E6E  mov ax, word ptr [bp + 0xa]             
  0E71  cmp dx, cx                              
  0E73  jae 0xe78                               
  0E75  jmp 0xd81                               
L_0E78:
  0E78  jne 0xe81                               
  0E7A  cmp ax, bx                              
  0E7C  jae 0xe81                               
  0E7E  jmp 0xd81                               
L_0E81:
  0E81  les bx, ptr [bp + 6]                    
  0E84  mov dx, word ptr [bp - 4]               
  0E87  mov ax, word ptr [bp - 6]               
  0E8A  mov word ptr es:[bx + 2], dx            
  0E8E  mov word ptr es:[bx], ax                
  0E91  pop di                                  
  0E92  pop si                                  
  0E93  lea sp, [bp - 2]                        
  0E96  pop ds                                  
  0E97  pop bp                                  
  0E98  dec bp                                  
  0E99  retf                                    

;--- cArt::vf0 (seg23:0E9A) ------------------------------
  0E9A  mov ax, ss                              
  0E9C  nop                                     
  0E9D  inc bp                                  
  0E9E  push bp                                 
  0E9F  mov bp, sp                              
  0EA1  push ds                                 
  0EA2  mov ds, ax                              
  0EA4  push si                                 
  0EA5  push di                                 
  0EA6  push word ptr [bp + 8]                  
  0EA9  push word ptr [bp + 6]                  
  0EAC  lcall 0, 0xffff                         ; cObject::vf0_nop
  0EB1  add sp, 4                               
  0EB4  les bx, ptr [bp + 6]                    
  0EB7  mov word ptr es:[bx + 8], 0             
  0EBD  mov word ptr es:[bx + 6], 0             
  0EC3  mov word ptr es:[bx + 4], 0             
  0EC9  mov word ptr es:[bx + 0xe], 0           
  0ECF  mov word ptr es:[bx + 0xc], 0           
  0ED5  mov word ptr es:[bx + 0x12], 0          
  0EDB  mov word ptr es:[bx + 0x10], 0          
  0EE1  mov word ptr es:[bx + 0x16], 0          
  0EE7  mov word ptr es:[bx + 0x14], 0          
  0EED  mov word ptr es:[bx + 0x18], 0          
  0EF3  pop di                                  
  0EF4  pop si                                  
  0EF5  pop ds                                  
  0EF6  pop bp                                  
  0EF7  dec bp                                  
  0EF8  retf                                    

;--- sub_23_0EF9 (seg23:0EF9) ------------------------------
  0EF9  db 0xff                                 
  0EFA  inc word ptr [bx + si]                  
  0EFC  add byte ptr [bx - 0x5e0], al           
  0F00  inc word ptr [bx + si]                  
  0F02  add byte ptr [bx + si], al              
  0F04  add byte ptr [bx + si], al              
  0F06  add byte ptr [bx + si], al              
  0F08  add byte ptr [bx + si], al              
  0F0A  add ah, bl                              
  0F0C  inc word ptr [bx + si]                  
  0F0E  add byte ptr [di], al                   
  0F10  add byte ptr [bx + si], al              
  0F12  add bh, bh                              
  0F14  inc word ptr [0x500]                    
  0F18  add byte ptr [bx + si], al              
  0F1A  add bh, bh                              ; seg23:0EF9
  0F1C  dec word ptr [si - 0x6f30]              
  0F20  inc bp                                  
  0F21  push bp                                 
  0F22  mov bp, sp                              
  0F24  push ds                                 
  0F25  mov ds, ax                              
  0F27  sub sp, 0x22                            
  0F2A  push si                                 
  0F2B  push di                                 
  0F2C  mov ax, 0xffff                          ; SEG cArt::vf0
  0F2F  mov bx, 0xffff                          ; seg23:0F07
  0F32  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0F37  push word ptr [bp + 8]                  
  0F3A  push word ptr [bp + 6]                  
  0F3D  lcall 0, 0xffff                         ; cObject::vf1_nop
  0F42  add sp, 4                               
  0F45  push 0xc                                
  0F47  lcall 0, 0xffff                         ; operator_new
  0F4C  pop cx                                  
  0F4D  mov word ptr [bp - 4], dx               
  0F50  mov word ptr [bp - 6], ax               
  0F53  or ax, dx                               
  0F55  je 0xf94                                
  0F57  mov word ptr [bp - 0x18], 0xe           
  0F5C  les bx, ptr [bp - 6]                    
  0F5F  mov word ptr es:[bx + 2], 0x82c9        
  0F65  add word ptr ss:[0x10], 1               
  0F6B  adc word ptr ss:[0x12], 0               
  0F71  mov word ptr es:[bx + 2], 0x8308        
  0F77  add word ptr ss:[0x10], 1               
  0F7D  adc word ptr ss:[0x12], 0               
  0F83  sub word ptr ss:[0x10], 2               
  0F89  sbb word ptr ss:[0x12], 0               
  0F8F  mov word ptr [bp - 0x18], 6             
L_0F94:
  0F94  mov dx, word ptr [bp - 4]               
  0F97  mov ax, word ptr [bp - 6]               
  0F9A  push dx                                 
  0F9B  push ax                                 
  0F9C  lcall 0, 0xffff                         ; ConstructObject
  0FA1  add sp, 4                               
  0FA4  les bx, ptr [bp + 6]                    
  0FA7  mov word ptr es:[bx + 0x16], dx         
  0FAB  mov word ptr es:[bx + 0x14], ax         
  0FAF  mov ax, word ptr [bp - 0x24]            
  0FB2  mov word ptr ss:[0x14], ax              
  0FB6  pop di                                  
  0FB7  pop si                                  
  0FB8  lea sp, [bp - 2]                        
  0FBB  pop ds                                  
  0FBC  pop bp                                  
  0FBD  dec bp                                  
  0FBE  retf                                    

;--- cArt::vf2 (seg23:0FBF) ------------------------------
  0FBF  mov ax, ss                              
  0FC1  nop                                     
  0FC2  inc bp                                  
  0FC3  push bp                                 
  0FC4  mov bp, sp                              
  0FC6  push ds                                 
  0FC7  mov ds, ax                              
  0FC9  push si                                 
  0FCA  push di                                 
  0FCB  sub word ptr ss:[0x10], 1               
  0FD1  sbb word ptr ss:[0x12], 0               
  0FD7  mov ax, word ptr [bp + 6]               
  0FDA  or ax, word ptr [bp + 8]                
  0FDD  je 0x1035                               
  0FDF  les bx, ptr [bp + 6]                    
  0FE2  mov word ptr es:[bx + 2], 0x81c5        
  0FE8  mov ax, word ptr es:[bx + 0x14]         
  0FEC  or ax, word ptr es:[bx + 0x16]          
  0FF0  je 0x1011                               
  0FF2  push word ptr es:[bx + 0x16]            
  0FF6  push word ptr es:[bx + 0x14]            
  0FFA  lcall 0, 0xffff                         ; operator_delete_far
  0FFF  add sp, 4                               
  1002  les bx, ptr [bp + 6]                    
  1005  mov word ptr es:[bx + 0x16], 0          
  100B  mov word ptr es:[bx + 0x14], 0          
L_1011:
  1011  push 0                                  
  1013  push word ptr [bp + 8]                  
  1016  push word ptr [bp + 6]                  
  1019  lcall 0, 0xffff                         ; cObject::~cObject
  101E  add sp, 6                               
  1021  test byte ptr [bp + 0xa], 1             
  1025  je 0x1035                               
  1027  push word ptr [bp + 8]                  
  102A  push word ptr [bp + 6]                  
  102D  lcall 0, 0xffff                         ; operator_delete
  1032  add sp, 4                               
L_1035:
  1035  pop di                                  
  1036  pop si                                  
  1037  pop ds                                  
  1038  pop bp                                  
  1039  dec bp                                  
  103A  retf                                    

;--- cArt::Idle (seg23:103B) ------------------------------
  103B  mov ax, ss                              
  103D  nop                                     
  103E  inc bp                                  
  103F  push bp                                 
  1040  mov bp, sp                              
  1042  push ds                                 
  1043  mov ds, ax                              
  1045  sub sp, 4                               
  1048  push si                                 
  1049  push di                                 
  104A  lcall 0, 0xffff                         ; MMSYSTEM.timeGetTime
  104F  mov word ptr [bp - 4], dx               
  1052  mov word ptr [bp - 6], ax               
  1055  sub ax, word ptr [0x8a82]               
  1059  sbb dx, word ptr [0x8a84]               
  105D  or dx, dx                               
  105F  jb 0x10b1                               
  1061  jne 0x1068                              
  1063  cmp ax, 0x3e                            
  1066  jb 0x10b1                               
L_1068:
  1068  mov dx, word ptr [bp - 4]               
  106B  mov ax, word ptr [bp - 6]               
  106E  mov word ptr [0x8a84], dx               
  1072  mov word ptr [0x8a82], ax               
  1075  les bx, ptr [bp + 6]                    
  1078  push word ptr es:[bx + 6]               
  107C  push word ptr es:[bx + 4]               
  1080  lcall 0, 0xffff                         ; SceneMonth
  1085  add sp, 4                               
  1088  les bx, ptr [bp + 6]                    
  108B  cmp ax, word ptr es:[bx + 8]            
  108F  je 0x109e                               
  1091  push word ptr [bp + 8]                  
  1094  push bx                                 
  1095  mov bx, word ptr es:[bx + 2]            
  1099  lcall [bx + 0x10]                       
  109C  jmp 0x10ae                              
L_109E:
  109E  push word ptr [bp + 8]                  
  10A1  push word ptr [bp + 6]                  
  10A4  les bx, ptr [bp + 6]                    
  10A7  mov bx, word ptr es:[bx + 2]            
  10AB  lcall [bx + 0xc]                        
L_10AE:
  10AE  add sp, 4                               
L_10B1:
  10B1  pop di                                  
  10B2  pop si                                  
  10B3  pop cx                                  
  10B4  pop cx                                  
  10B5  pop ds                                  
  10B6  pop bp                                  
  10B7  dec bp                                  
  10B8  retf                                    

;--- cArt::vf3 (seg23:10B9) ------------------------------
  10B9  mov ax, ss                              
  10BB  nop                                     
  10BC  push ds                                 
  10BD  mov ds, ax                              
  10BF  push si                                 
  10C0  push di                                 
  10C1  pop di                                  
  10C2  pop si                                  
  10C3  pop ds                                  
  10C4  retf                                    

;--- cArt::SetClock (seg23:10C5) ------------------------------
  10C5  mov ax, ss                              
  10C7  nop                                     
  10C8  inc bp                                  
  10C9  push bp                                 
  10CA  mov bp, sp                              
  10CC  push ds                                 
  10CD  mov ds, ax                              
  10CF  push si                                 
  10D0  push di                                 
  10D1  les bx, ptr [bp + 6]                    
  10D4  mov dx, word ptr [bp + 0xc]             
  10D7  mov ax, word ptr [bp + 0xa]             
  10DA  mov word ptr es:[bx + 6], dx            
  10DE  mov word ptr es:[bx + 4], ax            
  10E2  push word ptr es:[bx + 6]               
  10E6  push word ptr es:[bx + 4]               
  10EA  lcall 0, 0xffff                         ; cTime::Reset
  10EF  add sp, 4                               
  10F2  push word ptr [bp + 8]                  
  10F5  push word ptr [bp + 6]                  
  10F8  les bx, ptr [bp + 6]                    
  10FB  mov bx, word ptr es:[bx + 2]            
  10FF  lcall [bx + 0x10]                       
  1102  add sp, 4                               
  1105  pop di                                  
  1106  pop si                                  
  1107  pop ds                                  
  1108  pop bp                                  
  1109  dec bp                                  
  110A  retf                                    

;--- cArt::vf4 (seg23:110B) ------------------------------
  110B  mov ax, ss                              
  110D  nop                                     
  110E  inc bp                                  
  110F  push bp                                 
  1110  mov bp, sp                              
  1112  push ds                                 
  1113  mov ds, ax                              
  1115  push si                                 
  1116  push di                                 
  1117  les bx, ptr [bp + 6]                    
  111A  push word ptr es:[bx + 6]               
  111E  push word ptr es:[bx + 4]               
  1122  lcall 0, 0xffff                         ; SceneMonth
  1127  add sp, 4                               
  112A  les bx, ptr [bp + 6]                    
  112D  mov word ptr es:[bx + 8], ax            
  1131  push 1                                  
  1133  push word ptr es:[bx + 8]               
  1137  push word ptr [bp + 8]                  
  113A  push bx                                 
  113B  lcall 0, 0xffff                         ; cArt::SceneIndexFor
  1140  add sp, 8                               
  1143  les bx, ptr [bp + 6]                    
  1146  mov word ptr es:[bx + 0xa], ax          
  114A  pop di                                  
  114B  pop si                                  
  114C  pop ds                                  
  114D  pop bp                                  
  114E  dec bp                                  
  114F  retf                                    

;--- cArt::SetWindow (seg23:1150) ------------------------------
  1150  mov ax, ss                              
  1152  nop                                     
  1153  inc bp                                  
  1154  push bp                                 
  1155  mov bp, sp                              
  1157  push ds                                 
  1158  mov ds, ax                              
  115A  push si                                 
  115B  push di                                 
  115C  les bx, ptr [bp + 6]                    
  115F  mov dx, word ptr [bp + 0xc]             
  1162  mov ax, word ptr [bp + 0xa]             
  1165  mov word ptr es:[bx + 0xe], dx          
  1169  mov word ptr es:[bx + 0xc], ax          
  116D  pop di                                  
  116E  pop si                                  
  116F  pop ds                                  
  1170  pop bp                                  
  1171  dec bp                                  
  1172  retf                                    

;--- cArt::SetFile (seg23:1173) ------------------------------
  1173  mov ax, ss                              
  1175  nop                                     
  1176  inc bp                                  
  1177  push bp                                 
  1178  mov bp, sp                              
  117A  push ds                                 
  117B  mov ds, ax                              
  117D  push si                                 
  117E  push di                                 
  117F  les bx, ptr [bp + 6]                    
  1182  mov dx, word ptr [bp + 0xc]             
  1185  mov ax, word ptr [bp + 0xa]             
  1188  mov word ptr es:[bx + 0x12], dx         
  118C  mov word ptr es:[bx + 0x10], ax         
  1190  pop di                                  
  1191  pop si                                  
  1192  pop ds                                  
  1193  pop bp                                  
  1194  dec bp                                  
  1195  retf                                    

;--- cArt::vf5 (seg23:1196) ------------------------------
  1196  mov ax, ss                              
  1198  nop                                     
  1199  push ds                                 
  119A  mov ds, ax                              
  119C  push si                                 
  119D  push di                                 
  119E  pop di                                  
  119F  pop si                                  
  11A0  pop ds                                  
  11A1  retf                                    

;--- cArt::SetBounds (seg23:11A2) ------------------------------
  11A2  mov ax, ss                              
  11A4  nop                                     
  11A5  inc bp                                  
  11A6  push bp                                 
  11A7  mov bp, sp                              
  11A9  push ds                                 
  11AA  mov ds, ax                              
  11AC  push si                                 
  11AD  push di                                 
  11AE  lea ax, [bp + 0xa]                      
  11B1  mov dx, ss                              
  11B3  mov cx, 8                               
  11B6  lcall 0, 0xffff                         ; rtl_push_struct_arg
  11BB  les bx, ptr [bp + 6]                    
  11BE  push word ptr es:[bx + 0x16]            
  11C2  push word ptr es:[bx + 0x14]            
  11C6  lcall 0, 0xffff                         ; cRect::SetRect
  11CB  add sp, 0xc                             
  11CE  pop di                                  
  11CF  pop si                                  
  11D0  pop ds                                  
  11D1  pop bp                                  
  11D2  dec bp                                  
  11D3  retf                                    

;--- cArt::vf6 (seg23:11D4) ------------------------------
  11D4  mov ax, ss                              
  11D6  nop                                     
  11D7  push ds                                 
  11D8  mov ds, ax                              
  11DA  push si                                 
  11DB  push di                                 
  11DC  pop di                                  
  11DD  pop si                                  
  11DE  pop ds                                  
  11DF  retf                                    

;--- cArt::vf7 (seg23:11E0) ------------------------------
  11E0  mov ax, ss                              
  11E2  nop                                     
  11E3  push ds                                 
  11E4  mov ds, ax                              
  11E6  push si                                 
  11E7  push di                                 
  11E8  pop di                                  
  11E9  pop si                                  
  11EA  pop ds                                  
  11EB  retf                                    

;--- cArt::SceneCount (seg23:11EC) ------------------------------
  11EC  mov ax, ss                              
  11EE  nop                                     
  11EF  inc bp                                  
  11F0  push bp                                 
  11F1  mov bp, sp                              
  11F3  push ds                                 
  11F4  mov ds, ax                              
  11F6  push si                                 
  11F7  push di                                 
  11F8  les bx, ptr [bp + 6]                    
  11FB  les bx, ptr es:[bx + 0x10]              
  11FF  mov ax, word ptr es:[bx + 0x4a]         
  1203  pop di                                  
  1204  pop si                                  
  1205  pop ds                                  
  1206  pop bp                                  
  1207  dec bp                                  
  1208  retf                                    

;--- cArt::AlmanacSceneLabel (seg23:1209) ------------------------------
  1209  mov ax, ss                              
  120B  nop                                     
  120C  inc bp                                  
  120D  push bp                                 
  120E  mov bp, sp                              
  1210  push ds                                 
  1211  mov ds, ax                              
  1213  push si                                 
  1214  push di                                 
  1215  push word ptr [bp + 0xa]                
  1218  push word ptr [bp + 8]                  
  121B  push word ptr [bp + 6]                  
  121E  les bx, ptr [bp + 6]                    
  1221  mov bx, word ptr es:[bx + 2]            
  1225  lcall [bx + 0x20]                       
  1228  add sp, 6                               
  122B  inc ax                                  
  122C  push ax                                 
  122D  les bx, ptr [bp + 6]                    
  1230  push word ptr es:[bx + 0x12]            
  1234  push word ptr es:[bx + 0x10]            
  1238  lcall 0, 0xffff                         ; cArtFile::LoadAlmanacRecord
  123D  add sp, 6                               
  1240  pop di                                  
  1241  pop si                                  
  1242  pop ds                                  
  1243  pop bp                                  
  1244  dec bp                                  
  1245  retf                                    

;--- cArt::AlmanacIntroTitle (seg23:1246) ------------------------------
  1246  mov ax, ss                              
  1248  nop                                     
  1249  inc bp                                  
  124A  push bp                                 
  124B  mov bp, sp                              
  124D  push ds                                 
  124E  mov ds, ax                              
  1250  push si                                 
  1251  push di                                 
  1252  push 0x81                               
  1255  les bx, ptr [bp + 6]                    
  1258  push word ptr es:[bx + 0x12]            
  125C  push word ptr es:[bx + 0x10]            
  1260  lcall 0, 0xffff                         ; cArtFile::LoadAlmanacRecord
  1265  add sp, 6                               
  1268  pop di                                  
  1269  pop si                                  
  126A  pop ds                                  
  126B  pop bp                                  
  126C  dec bp                                  
  126D  retf                                    

;--- cArt::AlmanacText (seg23:126E) ------------------------------
  126E  mov ax, ss                              
  1270  nop                                     
  1271  inc bp                                  
  1272  push bp                                 
  1273  mov bp, sp                              
  1275  push ds                                 
  1276  mov ds, ax                              
  1278  sub sp, 8                               
  127B  push si                                 
  127C  push di                                 
  127D  les bx, ptr [bp + 6]                    
  1280  push word ptr es:[bx + 0xa]             
  1284  push word ptr [bp + 8]                  
  1287  push bx                                 
  1288  mov bx, word ptr es:[bx + 2]            
  128C  lcall [bx + 0x20]                       
  128F  add sp, 6                               
  1292  push ax                                 
  1293  les bx, ptr [bp + 6]                    
  1296  push word ptr es:[bx + 0x12]            
  129A  push word ptr es:[bx + 0x10]            
  129E  lcall 0, 0xffff                         ; cArtFile::LoadAlmanacRecord
  12A3  add sp, 6                               
  12A6  mov word ptr [bp - 4], dx               
  12A9  mov word ptr [bp - 6], ax               
  12AC  push dx                                 
  12AD  push ax                                 
  12AE  lcall 0, 0xffff                         ; CrToCrLf
  12B3  add sp, 4                               
  12B6  mov word ptr [bp - 8], dx               
  12B9  mov word ptr [bp - 0xa], ax             
  12BC  mov ax, word ptr [bp - 6]               
  12BF  or ax, word ptr [bp - 4]                
  12C2  je 0x12d2                               
  12C4  push word ptr [bp - 4]                  
  12C7  push word ptr [bp - 6]                  
  12CA  lcall 0, 0xffff                         ; operator_delete_far
  12CF  add sp, 4                               
L_12D2:
  12D2  mov dx, word ptr [bp - 8]               
  12D5  mov ax, word ptr [bp - 0xa]             
  12D8  pop di                                  
  12D9  pop si                                  
  12DA  lea sp, [bp - 2]                        
  12DD  pop ds                                  
  12DE  pop bp                                  
  12DF  dec bp                                  
  12E0  retf                                    

;--- cArt::AlmanacIntroText (seg23:12E1) ------------------------------
  12E1  mov ax, ss                              
  12E3  nop                                     
  12E4  inc bp                                  
  12E5  push bp                                 
  12E6  mov bp, sp                              
  12E8  push ds                                 
  12E9  mov ds, ax                              
  12EB  sub sp, 8                               
  12EE  push si                                 
  12EF  push di                                 
  12F0  push 0x80                               
  12F3  les bx, ptr [bp + 6]                    
  12F6  push word ptr es:[bx + 0x12]            
  12FA  push word ptr es:[bx + 0x10]            
  12FE  lcall 0, 0xffff                         ; cArtFile::LoadAlmanacRecord
  1303  add sp, 6                               
  1306  mov word ptr [bp - 4], dx               
  1309  mov word ptr [bp - 6], ax               
  130C  push dx                                 
  130D  push ax                                 
  130E  lcall 0, 0xffff                         ; CrToCrLf
  1313  add sp, 4                               
  1316  mov word ptr [bp - 8], dx               
  1319  mov word ptr [bp - 0xa], ax             
  131C  mov ax, word ptr [bp - 6]               
  131F  or ax, word ptr [bp - 4]                
  1322  je 0x1332                               
  1324  push word ptr [bp - 4]                  
  1327  push word ptr [bp - 6]                  
  132A  lcall 0, 0xffff                         ; operator_delete_far
  132F  add sp, 4                               
L_1332:
  1332  mov dx, word ptr [bp - 8]               
  1335  mov ax, word ptr [bp - 0xa]             
  1338  pop di                                  
  1339  pop si                                  
  133A  lea sp, [bp - 2]                        
  133D  pop ds                                  
  133E  pop bp                                  
  133F  dec bp                                  
  1340  retf                                    

;--- cArt::vf8_AlmanacId_unimpl (seg23:1341) ------------------------------
  1341  mov ax, ss                              
  1343  nop                                     
  1344  push ds                                 
  1345  mov ds, ax                              
  1347  push si                                 
  1348  push di                                 
  1349  push 0xd                                
  134B  lcall 0, 0xffff                         ; ThrowCode
  1350  pop cx                                  
  1351  xor ax, ax                              
  1353  pop di                                  
  1354  pop si                                  
  1355  pop ds                                  
  1356  retf                                    

;--- cArt::SceneIndexFor (seg23:1357) ------------------------------
  1357  mov ax, ss                              
  1359  nop                                     
  135A  inc bp                                  
  135B  push bp                                 
  135C  mov bp, sp                              
  135E  push ds                                 
  135F  mov ds, ax                              
  1361  push si                                 
  1362  push di                                 
  1363  les bx, ptr [bp + 6]                    
  1366  push word ptr es:[bx + 6]               
  136A  push word ptr es:[bx + 4]               
  136E  lcall 0, 0xffff                         ; SceneYear
  1373  add sp, 4                               
  1376  add ax, 0xf837                          
  1379  imul ax, ax, 0xc                        
  137C  add ax, word ptr [bp + 0xa]             
  137F  dec ax                                  
  1380  mov cx, ax                              
  1382  cmp word ptr [bp + 0xc], 0              
  1386  je 0x138f                               
  1388  les bx, ptr [bp + 6]                    
  138B  add cx, word ptr es:[bx + 0x18]         
L_138F:
  138F  les bx, ptr [bp + 6]                    
  1392  les bx, ptr es:[bx + 0x10]              
  1396  mov ax, cx                              
  1398  cdq                                     
  1399  idiv word ptr es:[bx + 0x4a]            
  139D  mov cx, dx                              
  139F  or cx, cx                               
  13A1  jge 0x13a7                              
  13A3  add cx, word ptr es:[bx + 0x4a]         
L_13A7:
  13A7  mov ax, cx                              
  13A9  pop di                                  
  13AA  pop si                                  
  13AB  pop ds                                  
  13AC  pop bp                                  
  13AD  dec bp                                  
  13AE  retf                                    

;--- cArt::vf9_SetSceneIndex_unimpl (seg23:13AF) ------------------------------
  13AF  mov ax, ss                              
  13B1  nop                                     
  13B2  push ds                                 
  13B3  mov ds, ax                              
  13B5  push si                                 
  13B6  push di                                 
  13B7  push 0xd                                
  13B9  lcall 0, 0xffff                         ; ThrowCode
  13BE  pop cx                                  
  13BF  pop di                                  
  13C0  pop si                                  
  13C1  pop ds                                  
  13C2  retf                                    

;--- sub_23_13C3 (seg23:13C3) ------------------------------
  13C3  db 0xff                                 
  13C4  inc word ptr [bx + si]                  
  13C6  add byte ptr [bx - 0x5e0], al           
  13CA  inc word ptr [bx + si]                  
  13CC  add byte ptr [bx + si], al              
  13CE  add byte ptr [bx + si], al              
  13D0  add byte ptr [bx + si], al              
  13D2  add byte ptr [bx + si], al              
  13D4  add ah, bl                              
  13D6  inc word ptr [bx + si]                  
  13D8  add byte ptr [di], al                   
  13DA  add byte ptr [bx + si], al              
  13DC  add bh, bh                              
  13DE  inc word ptr [0x500]                    
  13E2  add byte ptr [bx + si], al              
  13E4  add bh, bh                              ; seg23:13C3
  13E6  dec word ptr [si - 0x6f30]              
  13EA  inc bp                                  
  13EB  push bp                                 
  13EC  mov bp, sp                              
  13EE  push ds                                 
  13EF  mov ds, ax                              
  13F1  sub sp, 0x34                            
  13F4  push si                                 
  13F5  push di                                 
  13F6  mov ax, 0xffff                          ; SEG cArt::vf0
  13F9  mov bx, 0xffff                          ; seg23:13D1
  13FC  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1401  mov word ptr [bp - 0x26], 0             
  1406  push word ptr [bp + 8]                  
  1409  push word ptr [bp + 6]                  
  140C  lcall 0, 0xffff                         ; cHandle::Lock
  1411  add sp, 4                               
  1414  mov word ptr [bp - 0x28], dx            
  1417  mov word ptr [bp - 0x2a], ax            
  141A  mov word ptr [bp - 0x2c], dx            
  141D  mov word ptr [bp - 0x2e], ax            
  1420  mov word ptr [bp - 0x30], 0             
  1425  mov word ptr [bp - 0x32], 0             
  142A  push 0x10                               
  142C  lcall 0, 0xffff                         ; operator_new
  1431  pop cx                                  
  1432  mov word ptr [bp - 4], dx               
  1435  mov word ptr [bp - 6], ax               
  1438  or ax, dx                               
  143A  je 0x148b                               
  143C  mov word ptr [bp - 0x18], 0xe           
  1441  les bx, ptr [bp - 6]                    
  1444  mov word ptr es:[bx + 2], 0x82c9        
  144A  add word ptr ss:[0x10], 1               
  1450  adc word ptr ss:[0x12], 0               
  1456  mov word ptr es:[bx + 2], 0x8225        
  145C  add word ptr ss:[0x10], 1               
  1462  adc word ptr ss:[0x12], 0               
  1468  mov word ptr es:[bx + 2], 0x8482        
  146E  add word ptr ss:[0x10], 1               
  1474  adc word ptr ss:[0x12], 0               
  147A  sub word ptr ss:[0x10], 3               
  1480  sbb word ptr ss:[0x12], 0               
  1486  mov word ptr [bp - 0x18], 6             
L_148B:
  148B  mov dx, word ptr [bp - 4]               
  148E  mov ax, word ptr [bp - 6]               
  1491  push dx                                 
  1492  push ax                                 
  1493  lcall 0, 0xffff                         ; ConstructObject
  1498  add sp, 4                               
  149B  mov word ptr [bp - 0x34], dx            
  149E  mov word ptr [bp - 0x36], ax            
  14A1  jmp 0x14b5                              
L_14A3:
  14A3  les bx, ptr [bp - 0x2e]                 
  14A6  mov al, byte ptr es:[bx]                
  14A9  cwde                                    
  14AA  cmp ax, 0xd                             
  14AD  jne 0x14b2                              
  14AF  inc word ptr [bp - 0x26]                
L_14B2:
  14B2  inc word ptr [bp - 0x2e]                
L_14B5:
  14B5  les bx, ptr [bp - 0x2e]                 
  14B8  cmp byte ptr es:[bx], 0                 
  14BC  jne 0x14a3                              
  14BE  push word ptr [bp + 8]                  
  14C1  push word ptr [bp + 6]                  
  14C4  les bx, ptr [bp + 6]                    
  14C7  mov bx, word ptr es:[bx + 2]            
  14CB  lcall [bx + 0x28]                       
  14CE  add sp, 4                               
  14D1  push ax                                 
  14D2  mov ax, word ptr [bp - 0x26]            
  14D5  push dx                                 
  14D6  cdq                                     
  14D7  pop bx                                  
  14D8  pop cx                                  
  14D9  add cx, ax                              
  14DB  adc bx, dx                              
  14DD  push bx                                 
  14DE  push cx                                 
  14DF  push word ptr [bp - 0x34]               
  14E2  push word ptr [bp - 0x36]               
  14E5  les bx, ptr [bp - 0x36]                 
  14E8  mov bx, word ptr es:[bx + 2]            
  14EC  lcall [bx + 0x2c]                       
  14EF  add sp, 8                               
  14F2  mov dx, word ptr [bp - 0x28]            
  14F5  mov ax, word ptr [bp - 0x2a]            
  14F8  mov word ptr [bp - 0x2c], dx            
  14FB  mov word ptr [bp - 0x2e], ax            
  14FE  push word ptr [bp - 0x34]               
  1501  push word ptr [bp - 0x36]               
  1504  lcall 0, 0xffff                         ; cHandle::Lock
  1509  add sp, 4                               
  150C  mov word ptr [bp - 0x30], dx            
  150F  mov word ptr [bp - 0x32], ax            
  1512  jmp 0x1545                              
L_1514:
  1514  les bx, ptr [bp - 0x2e]                 
  1517  mov al, byte ptr es:[bx]                
  151A  cwde                                    
  151B  cmp ax, 0xd                             
  151E  jne 0x1533                              
  1520  les bx, ptr [bp - 0x32]                 
  1523  mov byte ptr es:[bx], 0xd               
  1527  inc word ptr [bp - 0x32]                
  152A  les bx, ptr [bp - 0x32]                 
  152D  mov byte ptr es:[bx], 0xa               
  1531  jmp 0x153f                              
L_1533:
  1533  les bx, ptr [bp - 0x2e]                 
  1536  mov al, byte ptr es:[bx]                
  1539  les bx, ptr [bp - 0x32]                 
  153C  mov byte ptr es:[bx], al                
L_153F:
  153F  inc word ptr [bp - 0x2e]                
  1542  inc word ptr [bp - 0x32]                
L_1545:
  1545  les bx, ptr [bp - 0x2e]                 
  1548  cmp byte ptr es:[bx], 0                 
  154C  jne 0x1514                              
  154E  les bx, ptr [bp - 0x32]                 
  1551  mov byte ptr es:[bx], 0                 
  1555  push word ptr [bp + 8]                  
  1558  push word ptr [bp + 6]                  
  155B  lcall 0, 0xffff                         ; cHandle::Unlock
  1560  add sp, 4                               
  1563  push word ptr [bp - 0x34]               
  1566  push word ptr [bp - 0x36]               
  1569  lcall 0, 0xffff                         ; cHandle::Unlock
  156E  add sp, 4                               
  1571  mov dx, word ptr [bp - 0x34]            
  1574  mov ax, word ptr [bp - 0x36]            
  1577  mov bx, word ptr [bp - 0x24]            
  157A  mov word ptr ss:[0x14], bx              
  157F  pop di                                  
  1580  pop si                                  
  1581  lea sp, [bp - 2]                        
  1584  pop ds                                  
  1585  pop bp                                  
  1586  dec bp                                  
  1587  retf                                    
