; ================ SEGMENT 3 (CODE) len=0x1CE1 file=0x5A00 ================

;--- FillImageRect (seg3:0000) ------------------------------
  0000  mov ax, ss                              
  0002  nop                                     
  0003  inc bp                                  
  0004  push bp                                 
  0005  mov bp, sp                              
  0007  push ds                                 
  0008  mov ds, ax                              
  000A  sub sp, 4                               
  000D  push si                                 
  000E  push di                                 
  000F  push 0                                  
  0011  push ds                                 
  0012  push 0x93d0                             
  0015  push word ptr [0x97d6]                  
  0019  lcall 0, 0xffff                         ; SetDibColorTable
  001E  add sp, 8                               
  0021  push word ptr [0x8f8e]                  
  0025  push word ptr [0x8f8c]                  
  0029  lcall 0, 0xffff                         ; GetSurfaceDC
  002E  add sp, 4                               
  0031  push ax                                 
  0032  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  0037  mov word ptr [bp - 4], ax               
  003A  push 0xff                               
  003D  push 0                                  
  003F  lcall 0, 0xffff                         ; GDI.CreateSolidBrush
  0044  mov word ptr [bp - 6], ax               
  0047  push word ptr [bp - 4]                  
  004A  les bx, ptr [bp + 6]                    
  004D  push word ptr es:[bx + 8]               
  0051  lcall 0, 0xffff                         ; GDI.SelectObject
  0056  push word ptr [bp - 4]                  
  0059  mov ax, word ptr [bp + 0xa]             
  005C  add ax, 4                               
  005F  push word ptr [bp + 0xc]                
  0062  push ax                                 
  0063  push word ptr [bp - 6]                  
  0066  lcall 0, 0xffff                         ; USER.FillRect
  006B  push word ptr [bp - 6]                  
  006E  lcall 0, 0xffff                         ; GDI.DeleteObject
  0073  push word ptr [bp - 4]                  
  0076  lcall 0, 0xffff                         ; GDI.DeleteDC
  007B  push word ptr [bp - 4]                  
  007E  push word ptr [0x8f8e]                  
  0082  push word ptr [0x8f8c]                  
  0086  lcall 0, 0xffff                         ; ReleaseSurfaceDC
  008B  add sp, 6                               
  008E  push 1                                  
  0090  push 0                                  
  0092  push 0                                  
  0094  push word ptr [0x97d6]                  
  0098  lcall 0, 0xffff                         ; SetDibColorTable
  009D  add sp, 8                               
  00A0  pop di                                  
  00A1  pop si                                  
  00A2  pop cx                                  
  00A3  pop cx                                  
  00A4  pop ds                                  
  00A5  pop bp                                  
  00A6  dec bp                                  
  00A7  retf                                    

;--- DrawMasked (seg3:00A8) ------------------------------
  00A8  mov ax, ss                              
  00AA  nop                                     
  00AB  inc bp                                  
  00AC  push bp                                 
  00AD  mov bp, sp                              
  00AF  push ds                                 
  00B0  mov ds, ax                              
  00B2  sub sp, 4                               
  00B5  push si                                 
  00B6  push di                                 
  00B7  push word ptr [bp + 8]                  
  00BA  push word ptr [bp + 6]                  
  00BD  nop                                     
  00BE  push cs                                 
  00BF  call 0xad4                              
  00C2  add sp, 4                               
  00C5  mov word ptr [bp - 4], dx               
  00C8  mov word ptr [bp - 6], ax               
  00CB  push word ptr [bp + 0x10]               
  00CE  push word ptr [bp + 0xe]                
  00D1  push word ptr [bp + 0x14]               
  00D4  push word ptr [bp + 0x12]               
  00D7  push word ptr [bp + 0x10]               
  00DA  push word ptr [bp + 0xe]                
  00DD  push dx                                 
  00DE  push ax                                 
  00DF  push word ptr [bp + 0xc]                
  00E2  push word ptr [bp + 0xa]                
  00E5  push word ptr [bp + 8]                  
  00E8  push word ptr [bp + 6]                  
  00EB  nop                                     
  00EC  push cs                                 
  00ED  call 0x111                              
  00F0  add sp, 0x18                            
  00F3  mov ax, word ptr [bp - 6]               
  00F6  or ax, word ptr [bp - 4]                
  00F9  je 0x109                                
  00FB  push word ptr [bp - 4]                  
  00FE  push word ptr [bp - 6]                  
  0101  lcall 0, 0xffff                         ; operator_delete_far
  0106  add sp, 4                               
L_0109:
  0109  pop di                                  
  010A  pop si                                  
  010B  pop cx                                  
  010C  pop cx                                  
  010D  pop ds                                  
  010E  pop bp                                  
  010F  dec bp                                  
  0110  retf                                    

;--- BlitMasked (seg3:0111) ------------------------------
  0111  mov ax, ss                              
  0113  nop                                     
  0114  inc bp                                  
  0115  push bp                                 
  0116  mov bp, sp                              
  0118  push ds                                 
  0119  mov ds, ax                              
  011B  sub sp, 0x1a                            
  011E  push si                                 
  011F  push di                                 
  0120  mov dx, word ptr [bp + 0x14]            
  0123  mov ax, word ptr [bp + 0x12]            
  0126  add ax, 4                               
  0129  mov word ptr [bp - 0xc], dx             
  012C  mov word ptr [bp - 0xe], ax             
  012F  mov dx, word ptr [bp + 0x18]            
  0132  mov ax, word ptr [bp + 0x16]            
  0135  add ax, 4                               
  0138  mov word ptr [bp - 0x10], dx            
  013B  mov word ptr [bp - 0x12], ax            
  013E  mov dx, word ptr [bp + 0x1c]            
  0141  mov ax, word ptr [bp + 0x1a]            
  0144  add ax, 4                               
  0147  mov word ptr [bp - 0x14], dx            
  014A  mov word ptr [bp - 0x16], ax            
  014D  les bx, ptr [bp - 0xe]                  
  0150  mov ax, word ptr es:[bx + 4]            
  0154  sub ax, word ptr es:[bx]                
  0157  mov word ptr [bp - 0x18], ax            
  015A  mov ax, word ptr es:[bx + 6]            
  015E  sub ax, word ptr es:[bx + 2]            
  0162  mov word ptr [bp - 0x1a], ax            
  0165  push 0                                  
  0167  push ds                                 
  0168  push 0x93d0                             
  016B  push word ptr [0x97d6]                  
  016F  lcall 0, 0xffff                         ; SetDibColorTable
  0174  add sp, 8                               
  0177  push word ptr [0x8f8e]                  
  017B  push word ptr [0x8f8c]                  
  017F  lcall 0, 0xffff                         ; GetSurfaceDC
  0184  add sp, 4                               
  0187  mov word ptr [bp - 0xa], ax             
  018A  push ax                                 
  018B  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  0190  mov word ptr [bp - 4], ax               
  0193  push word ptr [bp - 0xa]                
  0196  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  019B  mov word ptr [bp - 6], ax               
  019E  push word ptr [bp - 0xa]                
  01A1  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  01A6  mov word ptr [bp - 8], ax               
  01A9  push word ptr [bp - 4]                  
  01AC  les bx, ptr [bp + 6]                    
  01AF  push word ptr es:[bx + 8]               
  01B3  lcall 0, 0xffff                         ; GDI.SelectObject
  01B8  mov word ptr [bp - 0x1c], ax            
  01BB  push word ptr [bp - 6]                  
  01BE  les bx, ptr [bp + 0xa]                  
  01C1  push word ptr es:[bx + 8]               
  01C5  lcall 0, 0xffff                         ; GDI.SelectObject
  01CA  push word ptr [bp - 8]                  
  01CD  les bx, ptr [bp + 0xe]                  
  01D0  push word ptr es:[bx + 8]               
  01D4  lcall 0, 0xffff                         ; GDI.SelectObject
  01D9  push word ptr [bp - 6]                  
  01DC  push 0xff                               
  01DF  push -1                                 
  01E1  lcall 0, 0xffff                         ; GDI.SetTextColor
  01E6  push word ptr [bp - 6]                  
  01E9  push 0                                  
  01EB  push 0                                  
  01ED  lcall 0, 0xffff                         ; GDI.SetBkColor
  01F2  push word ptr [bp - 6]                  
  01F5  les bx, ptr [bp - 0x12]                 
  01F8  push word ptr es:[bx]                   
  01FB  push word ptr es:[bx + 2]               
  01FF  push word ptr [bp - 0x18]               
  0202  push word ptr [bp - 0x1a]               
  0205  push word ptr [bp - 4]                  
  0208  les bx, ptr [bp - 0xe]                  
  020B  push word ptr es:[bx]                   
  020E  push word ptr es:[bx + 2]               
  0212  push 0x66                               ; "4 Borland Intl."
  0214  push 0x46                               
  0216  lcall 0, 0xffff                         ; GDI.BitBlt
  021B  push word ptr [bp - 6]                  
  021E  les bx, ptr [bp - 0x12]                 
  0221  push word ptr es:[bx]                   
  0224  push word ptr es:[bx + 2]               
  0228  push word ptr [bp - 0x18]               
  022B  push word ptr [bp - 0x1a]               
  022E  push word ptr [bp - 8]                  
  0231  les bx, ptr [bp - 0x16]                 
  0234  push word ptr es:[bx]                   
  0237  push word ptr es:[bx + 2]               
  023B  push 0x88                               
  023E  push 0xc6                               
  0241  lcall 0, 0xffff                         ; GDI.BitBlt
  0246  push word ptr [bp - 6]                  
  0249  les bx, ptr [bp - 0x12]                 
  024C  push word ptr es:[bx]                   
  024F  push word ptr es:[bx + 2]               
  0253  push word ptr [bp - 0x18]               
  0256  push word ptr [bp - 0x1a]               
  0259  push word ptr [bp - 4]                  
  025C  les bx, ptr [bp - 0xe]                  
  025F  push word ptr es:[bx]                   
  0262  push word ptr es:[bx + 2]               
  0266  push 0x66                               ; "4 Borland Intl."
  0268  push 0x46                               
  026A  lcall 0, 0xffff                         ; GDI.BitBlt
  026F  push 1                                  
  0271  push 0                                  
  0273  push 0                                  
  0275  push word ptr [0x97d6]                  
  0279  lcall 0, 0xffff                         ; SetDibColorTable
  027E  add sp, 8                               
  0281  push word ptr [bp - 4]                  
  0284  push word ptr [bp - 0x1c]               
  0287  lcall 0, 0xffff                         ; GDI.SelectObject
  028C  push word ptr [bp - 6]                  
  028F  push word ptr [bp - 0x1c]               
  0292  lcall 0, 0xffff                         ; GDI.SelectObject
  0297  push word ptr [bp - 8]                  
  029A  push word ptr [bp - 0x1c]               
  029D  lcall 0, 0xffff                         ; GDI.SelectObject
  02A2  push word ptr [bp - 4]                  
  02A5  lcall 0, 0xffff                         ; GDI.DeleteDC
  02AA  push word ptr [bp - 6]                  
  02AD  lcall 0, 0xffff                         ; GDI.DeleteDC
  02B2  push word ptr [bp - 8]                  
  02B5  lcall 0, 0xffff                         ; GDI.DeleteDC
  02BA  push word ptr [bp - 0xa]                
  02BD  push word ptr [0x8f8e]                  
  02C1  push word ptr [0x8f8c]                  
  02C5  lcall 0, 0xffff                         ; ReleaseSurfaceDC
  02CA  add sp, 6                               
  02CD  pop di                                  
  02CE  pop si                                  
  02CF  lea sp, [bp - 2]                        
  02D2  pop ds                                  
  02D3  pop bp                                  
  02D4  dec bp                                  
  02D5  retf                                    

;--- cImage::Init (seg3:02D6) ------------------------------
  02D6  mov ax, ss                              
  02D8  nop                                     
  02D9  inc bp                                  
  02DA  push bp                                 
  02DB  mov bp, sp                              
  02DD  push ds                                 
  02DE  mov ds, ax                              
  02E0  push si                                 
  02E1  push di                                 
  02E2  push word ptr [bp + 8]                  
  02E5  push word ptr [bp + 6]                  
  02E8  lcall 0, 0xffff                         ; cObject::vf0_nop
  02ED  add sp, 4                               
  02F0  les bx, ptr [bp + 6]                    
  02F3  mov word ptr es:[bx + 8], 0             
  02F9  mov word ptr es:[bx + 0xb], 0           
  02FF  mov word ptr es:[bx + 0xd], 0           
  0305  mov byte ptr es:[bx + 0xa], 0           
  030A  xor ax, ax                              
  030C  mov word ptr es:[bx + 0x11], ax         
  0310  mov word ptr es:[bx + 0xf], ax          
  0314  mov word ptr es:[bx + 0x13], 0          
  031A  pop di                                  
  031B  pop si                                  
  031C  pop ds                                  
  031D  pop bp                                  
  031E  dec bp                                  
  031F  retf                                    

;--- sub_3_0320 (seg3:0320) ------------------------------
  0320  db 0xff                                 
  0321  inc word ptr [bx + si]                  
  0323  add byte ptr [bx - 0x5e0], al           
  0327  inc word ptr [bx + si]                  
  0329  add byte ptr [bx + si], al              
  032B  add byte ptr [bx + si], al              
  032D  add byte ptr [bx + si], al              
  032F  add byte ptr [bx + si], al              
  0331  add ah, bl                              
  0333  inc word ptr [bx + si]                  
  0335  add byte ptr [di], al                   
  0337  add byte ptr [bx + si], al              
  0339  add bh, bh                              
  033B  inc word ptr [0x500]                    
  033F  add byte ptr [bx + si], al              
  0341  add bh, bh                              ; seg3:0320
  0343  dec word ptr [si - 0x6f30]              
  0347  inc bp                                  
  0348  push bp                                 
  0349  mov bp, sp                              
  034B  push ds                                 
  034C  mov ds, ax                              
  034E  sub sp, 0x22                            
  0351  push si                                 
  0352  push di                                 
  0353  mov ax, 0xffff                          ; SEG FillImageRect
  0356  mov bx, 0xffff                          ; seg3:032E
  0359  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  035E  push 0xc                                
  0360  lcall 0, 0xffff                         ; operator_new
  0365  pop cx                                  
  0366  mov word ptr [bp - 4], dx               
  0369  mov word ptr [bp - 6], ax               
  036C  or ax, dx                               
  036E  je 0x3ad                                
  0370  mov word ptr [bp - 0x18], 0xe           
  0375  les bx, ptr [bp - 6]                    
  0378  mov word ptr es:[bx + 2], 0x82c9        
  037E  add word ptr ss:[0x10], 1               
  0384  adc word ptr ss:[0x12], 0               
  038A  mov word ptr es:[bx + 2], 0x8308        
  0390  add word ptr ss:[0x10], 1               
  0396  adc word ptr ss:[0x12], 0               
  039C  sub word ptr ss:[0x10], 2               
  03A2  sbb word ptr ss:[0x12], 0               
  03A8  mov word ptr [bp - 0x18], 6             
L_03AD:
  03AD  mov dx, word ptr [bp - 4]               
  03B0  mov ax, word ptr [bp - 6]               
  03B3  push dx                                 
  03B4  push ax                                 
  03B5  lcall 0, 0xffff                         ; ConstructObject
  03BA  add sp, 4                               
  03BD  les bx, ptr [bp + 6]                    
  03C0  mov word ptr es:[bx + 6], dx            
  03C4  mov word ptr es:[bx + 4], ax            
  03C8  inc word ptr [0x82ea]                   
  03CC  mov ax, word ptr [bp - 0x24]            
  03CF  mov word ptr ss:[0x14], ax              
  03D3  pop di                                  
  03D4  pop si                                  
  03D5  lea sp, [bp - 2]                        
  03D8  pop ds                                  
  03D9  pop bp                                  
  03DA  dec bp                                  
  03DB  retf                                    

