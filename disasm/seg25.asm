; ================ SEGMENT 25 (CODE) len=0xE4D file=0x33C00 ================

;--- cPoint::Set (seg25:0000) ------------------------------
  0000  mov ax, ss                              
  0002  nop                                     
  0003  inc bp                                  
  0004  push bp                                 
  0005  mov bp, sp                              
  0007  push ds                                 
  0008  mov ds, ax                              
  000A  push si                                 
  000B  push di                                 
  000C  les bx, ptr [bp + 6]                    
  000F  mov ax, word ptr [bp + 0xa]             
  0012  mov word ptr es:[bx + 4], ax            
  0016  mov ax, word ptr [bp + 0xc]             
  0019  mov word ptr es:[bx + 6], ax            
  001D  pop di                                  
  001E  pop si                                  
  001F  pop ds                                  
  0020  pop bp                                  
  0021  dec bp                                  
  0022  retf                                    

;--- cRect::CentreOnPoint (seg25:0023) ------------------------------
  0023  mov ax, ss                              
  0025  nop                                     
  0026  inc bp                                  
  0027  push bp                                 
  0028  mov bp, sp                              
  002A  push ds                                 
  002B  mov ds, ax                              
  002D  sub sp, 0xc                             
  0030  push si                                 
  0031  push di                                 
  0032  push word ptr [bp + 0xc]                
  0035  push word ptr [bp + 0xa]                
  0038  push ss                                 
  0039  lea ax, [bp - 0xe]                      
  003C  push ax                                 
  003D  lcall 0, 0xffff                         ; cRect::CopyOut
  0042  add sp, 8                               
  0045  mov ax, word ptr [bp - 0xe]             
  0048  add ax, word ptr [bp - 0xa]             
  004B  cdq                                     
  004C  sub ax, dx                              
  004E  sar ax, 1                               
  0050  mov word ptr [bp - 4], ax               
  0053  mov ax, word ptr [bp - 0xc]             
  0056  add ax, word ptr [bp - 8]               
  0059  cdq                                     
  005A  sub ax, dx                              
  005C  sar ax, 1                               
  005E  mov word ptr [bp - 6], ax               
  0061  push ss                                 
  0062  lea ax, [bp - 0xe]                      
  0065  push ax                                 
  0066  les bx, ptr [bp + 6]                    
  0069  mov ax, word ptr es:[bx + 4]            
  006D  sub ax, word ptr [bp - 4]               
  0070  push ax                                 
  0071  mov ax, word ptr es:[bx + 6]            
  0075  sub ax, word ptr [bp - 6]               
  0078  push ax                                 
  0079  lcall 0, 0xffff                         ; USER.OffsetRect
  007E  lea ax, [bp - 0xe]                      
  0081  mov dx, ss                              
  0083  mov cx, 8                               
  0086  lcall 0, 0xffff                         ; rtl_push_struct_arg
  008B  push word ptr [bp + 0xc]                
  008E  push word ptr [bp + 0xa]                
  0091  lcall 0, 0xffff                         ; cRect::SetFrom
  0096  add sp, 0xc                             
  0099  pop di                                  
  009A  pop si                                  
  009B  lea sp, [bp - 2]                        
  009E  pop ds                                  
  009F  pop bp                                  
  00A0  dec bp                                  
  00A1  retf                                    

;--- cRect::CentreOnY (seg25:00A2) ------------------------------
  00A2  mov ax, ss                              
  00A4  nop                                     
  00A5  inc bp                                  
  00A6  push bp                                 
  00A7  mov bp, sp                              
  00A9  push ds                                 
  00AA  mov ds, ax                              
  00AC  sub sp, 0xa                             
  00AF  push si                                 
  00B0  push di                                 
  00B1  push word ptr [bp + 0xc]                
  00B4  push word ptr [bp + 0xa]                
  00B7  push ss                                 
  00B8  lea ax, [bp - 0xc]                      
  00BB  push ax                                 
  00BC  lcall 0, 0xffff                         ; cRect::CopyOut
  00C1  add sp, 8                               
  00C4  mov ax, word ptr [bp - 0xa]             
  00C7  add ax, word ptr [bp - 6]               
  00CA  cdq                                     
  00CB  sub ax, dx                              
  00CD  sar ax, 1                               
  00CF  mov word ptr [bp - 4], ax               
  00D2  push ss                                 
  00D3  lea ax, [bp - 0xc]                      
  00D6  push ax                                 
  00D7  push 0                                  
  00D9  les bx, ptr [bp + 6]                    
  00DC  mov ax, word ptr es:[bx + 6]            
  00E0  sub ax, word ptr [bp - 4]               
  00E3  push ax                                 
  00E4  lcall 0, 0xffff                         ; USER.OffsetRect
  00E9  lea ax, [bp - 0xc]                      
  00EC  mov dx, ss                              
  00EE  mov cx, 8                               
  00F1  lcall 0, 0xffff                         ; rtl_push_struct_arg
  00F6  push word ptr [bp + 0xc]                
  00F9  push word ptr [bp + 0xa]                
  00FC  lcall 0, 0xffff                         ; cRect::SetFrom
  0101  add sp, 0xc                             
  0104  pop di                                  
  0105  pop si                                  
  0106  lea sp, [bp - 2]                        
  0109  pop ds                                  
  010A  pop bp                                  
  010B  dec bp                                  
  010C  retf                                    

;--- dead_cPoint_SaveToStream (seg25:010D) ------------------------------
  010D  mov ax, ss                              
  010F  nop                                     
  0110  inc bp                                  
  0111  push bp                                 
  0112  mov bp, sp                              
  0114  push ds                                 
  0115  mov ds, ax                              
  0117  push si                                 
  0118  push di                                 
  0119  les bx, ptr [bp + 6]                    
  011C  push word ptr es:[bx + 4]               
  0120  push word ptr [bp + 0xc]                
  0123  push word ptr [bp + 0xa]                
  0126  lcall 0, 0xffff                         ; cStream::WriteU16
  012B  add sp, 6                               
  012E  les bx, ptr [bp + 6]                    
  0131  push word ptr es:[bx + 6]               
  0135  push word ptr [bp + 0xc]                
  0138  push word ptr [bp + 0xa]                
  013B  lcall 0, 0xffff                         ; cStream::WriteU16
  0140  add sp, 6                               
  0143  pop di                                  
  0144  pop si                                  
  0145  pop ds                                  
  0146  pop bp                                  
  0147  dec bp                                  
  0148  retf                                    

;--- cPoint::LoadFromStream (seg25:0149) ------------------------------
  0149  mov ax, ss                              
  014B  nop                                     
  014C  inc bp                                  
  014D  push bp                                 
  014E  mov bp, sp                              
  0150  push ds                                 
  0151  mov ds, ax                              
  0153  push si                                 
  0154  push di                                 
  0155  push word ptr [bp + 0xc]                
  0158  push word ptr [bp + 0xa]                
  015B  lcall 0, 0xffff                         ; cStream::ReadU16
  0160  add sp, 4                               
  0163  les bx, ptr [bp + 6]                    
  0166  mov word ptr es:[bx + 4], ax            
  016A  push word ptr [bp + 0xc]                
  016D  push word ptr [bp + 0xa]                
  0170  lcall 0, 0xffff                         ; cStream::ReadU16
  0175  add sp, 4                               
  0178  les bx, ptr [bp + 6]                    
  017B  mov word ptr es:[bx + 6], ax            
  017F  pop di                                  
  0180  pop si                                  
  0181  pop ds                                  
  0182  pop bp                                  
  0183  dec bp                                  
  0184  retf                                    

;--- cPoint::Offset (seg25:0185) ------------------------------
  0185  mov ax, ss                              
  0187  nop                                     
  0188  inc bp                                  
  0189  push bp                                 
  018A  mov bp, sp                              
  018C  push ds                                 
  018D  mov ds, ax                              
  018F  push si                                 
  0190  push di                                 
  0191  les bx, ptr [bp + 6]                    
  0194  mov ax, word ptr [bp + 0xa]             
  0197  add word ptr es:[bx + 4], ax            
  019B  mov ax, word ptr [bp + 0xc]             
  019E  add word ptr es:[bx + 6], ax            
  01A2  pop di                                  
  01A3  pop si                                  
  01A4  pop ds                                  
  01A5  pop bp                                  
  01A6  dec bp                                  
  01A7  retf                                    

;--- sub_25_01A8 (seg25:01A8) ------------------------------
  01A8  mov ax, ss                              
  01AA  nop                                     
  01AB  push ds                                 
  01AC  mov ds, ax                              
  01AE  push si                                 
  01AF  push di                                 
  01B0  pop di                                  
  01B1  pop si                                  
  01B2  pop ds                                  
  01B3  retf                                    

;--- cPoint::X (seg25:01B4) ------------------------------
  01B4  mov ax, ss                              
  01B6  nop                                     
  01B7  inc bp                                  
  01B8  push bp                                 
  01B9  mov bp, sp                              
  01BB  push ds                                 
  01BC  mov ds, ax                              
  01BE  push si                                 
  01BF  push di                                 
  01C0  les bx, ptr [bp + 6]                    
  01C3  mov ax, word ptr es:[bx + 4]            
  01C7  pop di                                  
  01C8  pop si                                  
  01C9  pop ds                                  
  01CA  pop bp                                  
  01CB  dec bp                                  
  01CC  retf                                    

;--- cPoint::Y (seg25:01CD) ------------------------------
  01CD  mov ax, ss                              
  01CF  nop                                     
  01D0  inc bp                                  
  01D1  push bp                                 
  01D2  mov bp, sp                              
  01D4  push ds                                 
  01D5  mov ds, ax                              
  01D7  push si                                 
  01D8  push di                                 
  01D9  les bx, ptr [bp + 6]                    
  01DC  mov ax, word ptr es:[bx + 6]            
  01E0  pop di                                  
  01E1  pop si                                  
  01E2  pop ds                                  
  01E3  pop bp                                  
  01E4  dec bp                                  
  01E5  retf                                    

;--- sub_25_01E6 (seg25:01E6) ------------------------------
  01E6  db 0xff                                 
  01E7  inc word ptr [bx + si]                  
  01E9  add byte ptr [bx - 0x5e0], al           
  01ED  inc word ptr [bx + si]                  
  01EF  add byte ptr [bx + si], al              
  01F1  add byte ptr [bx + si], al              
  01F3  add byte ptr [bx + si], al              
  01F5  add byte ptr [bx + si], al              
  01F7  add ah, bl                              
  01F9  inc word ptr [bx + si]                  
  01FB  add byte ptr [di], al                   
  01FD  add byte ptr [bx + si], al              
  01FF  add bh, bh                              
  0201  inc word ptr [0x500]                    
  0205  add byte ptr [bx + si], al              
  0207  add bh, bh                              ; seg25:01E6
  0209  dec word ptr [si - 0x6f30]              
  020D  inc bp                                  
  020E  push bp                                 
  020F  mov bp, sp                              
  0211  push ds                                 
  0212  mov ds, ax                              
  0214  sub sp, 0x26                            
  0217  push si                                 
  0218  push di                                 
  0219  mov ax, 0xffff                          ; SEG cPoint::Set
  021C  mov bx, 0xffff                          ; seg25:01F4
  021F  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0224  push 8                                  
  0226  lcall 0, 0xffff                         ; operator_new
  022B  pop cx                                  
  022C  mov word ptr [bp - 4], dx               
  022F  mov word ptr [bp - 6], ax               
  0232  or ax, dx                               
  0234  je 0x273                                
  0236  mov word ptr [bp - 0x18], 0xe           
  023B  les bx, ptr [bp - 6]                    
  023E  mov word ptr es:[bx + 2], 0x82c9        
  0244  add word ptr ss:[0x10], 1               
  024A  adc word ptr ss:[0x12], 0               
  0250  mov word ptr es:[bx + 2], 0x85ee        
  0256  add word ptr ss:[0x10], 1               
  025C  adc word ptr ss:[0x12], 0               
  0262  sub word ptr ss:[0x10], 2               
  0268  sbb word ptr ss:[0x12], 0               
  026E  mov word ptr [bp - 0x18], 6             
L_0273:
  0273  mov dx, word ptr [bp - 4]               
  0276  mov ax, word ptr [bp - 6]               
  0279  push dx                                 
  027A  push ax                                 
  027B  lcall 0, 0xffff                         ; ConstructObject
  0280  add sp, 4                               
  0283  mov word ptr [bp - 0x26], dx            
  0286  mov word ptr [bp - 0x28], ax            
  0289  les bx, ptr [bp + 6]                    
  028C  mov dx, word ptr es:[bx + 6]            
  0290  mov ax, word ptr es:[bx + 4]            
  0294  les bx, ptr [bp - 0x28]                 
  0297  mov word ptr es:[bx + 6], dx            
  029B  mov word ptr es:[bx + 4], ax            
  029F  mov dx, word ptr [bp - 0x26]            
  02A2  mov ax, word ptr [bp - 0x28]            
  02A5  mov bx, word ptr [bp - 0x24]            
  02A8  mov word ptr ss:[0x14], bx              
  02AD  pop di                                  
  02AE  pop si                                  
  02AF  lea sp, [bp - 2]                        
  02B2  pop ds                                  
  02B3  pop bp                                  
  02B4  dec bp                                  
  02B5  retf                                    

;--- PointRecordSize (seg25:02B6) ------------------------------
  02B6  mov ax, ss                              
  02B8  nop                                     
  02B9  push ds                                 
  02BA  mov ds, ax                              
  02BC  push si                                 
  02BD  push di                                 
  02BE  xor dx, dx                              
  02C0  mov ax, 4                               
  02C3  pop di                                  
  02C4  pop si                                  
  02C5  pop ds                                  
  02C6  retf                                    
  02C7  add byte ptr [si - 0x6f30], cl          
  02CB  inc bp                                  
  02CC  push bp                                 
  02CD  mov bp, sp                              
  02CF  push ds                                 
  02D0  mov ds, ax                              
  02D2  push si                                 
  02D3  push di                                 
  02D4  push word ptr [bp + 8]                  
  02D7  push word ptr [bp + 6]                  
  02DA  lcall 0, 0xffff                         ; cObject::vf0_nop
  02DF  add sp, 4                               
  02E2  les bx, ptr [bp + 6]                    
  02E5  mov word ptr es:[bx + 4], 0             
  02EB  pop di                                  
  02EC  pop si                                  
  02ED  pop ds                                  
  02EE  pop bp                                  
  02EF  dec bp                                  
  02F0  retf                                    

;--- cRgn::Construct (seg25:02F1) ------------------------------
  02F1  mov ax, ss                              
  02F3  nop                                     
  02F4  inc bp                                  
  02F5  push bp                                 
  02F6  mov bp, sp                              
  02F8  push ds                                 
  02F9  mov ds, ax                              
  02FB  push si                                 
  02FC  push di                                 
  02FD  push word ptr [bp + 8]                  
  0300  push word ptr [bp + 6]                  
  0303  lcall 0, 0xffff                         ; cObject::vf1_nop
  0308  add sp, 4                               
  030B  pop di                                  
  030C  pop si                                  
  030D  pop ds                                  
  030E  pop bp                                  
  030F  dec bp                                  
  0310  retf                                    

;--- cRgn::vf2 (seg25:0311) ------------------------------
  0311  mov ax, ss                              
  0313  nop                                     
  0314  inc bp                                  
  0315  push bp                                 
  0316  mov bp, sp                              
  0318  push ds                                 
  0319  mov ds, ax                              
  031B  push si                                 
  031C  push di                                 
  031D  sub word ptr ss:[0x10], 1               
  0323  sbb word ptr ss:[0x12], 0               
  0329  mov ax, word ptr [bp + 6]               
  032C  or ax, word ptr [bp + 8]                
  032F  je 0x36e                                
  0331  les bx, ptr [bp + 6]                    
  0334  mov word ptr es:[bx + 2], 0x893a        
  033A  cmp word ptr es:[bx + 4], 0             
  033F  je 0x34a                                
  0341  push word ptr es:[bx + 4]               
  0345  lcall 0, 0xffff                         ; GDI.DeleteObject
L_034A:
  034A  push 0                                  
  034C  push word ptr [bp + 8]                  
  034F  push word ptr [bp + 6]                  
  0352  lcall 0, 0xffff                         ; cObject::~cObject
  0357  add sp, 6                               
  035A  test byte ptr [bp + 0xa], 1             
  035E  je 0x36e                                
  0360  push word ptr [bp + 8]                  
  0363  push word ptr [bp + 6]                  
  0366  lcall 0, 0xffff                         ; operator_delete
  036B  add sp, 4                               
L_036E:
  036E  pop di                                  
  036F  pop si                                  
  0370  pop ds                                  
  0371  pop bp                                  
  0372  dec bp                                  
  0373  retf                                    