;--- cImage::vf2 (seg3:03DC) ------------------------------
  03DC  mov ax, ss                              
  03DE  nop                                     
  03DF  inc bp                                  
  03E0  push bp                                 
  03E1  mov bp, sp                              
  03E3  push ds                                 
  03E4  mov ds, ax                              
  03E6  push si                                 
  03E7  push di                                 
  03E8  sub word ptr ss:[0x10], 1               
  03EE  sbb word ptr ss:[0x12], 0               
  03F4  mov ax, word ptr [bp + 6]               
  03F7  or ax, word ptr [bp + 8]                
  03FA  je 0x465                                
  03FC  les bx, ptr [bp + 6]                    
  03FF  mov word ptr es:[bx + 2], 0x82f4        
  0405  push word ptr [bp + 8]                  
  0408  push bx                                 
  0409  nop                                     
  040A  push cs                                 
  040B  call 0x6b9                              
  040E  add sp, 4                               
  0411  les bx, ptr [bp + 6]                    
  0414  mov ax, word ptr es:[bx + 4]            
  0418  or ax, word ptr es:[bx + 6]             
  041C  je 0x43d                                
  041E  push word ptr es:[bx + 6]               
  0422  push word ptr es:[bx + 4]               
  0426  lcall 0, 0xffff                         ; operator_delete_far
  042B  add sp, 4                               
  042E  les bx, ptr [bp + 6]                    
  0431  mov word ptr es:[bx + 6], 0             
  0437  mov word ptr es:[bx + 4], 0             
L_043D:
  043D  dec word ptr [0x82ea]                   
  0441  push 0                                  
  0443  push word ptr [bp + 8]                  
  0446  push word ptr [bp + 6]                  
  0449  lcall 0, 0xffff                         ; cObject::~cObject
  044E  add sp, 6                               
  0451  test byte ptr [bp + 0xa], 1             
  0455  je 0x465                                
  0457  push word ptr [bp + 8]                  
  045A  push word ptr [bp + 6]                  
  045D  lcall 0, 0xffff                         ; operator_delete
  0462  add sp, 4                               
L_0465:
  0465  pop di                                  
  0466  pop si                                  
  0467  pop ds                                  
  0468  pop bp                                  
  0469  dec bp                                  
  046A  retf                                    

;--- MakeDIBitmap (seg3:046B) ------------------------------
  046B  mov ax, ss                              
  046D  nop                                     
  046E  inc bp                                  
  046F  push bp                                 
  0470  mov bp, sp                              
  0472  push ds                                 
  0473  mov ds, ax                              
  0475  sub sp, 0x24                            
  0478  push si                                 
  0479  push di                                 
  047A  les bx, ptr [bp + 6]                    
  047D  cmp word ptr es:[bx + 0x13], 0          
  0482  je 0x490                                
  0484  push word ptr [bp + 8]                  
  0487  push bx                                 
  0488  nop                                     
  0489  push cs                                 
  048A  call 0x6b9                              
  048D  add sp, 4                               
L_0490:
  0490  lea ax, [bp + 0xa]                      
  0493  mov dx, ss                              
  0495  mov cx, 8                               
  0498  lcall 0, 0xffff                         ; rtl_push_struct_arg
  049D  les bx, ptr [bp + 6]                    
  04A0  push word ptr es:[bx + 6]               
  04A4  push word ptr es:[bx + 4]               
  04A8  lcall 0, 0xffff                         ; cRect::SetRect
  04AD  add sp, 0xc                             
  04B0  cmp word ptr [bp + 0x12], 0             
  04B4  jne 0x4bb                               
  04B6  mov word ptr [bp + 0x12], 8             
L_04BB:
  04BB  cmp word ptr [bp + 0x12], 8             
  04BF  je 0x4cd                                
  04C1  cmp word ptr [bp + 0x12], 1             
  04C5  je 0x4cd                                
  04C7  cmp word ptr [bp + 0x12], 0             
  04CB  jne 0x4d9                               
L_04CD:
  04CD  les bx, ptr [bp + 6]                    
  04D0  mov al, byte ptr [bp + 0x12]            
  04D3  mov byte ptr es:[bx + 0xa], al          
  04D7  jmp 0x4e1                               
L_04D9:
  04D9  push 1                                  
  04DB  lcall 0, 0xffff                         ; ThrowCode
  04E0  pop cx                                  
L_04E1:
  04E1  les bx, ptr [bp + 6]                    
  04E4  mov ax, word ptr [bp + 0xe]             
  04E7  sub ax, word ptr [bp + 0xa]             
  04EA  mov word ptr es:[bx + 0xf], ax          
  04EE  mov word ptr es:[bx + 0xd], ax          
  04F2  mov ax, word ptr [bp + 0x10]            
  04F5  sub ax, word ptr [bp + 0xc]             
  04F8  mov word ptr es:[bx + 0x11], ax         
  04FC  push ss                                 
  04FD  lea ax, [bp - 0x26]                     
  0500  push ax                                 
  0501  lcall 0, 0xffff                         ; PushErrorFrame
  0506  add sp, 4                               
  0509  push ss                                 
  050A  lea ax, [bp - 0x24]                     
  050D  push ax                                 
  050E  lcall 0, 0xffff                         ; rtl_setjmp
  0513  or ax, ax                               
  0515  je 0x51a                                
  0517  jmp 0x650                               
L_051A:
  051A  les bx, ptr [bp + 6]                    
  051D  cmp byte ptr es:[bx + 0xa], 8           
  0522  jne 0x572                               
  0524  mov dx, word ptr es:[bx + 0xd]          
  0528  and dx, 3                               
  052B  or dx, dx                               
  052D  je 0x53a                                
  052F  mov ax, word ptr es:[bx + 0xd]          
  0533  sub ax, dx                              
  0535  add ax, 4                               
  0538  jmp 0x541                               
L_053A:
  053A  les bx, ptr [bp + 6]                    
  053D  mov ax, word ptr es:[bx + 0xd]          
L_0541:
  0541  les bx, ptr [bp + 6]                    
  0544  mov word ptr es:[bx + 0xb], ax          
  0548  push word ptr es:[bx + 0xb]             
  054C  push word ptr es:[bx + 0x11]            
  0550  push 1                                  
  0552  mov al, byte ptr es:[bx + 0xa]          
  0556  mov ah, 0                               
  0558  push ax                                 
  0559  push 0                                  
  055B  push 0                                  
  055D  lcall 0, 0xffff                         ; GDI.CreateBitmap
  0562  les bx, ptr [bp + 6]                    
  0565  mov word ptr es:[bx + 8], ax            
  0569  mov word ptr es:[bx + 0x13], 3          
  056F  jmp 0x649                               
L_0572:
  0572  les bx, ptr [bp + 6]                    
  0575  cmp byte ptr es:[bx + 0xa], 1           
  057A  je 0x57f                                
  057C  jmp 0x62f                               
L_057F:
  057F  mov ax, word ptr es:[bx + 0xf]          
  0583  mov bx, 8                               
  0586  cdq                                     
  0587  idiv bx                                 
  0589  inc ax                                  
  058A  mov bx, word ptr [bp + 6]               
  058D  mov word ptr es:[bx + 0xd], ax          
  0591  mov word ptr es:[bx + 0xb], ax          
  0595  mov ax, word ptr es:[bx + 0xb]          
  0599  mov bx, 2                               
  059C  cdq                                     
  059D  idiv bx                                 
  059F  or dx, dx                               
  05A1  je 0x5aa                                
  05A3  mov bx, word ptr [bp + 6]               
  05A6  inc word ptr es:[bx + 0xb]              
L_05AA:
  05AA  push 0x42                               
  05AC  les bx, ptr [bp + 6]                    
  05AF  mov ax, word ptr es:[bx + 0xb]          
  05B3  cdq                                     
  05B4  push ax                                 
  05B5  mov ax, word ptr es:[bx + 0x11]         
  05B9  push dx                                 
  05BA  cdq                                     
  05BB  pop cx                                  
  05BC  pop bx                                  
  05BD  lcall 0, 0xffff                         ; rtl_lmul
  05C2  push dx                                 
  05C3  push ax                                 
  05C4  lcall 0, 0xffff                         ; KERNEL.GlobalAlloc
  05C9  mov word ptr [bp - 4], ax               
  05CC  push 0                                  
  05CE  push ax                                 
  05CF  lcall 0, 0xffff                         ; CheckAlloc
  05D4  add sp, 4                               
  05D7  push word ptr [bp - 4]                  
  05DA  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  05DF  mov word ptr [bp - 6], dx               
  05E2  mov word ptr [bp - 8], ax               
  05E5  les bx, ptr [bp + 6]                    
  05E8  push word ptr es:[bx + 0xf]             
  05EC  push word ptr es:[bx + 0x11]            
  05F0  push 1                                  
  05F2  push 1                                  
  05F4  push dx                                 
  05F5  push ax                                 
  05F6  lcall 0, 0xffff                         ; GDI.CreateBitmap
  05FB  les bx, ptr [bp + 6]                    
  05FE  mov word ptr es:[bx + 8], ax            
  0602  push word ptr [bp - 4]                  
  0605  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  060A  push word ptr [bp - 4]                  
  060D  lcall 0, 0xffff                         ; KERNEL.GlobalFree
  0612  les bx, ptr [bp + 6]                    
  0615  cmp word ptr es:[bx + 8], 0             
  061A  jne 0x624                               
  061C  push 1                                  
  061E  lcall 0, 0xffff                         ; ThrowCode
  0623  pop cx                                  
L_0624:
  0624  les bx, ptr [bp + 6]                    
  0627  mov word ptr es:[bx + 0x13], 1          
  062D  jmp 0x649                               
L_062F:
  062F  les bx, ptr [bp + 6]                    
  0632  cmp byte ptr es:[bx + 0xa], 0           
  0637  jne 0x641                               
  0639  mov word ptr es:[bx + 0x13], 2          
  063F  jmp 0x649                               
L_0641:
  0641  push 1                                  
  0643  lcall 0, 0xffff                         ; ThrowCode
  0648  pop cx                                  
L_0649:
  0649  lcall 0, 0xffff                         ; PopErrorFrame
  064E  jmp 0x67d                               
L_0650:
  0650  push word ptr [bp + 8]                  
  0653  push word ptr [bp + 6]                  
  0656  nop                                     
  0657  push cs                                 
  0658  call 0x6b9                              
  065B  add sp, 4                               
  065E  cmp byte ptr [bp - 0x25], 0             
  0662  je 0x67d                                
  0664  lcall 0, 0xffff                         ; PopErrorFrame
  0669  push word ptr [0x9860]                  
  066D  push word ptr [0x985e]                  
  0671  push word ptr [0x985c]                  
  0675  lcall 0, 0xffff                         ; rtl_throw_helper
  067A  add sp, 6                               
L_067D:
  067D  pop di                                  
  067E  pop si                                  
  067F  lea sp, [bp - 2]                        
  0682  pop ds                                  
  0683  pop bp                                  
  0684  dec bp                                  
  0685  retf                                    

;--- cImage::CreateFromRect (seg3:0686) ------------------------------
  0686  mov ax, ss                              
  0688  nop                                     
  0689  inc bp                                  
  068A  push bp                                 
  068B  mov bp, sp                              
  068D  push ds                                 
  068E  mov ds, ax                              
  0690  push si                                 
  0691  push di                                 
  0692  push word ptr [bp + 0xe]                
  0695  mov dx, word ptr [bp + 0xc]             
  0698  mov ax, word ptr [bp + 0xa]             
  069B  add ax, 4                               
  069E  mov cx, 8                               
  06A1  lcall 0, 0xffff                         ; rtl_push_struct_arg
  06A6  push word ptr [bp + 8]                  
  06A9  push word ptr [bp + 6]                  
  06AC  push cs                                 
  06AD  call 0x46b                              
  06B0  add sp, 0xe                             
  06B3  pop di                                  
  06B4  pop si                                  
  06B5  pop ds                                  
  06B6  pop bp                                  
  06B7  dec bp                                  
  06B8  retf                                    

;--- cImage::FreeBitmap (seg3:06B9) ------------------------------
  06B9  mov ax, ss                              
  06BB  nop                                     
  06BC  inc bp                                  
  06BD  push bp                                 
  06BE  mov bp, sp                              
  06C0  push ds                                 
  06C1  mov ds, ax                              
  06C3  sub sp, 2                               
  06C6  push si                                 
  06C7  push di                                 
  06C8  les bx, ptr [bp + 6]                    
  06CB  cmp word ptr es:[bx + 8], 0             
  06D0  je 0x6db                                
  06D2  push word ptr es:[bx + 8]               
  06D6  lcall 0, 0xffff                         ; GDI.DeleteObject
L_06DB:
  06DB  les bx, ptr [bp + 6]                    
  06DE  mov al, byte ptr es:[bx + 0xa]          
  06E2  mov ah, 0                               
  06E4  mov word ptr [bp - 4], ax               
  06E7  push word ptr [bp + 8]                  
  06EA  push bx                                 
  06EB  mov bx, word ptr es:[bx + 2]            
  06EF  lcall [bx]                              
  06F1  add sp, 4                               
  06F4  les bx, ptr [bp + 6]                    
  06F7  mov al, byte ptr [bp - 4]               
  06FA  mov byte ptr es:[bx + 0xa], al          
  06FE  pop di                                  
  06FF  pop si                                  
  0700  pop cx                                  
  0701  pop ds                                  
  0702  pop bp                                  
  0703  dec bp                                  
  0704  retf                                    

;--- sub_3_0705 (seg3:0705) ------------------------------
  0705  db 0xff                                 
  0706  inc word ptr [bx + si]                  
  0708  add byte ptr [si], al                   
  070A  add dl, dh                              
  070C  inc word ptr [bx + si]                  
  070E  add byte ptr [bx + si], al              
  0710  add byte ptr [bx + si], al              
  0712  add byte ptr [bx + si], al              
  0714  add byte ptr [bx + si], al              
  0716  add ah, dl                              
  0718  inc word ptr [bx + si]                  
  071A  add byte ptr [di], al                   
  071C  add byte ptr [bx + si], al              
  071E  add bh, bh                              ; seg3:0705
  0720  dec word ptr [si - 0x6f30]              
  0724  inc bp                                  
  0725  push bp                                 
  0726  mov bp, sp                              
  0728  push ds                                 
  0729  mov ds, ax                              
  072B  sub sp, 0x60                            ; "ht 1994 Borland Intl."
  072E  push si                                 
  072F  push di                                 
  0730  mov ax, 0xffff                          ; SEG FillImageRect
  0733  mov bx, 0xffff                          ; seg3:0713
  0736  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  073B  mov dx, word ptr [bp + 0xc]             
  073E  mov ax, word ptr [bp + 0xa]             
  0741  mov word ptr [bp - 0x30], dx            
  0744  mov word ptr [bp - 0x32], ax            
  0747  mov word ptr [bp - 0x34], 0             
  074C  mov word ptr [bp - 0x36], 0             
  0751  mov word ptr [bp - 0x38], 0             
  0756  mov word ptr [bp - 0x3a], 0             
  075B  mov word ptr [bp - 0x3c], 0             
  0760  mov word ptr [bp - 0x3e], 0             
  0765  mov word ptr [bp - 0x20], 6             
  076A  mov word ptr [bp - 0xc], 0x82c9         
  076F  add word ptr ss:[0x10], 1               
  0775  adc word ptr ss:[0x12], 0               
  077B  mov word ptr [bp - 0xc], 0x8308         
  0780  add word ptr ss:[0x10], 1               
  0786  adc word ptr ss:[0x12], 0               
  078C  push dx                                 
  078D  push ax                                 
  078E  lcall 0, 0xffff                         ; cHandle::Lock
  0793  add sp, 4                               
  0796  mov word ptr [bp - 0x38], dx            
  0799  mov word ptr [bp - 0x3a], ax            
  079C  push dx                                 
  079D  push ax                                 
  079E  lcall 0, 0xffff                         ; CheckAlloc
  07A3  add sp, 4                               
  07A6  mov dx, word ptr [bp - 0x38]            
  07A9  mov ax, word ptr [bp - 0x3a]            
  07AC  mov word ptr [bp - 0x40], dx            
  07AF  mov word ptr [bp - 0x42], ax            
  07B2  xor ax, ax                              
  07B4  add word ptr [bp - 0x3a], 8             
  07B8  adc ax, 0                               
  07BB  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  07BE  shl ax, cl                              
  07C0  add word ptr [bp - 0x38], ax            
  07C3  les bx, ptr [bp + 6]                    
  07C6  cmp word ptr es:[bx + 0x13], 0          
  07CB  je 0x7d8                                
  07CD  push word ptr [bp + 8]                  
  07D0  push bx                                 
  07D1  push cs                                 
  07D2  call 0x6b9                              
  07D5  add sp, 4                               
L_07D8:
  07D8  les bx, ptr [bp - 0x42]                 
  07DB  push word ptr es:[bx + 6]               
  07DF  push word ptr es:[bx + 4]               
  07E3  push 0                                  
  07E5  push 0                                  
  07E7  push ss                                 
  07E8  lea ax, [bp - 0xe]                      
  07EB  push ax                                 
  07EC  lcall 0, 0xffff                         ; cRect::Set
  07F1  add sp, 0xc                             
  07F4  les bx, ptr [bp - 0x42]                 
  07F7  mov al, byte ptr es:[bx + 2]            
  07FB  mov ah, 0                               
  07FD  push ax                                 
  07FE  push ss                                 
  07FF  lea ax, [bp - 0xe]                      
  0802  push ax                                 
  0803  push word ptr [bp + 8]                  
  0806  push word ptr [bp + 6]                  
  0809  push cs                                 
  080A  call 0x686                              
  080D  add sp, 0xa                             
  0810  push ss                                 
  0811  lea ax, [bp - 0x62]                     ; " 1994 Borland Intl."
  0814  push ax                                 
  0815  lcall 0, 0xffff                         ; PushErrorFrame
  081A  add sp, 4                               
  081D  push ss                                 
  081E  lea ax, [bp - 0x60]                     ; "ht 1994 Borland Intl."
  0821  push ax                                 
  0822  lcall 0, 0xffff                         ; rtl_setjmp
  0827  or ax, ax                               
  0829  je 0x82e                                
  082B  jmp 0xa5e                               
L_082E:
  082E  les bx, ptr [bp + 6]                    
  0831  cmp byte ptr es:[bx + 0xa], 8           
  0836  je 0x83b                                
  0838  jmp 0x969                               
L_083B:
  083B  mov dx, word ptr es:[bx + 0xd]          
  083F  and dx, 3                               
  0842  or dx, dx                               
  0844  je 0x851                                
  0846  mov ax, word ptr es:[bx + 0xd]          
  084A  sub ax, dx                              
  084C  add ax, 4                               
  084F  jmp 0x858                               
L_0851:
  0851  les bx, ptr [bp + 6]                    
  0854  mov ax, word ptr es:[bx + 0xd]          
L_0858:
  0858  les bx, ptr [bp + 6]                    
  085B  mov word ptr es:[bx + 0xb], ax          
  085F  push 0x42                               
  0861  mov ax, word ptr es:[bx + 0xb]          
  0865  cdq                                     
  0866  push ax                                 
  0867  mov ax, word ptr es:[bx + 0x11]         
  086B  push dx                                 
  086C  cdq                                     
  086D  pop cx                                  
  086E  pop bx                                  
  086F  lcall 0, 0xffff                         ; rtl_lmul
  0874  push dx                                 
  0875  push ax                                 
  0876  lcall 0, 0xffff                         ; KERNEL.GlobalAlloc
  087B  mov word ptr [bp - 0x2e], ax            
  087E  push 0                                  
  0880  push ax                                 
  0881  lcall 0, 0xffff                         ; CheckAlloc
  0886  add sp, 4                               
  0889  push word ptr [bp - 0x2e]               
  088C  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  0891  mov word ptr [bp - 0x34], dx            
  0894  mov word ptr [bp - 0x36], ax            
  0897  push dx                                 
  0898  push ax                                 
  0899  lcall 0, 0xffff                         ; CheckAlloc
  089E  add sp, 4                               
  08A1  mov dx, word ptr [bp - 0x34]            
  08A4  mov ax, word ptr [bp - 0x36]            
  08A7  mov word ptr [bp - 0x3c], dx            
  08AA  mov word ptr [bp - 0x3e], ax            
  08AD  mov word ptr [bp - 0x44], 0             
  08B2  jmp 0x8f6                               
L_08B4:
  08B4  mov ax, word ptr [bp - 0x44]            
  08B7  cdq                                     
  08B8  les bx, ptr [bp + 6]                    
  08BB  push ax                                 
  08BC  mov ax, word ptr es:[bx + 0xb]          
  08C0  push dx                                 
  08C1  cdq                                     
  08C2  pop cx                                  
  08C3  pop bx                                  
  08C4  lcall 0, 0xffff                         ; rtl_lmul
  08C9  add ax, word ptr [bp - 0x36]            
  08CC  adc dx, 0                               
  08CF  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  08D2  shl dx, cl                              
  08D4  add dx, word ptr [bp - 0x34]            
  08D7  mov word ptr [bp - 0x3c], dx            
  08DA  mov word ptr [bp - 0x3e], ax            
  08DD  les bx, ptr [bp + 6]                    
  08E0  push word ptr es:[bx + 0xd]             
  08E4  push dx                                 
  08E5  push ax                                 
  08E6  push ss                                 
  08E7  lea ax, [bp - 0x3a]                     
  08EA  push ax                                 
  08EB  lcall 0, 0xffff                         ; RleDecode
  08F0  add sp, 0xa                             
  08F3  inc word ptr [bp - 0x44]                
L_08F6:
  08F6  les bx, ptr [bp + 6]                    
  08F9  mov ax, word ptr es:[bx + 0x11]         
  08FD  dec ax                                  
  08FE  cmp ax, word ptr [bp - 0x44]            
  0901  jge 0x8b4                               
  0903  push word ptr es:[bx + 8]               
  0907  mov ax, word ptr es:[bx + 0xb]          
  090B  cdq                                     
  090C  push ax                                 
  090D  mov ax, word ptr es:[bx + 0x11]         
  0911  push dx                                 
  0912  cdq                                     
  0913  pop cx                                  
  0914  pop bx                                  
  0915  lcall 0, 0xffff                         ; rtl_lmul
  091A  push dx                                 
  091B  push ax                                 
  091C  push word ptr [bp - 0x34]               
  091F  push word ptr [bp - 0x36]               
  0922  lcall 0, 0xffff                         ; GDI.SetBitmapBits
  0927  les bx, ptr [bp + 6]                    
  092A  cmp word ptr es:[bx + 8], 0             
  092F  jne 0x93f                               
  0931  push 0                                  
  0933  push 0                                  
  0935  push 1                                  
  0937  lcall 0, 0xffff                         ; rtl_throw_helper
  093C  add sp, 6                               
L_093F:
  093F  push word ptr [bp - 0x2e]               
  0942  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  0947  push word ptr [bp - 0x2e]               
  094A  lcall 0, 0xffff                         ; KERNEL.GlobalFree
  094F  push word ptr [bp - 0x30]               
  0952  push word ptr [bp - 0x32]               
  0955  lcall 0, 0xffff                         ; cHandle::Unlock
  095A  add sp, 4                               
  095D  les bx, ptr [bp + 6]                    
  0960  mov word ptr es:[bx + 0x13], 3          
  0966  jmp 0xa57                               
L_0969:
  0969  les bx, ptr [bp + 6]                    
  096C  cmp byte ptr es:[bx + 0xa], 1           
  0971  je 0x976                                
  0973  jmp 0xa4f                               
L_0976:
  0976  push 0x42                               
  0978  mov ax, word ptr es:[bx + 0xb]          
  097C  cdq                                     
  097D  push ax                                 
  097E  mov ax, word ptr es:[bx + 0x11]         
  0982  push dx                                 
  0983  cdq                                     
  0984  pop cx                                  
  0985  pop bx                                  
  0986  lcall 0, 0xffff                         ; rtl_lmul
  098B  push dx                                 
  098C  push ax                                 
  098D  lcall 0, 0xffff                         ; KERNEL.GlobalAlloc
  0992  mov word ptr [bp - 0x2e], ax            
  0995  push 0                                  
  0997  push ax                                 
  0998  lcall 0, 0xffff                         ; CheckAlloc
  099D  add sp, 4                               
  09A0  push word ptr [bp - 0x2e]               
  09A3  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  09A8  mov word ptr [bp - 0x34], dx            
  09AB  mov word ptr [bp - 0x36], ax            
  09AE  push dx                                 
  09AF  push ax                                 
  09B0  lcall 0, 0xffff                         ; CheckAlloc
  09B5  add sp, 4                               
  09B8  mov dx, word ptr [bp - 0x34]            
  09BB  mov ax, word ptr [bp - 0x36]            
  09BE  mov word ptr [bp - 0x3c], dx            
  09C1  mov word ptr [bp - 0x3e], ax            
  09C4  mov word ptr [bp - 0x44], 0             
  09C9  jmp 0xa0d                               
L_09CB:
  09CB  mov ax, word ptr [bp - 0x44]            
  09CE  cdq                                     
  09CF  les bx, ptr [bp + 6]                    
  09D2  push ax                                 
  09D3  mov ax, word ptr es:[bx + 0xb]          
  09D7  push dx                                 
  09D8  cdq                                     
  09D9  pop cx                                  
  09DA  pop bx                                  
  09DB  lcall 0, 0xffff                         ; rtl_lmul
  09E0  add ax, word ptr [bp - 0x36]            
  09E3  adc dx, 0                               
  09E6  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  09E9  shl dx, cl                              
  09EB  add dx, word ptr [bp - 0x34]            
  09EE  mov word ptr [bp - 0x3c], dx            
  09F1  mov word ptr [bp - 0x3e], ax            
  09F4  les bx, ptr [bp + 6]                    
  09F7  push word ptr es:[bx + 0xd]             
  09FB  push dx                                 
  09FC  push ax                                 
  09FD  push ss                                 
  09FE  lea ax, [bp - 0x3a]                     
  0A01  push ax                                 
  0A02  lcall 0, 0xffff                         ; RleDecode
  0A07  add sp, 0xa                             
  0A0A  inc word ptr [bp - 0x44]                
L_0A0D:
  0A0D  les bx, ptr [bp + 6]                    
  0A10  mov ax, word ptr es:[bx + 0x11]         
  0A14  dec ax                                  
  0A15  cmp ax, word ptr [bp - 0x44]            
  0A18  jge 0x9cb                               
  0A1A  push word ptr es:[bx + 8]               
  0A1E  mov ax, word ptr es:[bx + 0xb]          
  0A22  imul word ptr es:[bx + 0x11]            
  0A26  cdq                                     
  0A27  push dx                                 
  0A28  push ax                                 
  0A29  push word ptr [bp - 0x34]               
  0A2C  push word ptr [bp - 0x36]               
  0A2F  lcall 0, 0xffff                         ; GDI.SetBitmapBits
  0A34  les bx, ptr [bp + 6]                    
  0A37  mov word ptr es:[bx + 0x13], 1          
  0A3D  push word ptr [bp - 0x2e]               
  0A40  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  0A45  push word ptr [bp - 0x2e]               
  0A48  lcall 0, 0xffff                         ; KERNEL.GlobalFree
  0A4D  jmp 0xa57                               
L_0A4F:
  0A4F  push 1                                  
  0A51  lcall 0, 0xffff                         ; ThrowCode
  0A56  pop cx                                  
L_0A57:
  0A57  lcall 0, 0xffff                         ; PopErrorFrame
  0A5C  jmp 0xa85                               
L_0A5E:
  0A5E  push word ptr [bp - 0x2e]               
  0A61  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  0A66  cmp byte ptr [bp - 0x61], 0             ; "t 1994 Borland Intl."
  0A6A  je 0xa85                                
  0A6C  lcall 0, 0xffff                         ; PopErrorFrame
  0A71  push word ptr [0x9860]                  
  0A75  push word ptr [0x985e]                  
  0A79  push word ptr [0x985c]                  
  0A7D  lcall 0, 0xffff                         ; rtl_throw_helper
  0A82  add sp, 6                               
L_0A85:
  0A85  sub word ptr ss:[0x10], 1               
  0A8B  sbb word ptr ss:[0x12], 0               
  0A91  push 0                                  
  0A93  push ss                                 
  0A94  lea ax, [bp - 0xe]                      
  0A97  push ax                                 
  0A98  lcall 0, 0xffff                         ; cObject::~cObject
  0A9D  add sp, 6                               
  0AA0  mov ax, word ptr [bp - 0x2c]            
  0AA3  mov word ptr ss:[0x14], ax              
  0AA7  pop di                                  
  0AA8  pop si                                  
  0AA9  lea sp, [bp - 2]                        
  0AAC  pop ds                                  
  0AAD  pop bp                                  
  0AAE  dec bp                                  
  0AAF  retf                                    

;--- sub_3_0AB0 (seg3:0AB0) ------------------------------
  0AB0  db 0xff                                 
  0AB1  inc word ptr [bx + si]                  
  0AB3  add byte ptr [bx - 0x5e0], al           
  0AB7  inc word ptr [bx + si]                  
  0AB9  add byte ptr [bx + si], al              
  0ABB  add byte ptr [bx + si], al              
  0ABD  add byte ptr [bx + si], al              
  0ABF  add byte ptr [bx + si], al              
  0AC1  add ah, bl                              
  0AC3  inc word ptr [bx + si]                  
  0AC5  add byte ptr [di], al                   
  0AC7  add byte ptr [bx + si], al              
  0AC9  add bh, bh                              
  0ACB  inc word ptr [0x500]                    
  0ACF  add byte ptr [bx + si], al              
  0AD1  add bh, bh                              ; seg3:0AB0
  0AD3  dec word ptr [si - 0x6f30]              
  0AD7  inc bp                                  
  0AD8  push bp                                 
  0AD9  mov bp, sp                              
  0ADB  push ds                                 
  0ADC  mov ds, ax                              
  0ADE  sub sp, 0x36                            
  0AE1  push si                                 
  0AE2  push di                                 
  0AE3  mov ax, 0xffff                          ; SEG FillImageRect
  0AE6  mov bx, 0xffff                          ; seg3:0ABE
  0AE9  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0AEE  push 0x15                               
  0AF0  lcall 0, 0xffff                         ; operator_new
  0AF5  pop cx                                  
  0AF6  mov word ptr [bp - 4], dx               
  0AF9  mov word ptr [bp - 6], ax               
  0AFC  or ax, dx                               
  0AFE  je 0xb3d                                
  0B00  mov word ptr [bp - 0x18], 0xe           
  0B05  les bx, ptr [bp - 6]                    
  0B08  mov word ptr es:[bx + 2], 0x82c9        
  0B0E  add word ptr ss:[0x10], 1               
  0B14  adc word ptr ss:[0x12], 0               
  0B1A  mov word ptr es:[bx + 2], 0x82f4        
  0B20  add word ptr ss:[0x10], 1               
  0B26  adc word ptr ss:[0x12], 0               
  0B2C  sub word ptr ss:[0x10], 2               
  0B32  sbb word ptr ss:[0x12], 0               
  0B38  mov word ptr [bp - 0x18], 6             