;--- cRgn::AddRect (seg25:0374) ------------------------------
  0374  mov ax, ss                              
  0376  nop                                     
  0377  inc bp                                  
  0378  push bp                                 
  0379  mov bp, sp                              
  037B  push ds                                 
  037C  mov ds, ax                              
  037E  sub sp, 0xc                             
  0381  push si                                 
  0382  push di                                 
  0383  push word ptr [bp + 0xc]                
  0386  push word ptr [bp + 0xa]                
  0389  push ss                                 
  038A  lea ax, [bp - 0xa]                      
  038D  push ax                                 
  038E  lcall 0, 0xffff                         ; cRect::CopyOut
  0393  add sp, 8                               
  0396  les bx, ptr [bp + 6]                    
  0399  cmp word ptr es:[bx + 4], 0             
  039E  je 0x401                                
  03A0  push 0                                  
  03A2  push 0                                  
  03A4  push 1                                  
  03A6  push 1                                  
  03A8  lcall 0, 0xffff                         ; GDI.CreateRectRgn
  03AD  mov word ptr [bp - 0xc], ax             
  03B0  push ss                                 
  03B1  lea ax, [bp - 0xa]                      
  03B4  push ax                                 
  03B5  lcall 0, 0xffff                         ; GDI.CreateRectRgnIndirect
  03BA  mov word ptr [bp - 0xe], ax             
  03BD  push word ptr [bp - 0xc]                
  03C0  push ax                                 
  03C1  les bx, ptr [bp + 6]                    
  03C4  push word ptr es:[bx + 4]               
  03C8  push 2                                  
  03CA  lcall 0, 0xffff                         ; GDI.CombineRgn
  03CF  or ax, ax                               
  03D1  je 0x3ef                                
  03D3  push word ptr [bp - 0xe]                
  03D6  lcall 0, 0xffff                         ; GDI.DeleteObject
  03DB  les bx, ptr [bp + 6]                    
  03DE  push word ptr es:[bx + 4]               
  03E2  lcall 0, 0xffff                         ; GDI.DeleteObject
  03E7  les bx, ptr [bp + 6]                    
  03EA  mov ax, word ptr [bp - 0xc]             
  03ED  jmp 0x40e                               
L_03EF:
  03EF  push word ptr [bp - 0xe]                
  03F2  lcall 0, 0xffff                         ; GDI.DeleteObject
  03F7  push word ptr [bp - 0xc]                
  03FA  lcall 0, 0xffff                         ; GDI.DeleteObject
  03FF  jmp 0x412                               
L_0401:
  0401  push ss                                 
  0402  lea ax, [bp - 0xa]                      
  0405  push ax                                 
  0406  lcall 0, 0xffff                         ; GDI.CreateRectRgnIndirect
  040B  les bx, ptr [bp + 6]                    
L_040E:
  040E  mov word ptr es:[bx + 4], ax            
L_0412:
  0412  pop di                                  
  0413  pop si                                  
  0414  lea sp, [bp - 2]                        
  0417  pop ds                                  
  0418  pop bp                                  
  0419  dec bp                                  
  041A  retf                                    

;--- cRgn::IsEmpty (seg25:041B) ------------------------------
  041B  mov ax, ss                              
  041D  nop                                     
  041E  inc bp                                  
  041F  push bp                                 
  0420  mov bp, sp                              
  0422  push ds                                 
  0423  mov ds, ax                              
  0425  push si                                 
  0426  push di                                 
  0427  les bx, ptr [bp + 6]                    
  042A  cmp word ptr es:[bx + 4], 0             
  042F  je 0x435                                
  0431  xor ax, ax                              
  0433  jmp 0x438                               
L_0435:
  0435  mov ax, 1                               
L_0438:
  0438  pop di                                  
  0439  pop si                                  
  043A  pop ds                                  
  043B  pop bp                                  
  043C  dec bp                                  
  043D  retf                                    

;--- cRgn::Clear (seg25:043E) ------------------------------
  043E  mov ax, ss                              
  0440  nop                                     
  0441  inc bp                                  
  0442  push bp                                 
  0443  mov bp, sp                              
  0445  push ds                                 
  0446  mov ds, ax                              
  0448  push si                                 
  0449  push di                                 
  044A  les bx, ptr [bp + 6]                    
  044D  cmp word ptr es:[bx + 4], 0             
  0452  je 0x466                                
  0454  push word ptr es:[bx + 4]               
  0458  lcall 0, 0xffff                         ; GDI.DeleteObject
  045D  les bx, ptr [bp + 6]                    
  0460  mov word ptr es:[bx + 4], 0             
L_0466:
  0466  pop di                                  
  0467  pop si                                  
  0468  pop ds                                  
  0469  pop bp                                  
  046A  dec bp                                  
  046B  retf                                    

;--- cRgn::Offset (seg25:046C) ------------------------------
  046C  mov ax, ss                              
  046E  nop                                     
  046F  inc bp                                  
  0470  push bp                                 
  0471  mov bp, sp                              
  0473  push ds                                 
  0474  mov ds, ax                              
  0476  push si                                 
  0477  push di                                 
  0478  les bx, ptr [bp + 6]                    
  047B  cmp word ptr es:[bx + 4], 0             
  0480  je 0x491                                
  0482  push word ptr es:[bx + 4]               
  0486  push word ptr [bp + 0xa]                
  0489  push word ptr [bp + 0xc]                
  048C  lcall 0, 0xffff                         ; GDI.OffsetRgn
L_0491:
  0491  pop di                                  
  0492  pop si                                  
  0493  pop ds                                  
  0494  pop bp                                  
  0495  dec bp                                  
  0496  retf                                    
  0497  add byte ptr [si - 0x6f30], cl          
  049B  inc bp                                  
  049C  push bp                                 
  049D  mov bp, sp                              
  049F  push ds                                 
  04A0  mov ds, ax                              
  04A2  push si                                 
  04A3  push di                                 
  04A4  push word ptr [bp + 8]                  
  04A7  push word ptr [bp + 6]                  
  04AA  lcall 0, 0xffff                         ; cObject::vf0_nop
  04AF  add sp, 4                               
  04B2  les bx, ptr [bp + 6]                    
  04B5  mov word ptr es:[bx + 6], 0             
  04BB  mov word ptr es:[bx + 4], 0             
  04C1  pop di                                  
  04C2  pop si                                  
  04C3  pop ds                                  
  04C4  pop bp                                  
  04C5  dec bp                                  
  04C6  retf                                    

;--- EngineTick (seg25:04C7) ------------------------------
  04C7  mov ax, ss                              
  04C9  nop                                     
  04CA  push ds                                 
  04CB  mov ds, ax                              
  04CD  push si                                 
  04CE  push di                                 
  04CF  lcall 0, 0xffff                         ; USER.GetTickCount
  04D4  mov cl, 4                               
  04D6  lcall 0, 0xffff                         ; rtl_lurshift
  04DB  pop di                                  
  04DC  pop si                                  
  04DD  pop ds                                  
  04DE  retf                                    

;--- RealSecondsOfDay (seg25:04DF) ------------------------------
  04DF  mov ax, ss                              
  04E1  nop                                     
  04E2  inc bp                                  
  04E3  push bp                                 
  04E4  mov bp, sp                              
  04E6  push ds                                 
  04E7  mov ds, ax                              
  04E9  sub sp, 4                               
  04EC  push si                                 
  04ED  push di                                 
  04EE  push ss                                 
  04EF  lea ax, [bp - 6]                        
  04F2  push ax                                 
  04F3  lcall 0, 0xffff                         ; rtl_dos_gettime
  04F8  add sp, 4                               
  04FB  mov al, byte ptr [bp - 3]               
  04FE  mov ah, 0                               
  0500  push ax                                 
  0501  mov al, byte ptr [bp - 6]               
  0504  mov ah, 0                               
  0506  push ax                                 
  0507  mov al, byte ptr [bp - 5]               
  050A  mov ah, 0                               
  050C  push ax                                 
  050D  lcall 0, 0xffff                         ; SecondsOfDay
  0512  add sp, 6                               
  0515  pop di                                  
  0516  pop si                                  
  0517  pop cx                                  
  0518  pop cx                                  
  0519  pop ds                                  
  051A  pop bp                                  
  051B  dec bp                                  
  051C  retf                                    

;--- SceneTimeOfDay (seg25:051D) ------------------------------
  051D  mov ax, ss                              
  051F  nop                                     
  0520  inc bp                                  
  0521  push bp                                 
  0522  mov bp, sp                              
  0524  push ds                                 
  0525  mov ds, ax                              
  0527  sub sp, 0xc                             
  052A  push si                                 
  052B  push di                                 
  052C  push ss                                 
  052D  lea ax, [bp - 6]                        
  0530  push ax                                 
  0531  lcall 0, 0xffff                         ; rtl_dos_gettime
  0536  add sp, 4                               
  0539  push ss                                 
  053A  lea ax, [bp - 0xa]                      
  053D  push ax                                 
  053E  lcall 0, 0xffff                         ; rtl_dos_getdate
  0543  add sp, 4                               
  0546  push ss                                 
  0547  lea ax, [bp - 6]                        
  054A  push ax                                 
  054B  push ss                                 
  054C  lea ax, [bp - 0xa]                      
  054F  push ax                                 
  0550  lcall 0, 0xffff                         ; BC450RTL.#212
  0555  add sp, 8                               
  0558  mov word ptr [bp - 0xc], dx             
  055B  mov word ptr [bp - 0xe], ax             
  055E  push ss                                 
  055F  lea ax, [bp - 6]                        
  0562  push ax                                 
  0563  push ss                                 
  0564  lea ax, [bp - 0xa]                      
  0567  push ax                                 
  0568  les bx, ptr [bp + 6]                    
  056B  mov dx, word ptr es:[bx + 6]            
  056F  mov ax, word ptr es:[bx + 4]            
  0573  add ax, word ptr [bp - 0xe]             
  0576  adc dx, word ptr [bp - 0xc]             
  0579  push dx                                 
  057A  push ax                                 
  057B  lcall 0, 0xffff                         ; BC450RTL.#213
  0580  add sp, 0xc                             
  0583  mov al, byte ptr [bp - 3]               
  0586  mov ah, 0                               
  0588  push ax                                 
  0589  mov al, byte ptr [bp - 6]               
  058C  mov ah, 0                               
  058E  push ax                                 
  058F  mov al, byte ptr [bp - 5]               
  0592  mov ah, 0                               
  0594  push ax                                 
  0595  lcall 0, 0xffff                         ; SecondsOfDay
  059A  add sp, 6                               
  059D  pop di                                  
  059E  pop si                                  
  059F  lea sp, [bp - 2]                        
  05A2  pop ds                                  
  05A3  pop bp                                  
  05A4  dec bp                                  
  05A5  retf                                    