L_0B3D:
  0B3D  mov dx, word ptr [bp - 4]               
  0B40  mov ax, word ptr [bp - 6]               
  0B43  push dx                                 
  0B44  push ax                                 
  0B45  lcall 0, 0xffff                         ; ConstructObject
  0B4A  add sp, 4                               
  0B4D  mov word ptr [bp - 0x26], dx            
  0B50  mov word ptr [bp - 0x28], ax            
  0B53  les bx, ptr [bp + 6]                    
  0B56  mov dx, word ptr es:[bx + 6]            
  0B5A  mov ax, word ptr es:[bx + 4]            
  0B5E  add ax, 4                               
  0B61  mov word ptr [bp - 0x30], dx            
  0B64  mov word ptr [bp - 0x32], ax            
  0B67  les bx, ptr [bp - 0x32]                 
  0B6A  mov ax, word ptr es:[bx + 4]            
  0B6E  sub ax, word ptr es:[bx]                
  0B71  mov word ptr [bp - 0x36], ax            
  0B74  mov ax, word ptr es:[bx + 6]            
  0B78  sub ax, word ptr es:[bx + 2]            
  0B7C  mov word ptr [bp - 0x38], ax            
  0B7F  push 1                                  
  0B81  les bx, ptr [bp + 6]                    
  0B84  push dx                                 
  0B85  push word ptr es:[bx + 4]               
  0B89  push word ptr [bp - 0x26]               
  0B8C  push word ptr [bp - 0x28]               
  0B8F  push cs                                 
  0B90  call 0x686                              
  0B93  add sp, 0xa                             
  0B96  push word ptr [0x8f8e]                  
  0B9A  push word ptr [0x8f8c]                  
  0B9E  lcall 0, 0xffff                         ; GetSurfaceDC
  0BA3  add sp, 4                               
  0BA6  mov word ptr [bp - 0x2a], ax            
  0BA9  push word ptr [0x8f8e]                  
  0BAD  push word ptr [0x8f8c]                  
  0BB1  lcall 0, 0xffff                         ; CheckAlloc
  0BB6  add sp, 4                               
  0BB9  push word ptr [bp - 0x2a]               
  0BBC  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  0BC1  mov word ptr [bp - 0x2c], ax            
  0BC4  push word ptr [bp - 0x2a]               
  0BC7  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  0BCC  mov word ptr [bp - 0x2e], ax            
  0BCF  cmp word ptr [bp - 0x2c], 0             
  0BD3  je 0xbdb                                
  0BD5  cmp word ptr [bp - 0x2e], 0             
  0BD9  jne 0xbe3                               
L_0BDB:
  0BDB  push 1                                  
  0BDD  lcall 0, 0xffff                         ; ThrowCode
  0BE2  pop cx                                  
L_0BE3:
  0BE3  push word ptr [bp - 0x2c]               
  0BE6  les bx, ptr [bp + 6]                    
  0BE9  push word ptr es:[bx + 8]               
  0BED  lcall 0, 0xffff                         ; GDI.SelectObject
  0BF2  mov word ptr [bp - 0x34], ax            
  0BF5  push word ptr [bp - 0x2e]               
  0BF8  les bx, ptr [bp - 0x28]                 
  0BFB  push word ptr es:[bx + 8]               
  0BFF  lcall 0, 0xffff                         ; GDI.SelectObject
  0C04  push word ptr [bp - 0x2c]               
  0C07  push 0x100                              
  0C0A  push 0                                  
  0C0C  lcall 0, 0xffff                         ; GDI.SetBkColor
  0C11  push word ptr [bp - 0x2e]               
  0C14  push 0                                  
  0C16  push 0                                  
  0C18  push word ptr [bp - 0x36]               
  0C1B  push word ptr [bp - 0x38]               
  0C1E  push word ptr [bp - 0x2c]               
  0C21  les bx, ptr [bp - 0x32]                 
  0C24  push word ptr es:[bx]                   
  0C27  push word ptr es:[bx + 2]               
  0C2B  push 0x33                               
  0C2D  push 8                                  
  0C2F  lcall 0, 0xffff                         ; GDI.BitBlt
  0C34  push word ptr [bp - 0x2c]               
  0C37  push word ptr [bp - 0x34]               
  0C3A  lcall 0, 0xffff                         ; GDI.SelectObject
  0C3F  push word ptr [bp - 0x2e]               
  0C42  push word ptr [bp - 0x34]               
  0C45  lcall 0, 0xffff                         ; GDI.SelectObject
  0C4A  push word ptr [bp - 0x2c]               
  0C4D  lcall 0, 0xffff                         ; GDI.DeleteDC
  0C52  push word ptr [bp - 0x2e]               
  0C55  lcall 0, 0xffff                         ; GDI.DeleteDC
  0C5A  push word ptr [bp - 0x2a]               
  0C5D  push word ptr [0x8f8e]                  
  0C61  push word ptr [0x8f8c]                  
  0C65  lcall 0, 0xffff                         ; ReleaseSurfaceDC
  0C6A  add sp, 6                               
  0C6D  mov dx, word ptr [bp - 0x26]            
  0C70  mov ax, word ptr [bp - 0x28]            
  0C73  mov bx, word ptr [bp - 0x24]            
  0C76  mov word ptr ss:[0x14], bx              
  0C7B  pop di                                  
  0C7C  pop si                                  
  0C7D  lea sp, [bp - 2]                        
  0C80  pop ds                                  
  0C81  pop bp                                  
  0C82  dec bp                                  
  0C83  retf                                    

;--- MarkBlitDirtyRgn (seg3:0C84) ------------------------------
  0C84  mov ax, ss                              
  0C86  nop                                     
  0C87  inc bp                                  
  0C88  push bp                                 
  0C89  mov bp, sp                              
  0C8B  push ds                                 
  0C8C  mov ds, ax                              
  0C8E  push si                                 
  0C8F  push di                                 
  0C90  mov ax, word ptr [bp + 0x16]            
  0C93  or ax, word ptr [bp + 0x18]             
  0C96  je 0xcb8                                
  0C98  push word ptr [bp + 0x18]               
  0C9B  push word ptr [bp + 0x16]               
  0C9E  lcall 0, 0xffff                         ; cRgn::IsEmpty
  0CA3  add sp, 4                               
  0CA6  or ax, ax                               
  0CA8  je 0xcae                                
  0CAA  xor ax, ax                              
  0CAC  jmp 0xcb5                               
L_0CAE:
  0CAE  les bx, ptr [bp + 0x16]                 
  0CB1  mov ax, word ptr es:[bx + 4]            
L_0CB5:
  0CB5  push ax                                 
  0CB6  jmp 0xcba                               
L_0CB8:
  0CB8  push 0                                  
L_0CBA:
  0CBA  push word ptr [bp + 0x14]               
  0CBD  push word ptr [bp + 0x12]               
  0CC0  push word ptr [bp + 0x10]               
  0CC3  push word ptr [bp + 0xe]                
  0CC6  push word ptr [bp + 0xc]                
  0CC9  push word ptr [bp + 0xa]                
  0CCC  push word ptr [bp + 8]                  
  0CCF  push word ptr [bp + 6]                  
  0CD2  nop                                     
  0CD3  push cs                                 
  0CD4  call 0xce0                              
  0CD7  add sp, 0x12                            
  0CDA  pop di                                  
  0CDB  pop si                                  
  0CDC  pop ds                                  
  0CDD  pop bp                                  
  0CDE  dec bp                                  
  0CDF  retf                                    

;--- MarkBlitDirty (seg3:0CE0) ------------------------------
  0CE0  mov ax, ss                              
  0CE2  nop                                     
  0CE3  inc bp                                  
  0CE4  push bp                                 
  0CE5  mov bp, sp                              
  0CE7  push ds                                 
  0CE8  mov ds, ax                              
  0CEA  sub sp, 6                               
  0CED  push si                                 
  0CEE  push di                                 
  0CEF  mov ax, word ptr [bp + 0x16]            
  0CF2  or ax, ax                               
  0CF4  je 0xd08                                
  0CF6  les bx, ptr [bp + 6]                    
  0CF9  push word ptr es:[bx + 8]               
  0CFD  push ax                                 
  0CFE  lcall 0, 0xffff                         ; DisplayAddDirtyRect
  0D03  add sp, 4                               
  0D06  jmp 0xd49                               
L_0D08:
  0D08  mov dx, word ptr [bp + 0x14]            
  0D0B  mov ax, word ptr [bp + 0x12]            
  0D0E  add ax, 4                               
  0D11  mov word ptr [bp - 4], dx               
  0D14  mov word ptr [bp - 6], ax               
  0D17  les bx, ptr [bp - 6]                    
  0D1A  push word ptr es:[bx]                   
  0D1D  push word ptr es:[bx + 2]               
  0D21  push word ptr es:[bx + 4]               
  0D25  push word ptr es:[bx + 6]               
  0D29  lcall 0, 0xffff                         ; GDI.CreateRectRgn
  0D2E  mov word ptr [bp - 8], ax               
  0D31  les bx, ptr [bp + 6]                    
  0D34  push word ptr es:[bx + 8]               
  0D38  push ax                                 
  0D39  lcall 0, 0xffff                         ; DisplayAddDirtyRect
  0D3E  add sp, 4                               
  0D41  push word ptr [bp - 8]                  
  0D44  lcall 0, 0xffff                         ; GDI.DeleteObject
L_0D49:
  0D49  pop di                                  
  0D4A  pop si                                  
  0D4B  lea sp, [bp - 2]                        
  0D4E  pop ds                                  
  0D4F  pop bp                                  
  0D50  dec bp                                  
  0D51  retf                                    

;--- BlitClippedRgn (seg3:0D52) ------------------------------
  0D52  mov ax, ss                              
  0D54  nop                                     
  0D55  inc bp                                  
  0D56  push bp                                 
  0D57  mov bp, sp                              
  0D59  push ds                                 
  0D5A  mov ds, ax                              
  0D5C  push si                                 
  0D5D  push di                                 
  0D5E  push word ptr [bp + 0x18]               
  0D61  push word ptr [bp + 0x16]               
  0D64  lcall 0, 0xffff                         ; cRgn::IsEmpty
  0D69  add sp, 4                               
  0D6C  or ax, ax                               
  0D6E  je 0xd74                                
  0D70  xor ax, ax                              
  0D72  jmp 0xd7b                               
L_0D74:
  0D74  les bx, ptr [bp + 0x16]                 
  0D77  mov ax, word ptr es:[bx + 4]            
L_0D7B:
  0D7B  push ax                                 
  0D7C  push word ptr [bp + 0x14]               
  0D7F  push word ptr [bp + 0x12]               
  0D82  push word ptr [bp + 0x10]               
  0D85  push word ptr [bp + 0xe]                
  0D88  push word ptr [bp + 0xc]                
  0D8B  push word ptr [bp + 0xa]                
  0D8E  push word ptr [bp + 8]                  
  0D91  push word ptr [bp + 6]                  
  0D94  nop                                     
  0D95  push cs                                 
  0D96  call 0xda2                              
  0D99  add sp, 0x12                            
  0D9C  pop di                                  
  0D9D  pop si                                  
  0D9E  pop ds                                  
  0D9F  pop bp                                  
  0DA0  dec bp                                  
  0DA1  retf                                    

;--- BlitClipped (seg3:0DA2) ------------------------------
  0DA2  mov ax, ss                              
  0DA4  nop                                     
  0DA5  inc bp                                  
  0DA6  push bp                                 
  0DA7  mov bp, sp                              
  0DA9  push ds                                 
  0DAA  mov ds, ax                              
  0DAC  sub sp, 0x14                            
  0DAF  push si                                 
  0DB0  push di                                 
  0DB1  mov dx, word ptr [bp + 0x10]            
  0DB4  mov ax, word ptr [bp + 0xe]             
  0DB7  add ax, 4                               
  0DBA  mov word ptr [bp - 0xa], dx             
  0DBD  mov word ptr [bp - 0xc], ax             
  0DC0  mov dx, word ptr [bp + 0x14]            
  0DC3  mov ax, word ptr [bp + 0x12]            
  0DC6  add ax, 4                               
  0DC9  mov word ptr [bp - 0xe], dx             
  0DCC  mov word ptr [bp - 0x10], ax            
  0DCF  les bx, ptr [bp - 0xc]                  
  0DD2  mov ax, word ptr es:[bx + 4]            
  0DD6  sub ax, word ptr es:[bx]                
  0DD9  mov word ptr [bp - 0x12], ax            
  0DDC  mov ax, word ptr es:[bx + 6]            
  0DE0  sub ax, word ptr es:[bx + 2]            
  0DE4  mov word ptr [bp - 0x14], ax            
  0DE7  push word ptr [0x8f8e]                  
  0DEB  push word ptr [0x8f8c]                  
  0DEF  lcall 0, 0xffff                         ; GetSurfaceDC
  0DF4  add sp, 4                               
  0DF7  mov word ptr [bp - 4], ax               
  0DFA  push ax                                 
  0DFB  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  0E00  mov word ptr [bp - 6], ax               
  0E03  les bx, ptr [bp + 0xa]                  
  0E06  cmp word ptr es:[bx + 0x13], 2          
  0E0B  jne 0xe19                               
  0E0D  push 0x40                               
  0E0F  lcall 0, 0xffff                         ; USER.MessageBeep
  0E14  mov ax, word ptr [bp - 4]               
  0E17  jmp 0xe21                               
L_0E19:
  0E19  push word ptr [bp - 4]                  
  0E1C  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
L_0E21:
  0E21  mov word ptr [bp - 8], ax               
  0E24  push word ptr [bp - 4]                  
  0E27  push word ptr [0x8f8e]                  
  0E2B  push word ptr [0x8f8c]                  
  0E2F  lcall 0, 0xffff                         ; ReleaseSurfaceDC
  0E34  add sp, 6                               
  0E37  push word ptr [bp - 6]                  
  0E3A  les bx, ptr [bp + 6]                    
  0E3D  push word ptr es:[bx + 8]               
  0E41  lcall 0, 0xffff                         ; GDI.SelectObject
  0E46  mov word ptr [bp - 0x16], ax            
  0E49  push word ptr [bp - 8]                  
  0E4C  les bx, ptr [bp + 0xa]                  
  0E4F  push word ptr es:[bx + 8]               
  0E53  lcall 0, 0xffff                         ; GDI.SelectObject
  0E58  cmp word ptr [bp + 0x16], 0             
  0E5C  je 0xe69                                
  0E5E  push word ptr [bp - 8]                  
  0E61  push word ptr [bp + 0x16]               
  0E64  lcall 0, 0xffff                         ; GDI.SelectClipRgn
L_0E69:
  0E69  push word ptr [bp - 8]                  
  0E6C  les bx, ptr [bp - 0x10]                 
  0E6F  push word ptr es:[bx]                   
  0E72  push word ptr es:[bx + 2]               
  0E76  push word ptr [bp - 0x12]               
  0E79  push word ptr [bp - 0x14]               
  0E7C  push word ptr [bp - 6]                  
  0E7F  les bx, ptr [bp - 0xc]                  
  0E82  push word ptr es:[bx]                   
  0E85  push word ptr es:[bx + 2]               
  0E89  push 0xcc                               
  0E8C  push 0x20                               
  0E8E  lcall 0, 0xffff                         ; GDI.BitBlt
  0E93  cmp word ptr [bp + 0x16], 0             
  0E97  je 0xea3                                
  0E99  push word ptr [bp - 8]                  
  0E9C  push 0                                  
  0E9E  lcall 0, 0xffff                         ; GDI.SelectClipRgn