;--- SceneYear (seg25:05A6) ------------------------------
  05A6  mov ax, ss                              
  05A8  nop                                     
  05A9  inc bp                                  
  05AA  push bp                                 
  05AB  mov bp, sp                              
  05AD  push ds                                 
  05AE  mov ds, ax                              
  05B0  sub sp, 0xc                             
  05B3  push si                                 
  05B4  push di                                 
  05B5  push ss                                 
  05B6  lea ax, [bp - 6]                        
  05B9  push ax                                 
  05BA  lcall 0, 0xffff                         ; rtl_dos_gettime
  05BF  add sp, 4                               
  05C2  push ss                                 
  05C3  lea ax, [bp - 0xa]                      
  05C6  push ax                                 
  05C7  lcall 0, 0xffff                         ; rtl_dos_getdate
  05CC  add sp, 4                               
  05CF  push ss                                 
  05D0  lea ax, [bp - 6]                        
  05D3  push ax                                 
  05D4  push ss                                 
  05D5  lea ax, [bp - 0xa]                      
  05D8  push ax                                 
  05D9  lcall 0, 0xffff                         ; BC450RTL.#212
  05DE  add sp, 8                               
  05E1  mov word ptr [bp - 0xc], dx             
  05E4  mov word ptr [bp - 0xe], ax             
  05E7  push ss                                 
  05E8  lea ax, [bp - 6]                        
  05EB  push ax                                 
  05EC  push ss                                 
  05ED  lea ax, [bp - 0xa]                      
  05F0  push ax                                 
  05F1  les bx, ptr [bp + 6]                    
  05F4  mov dx, word ptr es:[bx + 6]            
  05F8  mov ax, word ptr es:[bx + 4]            
  05FC  add ax, word ptr [bp - 0xe]             
  05FF  adc dx, word ptr [bp - 0xc]             
  0602  push dx                                 
  0603  push ax                                 
  0604  lcall 0, 0xffff                         ; BC450RTL.#213
  0609  add sp, 0xc                             
  060C  mov ax, word ptr [bp - 0xa]             
  060F  pop di                                  
  0610  pop si                                  
  0611  lea sp, [bp - 2]                        
  0614  pop ds                                  
  0615  pop bp                                  
  0616  dec bp                                  
  0617  retf                                    

;--- SceneMonth (seg25:0618) ------------------------------
  0618  mov ax, ss                              
  061A  nop                                     
  061B  inc bp                                  
  061C  push bp                                 
  061D  mov bp, sp                              
  061F  push ds                                 
  0620  mov ds, ax                              
  0622  sub sp, 0xc                             
  0625  push si                                 
  0626  push di                                 
  0627  push ss                                 
  0628  lea ax, [bp - 6]                        
  062B  push ax                                 
  062C  lcall 0, 0xffff                         ; rtl_dos_gettime
  0631  add sp, 4                               
  0634  push ss                                 
  0635  lea ax, [bp - 0xa]                      
  0638  push ax                                 
  0639  lcall 0, 0xffff                         ; rtl_dos_getdate
  063E  add sp, 4                               
  0641  push ss                                 
  0642  lea ax, [bp - 6]                        
  0645  push ax                                 
  0646  push ss                                 
  0647  lea ax, [bp - 0xa]                      
  064A  push ax                                 
  064B  lcall 0, 0xffff                         ; BC450RTL.#212
  0650  add sp, 8                               
  0653  mov word ptr [bp - 0xc], dx             
  0656  mov word ptr [bp - 0xe], ax             
  0659  push ss                                 
  065A  lea ax, [bp - 6]                        
  065D  push ax                                 
  065E  push ss                                 
  065F  lea ax, [bp - 0xa]                      
  0662  push ax                                 
  0663  les bx, ptr [bp + 6]                    
  0666  mov dx, word ptr es:[bx + 6]            
  066A  mov ax, word ptr es:[bx + 4]            
  066E  add ax, word ptr [bp - 0xe]             
  0671  adc dx, word ptr [bp - 0xc]             
  0674  push dx                                 
  0675  push ax                                 
  0676  lcall 0, 0xffff                         ; BC450RTL.#213
  067B  add sp, 0xc                             
  067E  mov al, byte ptr [bp - 7]               
  0681  cwde                                    
  0682  pop di                                  
  0683  pop si                                  
  0684  lea sp, [bp - 2]                        
  0687  pop ds                                  
  0688  pop bp                                  
  0689  dec bp                                  
  068A  retf                                    

;--- SceneDayOfMonth (seg25:068B) ------------------------------
  068B  mov ax, ss                              
  068D  nop                                     
  068E  inc bp                                  
  068F  push bp                                 
  0690  mov bp, sp                              
  0692  push ds                                 
  0693  mov ds, ax                              
  0695  sub sp, 0xc                             
  0698  push si                                 
  0699  push di                                 
  069A  push ss                                 
  069B  lea ax, [bp - 6]                        
  069E  push ax                                 
  069F  lcall 0, 0xffff                         ; rtl_dos_gettime
  06A4  add sp, 4                               
  06A7  push ss                                 
  06A8  lea ax, [bp - 0xa]                      
  06AB  push ax                                 
  06AC  lcall 0, 0xffff                         ; rtl_dos_getdate
  06B1  add sp, 4                               
  06B4  push ss                                 
  06B5  lea ax, [bp - 6]                        
  06B8  push ax                                 
  06B9  push ss                                 
  06BA  lea ax, [bp - 0xa]                      
  06BD  push ax                                 
  06BE  lcall 0, 0xffff                         ; BC450RTL.#212
  06C3  add sp, 8                               
  06C6  mov word ptr [bp - 0xc], dx             
  06C9  mov word ptr [bp - 0xe], ax             
  06CC  push ss                                 
  06CD  lea ax, [bp - 6]                        
  06D0  push ax                                 
  06D1  push ss                                 
  06D2  lea ax, [bp - 0xa]                      
  06D5  push ax                                 
  06D6  les bx, ptr [bp + 6]                    
  06D9  mov dx, word ptr es:[bx + 6]            
  06DD  mov ax, word ptr es:[bx + 4]            
  06E1  add ax, word ptr [bp - 0xe]             
  06E4  adc dx, word ptr [bp - 0xc]             
  06E7  push dx                                 
  06E8  push ax                                 
  06E9  lcall 0, 0xffff                         ; BC450RTL.#213
  06EE  add sp, 0xc                             
  06F1  mov al, byte ptr [bp - 8]               
  06F4  cwde                                    
  06F5  pop di                                  
  06F6  pop si                                  
  06F7  lea sp, [bp - 2]                        
  06FA  pop ds                                  
  06FB  pop bp                                  
  06FC  dec bp                                  
  06FD  retf                                    

;--- SecondsOfDay (seg25:06FE) ------------------------------
  06FE  mov ax, ss                              
  0700  nop                                     
  0701  inc bp                                  
  0702  push bp                                 
  0703  mov bp, sp                              
  0705  push ds                                 
  0706  mov ds, ax                              
  0708  sub sp, 4                               
  070B  push si                                 
  070C  push di                                 
  070D  mov ax, word ptr [bp + 6]               
  0710  cdq                                     
  0711  push ax                                 
  0712  push dx                                 
  0713  xor dx, dx                              
  0715  mov ax, 0xe10                           
  0718  pop cx                                  
  0719  pop bx                                  
  071A  lcall 0, 0xffff                         ; rtl_lmul
  071F  push ax                                 
  0720  mov ax, word ptr [bp + 8]               
  0723  imul ax, ax, 0x3c                       
  0726  push dx                                 
  0727  cdq                                     
  0728  pop bx                                  
  0729  pop cx                                  
  072A  add cx, ax                              
  072C  adc bx, dx                              
  072E  mov ax, word ptr [bp + 0xa]             
  0731  cdq                                     
  0732  add cx, ax                              
  0734  adc bx, dx                              
  0736  mov word ptr [bp - 4], bx               
  0739  mov word ptr [bp - 6], cx               
  073C  push 1                                  
  073E  push 0x5180                             
  0741  push word ptr [bp - 4]                  
  0744  push cx                                 
  0745  lcall 0, 0xffff                         ; rtl_lmod
  074A  pop di                                  
  074B  pop si                                  
  074C  pop cx                                  
  074D  pop cx                                  
  074E  pop ds                                  
  074F  pop bp                                  
  0750  dec bp                                  
  0751  retf                                    