L_0EA3:
  0EA3  push word ptr [bp - 6]                  
  0EA6  push word ptr [bp - 0x16]               
  0EA9  lcall 0, 0xffff                         ; GDI.SelectObject
  0EAE  push word ptr [bp - 8]                  
  0EB1  push word ptr [bp - 0x16]               
  0EB4  lcall 0, 0xffff                         ; GDI.SelectObject
  0EB9  push word ptr [bp - 6]                  
  0EBC  lcall 0, 0xffff                         ; GDI.DeleteDC
  0EC1  les bx, ptr [bp + 0xa]                  
  0EC4  cmp word ptr es:[bx + 0x13], 2          
  0EC9  je 0xed3                                
  0ECB  push word ptr [bp - 8]                  
  0ECE  lcall 0, 0xffff                         ; GDI.DeleteDC
L_0ED3:
  0ED3  pop di                                  
  0ED4  pop si                                  
  0ED5  lea sp, [bp - 2]                        
  0ED8  pop ds                                  
  0ED9  pop bp                                  
  0EDA  dec bp                                  
  0EDB  retf                                    

;--- CopyImage (seg3:0EDC) ------------------------------
  0EDC  mov ax, ss                              
  0EDE  nop                                     
  0EDF  inc bp                                  
  0EE0  push bp                                 
  0EE1  mov bp, sp                              
  0EE3  push ds                                 
  0EE4  mov ds, ax                              
  0EE6  sub sp, 0x14                            
  0EE9  push si                                 
  0EEA  push di                                 
  0EEB  les bx, ptr [bp + 6]                    
  0EEE  mov dx, word ptr es:[bx + 6]            
  0EF2  mov ax, word ptr es:[bx + 4]            
  0EF6  add ax, 4                               
  0EF9  mov word ptr [bp - 0xc], dx             
  0EFC  mov word ptr [bp - 0xe], ax             
  0EFF  les bx, ptr [bp + 0xa]                  
  0F02  mov dx, word ptr es:[bx + 6]            
  0F06  mov ax, word ptr es:[bx + 4]            
  0F0A  add ax, 4                               
  0F0D  mov word ptr [bp - 0x10], dx            
  0F10  mov word ptr [bp - 0x12], ax            
  0F13  les bx, ptr [bp - 0xe]                  
  0F16  mov ax, word ptr es:[bx + 4]            
  0F1A  sub ax, word ptr es:[bx]                
  0F1D  mov word ptr [bp - 0x14], ax            
  0F20  mov ax, word ptr es:[bx + 6]            
  0F24  sub ax, word ptr es:[bx + 2]            
  0F28  mov word ptr [bp - 0x16], ax            
  0F2B  push word ptr [0x8f8e]                  
  0F2F  push word ptr [0x8f8c]                  
  0F33  lcall 0, 0xffff                         ; GetSurfaceDC
  0F38  add sp, 4                               
  0F3B  mov word ptr [bp - 4], ax               
  0F3E  push ax                                 
  0F3F  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  0F44  mov word ptr [bp - 6], ax               
  0F47  les bx, ptr [bp + 0xa]                  
  0F4A  cmp word ptr es:[bx + 0x13], 2          
  0F4F  jne 0xf5d                               
  0F51  push 0x40                               
  0F53  lcall 0, 0xffff                         ; USER.MessageBeep
  0F58  mov ax, word ptr [bp - 4]               
  0F5B  jmp 0xf65                               
L_0F5D:
  0F5D  push word ptr [bp - 4]                  
  0F60  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
L_0F65:
  0F65  mov word ptr [bp - 8], ax               
  0F68  push word ptr [bp - 6]                  
  0F6B  les bx, ptr [bp + 6]                    
  0F6E  push word ptr es:[bx + 8]               
  0F72  lcall 0, 0xffff                         ; GDI.SelectObject
  0F77  mov word ptr [bp - 0xa], ax             
  0F7A  push word ptr [bp - 8]                  
  0F7D  les bx, ptr [bp + 0xa]                  
  0F80  push word ptr es:[bx + 8]               
  0F84  lcall 0, 0xffff                         ; GDI.SelectObject
  0F89  push word ptr [bp - 8]                  
  0F8C  les bx, ptr [bp - 0x12]                 
  0F8F  push word ptr es:[bx]                   
  0F92  push word ptr es:[bx + 2]               
  0F96  push word ptr [bp - 0x14]               
  0F99  push word ptr [bp - 0x16]               
  0F9C  push word ptr [bp - 6]                  
  0F9F  les bx, ptr [bp - 0xe]                  
  0FA2  push word ptr es:[bx]                   
  0FA5  push word ptr es:[bx + 2]               
  0FA9  push 0xcc                               
  0FAC  push 0x20                               
  0FAE  lcall 0, 0xffff                         ; GDI.BitBlt
  0FB3  push word ptr [bp - 8]                  
  0FB6  push word ptr [bp - 0xa]                
  0FB9  lcall 0, 0xffff                         ; GDI.SelectObject
  0FBE  push word ptr [bp - 6]                  
  0FC1  push word ptr [bp - 0xa]                
  0FC4  lcall 0, 0xffff                         ; GDI.SelectObject
  0FC9  push word ptr [bp - 6]                  
  0FCC  lcall 0, 0xffff                         ; GDI.DeleteDC
  0FD1  les bx, ptr [bp + 0xa]                  
  0FD4  cmp word ptr es:[bx + 0x13], 2          
  0FD9  je 0xfe3                                
  0FDB  push word ptr [bp - 8]                  
  0FDE  lcall 0, 0xffff                         ; GDI.DeleteDC
L_0FE3:
  0FE3  push word ptr [bp - 4]                  
  0FE6  push word ptr [0x8f8e]                  
  0FEA  push word ptr [0x8f8c]                  
  0FEE  lcall 0, 0xffff                         ; ReleaseSurfaceDC
  0FF3  add sp, 6                               
  0FF6  pop di                                  
  0FF7  pop si                                  
  0FF8  lea sp, [bp - 2]                        
  0FFB  pop ds                                  
  0FFC  pop bp                                  
  0FFD  dec bp                                  
  0FFE  retf                                    

;--- BlitBackdrop (seg3:0FFF) ------------------------------
  0FFF  mov ax, ss                              
  1001  nop                                     
  1002  inc bp                                  
  1003  push bp                                 
  1004  mov bp, sp                              
  1006  push ds                                 
  1007  mov ds, ax                              
  1009  sub sp, 0x1e                            
  100C  push si                                 
  100D  push di                                 
  100E  mov dx, word ptr [bp + 0x10]            
  1011  mov ax, word ptr [bp + 0xe]             
  1014  add ax, 4                               
  1017  mov word ptr [bp - 0xa], dx             
  101A  mov word ptr [bp - 0xc], ax             
  101D  mov dx, word ptr [bp + 0x14]            
  1020  mov ax, word ptr [bp + 0x12]            
  1023  add ax, 4                               
  1026  mov word ptr [bp - 0xe], dx             
  1029  mov word ptr [bp - 0x10], ax            
  102C  mov word ptr [bp - 0x1c], 0             
  1031  les bx, ptr [bp - 0xc]                  
  1034  mov ax, word ptr es:[bx + 4]            
  1038  sub ax, word ptr es:[bx]                
  103B  mov word ptr [bp - 0x1e], ax            
  103E  mov ax, word ptr es:[bx + 6]            
  1042  sub ax, word ptr es:[bx + 2]            
  1046  mov word ptr [bp - 0x20], ax            
  1049  push word ptr [0x8f8e]                  
  104D  push word ptr [0x8f8c]                  
  1051  lcall 0, 0xffff                         ; GetSurfaceDC
  1056  add sp, 4                               
  1059  mov word ptr [bp - 4], ax               
  105C  push 0                                  
  105E  push ds                                 
  105F  push 0x93d0                             
  1062  push word ptr [0x97d6]                  
  1066  lcall 0, 0xffff                         ; SetDibColorTable
  106B  add sp, 8                               
  106E  push word ptr [bp - 4]                  
  1071  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
  1076  mov word ptr [bp - 6], ax               
  1079  les bx, ptr [bp + 0xa]                  
  107C  cmp word ptr es:[bx + 0x13], 2          
  1081  jne 0x1088                              
  1083  mov ax, word ptr [bp - 4]               
  1086  jmp 0x1090                              
L_1088:
  1088  push word ptr [bp - 4]                  
  108B  lcall 0, 0xffff                         ; GDI.CreateCompatibleDC
L_1090:
  1090  mov word ptr [bp - 8], ax               
  1093  push word ptr [bp - 8]                  
  1096  les bx, ptr [bp + 6]                    
  1099  push word ptr es:[bx + 8]               
  109D  lcall 0, 0xffff                         ; GDI.SelectObject
  10A2  mov word ptr [bp - 0x12], ax            
  10A5  push word ptr [bp - 6]                  
  10A8  les bx, ptr [bp + 0xa]                  
  10AB  push word ptr es:[bx + 8]               
  10AF  lcall 0, 0xffff                         ; GDI.SelectObject
  10B4  les bx, ptr [bp + 0xa]                  
  10B7  cmp word ptr es:[bx + 0x13], 1          
  10BC  jne 0x10dd                              
  10BE  push word ptr [bp - 6]                  
  10C1  push 4                                  
  10C3  lcall 0, 0xffff                         ; GDI.GetStockObject
  10C8  push ax                                 
  10C9  lcall 0, 0xffff                         ; GDI.SelectObject
  10CE  mov word ptr [bp - 0x14], ax            
  10D1  mov word ptr [bp - 0x18], 0xe2          
  10D6  mov word ptr [bp - 0x1a], 0x746         
  10DB  jmp 0x1139                              
L_10DD:
  10DD  mov word ptr [bp - 0x1c], 1             
  10E2  push word ptr [bp - 6]                  
  10E5  push word ptr [0x8f9e]                  
  10E9  push word ptr [0x8f9c]                  
  10ED  lcall 0, 0xffff                         ; seg5:169E
  10F2  add sp, 4                               
  10F5  push ax                                 
  10F6  push 0                                  
  10F8  lcall 0, 0xffff                         ; USER.SelectPalette
  10FD  mov word ptr [bp - 0x16], ax            
  1100  push word ptr [bp - 6]                  
  1103  push 0xff                               
  1106  push -1                                 
  1108  lcall 0, 0xffff                         ; GDI.SetTextColor
  110D  push word ptr [bp - 6]                  
  1110  push 0                                  
  1112  push 0                                  
  1114  lcall 0, 0xffff                         ; GDI.SetBkColor
  1119  push word ptr [bp - 6]                  
  111C  push 0x100                              
  111F  push 0                                  
  1121  lcall 0, 0xffff                         ; GDI.CreateSolidBrush
  1126  push ax                                 
  1127  lcall 0, 0xffff                         ; GDI.SelectObject
  112C  mov word ptr [bp - 0x14], ax            
  112F  mov word ptr [bp - 0x18], 0xb8          
  1134  mov word ptr [bp - 0x1a], 0x74a         
L_1139:
  1139  push word ptr [bp - 6]                  
  113C  les bx, ptr [bp - 0x10]                 
  113F  push word ptr es:[bx]                   
  1142  push word ptr es:[bx + 2]               
  1146  push word ptr [bp - 0x1e]               
  1149  push word ptr [bp - 0x20]               
  114C  push word ptr [bp - 8]                  
  114F  les bx, ptr [bp - 0xc]                  
  1152  push word ptr es:[bx]                   
  1155  push word ptr es:[bx + 2]               
  1159  push word ptr [bp - 0x18]               
  115C  push word ptr [bp - 0x1a]               
  115F  lcall 0, 0xffff                         ; GDI.BitBlt
  1164  cmp word ptr [bp - 0x1c], 0             
  1168  je 0x1175                               
  116A  push word ptr [bp - 6]                  
  116D  push word ptr [bp - 0x16]               
  1170  lcall 0, 0xffff                         ; GDI.SelectObject
L_1175:
  1175  push word ptr [bp - 6]                  
  1178  push word ptr [bp - 0x12]               
  117B  lcall 0, 0xffff                         ; GDI.SelectObject
  1180  push word ptr [bp - 8]                  
  1183  push word ptr [bp - 0x12]               
  1186  lcall 0, 0xffff                         ; GDI.SelectObject
  118B  push word ptr [bp - 6]                  
  118E  push word ptr [bp - 0x14]               
  1191  lcall 0, 0xffff                         ; GDI.SelectObject
  1196  push ax                                 
  1197  lcall 0, 0xffff                         ; GDI.DeleteObject
  119C  push word ptr [bp - 8]                  
  119F  lcall 0, 0xffff                         ; GDI.DeleteDC
  11A4  les bx, ptr [bp + 0xa]                  
  11A7  cmp word ptr es:[bx + 0x13], 2          
  11AC  je 0x11b6                               
  11AE  push word ptr [bp - 6]                  
  11B1  lcall 0, 0xffff                         ; GDI.DeleteDC
L_11B6:
  11B6  push word ptr [bp - 4]                  
  11B9  push word ptr [0x8f8e]                  
  11BD  push word ptr [0x8f8c]                  
  11C1  lcall 0, 0xffff                         ; ReleaseSurfaceDC
  11C6  add sp, 6                               
  11C9  push 1                                  
  11CB  push 0                                  
  11CD  push 0                                  
  11CF  push word ptr [0x97d6]                  
  11D3  lcall 0, 0xffff                         ; SetDibColorTable
  11D8  add sp, 8                               
  11DB  pop di                                  
  11DC  pop si                                  
  11DD  lea sp, [bp - 2]                        
  11E0  pop ds                                  
  11E1  pop bp                                  
  11E2  dec bp                                  
  11E3  retf                                    

;--- dead_cImage_CaptureRect (seg3:11E4) ------------------------------
  11E4  mov ax, ss                              
  11E6  nop                                     
  11E7  inc bp                                  
  11E8  push bp                                 
  11E9  mov bp, sp                              
  11EB  push ds                                 
  11EC  mov ds, ax                              
  11EE  sub sp, 0x12                            
  11F1  push si                                 
  11F2  push di                                 
  11F3  mov dx, word ptr [bp + 0x10]            
  11F6  mov ax, word ptr [bp + 0xe]             
  11F9  add ax, 4                               
  11FC  mov word ptr [bp - 0xa], dx             
  11FF  mov word ptr [bp - 0xc], ax             
  1202  mov dx, word ptr [bp + 0x14]            
  1205  mov ax, word ptr [bp + 0x12]            
  1208  add ax, 4                               
  120B  mov word ptr [bp - 0xe], dx             
  120E  mov word ptr [bp - 0x10], ax            
  1211  les bx, ptr [bp - 0xc]                  
  1214  mov ax, word ptr es:[bx + 4]            
  1218  sub ax, word ptr es:[bx]                
  121B  mov word ptr [bp - 0x12], ax            
  121E  mov ax, word ptr es:[bx + 6]            
  1222  sub ax, word ptr es:[bx + 2]            
  1226  mov word ptr [bp - 0x14], ax            
  1229  push word ptr [bp + 8]                  
  122C  push word ptr [bp + 6]                  
  122F  push cs                                 
  1230  call 0x6b9                              
  1233  add sp, 4                               
  1236  les bx, ptr [bp + 6]                    
  1239  mov byte ptr es:[bx + 0xa], 8           
  123E  mov word ptr es:[bx + 0x13], 3          
  1244  push word ptr [bp + 0xc]                
  1247  push word ptr [bp + 0xa]                
  124A  lcall 0, 0xffff                         ; GetSurfaceDC
  124F  add sp, 4                               
  1252  mov word ptr [bp - 4], ax               
  1255  mov word ptr [bp - 6], ax               
  1258  push ax                                 
  1259  push word ptr [bp - 0x12]               
  125C  push word ptr [bp - 0x14]               
  125F  lcall 0, 0xffff                         ; GDI.CreateCompatibleBitmap
  1264  les bx, ptr [bp + 6]                    
  1267  mov word ptr es:[bx + 8], ax            
  126B  cmp word ptr es:[bx + 8], 0             
  1270  jne 0x127a                              
  1272  push 1                                  
  1274  lcall 0, 0xffff                         ; ThrowCode
  1279  pop cx                                  