;--- SecondsOfMonth (seg25:0752) ------------------------------
  0752  mov ax, ss                              
  0754  nop                                     
  0755  inc bp                                  
  0756  push bp                                 
  0757  mov bp, sp                              
  0759  push ds                                 
  075A  mov ds, ax                              
  075C  push si                                 
  075D  push di                                 
  075E  push word ptr [bp + 0xc]                
  0761  push word ptr [bp + 0xa]                
  0764  push word ptr [bp + 8]                  
  0767  push cs                                 
  0768  call 0x6fe                              
  076B  add sp, 6                               
  076E  push ax                                 
  076F  mov ax, word ptr [bp + 6]               
  0772  dec ax                                  
  0773  push dx                                 
  0774  cdq                                     
  0775  push ax                                 
  0776  push dx                                 
  0777  mov dx, 1                               
  077A  mov ax, 0x5180                          
  077D  pop cx                                  
  077E  pop bx                                  
  077F  lcall 0, 0xffff                         ; rtl_lmul
  0784  mov bx, dx                              
  0786  pop dx                                  
  0787  mov cx, ax                              
  0789  pop ax                                  
  078A  add ax, cx                              
  078C  adc dx, bx                              
  078E  pop di                                  
  078F  pop si                                  
  0790  pop ds                                  
  0791  pop bp                                  
  0792  dec bp                                  
  0793  retf                                    

;--- cTime::SetTo (seg25:0794) ------------------------------
  0794  mov ax, ss                              
  0796  nop                                     
  0797  inc bp                                  
  0798  push bp                                 
  0799  mov bp, sp                              
  079B  push ds                                 
  079C  mov ds, ax                              
  079E  sub sp, 0x18                            
  07A1  push si                                 
  07A2  push di                                 
  07A3  push ss                                 
  07A4  lea ax, [bp - 6]                        
  07A7  push ax                                 
  07A8  lcall 0, 0xffff                         ; rtl_dos_gettime
  07AD  add sp, 4                               
  07B0  push ss                                 
  07B1  lea ax, [bp - 0xe]                      
  07B4  push ax                                 
  07B5  lcall 0, 0xffff                         ; rtl_dos_getdate
  07BA  add sp, 4                               
  07BD  mov dx, word ptr [bp - 4]               
  07C0  mov ax, word ptr [bp - 6]               
  07C3  mov word ptr [bp - 8], dx               
  07C6  mov word ptr [bp - 0xa], ax             
  07C9  mov dx, word ptr [bp - 0xc]             
  07CC  mov ax, word ptr [bp - 0xe]             
  07CF  mov word ptr [bp - 0x10], dx            
  07D2  mov word ptr [bp - 0x12], ax            
  07D5  mov al, byte ptr [bp + 0xe]             
  07D8  mov byte ptr [bp - 9], al               
  07DB  mov al, byte ptr [bp + 0x10]            
  07DE  mov byte ptr [bp - 0xa], al             
  07E1  mov al, byte ptr [bp + 0x12]            
  07E4  mov byte ptr [bp - 7], al               
  07E7  cmp word ptr [bp + 0xa], 0xc            
  07EB  jg 0x7f9                                
  07ED  cmp word ptr [bp + 0xa], 1              
  07F1  jl 0x7f9                                
  07F3  mov al, byte ptr [bp + 0xa]             
  07F6  mov byte ptr [bp - 0xf], al             
L_07F9:
  07F9  mov al, byte ptr [bp + 0xc]             
  07FC  mov byte ptr [bp - 0x10], al            
  07FF  push ss                                 
  0800  lea ax, [bp - 0xa]                      
  0803  push ax                                 
  0804  push ss                                 
  0805  lea ax, [bp - 0x12]                     
  0808  push ax                                 
  0809  lcall 0, 0xffff                         ; BC450RTL.#212
  080E  add sp, 8                               
  0811  mov word ptr [bp - 0x18], dx            
  0814  mov word ptr [bp - 0x1a], ax            
  0817  push ss                                 
  0818  lea ax, [bp - 6]                        
  081B  push ax                                 
  081C  push ss                                 
  081D  lea ax, [bp - 0xe]                      
  0820  push ax                                 
  0821  lcall 0, 0xffff                         ; BC450RTL.#212
  0826  add sp, 8                               
  0829  mov word ptr [bp - 0x14], dx            
  082C  mov word ptr [bp - 0x16], ax            
  082F  mov dx, word ptr [bp - 0x18]            
  0832  mov ax, word ptr [bp - 0x1a]            
  0835  sub ax, word ptr [bp - 0x16]            
  0838  sbb dx, word ptr [bp - 0x14]            
  083B  les bx, ptr [bp + 6]                    
  083E  mov word ptr es:[bx + 6], dx            
  0842  mov word ptr es:[bx + 4], ax            
  0846  pop di                                  
  0847  pop si                                  
  0848  lea sp, [bp - 2]                        
  084B  pop ds                                  
  084C  pop bp                                  
  084D  dec bp                                  
  084E  retf                                    

;--- cTime::Reset (seg25:084F) ------------------------------
  084F  mov ax, ss                              
  0851  nop                                     
  0852  inc bp                                  
  0853  push bp                                 
  0854  mov bp, sp                              
  0856  push ds                                 
  0857  mov ds, ax                              
  0859  push si                                 
  085A  push di                                 
  085B  les bx, ptr [bp + 6]                    
  085E  mov word ptr es:[bx + 6], 0             
  0864  mov word ptr es:[bx + 4], 0             
  086A  pop di                                  
  086B  pop si                                  
  086C  pop ds                                  
  086D  pop bp                                  
  086E  dec bp                                  
  086F  retf                                    

;--- SceneTimeOfMonth (seg25:0870) ------------------------------
  0870  mov ax, ss                              
  0872  nop                                     
  0873  inc bp                                  
  0874  push bp                                 
  0875  mov bp, sp                              
  0877  push ds                                 
  0878  mov ds, ax                              
  087A  push si                                 
  087B  push di                                 
  087C  push word ptr [bp + 8]                  
  087F  push word ptr [bp + 6]                  
  0882  push cs                                 
  0883  call 0x51d                              
  0886  add sp, 4                               
  0889  push ax                                 
  088A  push dx                                 
  088B  push word ptr [bp + 8]                  
  088E  push word ptr [bp + 6]                  
  0891  push cs                                 
  0892  call 0x68b                              
  0895  add sp, 4                               
  0898  dec ax                                  
  0899  cdq                                     
  089A  push ax                                 
  089B  push dx                                 
  089C  mov dx, 1                               
  089F  mov ax, 0x5180                          
  08A2  pop cx                                  
  08A3  pop bx                                  
  08A4  lcall 0, 0xffff                         ; rtl_lmul
  08A9  mov bx, dx                              
  08AB  pop dx                                  
  08AC  mov cx, ax                              
  08AE  pop ax                                  
  08AF  add ax, cx                              
  08B1  adc dx, bx                              
  08B3  pop di                                  
  08B4  pop si                                  
  08B5  pop ds                                  
  08B6  pop bp                                  
  08B7  dec bp                                  
  08B8  retf                                    

;--- SplitSeconds (seg25:08B9) ------------------------------
  08B9  mov ax, ss                              
  08BB  nop                                     
  08BC  inc bp                                  
  08BD  push bp                                 
  08BE  mov bp, sp                              
  08C0  push ds                                 
  08C1  mov ds, ax                              
  08C3  push si                                 
  08C4  push di                                 
  08C5  push 0                                  
  08C7  push 0x3c                               
  08C9  push word ptr [bp + 8]                  
  08CC  push word ptr [bp + 6]                  
  08CF  lcall 0, 0xffff                         ; rtl_lmod
  08D4  les bx, ptr [bp + 0x12]                 
  08D7  mov word ptr es:[bx], ax                
  08DA  mov ax, word ptr es:[bx]                
  08DD  cdq                                     
  08DE  sub word ptr [bp + 6], ax               
  08E1  sbb word ptr [bp + 8], dx               
  08E4  push 0                                  
  08E6  push 0x3c                               
  08E8  push word ptr [bp + 8]                  
  08EB  push word ptr [bp + 6]                  
  08EE  lcall 0, 0xffff                         ; rtl_ldiv
  08F3  les bx, ptr [bp + 0xe]                  
  08F6  mov word ptr es:[bx], ax                
  08F9  mov ax, word ptr es:[bx]                
  08FC  mov bx, 0x3c                            
  08FF  cdq                                     
  0900  idiv bx                                 
  0902  les bx, ptr [bp + 0xa]                  
  0905  mov word ptr es:[bx], ax                
  0908  mov ax, word ptr es:[bx]                
  090B  imul ax, ax, 0x3c                       
  090E  les bx, ptr [bp + 0xe]                  
  0911  sub word ptr es:[bx], ax                
  0914  pop di                                  
  0915  pop si                                  
  0916  pop ds                                  
  0917  pop bp                                  
  0918  dec bp                                  
  0919  retf                                    