L_127A:
  127A  push word ptr [bp - 6]                  
  127D  les bx, ptr [bp + 6]                    
  1280  push word ptr es:[bx + 8]               
  1284  lcall 0, 0xffff                         ; GDI.SelectObject
  1289  mov word ptr [bp - 8], ax               
  128C  push word ptr [bp - 6]                  
  128F  les bx, ptr [bp - 0x10]                 
  1292  push word ptr es:[bx]                   
  1295  push word ptr es:[bx + 2]               
  1299  push word ptr [bp - 0x12]               
  129C  push word ptr [bp - 0x14]               
  129F  push word ptr [bp - 4]                  
  12A2  les bx, ptr [bp - 0xc]                  
  12A5  push word ptr es:[bx]                   
  12A8  push word ptr es:[bx + 2]               
  12AC  push 0xcc                               
  12AF  push 0x20                               
  12B1  lcall 0, 0xffff                         ; GDI.BitBlt
  12B6  push word ptr [bp - 6]                  
  12B9  push word ptr [bp - 8]                  
  12BC  lcall 0, 0xffff                         ; GDI.SelectObject
  12C1  push word ptr [bp - 4]                  
  12C4  push word ptr [bp + 0xc]                
  12C7  push word ptr [bp + 0xa]                
  12CA  lcall 0, 0xffff                         ; ReleaseSurfaceDC
  12CF  add sp, 6                               
  12D2  pop di                                  
  12D3  pop si                                  
  12D4  lea sp, [bp - 2]                        
  12D7  pop ds                                  
  12D8  pop bp                                  
  12D9  dec bp                                  
  12DA  retf                                    

;--- cImage::Rect (seg3:12DB) ------------------------------
  12DB  mov ax, ss                              
  12DD  nop                                     
  12DE  inc bp                                  
  12DF  push bp                                 
  12E0  mov bp, sp                              
  12E2  push ds                                 
  12E3  mov ds, ax                              
  12E5  push si                                 
  12E6  push di                                 
  12E7  les bx, ptr [bp + 6]                    
  12EA  mov dx, word ptr es:[bx + 6]            
  12EE  mov ax, word ptr es:[bx + 4]            
  12F2  pop di                                  
  12F3  pop si                                  
  12F4  pop ds                                  
  12F5  pop bp                                  
  12F6  dec bp                                  
  12F7  retf                                    

;--- cImage::GetRect (seg3:12F8) ------------------------------
  12F8  mov ax, ss                              
  12FA  nop                                     
  12FB  inc bp                                  
  12FC  push bp                                 
  12FD  mov bp, sp                              
  12FF  push ds                                 
  1300  mov ds, ax                              
  1302  push si                                 
  1303  push di                                 
  1304  push word ptr [bp + 8]                  
  1307  push word ptr [bp + 6]                  
  130A  les bx, ptr [bp + 0xa]                  
  130D  mov ax, word ptr es:[bx + 4]            
  1311  add ax, 4                               
  1314  push word ptr es:[bx + 6]               
  1318  push ax                                 
  1319  mov cx, 8                               
  131C  lcall 0, 0xffff                         ; rtl_memcpy
  1321  mov dx, word ptr [bp + 8]               
  1324  mov ax, word ptr [bp + 6]               
  1327  pop di                                  
  1328  pop si                                  
  1329  pop ds                                  
  132A  pop bp                                  
  132B  dec bp                                  
  132C  retf                                    

;--- cImage::SetRect (seg3:132D) ------------------------------
  132D  mov ax, ss                              
  132F  nop                                     
  1330  inc bp                                  
  1331  push bp                                 
  1332  mov bp, sp                              
  1334  push ds                                 
  1335  mov ds, ax                              
  1337  push si                                 
  1338  push di                                 
  1339  les bx, ptr [bp + 6]                    
  133C  cmp word ptr es:[bx + 0x13], 0          
  1341  jne 0x1369                              
  1343  mov dx, word ptr [bp + 0xc]             
  1346  mov ax, word ptr [bp + 0xa]             
  1349  add ax, 4                               
  134C  mov cx, 8                               
  134F  lcall 0, 0xffff                         ; rtl_push_struct_arg
  1354  les bx, ptr [bp + 6]                    
  1357  push word ptr es:[bx + 6]               
  135B  push word ptr es:[bx + 4]               
  135F  lcall 0, 0xffff                         ; cRect::SetRect
  1364  add sp, 0xc                             
  1367  jmp 0x13b7                              
L_1369:
  1369  push word ptr [bp + 8]                  
  136C  push word ptr [bp + 6]                  
  136F  push cs                                 
  1370  call 0x6b9                              
  1373  add sp, 4                               
  1376  mov dx, word ptr [bp + 0xc]             
  1379  mov ax, word ptr [bp + 0xa]             
  137C  add ax, 4                               
  137F  mov cx, 8                               
  1382  lcall 0, 0xffff                         ; rtl_push_struct_arg
  1387  les bx, ptr [bp + 6]                    
  138A  push word ptr es:[bx + 6]               
  138E  push word ptr es:[bx + 4]               
  1392  lcall 0, 0xffff                         ; cRect::SetRect
  1397  add sp, 0xc                             
  139A  les bx, ptr [bp + 6]                    
  139D  mov al, byte ptr es:[bx + 0xa]          
  13A1  mov ah, 0                               
  13A3  push ax                                 
  13A4  push word ptr es:[bx + 6]               
  13A8  push word ptr es:[bx + 4]               
  13AC  push word ptr [bp + 8]                  
  13AF  push bx                                 
  13B0  push cs                                 
  13B1  call 0x686                              
  13B4  add sp, 0xa                             
L_13B7:
  13B7  pop di                                  
  13B8  pop si                                  
  13B9  pop ds                                  
  13BA  pop bp                                  
  13BB  dec bp                                  
  13BC  retf                                    

;--- sub_3_13BD (seg3:13BD) ------------------------------
  13BD  mov ax, ss                              
  13BF  nop                                     
  13C0  push ds                                 
  13C1  mov ds, ax                              
  13C3  push si                                 
  13C4  push di                                 
  13C5  pop di                                  
  13C6  pop si                                  
  13C7  pop ds                                  
  13C8  retf                                    

;--- sub_3_13C9 (seg3:13C9) ------------------------------
  13C9  add al, 0                               
  13CB  nop                                     
  13CC  and byte ptr [bp + si], cl              
  13CE  add bh, bh                              ; seg3:13DB
  13D0  inc word ptr [bx + si]                  
  13D2  add byte ptr [bp + di + 0x52], ah       ; " C++ - Copyright 1994 Borland Intl."
  13D5  arpl word ptr gs:[si + 0x20], si        
  13D9  sub al, byte ptr [bx + si]              

;--- sub_3_13DB (seg3:13DB) ------------------------------
  13DB  or al, 0                                
  13DD  add ax, word ptr [bx + si]              
  13DF  add byte ptr es:[bp + si], al           
  13E2  add byte ptr [bx], dh                   
  13E5  sub al, 0                               
  13E7  cmp byte ptr [bx + si], al              
  13E9  add byte ptr [bx + si], al              
  13EB  add byte ptr [bx + si], al              
  13ED  add byte ptr [bx + si], al              
  13EF  add byte ptr [bx + si], al              
  13F1  add byte ptr [bx + si], al              
  13F3  add byte ptr [bx + si], al              
  13F5  add al, byte ptr [bx + si]              
  13F7  add al, byte ptr [bx + si]              
  13F9  db 0xff                                 
  13FA  inc word ptr [bx + si]                  
  13FC  add byte ptr [di], al                   
  13FE  add byte ptr [si], bh                   
  1400  add byte ptr [bp + di + 0x52], ah       ; " C++ - Copyright 1994 Borland Intl."
  1403  arpl word ptr gs:[si], si               
  1407  db 0xff                                 
  1408  inc word ptr [bx + si]                  
  140A  add byte ptr [bx + si], al              
  140C  add byte ptr [bp + di], al              
  140E  add byte ptr [bx + si], al              
  1410  add byte ptr [bx + si], al              
  1412  add byte ptr [bx + si], al              
  1414  add byte ptr [bx + si], al              
  1416  add byte ptr [bx + si], al              
  1418  add byte ptr [bx + si], al              
  141A  add byte ptr [si], al                   
  141C  add byte ptr [bx + si + 0xa20], dl      
  1420  add bh, bh                              ; seg3:142E
  1422  inc word ptr [bx + si]                  
  1424  add byte ptr [bp + di + 0x49], ah       
  1427  insw word ptr es:[di], dx               
  1428  popaw                                   
  1429  and byte ptr gs:[edx], ch               
  142D  add byte ptr [di], dl                   
  142F  add byte ptr [bp + di], al              
  1431  add byte ptr [0x200], ah                
  1435  add byte ptr [bx], dh                   
  1438  add byte ptr cs:[bp + si], bh           
  143B  add byte ptr [bx + si], al              
  143D  add byte ptr [bx + si], al              
  143F  add byte ptr [bx + si], al              
  1441  add byte ptr [bx + si], al              
  1443  add byte ptr [bx + si], al              
  1445  add byte ptr [bx + si], al              
  1447  add byte ptr [bp + si], al              
  1449  add byte ptr [bp + si], al              
  144B  add bh, bh                              ; cImage::vf2
  144D  inc word ptr [bx + si]                  
  144F  add byte ptr [di], al                   
  1451  add byte ptr [0x6300], bh               
  1455  dec cx                                  
  1456  insw word ptr es:[di], dx               
  1457  popaw                                   
  1458  add byte ptr gs:[eax], al               
  145C  db 0xff                                 
  145D  inc word ptr [bx + si]                  
  145F  add byte ptr [bx + si], al              
  1461  add byte ptr [bp + di], al              
  1463  add byte ptr [bx + si], al              
  1465  add byte ptr [bx + si], al              
  1467  add byte ptr [bx + si], al              
  1469  add byte ptr [bx + si], al              
  146B  add byte ptr [bx + si], al              
  146D  add byte ptr [bx + si], al              
  146F  add byte ptr [si - 0x6f30], cl          
  1473  inc bp                                  
  1474  push bp                                 
  1475  mov bp, sp                              
  1477  push ds                                 
  1478  mov ds, ax                              
  147A  push si                                 
  147B  push di                                 
  147C  mov ax, word ptr [bp + 6]               
  147F  or ax, word ptr [bp + 8]                
  1482  je 0x14b8                               
  1484  sub word ptr ss:[0x10], 1               
  148A  sbb word ptr ss:[0x12], 0               
  1490  push 0                                  
  1492  push word ptr [bp + 8]                  
  1495  push word ptr [bp + 6]                  
  1498  lcall 0, 0xffff                         ; cObject::~cObject
  149D  add sp, 6                               
  14A0  test byte ptr [bp + 0xa], 1             
  14A4  je 0x14b6                               
  14A6  push word ptr [bp + 8]                  
  14A9  push word ptr [bp + 6]                  
  14AC  lcall 0, 0xffff                         ; operator_delete
  14B1  add sp, 4                               
  14B4  jmp 0x14ba                              
L_14B6:
  14B6  jmp 0x14ba                              
L_14B8:
  14B8  xor ax, ax                              
L_14BA:
  14BA  pop di                                  
  14BB  pop si                                  
  14BC  pop ds                                  
  14BD  pop bp                                  
  14BE  dec bp                                  
  14BF  retf                                    

;--- RedrawSceneNow (seg3:14C0) ------------------------------
  14C0  mov ax, ss                              
  14C2  nop                                     
  14C3  inc bp                                  
  14C4  push bp                                 
  14C5  mov bp, sp                              
  14C7  push ds                                 
  14C8  mov ds, ax                              
  14CA  sub sp, 2                               
  14CD  push si                                 
  14CE  push di                                 
  14CF  lcall 0, 0xffff                         ; USER.GetActiveWindow
  14D4  mov word ptr [bp - 4], ax               
  14D7  push word ptr [0x8fca]                  
  14DB  lcall 0, 0xffff                         ; USER.SetActiveWindow
  14E0  push word ptr [0x8f96]                  
  14E4  push word ptr [0x8f94]                  
  14E8  les bx, ptr [0x8f94]                    
  14EC  mov bx, word ptr es:[bx + 2]            
  14F0  lcall [bx + 0x14]                       
  14F3  add sp, 4                               
  14F6  push word ptr [0x8f96]                  
  14FA  push word ptr [0x8f94]                  
  14FE  les bx, ptr [0x8f94]                    
  1502  mov bx, word ptr es:[bx + 2]            
  1506  lcall [bx + 0x18]                       
  1509  add sp, 4                               
  150C  lcall 0, 0xffff                         ; DisplayFlush
  1511  push word ptr [bp - 4]                  
  1514  lcall 0, 0xffff                         ; USER.SetActiveWindow
  1519  pop di                                  
  151A  pop si                                  
  151B  pop cx                                  
  151C  pop ds                                  
  151D  pop bp                                  
  151E  dec bp                                  
  151F  retf                                    

;--- sub_3_1520 (seg3:1520) ------------------------------
  1520  mov ax, ss                              
  1522  nop                                     
  1523  push ds                                 
  1524  mov ds, ax                              
  1526  push si                                 
  1527  push di                                 
  1528  pop di                                  
  1529  pop si                                  
  152A  pop ds                                  
  152B  retf                                    

;--- PrefsReadMonthCycle (seg3:152C) ------------------------------
  152C  mov ax, ss                              
  152E  nop                                     
  152F  inc bp                                  
  1530  push bp                                 
  1531  mov bp, sp                              
  1533  push ds                                 
  1534  mov ds, ax                              
  1536  sub sp, 4                               
  1539  push si                                 
  153A  push di                                 
  153B  push word ptr [bp + 6]                  
  153E  push 0x193                              
  1541  push 0x400                              
  1544  push 0                                  
  1546  push 0                                  
  1548  push 0                                  
  154A  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  154F  mov dx, ax                              
  1551  mov word ptr [0x8fbc], dx               
  1555  push ax                                 
  1556  lcall 0, 0xffff                         ; SetPaletteAnimatable
  155B  pop cx                                  
  155C  mov word ptr [0x8fae], 0x6c             ; "and Intl."
  1562  jmp 0x15ab                              
L_1564:
  1564  push word ptr [bp + 6]                  
  1567  push word ptr [0x8fae]                  
  156B  push 0x400                              
  156E  push 0                                  
  1570  push 0                                  
  1572  push 0                                  
  1574  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  1579  mov word ptr [bp - 4], dx               
  157C  mov word ptr [bp - 6], ax               
  157F  cmp word ptr [bp - 4], 0                
  1583  jne 0x159a                              
  1585  cmp word ptr [bp - 6], 1                
  1589  jne 0x159a                              
  158B  mov bx, 0x8eb8                          
  158E  add bx, -0x6c                           ; "and Intl."
  1591  add bx, word ptr [0x8fae]               
  1595  mov byte ptr [bx], 0x59                 ; "Copyright 1994 Borland Intl."
  1598  jmp 0x15a7                              
L_159A:
  159A  mov bx, 0x8eb8                          
  159D  add bx, -0x6c                           ; "and Intl."
  15A0  add bx, word ptr [0x8fae]               
  15A4  mov byte ptr [bx], 0x4e                 ; "land C++ - Copyright 1994 Borland Intl."
L_15A7:
  15A7  inc word ptr [0x8fae]                   
L_15AB:
  15AB  cmp word ptr [0x8fae], 0x78             
  15B0  jl 0x1564                               
  15B2  mov cx, 1                               
  15B5  xor dx, dx                              