;--- FormatSceneTimeOfDay (seg25:091A) ------------------------------
  091A  mov ax, ss                              
  091C  nop                                     
  091D  inc bp                                  
  091E  push bp                                 
  091F  mov bp, sp                              
  0921  push ds                                 
  0922  mov ds, ax                              
  0924  sub sp, 8                               
  0927  push si                                 
  0928  push di                                 
  0929  push ss                                 
  092A  lea ax, [bp - 8]                        
  092D  push ax                                 
  092E  push ss                                 
  092F  lea ax, [bp - 6]                        
  0932  push ax                                 
  0933  push ss                                 
  0934  lea ax, [bp - 4]                        
  0937  push ax                                 
  0938  push word ptr [bp + 8]                  
  093B  push word ptr [bp + 6]                  
  093E  push cs                                 
  093F  call 0x51d                              
  0942  add sp, 4                               
  0945  push dx                                 
  0946  push ax                                 
  0947  push cs                                 
  0948  call 0x8b9                              
  094B  add sp, 0x10                            
  094E  les di, ptr [bp + 0xa]                  
  0951  mov ax, 0x3030                          
  0954  cld                                     
  0955  mov cx, 4                               
  0958  rep stosw word ptr es:[di], ax          
  095A  stosb byte ptr es:[di], al              
  095B  cmp word ptr [bp - 4], 0xc              
  095F  jl 0x966                                
  0961  mov ax, 1                               
  0964  jmp 0x968                               
L_0966:
  0966  xor ax, ax                              
L_0968:
  0968  mov word ptr [bp - 0xa], ax             
  096B  cmp word ptr [bp - 4], 0                
  096F  je 0x99e                                
  0971  push 0xa                                
  0973  mov ax, word ptr [bp - 4]               
  0976  mov bx, 0xc                             
  0979  cdq                                     
  097A  idiv bx                                 
  097C  cmp dx, 9                               
  097F  jle 0x989                               
  0981  mov dx, word ptr [bp + 0xc]             
  0984  mov ax, word ptr [bp + 0xa]             
  0987  jmp 0x990                               
L_0989:
  0989  mov dx, word ptr [bp + 0xc]             
  098C  mov ax, word ptr [bp + 0xa]             
  098F  inc ax                                  
L_0990:
  0990  push dx                                 
  0991  push ax                                 
  0992  mov ax, word ptr [bp - 4]               
  0995  mov bx, 0xc                             
  0998  cdq                                     
  0999  idiv bx                                 
  099B  push dx                                 
  099C  jmp 0x9a8                               
L_099E:
  099E  push 0xa                                
  09A0  push word ptr [bp + 0xc]                
  09A3  push word ptr [bp + 0xa]                
  09A6  push 0xc                                
L_09A8:
  09A8  lcall 0, 0xffff                         ; BC450RTL.#130
  09AD  add sp, 8                               
  09B0  cmp word ptr [bp - 6], 0                
  09B4  je 0x9df                                
  09B6  push 0xa                                
  09B8  cmp word ptr [bp - 6], 9                
  09BC  jle 0x9c9                               
  09BE  mov dx, word ptr [bp + 0xc]             
  09C1  mov ax, word ptr [bp + 0xa]             
  09C4  add ax, 3                               
  09C7  jmp 0x9d2                               
L_09C9:
  09C9  mov dx, word ptr [bp + 0xc]             
  09CC  mov ax, word ptr [bp + 0xa]             
  09CF  add ax, 4                               
L_09D2:
  09D2  push dx                                 
  09D3  push ax                                 
  09D4  push word ptr [bp - 6]                  
  09D7  lcall 0, 0xffff                         ; BC450RTL.#130
  09DC  add sp, 8                               
L_09DF:
  09DF  cmp word ptr [bp - 8], 0                
  09E3  je 0xa0e                                
  09E5  push 0xa                                
  09E7  cmp word ptr [bp - 8], 9                
  09EB  jle 0x9f8                               
  09ED  mov dx, word ptr [bp + 0xc]             
  09F0  mov ax, word ptr [bp + 0xa]             
  09F3  add ax, 6                               
  09F6  jmp 0xa01                               
L_09F8:
  09F8  mov dx, word ptr [bp + 0xc]             
  09FB  mov ax, word ptr [bp + 0xa]             
  09FE  add ax, 7                               
L_0A01:
  0A01  push dx                                 
  0A02  push ax                                 
  0A03  push word ptr [bp - 8]                  
  0A06  lcall 0, 0xffff                         ; BC450RTL.#130
  0A0B  add sp, 8                               
L_0A0E:
  0A0E  les bx, ptr [bp + 0xa]                  
  0A11  mov al, 0x3a                            
  0A13  mov byte ptr es:[bx + 5], al            
  0A17  mov byte ptr es:[bx + 2], al            
  0A1B  mov byte ptr es:[bx + 8], 0x20          
  0A20  cmp word ptr [bp - 0xa], 0              
  0A24  je 0xa2a                                
  0A26  mov al, 0x50                            ; "nd C++ - Copyright 1994 Borland Intl."
  0A28  jmp 0xa2c                               
L_0A2A:
  0A2A  mov al, 0x41                            
L_0A2C:
  0A2C  les bx, ptr [bp + 0xa]                  
  0A2F  mov byte ptr es:[bx + 9], al            
  0A33  mov byte ptr es:[bx + 0xa], 0x4d        ; "rland C++ - Copyright 1994 Borland Intl."
  0A38  mov byte ptr es:[bx + 0xb], 0           
  0A3D  pop di                                  
  0A3E  pop si                                  
  0A3F  lea sp, [bp - 2]                        
  0A42  pop ds                                  
  0A43  pop bp                                  
  0A44  dec bp                                  
  0A45  retf                                    

;--- FormatRealTimeOfDay (seg25:0A46) ------------------------------
  0A46  mov ax, ss                              
  0A48  nop                                     
  0A49  inc bp                                  
  0A4A  push bp                                 
  0A4B  mov bp, sp                              
  0A4D  push ds                                 
  0A4E  mov ds, ax                              
  0A50  sub sp, 4                               
  0A53  push si                                 
  0A54  push di                                 
  0A55  les bx, ptr [bp + 6]                    
  0A58  mov dx, word ptr es:[bx + 6]            
  0A5C  mov ax, word ptr es:[bx + 4]            
  0A60  mov word ptr [bp - 4], dx               
  0A63  mov word ptr [bp - 6], ax               
  0A66  mov word ptr es:[bx + 6], 0             
  0A6C  mov word ptr es:[bx + 4], 0             
  0A72  push word ptr [bp + 0xc]                
  0A75  push word ptr [bp + 0xa]                
  0A78  push word ptr [bp + 8]                  
  0A7B  push bx                                 
  0A7C  push cs                                 
  0A7D  call 0x91a                              
  0A80  add sp, 8                               
  0A83  les bx, ptr [bp + 6]                    
  0A86  mov dx, word ptr [bp - 4]               
  0A89  mov ax, word ptr [bp - 6]               
  0A8C  mov word ptr es:[bx + 6], dx            
  0A90  mov word ptr es:[bx + 4], ax            
  0A94  pop di                                  
  0A95  pop si                                  
  0A96  pop cx                                  
  0A97  pop cx                                  
  0A98  pop ds                                  
  0A99  pop bp                                  
  0A9A  dec bp                                  
  0A9B  retf                                    