L_15B7:
  15B7  mov bx, dx                              
  15B9  mov al, byte ptr [bx - 0x7148]          
  15BD  cwde                                    
  15BE  cmp ax, 0x59                            ; "Copyright 1994 Borland Intl."
  15C1  jne 0x15c5                              
  15C3  xor cx, cx                              
L_15C5:
  15C5  inc dx                                  
  15C6  cmp dx, 0xc                             
  15C9  jl 0x15b7                               
  15CB  cmp cx, 1                               
  15CE  jne 0x15df                              
  15D0  push ds                                 
  15D1  pop es                                  
  15D2  mov di, 0x8eb8                          
  15D5  mov si, 0x8314                          ; "YYYYYYYYYYYY"
  15D8  cld                                     
  15D9  mov cx, 6                               
  15DC  rep movsw word ptr es:[di], word ptr [si]
  15DE  movsb byte ptr es:[di], byte ptr [si]   
L_15DF:
  15DF  xor ax, ax                              
  15E1  pop di                                  
  15E2  pop si                                  
  15E3  pop cx                                  
  15E4  pop cx                                  
  15E5  pop ds                                  
  15E6  pop bp                                  
  15E7  dec bp                                  
  15E8  retf                                    

;--- Prefs_MH (seg3:15E9) ------------------------------
  15E9  mov ax, ss                              
  15EB  nop                                     
  15EC  inc bp                                  
  15ED  push bp                                 
  15EE  mov bp, sp                              
  15F0  push ds                                 
  15F1  mov ds, ax                              
  15F3  sub sp, 0x42                            
  15F6  push si                                 
  15F7  push di                                 
  15F8  mov ax, word ptr [bp + 0xc]             
  15FB  cmp ax, 0x110                           
  15FE  je 0x1613                               
  1600  cmp ax, 0x111                           
  1603  jne 0x1608                              
  1605  jmp 0x1958                              
L_1608:
  1608  cmp ax, 0x114                           
  160B  jne 0x1610                              
  160D  jmp 0x1790                              
L_1610:
  1610  jmp 0x1c45                              
L_1613:
  1613  push word ptr [bp + 0xe]                
  1616  lcall 0, 0xffff                         ; USER.SetCapture
  161B  mov dx, word ptr [0x841c]               
  161F  mov ax, word ptr [0x841a]               
  1622  mov word ptr [0x8fa8], dx               
  1626  mov word ptr [0x8fa6], ax               
  1629  mov ax, word ptr [0x8fba]               
  162C  mov word ptr [0x8faa], ax               
  162F  mov ax, word ptr [0x8fbc]               
  1632  mov word ptr [0x8fac], ax               
  1635  push word ptr [bp + 0xe]                
  1638  push 0x193                              
  163B  push 0x401                              
  163E  push ax                                 
  163F  push 0                                  
  1641  push 0                                  
  1643  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  1648  push word ptr [bp + 0xe]                
  164B  push 0x7a                               
  164D  push 0x401                              
  1650  push word ptr [0x76]                    
  1654  push 0                                  
  1656  push 0                                  
  1658  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  165D  mov word ptr [0x8fae], 0x6c             ; "and Intl."
  1663  jmp 0x16a2                              
L_1665:
  1665  mov ax, word ptr [0x8fae]               
  1668  add ax, 0xff94                          
  166B  mov word ptr [bp - 8], ax               
  166E  mov bx, word ptr [bp - 8]               
  1671  mov al, byte ptr [bx - 0x7148]          
  1675  cwde                                    
  1676  cmp ax, 0x59                            ; "Copyright 1994 Borland Intl."
  1679  jne 0x1689                              
  167B  push word ptr [bp + 0xe]                
  167E  push word ptr [0x8fae]                  
  1682  push 0x401                              
  1685  push 1                                  
  1687  jmp 0x1695                              
L_1689:
  1689  push word ptr [bp + 0xe]                
  168C  push word ptr [0x8fae]                  
  1690  push 0x401                              
  1693  push 0                                  
L_1695:
  1695  push 0                                  
  1697  push 0                                  
  1699  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  169E  inc word ptr [0x8fae]                   
L_16A2:
  16A2  cmp word ptr [0x8fae], 0x78             
  16A7  jl 0x1665                               
  16A9  wait                                    ; + OSFIX(5,0)
  16AA  fld dword ptr [0x8322]                  
  16AE  wait                                    ; + OSFIX(5,0)
  16AF  fmul dword ptr [0x841a]                 
  16B3  wait                                    ; + OSFIX(5,0)
  16B4  fadd qword ptr [0x8326]                 
  16B8  lcall 0, 0xffff                         ; rtl_ftol
  16BD  mov word ptr [bp - 0x12], ax            
  16C0  push 0xa                                
  16C2  push ss                                 
  16C3  lea ax, [bp - 0x44]                     
  16C6  push ax                                 
  16C7  push word ptr [bp - 0x12]               
  16CA  lcall 0, 0xffff                         ; BC450RTL.#130
  16CF  add sp, 8                               
  16D2  mov ax, word ptr [bp - 0x12]            
  16D5  add ax, 0x32                            
  16D8  mov word ptr [bp - 0x12], ax            
  16DB  push word ptr [bp + 0xe]                
  16DE  push 0x196                              
  16E1  push ss                                 
  16E2  lea ax, [bp - 0x44]                     
  16E5  push ax                                 
  16E6  lcall 0, 0xffff                         ; USER.SetDlgItemText
  16EB  push word ptr [bp + 0xe]                
  16EE  push 0x195                              
  16F1  lcall 0, 0xffff                         ; USER.GetDlgItem
  16F6  push ax                                 
  16F7  push 2                                  
  16F9  push 0                                  
  16FB  push 0x64                               ; "994 Borland Intl."
  16FD  push 0                                  
  16FF  lcall 0, 0xffff                         ; USER.SetScrollRange
  1704  push word ptr [bp + 0xe]                
  1707  push 0x195                              
  170A  lcall 0, 0xffff                         ; USER.GetDlgItem
  170F  push ax                                 
  1710  push 2                                  
  1712  push word ptr [bp - 0x12]               
  1715  push 1                                  
  1717  lcall 0, 0xffff                         ; USER.SetScrollPos
  171C  push 0xa                                
  171E  push ss                                 
  171F  lea ax, [bp - 0x44]                     
  1722  push ax                                 
  1723  push word ptr [0x8eb2]                  
  1727  lcall 0, 0xffff                         ; BC450RTL.#130
  172C  add sp, 8                               
  172F  push word ptr [bp + 0xe]                
  1732  push 0x146                              
  1735  push ss                                 
  1736  lea ax, [bp - 0x44]                     
  1739  push ax                                 
  173A  lcall 0, 0xffff                         ; USER.SetDlgItemText
  173F  push word ptr [bp + 0xe]                
  1742  push 0x192                              
  1745  lcall 0, 0xffff                         ; USER.GetDlgItem
  174A  push ax                                 
  174B  push 2                                  
  174D  push 0                                  
  174F  push 0x12c                              
  1752  push 0                                  
  1754  lcall 0, 0xffff                         ; USER.SetScrollRange
  1759  push word ptr [bp + 0xe]                
  175C  push 0x192                              
  175F  lcall 0, 0xffff                         ; USER.GetDlgItem
  1764  push ax                                 
  1765  push 2                                  
  1767  push word ptr [0x8eb2]                  
  176B  push 1                                  
  176D  lcall 0, 0xffff                         ; USER.SetScrollPos
  1772  push 0xa                                
  1774  push ss                                 
  1775  lea ax, [bp - 0x44]                     
  1778  push ax                                 
  1779  push word ptr [0x8fc4]                  
  177D  lcall 0, 0xffff                         ; BC450RTL.#130
  1782  add sp, 8                               
  1785  push word ptr [bp + 0xe]                
  1788  push cs                                 
  1789  call 0x1520                             
  178C  pop cx                                  
  178D  jmp 0x1998                              
L_1790:
  1790  mov dx, word ptr [bp + 8]               
  1793  mov word ptr [bp - 0xa], dx             
  1796  push dx                                 
  1797  push 2                                  
  1799  lcall 0, 0xffff                         ; USER.GetScrollPos
  179E  mov word ptr [bp - 0xe], ax             
  17A1  mov word ptr [bp - 0xc], ax             
  17A4  push word ptr [bp - 0xa]                
  17A7  lcall 0, 0xffff                         ; USER.GetDlgCtrlID
  17AC  mov word ptr [bp - 0x10], ax            
  17AF  cmp word ptr [bp - 0x10], 0x195         
  17B4  je 0x17b9                               
  17B6  jmp 0x18ad                              
L_17B9:
  17B9  mov bx, word ptr [bp + 0xa]             
  17BC  cmp bx, 8                               
  17BF  jbe 0x17c4                              
  17C1  jmp 0x1872                              
L_17C4:
  17C4  add bx, bx                              
  17C6  jmp word ptr cs:[bx + 0x1c88]           
  17CB  mov word ptr [bp - 0xe], 0              
  17D0  jmp 0x1872                              
  17D3  dec word ptr [bp - 0xe]                 
  17D6  jmp 0x1872                              
  17D9  inc word ptr [bp - 0xe]                 
  17DC  jmp 0x1872                              
  17DF  mov ax, word ptr [bp - 0xe]             
  17E2  cdq                                     
  17E3  sub ax, dx                              
  17E5  sar ax, 1                               
  17E7  mov dx, word ptr [bp - 0xe]             
  17EA  sub dx, ax                              
  17EC  mov word ptr [bp - 0xe], dx             
  17EF  jmp 0x1872                              
  17F2  mov ax, 0x64                            ; "994 Borland Intl."
  17F5  sub ax, word ptr [bp - 0xe]             
  17F8  cdq                                     
  17F9  sub ax, dx                              
  17FB  sar ax, 1                               
  17FD  add ax, word ptr [bp - 0xe]             
L_1800:
  1800  mov word ptr [bp - 0xe], ax             
  1803  jmp 0x1872                              
  1805  mov word ptr [bp - 0xe], 0x64           ; "994 Borland Intl."
  180A  jmp 0x1872                              
  180C  mov ax, word ptr [bp + 6]               
  180F  jmp 0x1800                              
  1811  push word ptr [bp + 0xe]                
  1814  push 0x195                              
  1817  lcall 0, 0xffff                         ; USER.GetDlgItem
  181C  push ax                                 
  181D  push 2                                  
  181F  lcall 0, 0xffff                         ; USER.GetScrollPos
  1824  mov word ptr [bp - 0x12], ax            
  1827  add ax, 0xffce                          
  182A  mov word ptr [bp - 4], ax               
  182D  wait                                    ; + OSFIX(5,0)
  182E  fild word ptr [bp - 4]                  
  1831  wait                                    ; + OSFIX(5,0)
  1832  fdiv dword ptr [0x8322]                 
  1836  wait                                    ; + OSFIX(5,0)
  1837  fstp dword ptr [bp - 0x16]              
  183A  wait                                    ; + OSFIX(5,0)
  183B  fld dword ptr [bp - 0x16]               
  183E  wait                                    ; + OSFIX(5,0)
  183F  fcomp dword ptr [0x841a]                
  1843  wait                                    ; + OSFIX(5,0)
  1844  fnstsw word ptr [bp - 4]                
  1847  nop                                     ; + OSFIX(6,0)
  1848  wait                                    
  1849  mov ax, word ptr [bp - 4]               
  184C  sahf                                    
  184D  je 0x1872                               
  184F  push word ptr [bp - 0x14]               
  1852  push word ptr [bp - 0x16]               
  1855  lcall 0, 0xffff                         ; SetBrightness
  185A  wait                                    ; + OSFIX(5,0)
  185B  fstp st(0)                              
  185D  add sp, 4                               
  1860  mov word ptr [0x8fbe], 1                
  1866  cmp word ptr [0x8e], 1                  
  186B  jne 0x1872                              
  186D  lcall 0, 0xffff                         ; SavePreferences
L_1872:
  1872  mov ax, word ptr [bp - 0xe]             
  1875  cmp ax, word ptr [bp - 0xc]             
  1878  je 0x1887                               
  187A  push word ptr [bp - 0xa]                
  187D  push 2                                  
  187F  push ax                                 
  1880  push 1                                  
  1882  lcall 0, 0xffff                         ; USER.SetScrollPos
L_1887:
  1887  push 0xa                                
  1889  push ss                                 
  188A  lea ax, [bp - 0x30]                     
  188D  push ax                                 
  188E  mov ax, word ptr [bp - 0xe]             
  1891  add ax, 0xffce                          
  1894  push ax                                 
  1895  lcall 0, 0xffff                         ; BC450RTL.#130
  189A  add sp, 8                               
  189D  push word ptr [bp + 0xe]                
  18A0  push 0x196                              
  18A3  push ss                                 
  18A4  lea ax, [bp - 0x30]                     
  18A7  push ax                                 
  18A8  lcall 0, 0xffff                         ; USER.SetDlgItemText
L_18AD:
  18AD  cmp word ptr [bp - 0x10], 0x192         
  18B2  je 0x18b7                               
  18B4  jmp 0x1c45                              
L_18B7:
  18B7  mov bx, word ptr [bp + 0xa]             
  18BA  cmp bx, 8                               
  18BD  ja 0x1908                               
  18BF  add bx, bx                              
  18C1  jmp word ptr cs:[bx + 0x1c76]           
  18C6  mov word ptr [bp - 0xe], 0              
  18CB  jmp 0x1908                              
  18CD  dec word ptr [bp - 0xe]                 
  18D0  jmp 0x1908                              
  18D2  inc word ptr [bp - 0xe]                 
  18D5  jmp 0x1908                              
  18D7  mov ax, word ptr [bp - 0xe]             
  18DA  cdq                                     
  18DB  sub ax, dx                              
  18DD  sar ax, 1                               
  18DF  mov dx, word ptr [bp - 0xe]             
  18E2  sub dx, ax                              
  18E4  mov word ptr [bp - 0xe], dx             
  18E7  jmp 0x1908                              
  18E9  mov ax, 0x12c                           
  18EC  sub ax, word ptr [bp - 0xe]             
  18EF  cdq                                     
  18F0  sub ax, dx                              
  18F2  sar ax, 1                               
  18F4  add ax, word ptr [bp - 0xe]             
L_18F7:
  18F7  mov word ptr [bp - 0xe], ax             
  18FA  jmp 0x1908                              
  18FC  mov word ptr [bp - 0xe], 0x12c          
  1901  jmp 0x1908                              
  1903  mov ax, word ptr [bp + 6]               
  1906  jmp 0x18f7                              
L_1908:
  1908  mov ax, word ptr [bp - 0xe]             
  190B  cmp ax, word ptr [bp - 0xc]             
  190E  je 0x191d                               
  1910  push word ptr [bp - 0xa]                
  1913  push 2                                  
  1915  push ax                                 
  1916  push 1                                  
  1918  lcall 0, 0xffff                         ; USER.SetScrollPos
L_191D:
  191D  push 0xa                                
  191F  push ss                                 
  1920  lea ax, [bp - 0x30]                     
  1923  push ax                                 
  1924  push word ptr [bp - 0xe]                
  1927  lcall 0, 0xffff                         ; BC450RTL.#130
  192C  add sp, 8                               
  192F  push word ptr [bp + 0xe]                
  1932  push 0x146                              
  1935  push ss                                 
  1936  lea ax, [bp - 0x30]                     
  1939  push ax                                 
  193A  lcall 0, 0xffff                         ; USER.SetDlgItemText
  193F  mov ax, word ptr [bp - 0xe]             
  1942  mov word ptr [0x8eb2], ax               
  1945  cmp word ptr [0x8eb2], 5                
  194A  jl 0x194f                               
  194C  jmp 0x1c45                              