;--- rtl_push_unwind_frame (seg25:0A9C) ------------------------------
  0A9C  mov es, ax                              
  0A9E  mov dx, bx                              
  0AA0  mov cx, bp                              
  0AA2  mov bx, word ptr es:[bx + 4]            
  0AA6  add bx, cx                              
  0AA8  mov word ptr ss:[bx + 6], dx            
  0AAC  mov word ptr ss:[bx + 8], ax            
  0AB0  mov ax, sp                              
  0AB2  add ax, 4                               
  0AB5  mov word ptr ss:[bx + 0xa], ax          
  0AB9  lcall 0, 0xffff                         ; rtl_get_dgroup
  0ABE  mov word ptr ss:[bx + 0xe], ax          
  0AC2  mov word ptr ss:[bx + 0x10], si         
  0AC6  mov word ptr ss:[bx + 2], 0xffff        ; BC450RTL.#243
  0ACC  mov word ptr ss:[bx + 4], 0xffff        ; SEG BC450RTL.#243
  0AD2  mov word ptr ss:[bx + 0xc], 0           
  0AD8  mov word ptr ss:[bx + 0x12], 0          
  0ADE  mov ax, word ptr ss:[0x10]              
  0AE2  mov word ptr ss:[bx + 0x1a], ax         
  0AE6  mov ax, word ptr ss:[0x12]              
  0AEA  mov word ptr ss:[bx + 0x1c], ax         
  0AEE  mov ax, word ptr ss:[0x14]              
  0AF2  mov word ptr ss:[bx], ax                
  0AF5  mov word ptr ss:[0x14], bx              
  0AFA  retf                                    
  0AFB  add byte ptr [bp + 0x57], dl            ; "- Copyright 1994 Borland Intl."
  0AFE  lcall 0, 0xffff                         ; rtl_abort
  0B03  pop di                                  
  0B04  pop si                                  
  0B05  retf                                    
  0B06  inc bp                                  
  0B07  push bp                                 
  0B08  mov bp, sp                              
  0B0A  sub sp, 4                               
  0B0D  push si                                 
  0B0E  push di                                 
  0B0F  push ss                                 
  0B10  lcall 0, 0xffff                         ; rtl_get_eh_context
  0B15  pop cx                                  
  0B16  mov bx, ax                              
  0B18  mov es, dx                              
  0B1A  les bx, ptr es:[bx + 8]                 
  0B1E  les bx, ptr es:[bx]                     
  0B21  mov dx, word ptr es:[bx + 0xc]          
  0B25  mov ax, word ptr es:[bx + 0xa]          
  0B29  mov word ptr [bp - 2], dx               
  0B2C  mov word ptr [bp - 4], ax               
  0B2F  mov ax, word ptr [bp + 6]               
  0B32  or ax, word ptr [bp + 8]                
  0B35  je 0xb57                                
  0B37  push ss                                 
  0B38  lcall 0, 0xffff                         ; rtl_get_eh_context
  0B3D  pop cx                                  
  0B3E  mov bx, ax                              
  0B40  mov es, dx                              
  0B42  les bx, ptr es:[bx + 8]                 
  0B46  les bx, ptr es:[bx]                     
  0B49  mov dx, word ptr [bp + 8]               
  0B4C  mov ax, word ptr [bp + 6]               
  0B4F  mov word ptr es:[bx + 0xc], dx          
  0B53  mov word ptr es:[bx + 0xa], ax          
L_0B57:
  0B57  mov dx, word ptr [bp - 2]               
  0B5A  mov ax, word ptr [bp - 4]               
  0B5D  pop di                                  
  0B5E  pop si                                  
  0B5F  leave                                   
  0B60  dec bp                                  
  0B61  retf                                    

;--- sub_25_0B62 (seg25:0B62) ------------------------------
  0B62  add byte ptr [bx + si], al              
  0B64  add byte ptr [bx + si], al              
  0B66  db 0xff                                 
  0B67  inc word ptr [bx + si]                  
  0B69  add byte ptr [bx + si], al              
  0B6B  add byte ptr [bx + si], al              
  0B6D  add byte ptr [bx + si], al              
  0B6F  add byte ptr [bx + si], al              
  0B71  add byte ptr [bx + si], al              
  0B73  add byte ptr [bx + si], al              
  0B75  add byte ptr [bx + si], al              
  0B77  add byte ptr [bx + si], al              
  0B79  add byte ptr [bx + si], al              
  0B7B  add byte ptr [bx + si], al              
  0B7D  add dl, ah                              
  0B7F  inc word ptr [bx + si]                  
  0B81  add byte ptr [bp + di], al              
  0B83  add bh, bh                              ; seg25:0B62
  0B85  inc word ptr [bx + si]                  
  0B87  add byte ptr [bx + si], al              
  0B89  add byte ptr [si], al                   
  0B8B  add byte ptr [di + 0x55], al            ; "+ - Copyright 1994 Borland Intl."
  0B8E  mov bp, sp                              
  0B90  sub sp, 0x26                            
  0B93  push si                                 
  0B94  push di                                 
  0B95  mov ax, 0xffff                          ; SEG rtl_terminate_default
  0B98  mov bx, 0xffff                          ; seg25:0B7A
  0B9B  lcall 0, 0xffff                         ; rtl_set_unwind_table
  0BA0  mov word ptr [bp - 0x22], ds            
  0BA3  lcall 0, 0xffff                         ; BC450RTL.#95
  0BA8  push ss                                 
  0BA9  lcall 0, 0xffff                         ; rtl_get_eh_context
  0BAE  pop cx                                  
  0BAF  mov bx, ax                              
  0BB1  mov es, dx                              
  0BB3  les bx, ptr es:[bx + 8]                 
  0BB7  les bx, ptr es:[bx]                     
  0BBA  mov dx, word ptr es:[bx + 0xc]          
  0BBE  mov ax, word ptr es:[bx + 0xa]          
  0BC2  mov word ptr [bp - 0x24], dx            
  0BC5  mov word ptr [bp - 0x26], ax            
  0BC8  mov word ptr [bp - 0x12], 6             
  0BCD  push ss                                 
  0BCE  lcall 0, 0xffff                         ; rtl_get_eh_context
  0BD3  pop cx                                  
  0BD4  mov bx, ax                              
  0BD6  mov es, dx                              
  0BD8  les bx, ptr es:[bx + 8]                 
  0BDC  les bx, ptr es:[bx]                     
  0BDF  cmp word ptr es:[bx + 0x12], 0          
  0BE4  jne 0xbfc                               
  0BE6  push ss                                 
  0BE7  lcall 0, 0xffff                         ; rtl_get_eh_context
  0BEC  pop cx                                  
  0BED  mov bx, ax                              
  0BEF  mov es, dx                              
  0BF1  les bx, ptr es:[bx + 8]                 
  0BF5  les bx, ptr es:[bx]                     
  0BF8  mov word ptr es:[bx + 0x12], ds         
L_0BFC:
  0BFC  push ss                                 
  0BFD  lcall 0, 0xffff                         ; rtl_get_eh_context
  0C02  pop cx                                  
  0C03  mov bx, ax                              
  0C05  mov es, dx                              
  0C07  les bx, ptr es:[bx + 8]                 
  0C0B  les bx, ptr es:[bx]                     
  0C0E  mov ax, word ptr es:[bx + 0x12]         
  0C12  mov word ptr [bp - 0x20], ax            
  0C15  mov ds, word ptr [bp - 0x20]            
  0C18  lcall [bp - 0x26]                       
  0C1B  mov ds, word ptr [bp - 0x22]            
  0C1E  mov word ptr [bp - 0x12], 0             
  0C23  jmp 0xc2d                               

;--- rtl_terminate_unwind_pad (seg25:0C25) ------------------------------
  0C25  mov ds, word ptr [bp - 0x22]            
  0C28  lcall 0, 0xffff                         ; BC450RTL.#240
L_0C2D:
  0C2D  lcall 0, 0xffff                         ; rtl_abort
  0C32  push word ptr [bp - 0x1e]               
  0C35  lcall 0, 0xffff                         ; BC450RTL.#661
  0C3A  pop di                                  
  0C3B  pop si                                  
  0C3C  leave                                   
  0C3D  dec bp                                  
  0C3E  retf                                    

;--- rtl_terminate_far (seg25:0C3F) ------------------------------
  0C3F  push si                                 
  0C40  push di                                 
  0C41  push cs                                 
  0C42  call 0xb8c                              
  0C45  pop di                                  
  0C46  pop si                                  
  0C47  retf                                    
  0C48  inc bp                                  
  0C49  push bp                                 
  0C4A  mov bp, sp                              
  0C4C  sub sp, 4                               
  0C4F  push si                                 
  0C50  push di                                 
  0C51  push ss                                 
  0C52  lcall 0, 0xffff                         ; rtl_get_eh_context
  0C57  pop cx                                  
  0C58  mov bx, ax                              
  0C5A  mov es, dx                              
  0C5C  les bx, ptr es:[bx + 8]                 
  0C60  les bx, ptr es:[bx]                     
  0C63  mov dx, word ptr es:[bx + 0x10]         
  0C67  mov ax, word ptr es:[bx + 0xe]          
  0C6B  mov word ptr [bp - 2], dx               
  0C6E  mov word ptr [bp - 4], ax               
  0C71  mov ax, word ptr [bp + 6]               
  0C74  or ax, word ptr [bp + 8]                
  0C77  je 0xc99                                
  0C79  push ss                                 
  0C7A  lcall 0, 0xffff                         ; rtl_get_eh_context
  0C7F  pop cx                                  
  0C80  mov bx, ax                              
  0C82  mov es, dx                              
  0C84  les bx, ptr es:[bx + 8]                 
  0C88  les bx, ptr es:[bx]                     
  0C8B  mov dx, word ptr [bp + 8]               
  0C8E  mov ax, word ptr [bp + 6]               
  0C91  mov word ptr es:[bx + 0x10], dx         
  0C95  mov word ptr es:[bx + 0xe], ax          