L_194F:
  194F  mov word ptr [0x8eb2], 5                
  1955  jmp 0x1c45                              
L_1958:
  1958  mov ax, word ptr [bp + 0xa]             
  195B  mov word ptr [bp - 6], ax               
  195E  mov cx, 9                               
  1961  mov bx, 0x1c52                          
L_1964:
  1964  mov ax, word ptr cs:[bx]                
  1967  cmp ax, word ptr [bp - 6]               
  196A  je 0x1974                               
  196C  add bx, 2                               
  196F  loop 0x1964                             
  1971  jmp 0x1c45                              
L_1974:
  1974  jmp word ptr cs:[bx + 0x12]             
  1978  push word ptr [0x8f68]                  
  197C  push 0                                  
  197E  push 6                                  
  1980  push word ptr [bp + 0xe]                
  1983  push word ptr [0x8f7a]                  
  1987  push word ptr [0x8f78]                  
  198B  push word ptr [0x8f96]                  
  198F  push word ptr [0x8f94]                  
  1993  lcall 0, 0xffff                         ; BWCC.#3
L_1998:
  1998  mov ax, 1                               
  199B  jmp 0x1c47                              
  199E  mov word ptr [0x8fae], 0x6c             ; "and Intl."
  19A4  jmp 0x19bf                              
L_19A6:
  19A6  push word ptr [bp + 0xe]                
  19A9  push word ptr [0x8fae]                  
  19AD  push 0x401                              
  19B0  push 1                                  
  19B2  push 0                                  
  19B4  push 0                                  
  19B6  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  19BB  inc word ptr [0x8fae]                   
L_19BF:
  19BF  cmp word ptr [0x8fae], 0x78             
  19C4  jl 0x19a6                               
  19C6  jmp 0x1c45                              
  19C9  mov word ptr [0x8fae], 0x6c             ; "and Intl."
  19CF  jmp 0x19ea                              
L_19D1:
  19D1  push word ptr [bp + 0xe]                
  19D4  push word ptr [0x8fae]                  
  19D8  push 0x401                              
  19DB  push 0                                  
  19DD  push 0                                  
  19DF  push 0                                  
  19E1  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  19E6  inc word ptr [0x8fae]                   
L_19EA:
  19EA  cmp word ptr [0x8fae], 0x78             
  19EF  jl 0x19d1                               
  19F1  jmp 0x1c45                              
  19F4  mov ax, word ptr [0x76]                 
  19F7  neg ax                                  
  19F9  sbb ax, ax                              
  19FB  inc ax                                  
  19FC  mov word ptr [0x76], ax                 
  19FF  push word ptr [bp + 0xe]                
  1A02  push word ptr [bp + 0xa]                
  1A05  push 0x401                              
  1A08  push ax                                 
  1A09  push 0                                  
  1A0B  push 0                                  
  1A0D  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  1A12  mov word ptr [0x78], 1                  
  1A18  jmp 0x1c45                              
  1A1B  mov ax, word ptr [0x8fac]               
  1A1E  neg ax                                  
  1A20  sbb ax, ax                              
  1A22  inc ax                                  
  1A23  mov word ptr [0x8fac], ax               
  1A26  push word ptr [bp + 0xe]                
  1A29  push word ptr [bp + 0xa]                
  1A2C  push 0x401                              
  1A2F  push ax                                 
  1A30  push 0                                  
  1A32  push 0                                  
  1A34  lcall 0, 0xffff                         ; USER.SendDlgItemMessage
  1A39  jmp 0x1c45                              
  1A3C  push 0x20                               
  1A3E  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  1A43  add ax, ax                              
  1A45  add ax, word ptr [0x7e32]               
  1A49  mov word ptr [bp - 0x1a], ax            
  1A4C  push 0x21                               
  1A4E  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  1A53  add ax, ax                              
  1A55  add ax, word ptr [0x7e34]               
  1A59  push ax                                 
  1A5A  push 4                                  
  1A5C  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  1A61  pop dx                                  
  1A62  add dx, ax                              
  1A64  push dx                                 
  1A65  push 6                                  
  1A67  lcall 0, 0xffff                         ; USER.GetSystemMetrics
  1A6C  pop dx                                  
  1A6D  sub dx, ax                              
  1A6F  mov word ptr [bp - 0x1c], dx            
  1A72  cmp word ptr [0x8e], 1                  
  1A77  jne 0x1a7c                              
  1A79  jmp 0x1afd                              
L_1A7C:
  1A7C  push word ptr [0x8fca]                  
  1A80  push ss                                 
  1A81  lea ax, [bp - 0x18]                     
  1A84  push ax                                 
  1A85  lcall 0, 0xffff                         ; USER.GetWindowRect
  1A8A  mov ax, word ptr [bp - 0x18]            
  1A8D  add ax, word ptr [bp - 0x1a]            
  1A90  jge 0x1a97                              
  1A92  mov word ptr [bp - 0x18], 0             
L_1A97:
  1A97  mov ax, word ptr [bp - 0x16]            
  1A9A  add ax, word ptr [bp - 0x1c]            
  1A9D  jge 0x1aa4                              
  1A9F  mov word ptr [bp - 0x16], 0             
L_1AA4:
  1AA4  push word ptr [0x8fca]                  
  1AA8  mov ax, word ptr [0x8eb4]               
  1AAB  cdq                                     
  1AAC  sub ax, dx                              
  1AAE  sar ax, 1                               
  1AB0  push ax                                 
  1AB1  mov ax, word ptr [bp - 0x1a]            
  1AB4  cdq                                     
  1AB5  sub ax, dx                              
  1AB7  sar ax, 1                               
  1AB9  pop dx                                  
  1ABA  sub dx, ax                              
  1ABC  push dx                                 
  1ABD  mov ax, word ptr [0x8eb6]               
  1AC0  cdq                                     
  1AC1  sub ax, dx                              
  1AC3  sar ax, 1                               
  1AC5  push ax                                 
  1AC6  mov ax, word ptr [bp - 0x1c]            
  1AC9  cdq                                     
  1ACA  sub ax, dx                              
  1ACC  sar ax, 1                               
  1ACE  pop dx                                  
  1ACF  sub dx, ax                              
  1AD1  push dx                                 
  1AD2  push word ptr [bp - 0x1a]               
  1AD5  push word ptr [bp - 0x1c]               
L_1AD8:
  1AD8  push 1                                  
  1ADA  lcall 0, 0xffff                         ; USER.MoveWindow
  1ADF  push word ptr [0x8f96]                  
  1AE3  push word ptr [0x8f94]                  
  1AE7  les bx, ptr [0x8f94]                    
  1AEB  mov bx, word ptr es:[bx + 2]            
  1AEF  lcall [bx + 0x18]                       
  1AF2  add sp, 4                               
  1AF5  lcall 0, 0xffff                         ; DisplayFlush
  1AFA  jmp 0x1c45                              
L_1AFD:
  1AFD  mov ax, word ptr [bp - 0x1a]            
  1B00  mov word ptr [0x8f64], ax               
  1B03  mov ax, word ptr [bp - 0x1c]            
  1B06  mov word ptr [0x8f66], ax               
  1B09  push word ptr [bp + 0xe]                
  1B0C  push ds                                 
  1B0D  push 0x832e                             ; "Default Screen Size Set"
  1B10  push ds                                 
  1B11  push 0x8346                             
  1B14  push 0x40                               
  1B16  lcall 0, 0xffff                         ; USER.MessageBox
  1B1B  mov ax, word ptr [0x8eb4]               
  1B1E  cdq                                     
  1B1F  sub ax, dx                              
  1B21  sar ax, 1                               
  1B23  push ax                                 
  1B24  mov ax, word ptr [bp - 0x1a]            
  1B27  cdq                                     
  1B28  sub ax, dx                              
  1B2A  sar ax, 1                               
  1B2C  pop dx                                  
  1B2D  sub dx, ax                              
  1B2F  mov word ptr [0x8f60], dx               
  1B33  mov ax, word ptr [0x8eb6]               
  1B36  cdq                                     
  1B37  sub ax, dx                              
  1B39  sar ax, 1                               
  1B3B  push ax                                 
  1B3C  mov ax, word ptr [bp - 0x1c]            
  1B3F  cdq                                     
  1B40  sub ax, dx                              
  1B42  sar ax, 1                               
  1B44  pop dx                                  
  1B45  sub dx, ax                              
  1B47  mov word ptr [0x8f62], dx               
L_1B4B:
  1B4B  lcall 0, 0xffff                         ; SavePreferences
  1B50  jmp 0x1c45                              
  1B53  cmp word ptr [0x8e], 1                  
  1B58  je 0x1b6d                               
  1B5A  push word ptr [0x8fca]                  
  1B5E  push 0                                  
  1B60  push -0x15                              
  1B62  push word ptr [0x8eb4]                  
  1B66  push word ptr [0x8eb6]                  
  1B6A  jmp 0x1ad8                              
L_1B6D:
  1B6D  mov ax, word ptr [0x8eb4]               
  1B70  mov word ptr [0x8f64], ax               
  1B73  mov ax, word ptr [0x8eb6]               
  1B76  mov word ptr [0x8f66], ax               
  1B79  push word ptr [bp + 0xe]                
  1B7C  push ds                                 
  1B7D  push 0x8348                             ; "Full Screen Size Set"
  1B80  push ds                                 
  1B81  push 0x835d                             
  1B84  push 0x40                               
  1B86  lcall 0, 0xffff                         ; USER.MessageBox
  1B8B  mov word ptr [0x8f60], 0                
  1B91  mov word ptr [0x8f62], 0xffeb           
  1B97  jmp 0x1b4b                              
  1B99  mov word ptr [0x7c], 1                  
  1B9F  mov word ptr [0x84], 1                  
  1BA5  lcall 0, 0xffff                         ; ParkCursorOffScreen
  1BAA  mov word ptr [0x8c], 0                  
  1BB0  push word ptr [bp + 0xe]                
  1BB3  push cs                                 
  1BB4  call 0x152c                             
  1BB7  pop cx                                  
  1BB8  mov word ptr [0x8a], 0                  
  1BBE  cmp word ptr [0x8e], 1                  
  1BC3  je 0x1bce                               
  1BC5  push word ptr [0x8fa0]                  
  1BC9  lcall 0, 0xffff                         ; USER.SetCapture
L_1BCE:
  1BCE  cmp word ptr [0x8e], 1                  
  1BD3  je 0x1c3a                               
  1BD5  push cs                                 
  1BD6  call 0x14c0                             
  1BD9  jmp 0x1c3a                              
  1BDB  mov word ptr [bp - 0x12], 0             
  1BE0  cmp word ptr [0x8e], 1                  
  1BE5  je 0x1bf0                               
  1BE7  push word ptr [0x8fa0]                  
  1BEB  lcall 0, 0xffff                         ; USER.SetCapture
L_1BF0:
  1BF0  lcall 0, 0xffff                         ; ParkCursorOffScreen
  1BF5  mov word ptr [0x84], 1                  
  1BFB  wait                                    ; + OSFIX(5,0)
  1BFC  fld dword ptr [0x8fa6]                  
  1C00  wait                                    ; + OSFIX(5,0)
  1C01  fcomp dword ptr [0x841a]                
  1C05  wait                                    ; + OSFIX(5,0)
  1C06  fnstsw word ptr [bp - 4]                
  1C09  nop                                     ; + OSFIX(6,0)
  1C0A  wait                                    
  1C0B  mov ax, word ptr [bp - 4]               
  1C0E  sahf                                    
  1C0F  je 0x1c29                               
  1C11  push word ptr [0x8fa8]                  
  1C15  push word ptr [0x8fa6]                  
  1C19  lcall 0, 0xffff                         ; SetBrightness
  1C1E  wait                                    ; + OSFIX(5,0)
  1C1F  fstp st(0)                              
  1C21  add sp, 4                               
  1C24  mov word ptr [bp - 0x12], 1             
L_1C29:
  1C29  cmp word ptr [0x8e], 1                  
  1C2E  je 0x1c3a                               
  1C30  cmp word ptr [bp - 0x12], 0             
  1C34  je 0x1c3a                               
  1C36  push cs                                 
  1C37  call 0x14c0                             
L_1C3A:
  1C3A  push word ptr [bp + 0xe]                
  1C3D  push word ptr [bp + 0xa]                
  1C40  lcall 0, 0xffff                         ; USER.EndDialog
L_1C45:
  1C45  xor ax, ax                              
L_1C47:
  1C47  pop di                                  
  1C48  pop si                                  
  1C49  lea sp, [bp - 2]                        
  1C4C  pop ds                                  
  1C4D  pop bp                                  
  1C4E  dec bp                                  
  1C4F  retf 0xa                                
  1C52  add word ptr [bx + si], ax              
  1C54  add al, byte ptr [bx + si]              
  1C56  js 0x1c58                               
L_1C58:
  1C58  jns 0x1c5a                              
L_1C5A:
  1C5A  jp 0x1c5c                               
L_1C5C:
  1C5C  xchg bx, ax                             
  1C5D  add word ptr [si - 0x68ff], dx          
  1C61  add word ptr [bx - 0x66fd], cx          
  1C65  sbb bx, bx                              
  1C67  sbb cx, cx                              
  1C69  sbb word ptr [bp + di + 0x1b], dx       
  1C6C  hlt                                     
  1C6D  sbb word ptr [bp + di], bx              
  1C6F  sbb bl, byte ptr [bp + 0x3c19]          
  1C73  sbb bh, byte ptr [bx + si + 0x19]       
  1C76  int 0x18                                
  1C78  rcr byte ptr [bx + si], cl              
  1C7A  xlatb                                   
  1C7B  sbb cl, ch                              
  1C7D  sbb byte ptr [bp + di], al              
  1C7F  sbb word ptr [bp + di], ax              
  1C81  sbb si, ax                              
  1C83  sbb ah, bh                              
  1C85  sbb byte ptr [bx + si], cl              
  1C87  sbb bx, dx                              
  1C89  pop ss                                  
  1C8A  fst dword ptr [bx]                      
  1C8C  fist word ptr [bx]                      
  1C8E  pop ss                                  
  1C90  or al, 0x18                             
  1C92  or al, 0x18                             
  1C94  retf                                    
  1C95  pop ss                                  
  1C96  add ax, 0x1118                          
  1C99  sbb byte ptr [si - 0x6f30], cl          
  1C9D  inc bp                                  
  1C9E  push bp                                 
  1C9F  mov bp, sp                              
  1CA1  push ds                                 
  1CA2  mov ds, ax                              
  1CA4  sub sp, 4                               
  1CA7  push si                                 
  1CA8  push di                                 
  1CA9  push 0xffff                             ; SEG RedrawSceneNow
  1CAC  push 0xffff                             ; Prefs_MH
  1CAF  push word ptr [bp + 6]                  
  1CB2  lcall 0, 0xffff                         ; KERNEL.MakeProcInstance
  1CB7  mov word ptr [bp - 4], dx               
  1CBA  mov word ptr [bp - 6], ax               
  1CBD  push word ptr [bp + 6]                  
  1CC0  push ds                                 
  1CC1  push 0x8360                             ; "DLG_PREFERENCES"
  1CC4  push word ptr [bp + 8]                  
  1CC7  push dx                                 
  1CC8  push ax                                 
  1CC9  lcall 0, 0xffff                         ; BWCC.#2
  1CCE  push word ptr [bp - 4]                  
  1CD1  push word ptr [bp - 6]                  
  1CD4  lcall 0, 0xffff                         ; KERNEL.FreeProcInstance
  1CD9  pop di                                  
  1CDA  pop si                                  
  1CDB  pop cx                                  
  1CDC  pop cx                                  
  1CDD  pop ds                                  
  1CDE  pop bp                                  
  1CDF  dec bp                                  
  1CE0  retf                                    