L_0C99:
  0C99  mov dx, word ptr [bp - 2]               
  0C9C  mov ax, word ptr [bp - 4]               
  0C9F  pop di                                  
  0CA0  pop si                                  
  0CA1  leave                                   
  0CA2  dec bp                                  
  0CA3  retf                                    
  0CA4  inc bp                                  
  0CA5  push bp                                 
  0CA6  mov bp, sp                              
  0CA8  sub sp, 6                               
  0CAB  push si                                 
  0CAC  push di                                 
  0CAD  push ss                                 
  0CAE  lcall 0, 0xffff                         ; rtl_get_eh_context
  0CB3  pop cx                                  
  0CB4  mov bx, ax                              
  0CB6  mov es, dx                              
  0CB8  les bx, ptr es:[bx + 8]                 
  0CBC  les bx, ptr es:[bx]                     
  0CBF  mov dx, word ptr es:[bx + 0x10]         
  0CC3  mov ax, word ptr es:[bx + 0xe]          
  0CC7  mov word ptr [bp - 4], dx               
  0CCA  mov word ptr [bp - 6], ax               
  0CCD  push ss                                 
  0CCE  lcall 0, 0xffff                         ; rtl_get_eh_context
  0CD3  pop cx                                  
  0CD4  mov bx, ax                              
  0CD6  mov es, dx                              
  0CD8  les bx, ptr es:[bx + 8]                 
  0CDC  les bx, ptr es:[bx]                     
  0CDF  cmp word ptr es:[bx + 0x14], 0          
  0CE4  jne 0xcfc                               
  0CE6  push ss                                 
  0CE7  lcall 0, 0xffff                         ; rtl_get_eh_context
  0CEC  pop cx                                  
  0CED  mov bx, ax                              
  0CEF  mov es, dx                              
  0CF1  les bx, ptr es:[bx + 8]                 
  0CF5  les bx, ptr es:[bx]                     
  0CF8  mov word ptr es:[bx + 0x14], ds         
L_0CFC:
  0CFC  push ss                                 
  0CFD  lcall 0, 0xffff                         ; rtl_get_eh_context
  0D02  pop cx                                  
  0D03  mov bx, ax                              
  0D05  mov es, dx                              
  0D07  les bx, ptr es:[bx + 8]                 
  0D0B  les bx, ptr es:[bx]                     
  0D0E  mov ax, word ptr es:[bx + 0x14]         
  0D12  mov word ptr [bp - 2], ax               
  0D15  push ds                                 
  0D16  mov ds, word ptr [bp - 2]               
  0D19  lcall [bp - 6]                          
  0D1C  pop ds                                  
  0D1D  lcall 0, 0xffff                         ; rtl_abort
  0D22  pop di                                  
  0D23  pop si                                  
  0D24  leave                                   
  0D25  dec bp                                  
  0D26  retf                                    

;--- rtl_typedesc_word1A (seg25:0D27) ------------------------------
  0D27  inc bp                                  
  0D28  push bp                                 
  0D29  mov bp, sp                              
  0D2B  sub sp, 8                               
  0D2E  push si                                 
  0D2F  push di                                 
  0D30  mov ax, word ptr [bp + 6]               
  0D33  or ax, word ptr [bp + 8]                
  0D36  jne 0xd3c                               
  0D38  xor ax, ax                              
  0D3A  jmp 0xd76                               
L_0D3C:
  0D3C  les bx, ptr [bp + 6]                    
  0D3F  add bx, word ptr [bp + 0xa]             
  0D42  mov ax, word ptr es:[bx]                
  0D45  mov word ptr [bp - 2], ds               
  0D48  mov word ptr [bp - 4], ax               
  0D4B  les bx, ptr [bp - 4]                    
  0D4E  mov dx, word ptr [bp - 2]               
  0D51  mov ax, word ptr [bp - 4]               
  0D54  sub ax, word ptr es:[bx - 2]            
  0D58  mov word ptr [bp - 2], dx               
  0D5B  mov word ptr [bp - 4], ax               
  0D5E  les bx, ptr [bp - 4]                    
  0D61  mov dx, word ptr es:[bx - 6]            
  0D65  mov ax, word ptr es:[bx - 8]            
  0D69  mov word ptr [bp - 6], dx               
  0D6C  mov word ptr [bp - 8], ax               
  0D6F  les bx, ptr [bp - 8]                    
  0D72  mov ax, word ptr es:[bx + 0x1a]         
L_0D76:
  0D76  pop di                                  
  0D77  pop si                                  
  0D78  leave                                   
  0D79  dec bp                                  
  0D7A  retf                                    
  0D7B  inc bp                                  
  0D7C  push bp                                 
  0D7D  mov bp, sp                              
  0D7F  sub sp, 8                               
  0D82  push si                                 
  0D83  push di                                 
  0D84  mov ax, word ptr [bp + 6]               
  0D87  or ax, word ptr [bp + 8]                
  0D8A  jne 0xd90                               
  0D8C  xor ax, ax                              
  0D8E  jmp 0xdce                               
L_0D90:
  0D90  les bx, ptr [bp + 6]                    
  0D93  add bx, word ptr [bp + 0xa]             
  0D96  mov dx, word ptr es:[bx + 2]            
  0D9A  mov ax, word ptr es:[bx]                
  0D9D  mov word ptr [bp - 2], dx               
  0DA0  mov word ptr [bp - 4], ax               
  0DA3  les bx, ptr [bp - 4]                    
  0DA6  mov dx, word ptr [bp - 2]               
  0DA9  mov ax, word ptr [bp - 4]               
  0DAC  sub ax, word ptr es:[bx - 2]            
  0DB0  mov word ptr [bp - 2], dx               
  0DB3  mov word ptr [bp - 4], ax               
  0DB6  les bx, ptr [bp - 4]                    
  0DB9  mov dx, word ptr es:[bx - 6]            
  0DBD  mov ax, word ptr es:[bx - 8]            
  0DC1  mov word ptr [bp - 6], dx               
  0DC4  mov word ptr [bp - 8], ax               
  0DC7  les bx, ptr [bp - 8]                    
  0DCA  mov ax, word ptr es:[bx + 0x1a]         
L_0DCE:
  0DCE  pop di                                  
  0DCF  pop si                                  
  0DD0  leave                                   
  0DD1  dec bp                                  
  0DD2  retf                                    

;--- rtl_init_eh_context (seg25:0DD3) ------------------------------
  0DD3  push si                                 
  0DD4  push di                                 
  0DD5  mov word ptr [0x8c32], ss               
  0DD9  mov ax, ss                              
  0DDB  mov dx, ds                              
  0DDD  cmp ax, dx                              
  0DDF  je 0xdff                                
  0DE1  mov ax, word ptr [0x9866]               
  0DE4  or ax, word ptr [0x9868]                
  0DE8  jne 0xdf6                               
  0DEA  lcall 0, 0xffff                         ; rtl_alloc_instance_table
  0DEF  mov word ptr [0x9868], dx               
  0DF3  mov word ptr [0x9866], ax               
L_0DF6:
  0DF6  push ss                                 
  0DF7  lcall 0, 0xffff                         ; rtl_get_eh_context
  0DFC  pop cx                                  
  0DFD  jmp 0xe04                               
L_0DFF:
  0DFF  lcall 0, 0xffff                         ; rtl_init_stack_eh_frame
L_0E04:
  0E04  mov word ptr [0x8c36], dx               
  0E08  mov word ptr [0x8c34], ax               
  0E0B  push ss                                 
  0E0C  lcall 0, 0xffff                         ; rtl_get_eh_context
  0E11  pop cx                                  
  0E12  mov bx, ax                              
  0E14  mov es, dx                              
  0E16  les bx, ptr es:[bx + 8]                 
  0E1A  mov dx, word ptr es:[bx + 2]            
  0E1E  mov ax, word ptr es:[bx]                
  0E21  add ax, 0xa8                            
  0E24  push dx                                 
  0E25  push ax                                 
  0E26  push ss                                 
  0E27  lcall 0, 0xffff                         ; rtl_get_eh_context
  0E2C  pop cx                                  
  0E2D  mov bx, ax                              
  0E2F  mov es, dx                              
  0E31  les bx, ptr es:[bx + 8]                 
  0E35  les bx, ptr es:[bx]                     
  0E38  pop ax                                  
  0E39  pop dx                                  
  0E3A  mov word ptr es:[bx + 0x22], dx         
  0E3E  mov word ptr es:[bx + 0x20], ax         
  0E42  mov ax, ds                              
  0E44  mov word ptr [0x8b04], ax               
  0E47  mov word ptr [0x8b02], ax               
  0E4A  pop di                                  
  0E4B  pop si                                  
  0E4C  retf                                    
