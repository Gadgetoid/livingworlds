; ================ SEGMENT 18 (CODE) len=0x1FF1 file=0x24000 ================

;--- cOct::vf0 (seg18:0000) ------------------------------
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
  0035  mov word ptr es:[bx + 0x82], 0          
  003C  mov word ptr es:[bx + 0x80], 0          
  0043  mov word ptr es:[bx + 0x7e], 0          
  0049  mov word ptr es:[bx + 0x7c], 0          
  004F  mov word ptr es:[bx + 0x86], 0          
  0056  mov word ptr es:[bx + 0x84], 0          
  005D  mov word ptr es:[bx + 0x8a], 0          
  0064  mov word ptr es:[bx + 0x88], 0          
  006B  mov word ptr es:[bx + 0x8e], 0          
  0072  mov word ptr es:[bx + 0x8c], 0          
  0079  mov word ptr es:[bx + 0x92], 0          
  0080  mov word ptr es:[bx + 0x90], 0          
  0087  pop di                                  
  0088  pop si                                  
  0089  pop ds                                  
  008A  pop bp                                  
  008B  dec bp                                  
  008C  retf                                    

;--- sub_18_008D (seg18:008D) ------------------------------
  008D  db 0xff                                 
  008E  inc word ptr [bx + si]                  
  0090  add byte ptr [bx - 0x5e0], al           
  0094  inc word ptr [bx + si]                  
  0096  add byte ptr [bx + si], al              
  0098  add byte ptr [bx + si], al              
  009A  add bh, bh                              ; seg6:12AA
  009C  inc word ptr [bx + si]                  
  009E  add byte ptr [bx - 0x9e0], al           
  00A2  inc word ptr [bx + si]                  
  00A4  add byte ptr [bx + si], al              
  00A6  add byte ptr [bx + si], al              
  00A8  add byte ptr [bx + si], al              
  00AA  add byte ptr [bx + si], al              
  00AC  add al, bl                              
  00AE  inc word ptr [bx + si]                  
  00B0  add byte ptr [di], al                   
  00B2  add byte ptr [bx + si], al              
  00B4  add bh, bh                              
  00B6  inc word ptr [0x500]                    
  00BA  add byte ptr [bx + si], al              
  00BC  add bh, bh                              ; seg18:008D
  00BE  inc word ptr [bx + si]                  
  00C0  add byte ptr [di], al                   
  00C2  add byte ptr [bx + si], al              
  00C4  add bh, bh                              
  00C6  call word ptr [0x500]                   
  00CA  add byte ptr [bx + si], al              
  00CC  add bh, bh                              ; seg18:009B
  00CE  dec word ptr [si - 0x6f30]              
  00D2  inc bp                                  
  00D3  push bp                                 
  00D4  mov bp, sp                              
  00D6  push ds                                 
  00D7  mov ds, ax                              
  00D9  sub sp, 0x26                            
  00DC  push si                                 
  00DD  push di                                 
  00DE  mov ax, 0xffff                          ; SEG cOct::vf0
  00E1  mov bx, 0xffff                          ; seg18:00A9
  00E4  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  00E9  push word ptr [bp + 8]                  
  00EC  push word ptr [bp + 6]                  
  00EF  lcall 0, 0xffff                         ; cMonth::CreateMembers
  00F4  add sp, 4                               
  00F7  les bx, ptr [bp + 6]                    
  00FA  mov word ptr es:[bx + 0xe], 0x2710      
  0100  push 0xc                                
  0102  lcall 0, 0xffff                         ; operator_new
  0107  pop cx                                  
  0108  mov word ptr [bp - 4], dx               
  010B  mov word ptr [bp - 6], ax               
  010E  or ax, dx                               
  0110  je 0x14f                                
  0112  mov word ptr [bp - 0x1c], 0xe           
  0117  les bx, ptr [bp - 6]                    
  011A  mov word ptr es:[bx + 2], 0x82c9        
  0120  add word ptr ss:[0x10], 1               
  0126  adc word ptr ss:[0x12], 0               
  012C  mov word ptr es:[bx + 2], 0x85a2        
  0132  add word ptr ss:[0x10], 1               
  0138  adc word ptr ss:[0x12], 0               
  013E  sub word ptr ss:[0x10], 2               
  0144  sbb word ptr ss:[0x12], 0               
  014A  mov word ptr [bp - 0x1c], 6             
L_014F:
  014F  mov dx, word ptr [bp - 4]               
  0152  mov ax, word ptr [bp - 6]               
  0155  push dx                                 
  0156  push ax                                 
  0157  lcall 0, 0xffff                         ; ConstructObject
  015C  add sp, 4                               
  015F  les bx, ptr [bp + 6]                    
  0162  mov word ptr es:[bx + 0x82], dx         
  0167  mov word ptr es:[bx + 0x80], ax         
  016C  push 0xc                                
  016E  lcall 0, 0xffff                         ; operator_new
  0173  pop cx                                  
  0174  mov word ptr [bp - 8], dx               
  0177  mov word ptr [bp - 0xa], ax             
  017A  or ax, dx                               
  017C  je 0x1bb                                
  017E  mov word ptr [bp - 0x1c], 0x1e          
  0183  les bx, ptr [bp - 0xa]                  
  0186  mov word ptr es:[bx + 2], 0x82c9        
  018C  add word ptr ss:[0x10], 1               
  0192  adc word ptr ss:[0x12], 0               
  0198  mov word ptr es:[bx + 2], 0x85a2        
  019E  add word ptr ss:[0x10], 1               
  01A4  adc word ptr ss:[0x12], 0               
  01AA  sub word ptr ss:[0x10], 2               
  01B0  sbb word ptr ss:[0x12], 0               
  01B6  mov word ptr [bp - 0x1c], 0x16          
L_01BB:
  01BB  mov dx, word ptr [bp - 8]               
  01BE  mov ax, word ptr [bp - 0xa]             
  01C1  push dx                                 
  01C2  push ax                                 
  01C3  lcall 0, 0xffff                         ; ConstructObject
  01C8  add sp, 4                               
  01CB  les bx, ptr [bp + 6]                    
  01CE  mov word ptr es:[bx + 0x86], dx         
  01D3  mov word ptr es:[bx + 0x84], ax         
  01D8  mov ax, word ptr [bp - 0x28]            
  01DB  mov word ptr ss:[0x14], ax              
  01DF  pop di                                  
  01E0  pop si                                  
  01E1  lea sp, [bp - 2]                        
  01E4  pop ds                                  
  01E5  pop bp                                  
  01E6  dec bp                                  
  01E7  retf                                    

;--- cOct::vf2 (seg18:01E8) ------------------------------
  01E8  mov ax, ss                              
  01EA  nop                                     
  01EB  inc bp                                  
  01EC  push bp                                 
  01ED  mov bp, sp                              
  01EF  push ds                                 
  01F0  mov ds, ax                              
  01F2  push si                                 
  01F3  push di                                 
  01F4  sub word ptr ss:[0x10], 1               
  01FA  sbb word ptr ss:[0x12], 0               
  0200  mov ax, word ptr [bp + 6]               
  0203  or ax, word ptr [bp + 8]                
  0206  jne 0x20b                               
  0208  jmp 0x3b3                               
L_020B:
  020B  les bx, ptr [bp + 6]                    
  020E  mov word ptr es:[bx + 2], 0x8752        
  0214  mov ax, word ptr es:[bx + 0x78]         
  0218  or ax, word ptr es:[bx + 0x7a]          
  021C  je 0x23d                                
  021E  push word ptr es:[bx + 0x7a]            
  0222  push word ptr es:[bx + 0x78]            
  0226  lcall 0, 0xffff                         ; operator_delete_far
  022B  add sp, 4                               
  022E  les bx, ptr [bp + 6]                    
  0231  mov word ptr es:[bx + 0x7a], 0          
  0237  mov word ptr es:[bx + 0x78], 0          
L_023D:
  023D  les bx, ptr [bp + 6]                    
  0240  mov ax, word ptr es:[bx + 0x74]         
  0244  or ax, word ptr es:[bx + 0x76]          
  0248  je 0x269                                
  024A  push word ptr es:[bx + 0x76]            
  024E  push word ptr es:[bx + 0x74]            
  0252  lcall 0, 0xffff                         ; operator_delete_far
  0257  add sp, 4                               
  025A  les bx, ptr [bp + 6]                    
  025D  mov word ptr es:[bx + 0x76], 0          
  0263  mov word ptr es:[bx + 0x74], 0          
L_0269:
  0269  les bx, ptr [bp + 6]                    
  026C  mov ax, word ptr es:[bx + 0x80]         
  0271  or ax, word ptr es:[bx + 0x82]          
  0276  je 0x29b                                
  0278  push word ptr es:[bx + 0x82]            
  027D  push word ptr es:[bx + 0x80]            
  0282  lcall 0, 0xffff                         ; operator_delete_far
  0287  add sp, 4                               
  028A  les bx, ptr [bp + 6]                    
  028D  mov word ptr es:[bx + 0x82], 0          
  0294  mov word ptr es:[bx + 0x80], 0          
L_029B:
  029B  les bx, ptr [bp + 6]                    
  029E  mov ax, word ptr es:[bx + 0x7c]         
  02A2  or ax, word ptr es:[bx + 0x7e]          
  02A6  je 0x2c7                                
  02A8  push word ptr es:[bx + 0x7e]            
  02AC  push word ptr es:[bx + 0x7c]            
  02B0  lcall 0, 0xffff                         ; operator_delete_far
  02B5  add sp, 4                               
  02B8  les bx, ptr [bp + 6]                    
  02BB  mov word ptr es:[bx + 0x7e], 0          
  02C1  mov word ptr es:[bx + 0x7c], 0          
L_02C7:
  02C7  les bx, ptr [bp + 6]                    
  02CA  mov ax, word ptr es:[bx + 0x84]         
  02CF  or ax, word ptr es:[bx + 0x86]          
  02D4  je 0x2f9                                
  02D6  push word ptr es:[bx + 0x86]            
  02DB  push word ptr es:[bx + 0x84]            
  02E0  lcall 0, 0xffff                         ; operator_delete_far
  02E5  add sp, 4                               
  02E8  les bx, ptr [bp + 6]                    
  02EB  mov word ptr es:[bx + 0x86], 0          
  02F2  mov word ptr es:[bx + 0x84], 0          
L_02F9:
  02F9  les bx, ptr [bp + 6]                    
  02FC  mov ax, word ptr es:[bx + 0x88]         
  0301  or ax, word ptr es:[bx + 0x8a]          
  0306  je 0x32b                                
  0308  push word ptr es:[bx + 0x8a]            
  030D  push word ptr es:[bx + 0x88]            
  0312  lcall 0, 0xffff                         ; operator_delete_far
  0317  add sp, 4                               
  031A  les bx, ptr [bp + 6]                    
  031D  mov word ptr es:[bx + 0x8a], 0          
  0324  mov word ptr es:[bx + 0x88], 0          
L_032B:
  032B  les bx, ptr [bp + 6]                    
  032E  mov ax, word ptr es:[bx + 0x8c]         
  0333  or ax, word ptr es:[bx + 0x8e]          
  0338  je 0x35d                                
  033A  push word ptr es:[bx + 0x8e]            
  033F  push word ptr es:[bx + 0x8c]            
  0344  lcall 0, 0xffff                         ; operator_delete_far
  0349  add sp, 4                               
  034C  les bx, ptr [bp + 6]                    
  034F  mov word ptr es:[bx + 0x8e], 0          
  0356  mov word ptr es:[bx + 0x8c], 0          
L_035D:
  035D  les bx, ptr [bp + 6]                    
  0360  mov ax, word ptr es:[bx + 0x90]         
  0365  or ax, word ptr es:[bx + 0x92]          
  036A  je 0x38f                                
  036C  push word ptr es:[bx + 0x92]            
  0371  push word ptr es:[bx + 0x90]            
  0376  lcall 0, 0xffff                         ; operator_delete_far
  037B  add sp, 4                               
  037E  les bx, ptr [bp + 6]                    
  0381  mov word ptr es:[bx + 0x92], 0          
  0388  mov word ptr es:[bx + 0x90], 0          
L_038F:
  038F  push 0                                  
  0391  push word ptr [bp + 8]                  
  0394  push word ptr [bp + 6]                  
  0397  lcall 0, 0xffff                         ; cMonth::Destroy
  039C  add sp, 6                               
  039F  test byte ptr [bp + 0xa], 1             
  03A3  je 0x3b3                                
  03A5  push word ptr [bp + 8]                  
  03A8  push word ptr [bp + 6]                  
  03AB  lcall 0, 0xffff                         ; operator_delete
  03B0  add sp, 4                               
L_03B3:
  03B3  pop di                                  
  03B4  pop si                                  
  03B5  pop ds                                  
  03B6  pop bp                                  
  03B7  dec bp                                  
  03B8  retf                                    

;--- cOct::vf7 (seg18:03B9) ------------------------------
  03B9  mov ax, ss                              
  03BB  nop                                     
  03BC  inc bp                                  
  03BD  push bp                                 
  03BE  mov bp, sp                              
  03C0  push ds                                 
  03C1  mov ds, ax                              
  03C3  push si                                 
  03C4  push di                                 
  03C5  push word ptr [bp + 0xc]                
  03C8  push word ptr [bp + 0xa]                
  03CB  push word ptr [bp + 8]                  
  03CE  push word ptr [bp + 6]                  
  03D1  lcall 0, 0xffff                         ; cMonth::AttachArt
  03D6  add sp, 8                               
  03D9  les bx, ptr [bp + 6]                    
  03DC  push word ptr es:[bx + 0x2e]            
  03E0  push word ptr es:[bx + 0x2c]            
  03E4  push 0x2710                             
  03E7  push word ptr es:[bx + 0x32]            
  03EB  push word ptr es:[bx + 0x30]            
  03EF  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  03F4  add sp, 0xa                             
  03F7  les bx, ptr [bp + 6]                    
  03FA  push word ptr es:[bx + 0x3e]            
  03FE  push word ptr es:[bx + 0x3c]            
  0402  push 0x2710                             
  0405  push word ptr es:[bx + 0x32]            
  0409  push word ptr es:[bx + 0x30]            
  040D  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  0412  add sp, 0xa                             
  0415  les bx, ptr [bp + 6]                    
  0418  push word ptr es:[bx + 0x3a]            
  041C  push word ptr es:[bx + 0x38]            
  0420  push 0x2710                             
  0423  push word ptr es:[bx + 0x32]            
  0427  push word ptr es:[bx + 0x30]            
  042B  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  0430  add sp, 0xa                             
  0433  les bx, ptr [bp + 6]                    
  0436  push word ptr es:[bx + 0x46]            
  043A  push word ptr es:[bx + 0x44]            
  043E  push 0x2712                             
  0441  push word ptr es:[bx + 0x32]            
  0445  push word ptr es:[bx + 0x30]            
  0449  lcall 0, 0xffff                         ; cArtFile::LoadImage
  044E  add sp, 0xa                             
  0451  pop di                                  
  0452  pop si                                  
  0453  pop ds                                  
  0454  pop bp                                  
  0455  dec bp                                  
  0456  retf                                    

;--- sub_18_0457 (seg18:0457) ------------------------------
  0457  db 0xff                                 
  0458  inc word ptr [bx + si]                  
  045A  add byte ptr [bx - 0x5e0], al           
  045E  inc word ptr [bx + si]                  
  0460  add byte ptr [bx + si], al              
  0462  add byte ptr [bx + si], al              
  0464  add bh, bh                              ; seg8:1B48
  0466  inc word ptr [bx + si]                  
  0468  add byte ptr [bx - 0x9e0], al           
  046C  inc word ptr [bx + si]                  
  046E  add byte ptr [bx + si], al              
  0470  add byte ptr [bx + si], al              
  0472  add bh, bh                              ; seg6:12E4
  0474  inc word ptr [bx + si]                  
  0476  add byte ptr [bx - 0xde0], al           
  047A  inc word ptr [bx + si]                  
  047C  add byte ptr [bx + si], al              
  047E  add byte ptr [bx + si], al              
  0480  add bh, bh                              ; seg9:1A1A
  0482  inc word ptr [bx + si]                  
  0484  add byte ptr [bx - 0x11e0], al          
  0488  inc word ptr [bx + si]                  
  048A  add byte ptr [bx + si], al              
  048C  add byte ptr [bx + si], al              
  048E  add bh, bh                              ; seg8:1B5B
  0490  inc word ptr [bx + si]                  
  0492  add byte ptr [bx - 0x15e0], al          
  0496  inc word ptr [bx + si]                  
  0498  add byte ptr [bx + si], al              
  049A  add byte ptr [bx + si], al              
  049C  add bh, bh                              ; seg8:1B6E
  049E  inc word ptr [bx + si]                  
  04A0  add byte ptr [bx - 0x19e0], al          
  04A4  inc word ptr [bx + si]                  
  04A6  add byte ptr [bx + si], al              
  04A8  add byte ptr [bx + si], al              
  04AA  add bh, bh                              ; seg8:1B6E
  04AC  inc word ptr [bx + si]                  
  04AE  add byte ptr [bx - 0x1de0], al          
  04B2  inc word ptr [bx + si]                  
  04B4  add byte ptr [bx + si], al              
  04B6  add byte ptr [bx + si], al              
  04B8  add bh, bh                              ; seg18:1448
  04BA  inc word ptr [bx + si]                  
  04BC  add byte ptr [bx - 0x21e0], al          
  04C0  inc word ptr [bx + si]                  
  04C2  add byte ptr [bx + si], al              
  04C4  add byte ptr [bx + si], al              
  04C6  add byte ptr [bx + si], al              
  04C8  add byte ptr [bx + si], al              
  04CA  add al, al                              
  04CC  inc word ptr [bx + si]                  
  04CE  add byte ptr [di], al                   
  04D0  add byte ptr [bx + si], al              
  04D2  add bh, bh                              
  04D4  inc word ptr [0x500]                    
  04D8  add byte ptr [bx + si], al              
  04DA  add bh, bh                              ; seg18:0457
  04DC  inc word ptr [bx + si]                  
  04DE  add byte ptr [di], al                   
  04E0  add byte ptr [bx + si], al              
  04E2  add bh, bh                              
  04E4  call word ptr [0x500]                   
  04E8  add byte ptr [bx + si], al              
  04EA  add bh, bh                              ; seg18:0465
  04EC  inc word ptr [bx + si]                  
  04EE  add byte ptr [di], al                   
  04F0  add byte ptr [bx + si], al              
  04F2  add bh, bh                              
  04F4  jmp word ptr [0x500]                    
  04F8  add byte ptr [bx + si], al              
  04FA  add bh, bh                              ; seg18:0473
  04FC  inc word ptr [bx + si]                  
  04FE  add byte ptr [di], al                   
  0500  add byte ptr [bx + si], al              
  0502  add bh, bh                              
  0504  push word ptr [0x500]                   
  0508  add byte ptr [bx + si], al              
  050A  add bh, bh                              ; seg18:0481
  050C  inc word ptr [bx + si]                  
  050E  add byte ptr [di], al                   
  0510  add byte ptr [bx + si], al              
  0512  add bh, bh                              
  0514  inc word ptr [bp]                       
  0517  add ax, 0                               
  051A  add bh, bh                              ; seg18:048F
  051C  inc word ptr [bx + si]                  
  051E  add byte ptr [di], al                   
  0520  add byte ptr [bx + si], al              
  0522  add bh, bh                              
  0524  call word ptr [bp]                      
  0527  add ax, 0                               
  052A  add bh, bh                              ; seg18:049D
  052C  inc word ptr [bx + si]                  
  052E  add byte ptr [di], al                   
  0530  add byte ptr [bx + si], al              
  0532  add bh, bh                              
  0534  jmp word ptr [bp]                       
  0537  add ax, 0                               
  053A  add bh, bh                              ; seg18:04AB
  053C  inc word ptr [bx + si]                  
  053E  add byte ptr [di], al                   
  0540  add byte ptr [bx + si], al              
  0542  add bh, bh                              
  0544  push word ptr [bp]                      
  0547  add ax, 0                               
  054A  add bh, bh                              ; seg18:04B9
  054C  dec word ptr [si - 0x6f30]              
  0550  inc bp                                  
  0551  push bp                                 
  0552  mov bp, sp                              
  0554  push ds                                 
  0555  mov ds, ax                              
  0557  sub sp, 0x66                            ; "4 Borland Intl."
  055A  push si                                 
  055B  push di                                 
  055C  mov ax, 0xffff                          ; SEG cOct::vf0
  055F  mov bx, 0xffff                          ; seg18:04C7
  0562  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0567  mov word ptr [bp - 0x42], 0             
  056C  mov word ptr [bp - 0x44], 0             
  0571  mov word ptr [bp - 0x46], 0             
  0576  mov word ptr [bp - 0x48], 0             
  057B  push ss                                 
  057C  lea ax, [bp - 0x68]                     ; "Borland Intl."
  057F  push ax                                 
  0580  lcall 0, 0xffff                         ; PushErrorFrame
  0585  add sp, 4                               
  0588  push ss                                 
  0589  lea ax, [bp - 0x66]                     ; "4 Borland Intl."
  058C  push ax                                 
  058D  lcall 0, 0xffff                         ; rtl_setjmp
  0592  or ax, ax                               
  0594  je 0x599                                
  0596  jmp 0xc40                               
L_0599:
  0599  push word ptr [bp + 0xc]                
  059C  push word ptr [bp + 0xa]                
  059F  lcall 0, 0xffff                         ; cArtEvent::Kind
  05A4  add sp, 4                               
  05A7  mov word ptr [bp - 0x4a], ax            
  05AA  mov cx, 8                               
  05AD  mov bx, 0xdb5                           
L_05B0:
  05B0  mov ax, word ptr cs:[bx]                
  05B3  cmp ax, word ptr [bp - 0x4a]            
  05B6  je 0x5c0                                
  05B8  add bx, 2                               
  05BB  loop 0x5b0                              
  05BD  jmp 0xc22                               
L_05C0:
  05C0  jmp word ptr cs:[bx + 0x10]             
  05C4  push 0x38                               
  05C6  lcall 0, 0xffff                         ; operator_new
  05CB  pop cx                                  
  05CC  mov word ptr [bp - 4], dx               
  05CF  mov word ptr [bp - 6], ax               
  05D2  or ax, dx                               
  05D4  je 0x625                                
  05D6  mov word ptr [bp - 0x34], 0xe           
  05DB  les bx, ptr [bp - 6]                    
  05DE  mov word ptr es:[bx + 2], 0x82c9        
  05E4  add word ptr ss:[0x10], 1               
  05EA  adc word ptr ss:[0x12], 0               
  05F0  mov word ptr es:[bx + 2], 0x853a        
  05F6  add word ptr ss:[0x10], 1               
  05FC  adc word ptr ss:[0x12], 0               
  0602  mov word ptr es:[bx + 2], 0x854e        
  0608  add word ptr ss:[0x10], 1               
  060E  adc word ptr ss:[0x12], 0               
  0614  sub word ptr ss:[0x10], 3               
  061A  sbb word ptr ss:[0x12], 0               
  0620  mov word ptr [bp - 0x34], 6             
L_0625:
  0625  mov dx, word ptr [bp - 4]               
  0628  mov ax, word ptr [bp - 6]               
  062B  push dx                                 
  062C  push ax                                 
  062D  lcall 0, 0xffff                         ; ConstructObject
  0632  add sp, 4                               
  0635  les bx, ptr [bp + 6]                    
  0638  mov word ptr es:[bx + 0x7a], dx         
  063C  mov word ptr es:[bx + 0x78], ax         
  0640  push word ptr [bp + 0xc]                
  0643  push word ptr [bp + 0xa]                
  0646  push word ptr es:[bx + 0x32]            
  064A  push word ptr es:[bx + 0x30]            
  064E  push word ptr [bp + 8]                  
  0651  push bx                                 
  0652  push word ptr es:[bx + 0x7a]            
  0656  push word ptr es:[bx + 0x78]            
  065A  lcall 0, 0xffff                         ; cGraphic::Attach
  065F  add sp, 0x10                            
  0662  push 3                                  
  0664  push 5                                  
  0666  push word ptr [bp + 0x10]               
  0669  push word ptr [bp + 0xe]                
  066C  push 0x2711                             
  066F  les bx, ptr [bp + 6]                    
  0672  push word ptr es:[bx + 0x7a]            
  0676  push word ptr es:[bx + 0x78]            
  067A  jmp 0x745                               
  067D  push 0x38                               
  067F  lcall 0, 0xffff                         ; operator_new
  0684  pop cx                                  
  0685  mov word ptr [bp - 8], dx               
  0688  mov word ptr [bp - 0xa], ax             
  068B  or ax, dx                               
  068D  je 0x6f0                                
  068F  mov word ptr [bp - 0x34], 0x1e          
  0694  les bx, ptr [bp - 0xa]                  
  0697  mov word ptr es:[bx + 2], 0x82c9        
  069D  add word ptr ss:[0x10], 1               
  06A3  adc word ptr ss:[0x12], 0               
  06A9  mov word ptr es:[bx + 2], 0x853a        
  06AF  add word ptr ss:[0x10], 1               
  06B5  adc word ptr ss:[0x12], 0               
  06BB  mov word ptr es:[bx + 2], 0x854e        
  06C1  add word ptr ss:[0x10], 1               
  06C7  adc word ptr ss:[0x12], 0               
  06CD  mov word ptr es:[bx + 2], 0x8656        
  06D3  add word ptr ss:[0x10], 1               
  06D9  adc word ptr ss:[0x12], 0               
  06DF  sub word ptr ss:[0x10], 4               
  06E5  sbb word ptr ss:[0x12], 0               
  06EB  mov word ptr [bp - 0x34], 0x16          
L_06F0:
  06F0  mov dx, word ptr [bp - 8]               
  06F3  mov ax, word ptr [bp - 0xa]             
  06F6  push dx                                 
  06F7  push ax                                 
  06F8  lcall 0, 0xffff                         ; ConstructObject
  06FD  add sp, 4                               
  0700  les bx, ptr [bp + 6]                    
  0703  mov word ptr es:[bx + 0x76], dx         
  0707  mov word ptr es:[bx + 0x74], ax         
  070B  push word ptr [bp + 0xc]                
  070E  push word ptr [bp + 0xa]                
  0711  push word ptr es:[bx + 0x32]            
  0715  push word ptr es:[bx + 0x30]            
  0719  push word ptr [bp + 8]                  
  071C  push bx                                 
  071D  push word ptr es:[bx + 0x76]            
  0721  push word ptr es:[bx + 0x74]            
  0725  lcall 0, 0xffff                         ; cGraphic::Attach
  072A  add sp, 0x10                            
  072D  push 3                                  
  072F  push 3                                  
  0731  push word ptr [bp + 0x10]               
  0734  push word ptr [bp + 0xe]                
  0737  push 0x9e                               
  073A  les bx, ptr [bp + 6]                    
  073D  push word ptr es:[bx + 0x76]            
  0741  push word ptr es:[bx + 0x74]            
L_0745:
  0745  lcall 0, 0xffff                         ; cTDiss::Spawn
  074A  add sp, 0xe                             
  074D  push word ptr [bp + 8]                  
  0750  push word ptr [bp + 6]                  
  0753  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0758  add sp, 4                               
  075B  jmp 0xc38                               
  075E  push 0x1c                               
  0760  lcall 0, 0xffff                         ; operator_new
  0765  pop cx                                  
  0766  mov word ptr [bp - 0xc], dx             
  0769  mov word ptr [bp - 0xe], ax             
  076C  or ax, dx                               
  076E  je 0x7bf                                
  0770  mov word ptr [bp - 0x34], 0x2e          
  0775  les bx, ptr [bp - 0xe]                  
  0778  mov word ptr es:[bx + 2], 0x82c9        
  077E  add word ptr ss:[0x10], 1               
  0784  adc word ptr ss:[0x12], 0               
  078A  mov word ptr es:[bx + 2], 0x853a        
  0790  add word ptr ss:[0x10], 1               
  0796  adc word ptr ss:[0x12], 0               
  079C  mov word ptr es:[bx + 2], 0x84f6        
  07A2  add word ptr ss:[0x10], 1               
  07A8  adc word ptr ss:[0x12], 0               
  07AE  sub word ptr ss:[0x10], 3               
  07B4  sbb word ptr ss:[0x12], 0               
  07BA  mov word ptr [bp - 0x34], 0x26          
L_07BF:
  07BF  mov dx, word ptr [bp - 0xc]             
  07C2  mov ax, word ptr [bp - 0xe]             
  07C5  push dx                                 
  07C6  push ax                                 
  07C7  lcall 0, 0xffff                         ; ConstructObject
  07CC  add sp, 4                               
  07CF  mov word ptr [bp - 0x42], dx            
  07D2  mov word ptr [bp - 0x44], ax            
  07D5  push word ptr [bp + 0xc]                
  07D8  push word ptr [bp + 0xa]                
  07DB  les bx, ptr [bp + 6]                    
  07DE  push word ptr es:[bx + 0x32]            
  07E2  push word ptr es:[bx + 0x30]            
  07E6  push word ptr [bp + 8]                  
  07E9  push bx                                 
  07EA  push dx                                 
  07EB  push ax                                 
  07EC  lcall 0, 0xffff                         ; cGraphic::Attach
  07F1  add sp, 0x10                            
  07F4  push 1                                  
  07F6  les bx, ptr [bp + 0xa]                  
  07F9  push word ptr es:[bx + 0xe]             
  07FD  push word ptr [bp - 0x42]               
  0800  push word ptr [bp - 0x44]               
  0803  les bx, ptr [bp - 0x44]                 
  0806  mov bx, word ptr es:[bx + 2]            
  080A  lcall [bx + 0xc]                        
  080D  add sp, 8                               
  0810  push word ptr [bp - 0x42]               
  0813  push word ptr [bp - 0x44]               
  0816  les bx, ptr [bp + 6]                    
  0819  push word ptr es:[bx + 0x82]            
  081E  push word ptr es:[bx + 0x80]            
  0823  lcall 0, 0xffff                         ; cList::Append
  0828  add sp, 8                               
  082B  jmp 0xc38                               
  082E  push 0x40                               
  0830  lcall 0, 0xffff                         ; operator_new
  0835  pop cx                                  
  0836  mov word ptr [bp - 0x10], dx            
  0839  mov word ptr [bp - 0x12], ax            
  083C  or ax, dx                               
  083E  je 0x8a1                                
  0840  mov word ptr [bp - 0x34], 0x3e          
  0845  les bx, ptr [bp - 0x12]                 
  0848  mov word ptr es:[bx + 2], 0x82c9        
  084E  add word ptr ss:[0x10], 1               
  0854  adc word ptr ss:[0x12], 0               
  085A  mov word ptr es:[bx + 2], 0x853a        
  0860  add word ptr ss:[0x10], 1               
  0866  adc word ptr ss:[0x12], 0               
  086C  mov word ptr es:[bx + 2], 0x8616        
  0872  add word ptr ss:[0x10], 1               
  0878  adc word ptr ss:[0x12], 0               
  087E  mov word ptr es:[bx + 2], 0x86be        
  0884  add word ptr ss:[0x10], 1               
  088A  adc word ptr ss:[0x12], 0               
  0890  sub word ptr ss:[0x10], 4               
  0896  sbb word ptr ss:[0x12], 0               
  089C  mov word ptr [bp - 0x34], 0x36          
L_08A1:
  08A1  mov dx, word ptr [bp - 0x10]            
  08A4  mov ax, word ptr [bp - 0x12]            
  08A7  push dx                                 
  08A8  push ax                                 
  08A9  lcall 0, 0xffff                         ; ConstructObject
  08AE  add sp, 4                               
  08B1  les bx, ptr [bp + 6]                    
  08B4  mov word ptr es:[bx + 0x7e], dx         
  08B8  mov word ptr es:[bx + 0x7c], ax         
  08BC  push word ptr [bp + 0xc]                
  08BF  push word ptr [bp + 0xa]                
  08C2  push word ptr es:[bx + 0x32]            
  08C6  push word ptr es:[bx + 0x30]            
  08CA  push word ptr [bp + 8]                  
  08CD  push bx                                 
  08CE  push word ptr es:[bx + 0x7e]            
  08D2  push word ptr es:[bx + 0x7c]            
  08D6  lcall 0, 0xffff                         ; cGraphic::Attach
  08DB  add sp, 0x10                            
  08DE  push 0xb0                               
  08E1  push 0x27a6                             
  08E4  push 7                                  
  08E6  push 0x27a6                             
  08E9  les bx, ptr [bp + 6]                    
  08EC  push word ptr es:[bx + 0x7e]            
  08F0  push word ptr es:[bx + 0x7c]            
  08F4  lcall 0, 0xffff                         ; cSStar::Spawn
  08F9  add sp, 0xc                             
  08FC  jmp 0xc38                               
  08FF  push 0x32                               
  0901  lcall 0, 0xffff                         ; operator_new
  0906  pop cx                                  
  0907  mov word ptr [bp - 0x14], dx            
  090A  mov word ptr [bp - 0x16], ax            
  090D  or ax, dx                               
  090F  je 0x960                                
  0911  mov word ptr [bp - 0x34], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  0916  les bx, ptr [bp - 0x16]                 
  0919  mov word ptr es:[bx + 2], 0x82c9        
  091F  add word ptr ss:[0x10], 1               
  0925  adc word ptr ss:[0x12], 0               
  092B  mov word ptr es:[bx + 2], 0x853a        
  0931  add word ptr ss:[0x10], 1               
  0937  adc word ptr ss:[0x12], 0               
  093D  mov word ptr es:[bx + 2], 0x8602        
  0943  add word ptr ss:[0x10], 1               
  0949  adc word ptr ss:[0x12], 0               
  094F  sub word ptr ss:[0x10], 3               
  0955  sbb word ptr ss:[0x12], 0               
  095B  mov word ptr [bp - 0x34], 0x46          
L_0960:
  0960  mov dx, word ptr [bp - 0x14]            
  0963  mov ax, word ptr [bp - 0x16]            
  0966  push dx                                 
  0967  push ax                                 
  0968  lcall 0, 0xffff                         ; ConstructObject
  096D  add sp, 4                               
  0970  mov word ptr [bp - 0x46], dx            
  0973  mov word ptr [bp - 0x48], ax            
  0976  push word ptr [bp + 0xc]                
  0979  push word ptr [bp + 0xa]                
  097C  les bx, ptr [bp + 6]                    
  097F  push word ptr es:[bx + 0x32]            
  0983  push word ptr es:[bx + 0x30]            
  0987  push word ptr [bp + 8]                  
  098A  push bx                                 
  098B  push dx                                 
  098C  push ax                                 
  098D  lcall 0, 0xffff                         ; cGraphic::Attach
  0992  add sp, 0x10                            
  0995  push word ptr [bp + 0x10]               
  0998  push word ptr [bp + 0xe]                
  099B  push word ptr [bp - 0x46]               
  099E  push word ptr [bp - 0x48]               
  09A1  lcall 0, 0xffff                         ; cCloud::Load
  09A6  add sp, 8                               
  09A9  push word ptr [bp - 0x46]               
  09AC  push word ptr [bp - 0x48]               
  09AF  les bx, ptr [bp + 6]                    
  09B2  push word ptr es:[bx + 0x86]            
  09B7  push word ptr es:[bx + 0x84]            
  09BC  lcall 0, 0xffff                         ; cList::Append
  09C1  add sp, 8                               
  09C4  jmp 0xc38                               
  09C7  push 0x3e                               
  09C9  lcall 0, 0xffff                         ; operator_new
  09CE  pop cx                                  
  09CF  mov word ptr [bp - 0x18], dx            
  09D2  mov word ptr [bp - 0x1a], ax            
  09D5  or ax, dx                               
  09D7  je 0xa28                                
  09D9  mov word ptr [bp - 0x34], 0x5e          ; "ight 1994 Borland Intl."
  09DE  les bx, ptr [bp - 0x1a]                 
  09E1  mov word ptr es:[bx + 2], 0x82c9        
  09E7  add word ptr ss:[0x10], 1               
  09ED  adc word ptr ss:[0x12], 0               
  09F3  mov word ptr es:[bx + 2], 0x853a        
  09F9  add word ptr ss:[0x10], 1               
  09FF  adc word ptr ss:[0x12], 0               
  0A05  mov word ptr es:[bx + 2], 0x8642        
  0A0B  add word ptr ss:[0x10], 1               
  0A11  adc word ptr ss:[0x12], 0               
  0A17  sub word ptr ss:[0x10], 3               
  0A1D  sbb word ptr ss:[0x12], 0               
  0A23  mov word ptr [bp - 0x34], 0x56          ; " - Copyright 1994 Borland Intl."
L_0A28:
  0A28  mov dx, word ptr [bp - 0x18]            
  0A2B  mov ax, word ptr [bp - 0x1a]            
  0A2E  push dx                                 
  0A2F  push ax                                 
  0A30  lcall 0, 0xffff                         ; ConstructObject
  0A35  add sp, 4                               
  0A38  les bx, ptr [bp + 6]                    
  0A3B  mov word ptr es:[bx + 0x8a], dx         
  0A40  mov word ptr es:[bx + 0x88], ax         
  0A45  push word ptr [bp + 0xc]                
  0A48  push word ptr [bp + 0xa]                
  0A4B  push word ptr es:[bx + 0x32]            
  0A4F  push word ptr es:[bx + 0x30]            
  0A53  push word ptr [bp + 8]                  
  0A56  push bx                                 
  0A57  push word ptr es:[bx + 0x8a]            
  0A5C  push word ptr es:[bx + 0x88]            
  0A61  lcall 0, 0xffff                         ; cGraphic::Attach
  0A66  add sp, 0x10                            
  0A69  push 0x27d8                             
  0A6C  push word ptr [bp + 0x10]               
  0A6F  push word ptr [bp + 0xe]                
  0A72  les bx, ptr [bp + 6]                    
  0A75  push word ptr es:[bx + 0x8a]            
  0A7A  push word ptr es:[bx + 0x88]            
  0A7F  jmp 0xb3a                               
  0A82  push 0x3e                               
  0A84  lcall 0, 0xffff                         ; operator_new
  0A89  pop cx                                  
  0A8A  mov word ptr [bp - 0x1c], dx            
  0A8D  mov word ptr [bp - 0x1e], ax            
  0A90  or ax, dx                               
  0A92  je 0xae3                                
  0A94  mov word ptr [bp - 0x34], 0x6e          ; "d Intl."
  0A99  les bx, ptr [bp - 0x1e]                 
  0A9C  mov word ptr es:[bx + 2], 0x82c9        
  0AA2  add word ptr ss:[0x10], 1               
  0AA8  adc word ptr ss:[0x12], 0               
  0AAE  mov word ptr es:[bx + 2], 0x853a        
  0AB4  add word ptr ss:[0x10], 1               
  0ABA  adc word ptr ss:[0x12], 0               
  0AC0  mov word ptr es:[bx + 2], 0x8642        
  0AC6  add word ptr ss:[0x10], 1               
  0ACC  adc word ptr ss:[0x12], 0               
  0AD2  sub word ptr ss:[0x10], 3               
  0AD8  sbb word ptr ss:[0x12], 0               
  0ADE  mov word ptr [bp - 0x34], 0x66          ; "4 Borland Intl."
L_0AE3:
  0AE3  mov dx, word ptr [bp - 0x1c]            
  0AE6  mov ax, word ptr [bp - 0x1e]            
  0AE9  push dx                                 
  0AEA  push ax                                 
  0AEB  lcall 0, 0xffff                         ; ConstructObject
  0AF0  add sp, 4                               
  0AF3  les bx, ptr [bp + 6]                    
  0AF6  mov word ptr es:[bx + 0x8e], dx         
  0AFB  mov word ptr es:[bx + 0x8c], ax         
  0B00  push word ptr [bp + 0xc]                
  0B03  push word ptr [bp + 0xa]                
  0B06  push word ptr es:[bx + 0x32]            
  0B0A  push word ptr es:[bx + 0x30]            
  0B0E  push word ptr [bp + 8]                  
  0B11  push bx                                 
  0B12  push word ptr es:[bx + 0x8e]            
  0B17  push word ptr es:[bx + 0x8c]            
  0B1C  lcall 0, 0xffff                         ; cGraphic::Attach
  0B21  add sp, 0x10                            
  0B24  push 0x27d8                             
  0B27  push word ptr [bp + 0x10]               
  0B2A  push word ptr [bp + 0xe]                
  0B2D  les bx, ptr [bp + 6]                    
  0B30  push word ptr es:[bx + 0x8e]            
  0B35  push word ptr es:[bx + 0x8c]            
L_0B3A:
  0B3A  lcall 0, 0xffff                         ; cMoon::Load
  0B3F  jmp 0xc1d                               
  0B42  push 0x2e                               
  0B44  lcall 0, 0xffff                         ; operator_new
  0B49  pop cx                                  
  0B4A  mov word ptr [bp - 0x20], dx            
  0B4D  mov word ptr [bp - 0x22], ax            
  0B50  or ax, dx                               
  0B52  je 0xbb5                                
  0B54  mov word ptr [bp - 0x34], 0x7e          
  0B59  les bx, ptr [bp - 0x22]                 
  0B5C  mov word ptr es:[bx + 2], 0x82c9        
  0B62  add word ptr ss:[0x10], 1               
  0B68  adc word ptr ss:[0x12], 0               
  0B6E  mov word ptr es:[bx + 2], 0x853a        
  0B74  add word ptr ss:[0x10], 1               
  0B7A  adc word ptr ss:[0x12], 0               
  0B80  mov word ptr es:[bx + 2], 0x8616        
  0B86  add word ptr ss:[0x10], 1               
  0B8C  adc word ptr ss:[0x12], 0               
  0B92  mov word ptr es:[bx + 2], 0x8a0e        
  0B98  add word ptr ss:[0x10], 1               
  0B9E  adc word ptr ss:[0x12], 0               
  0BA4  sub word ptr ss:[0x10], 4               
  0BAA  sbb word ptr ss:[0x12], 0               
  0BB0  mov word ptr [bp - 0x34], 0x76          
L_0BB5:
  0BB5  mov dx, word ptr [bp - 0x20]            
  0BB8  mov ax, word ptr [bp - 0x22]            
  0BBB  push dx                                 
  0BBC  push ax                                 
  0BBD  lcall 0, 0xffff                         ; ConstructObject
  0BC2  add sp, 4                               
  0BC5  les bx, ptr [bp + 6]                    
  0BC8  mov word ptr es:[bx + 0x92], dx         
  0BCD  mov word ptr es:[bx + 0x90], ax         
  0BD2  push word ptr [bp + 0xc]                
  0BD5  push word ptr [bp + 0xa]                
  0BD8  push word ptr es:[bx + 0x32]            
  0BDC  push word ptr es:[bx + 0x30]            
  0BE0  push word ptr [bp + 8]                  
  0BE3  push bx                                 
  0BE4  push word ptr es:[bx + 0x92]            
  0BE9  push word ptr es:[bx + 0x90]            
  0BEE  lcall 0, 0xffff                         ; cGraphic::Attach
  0BF3  add sp, 0x10                            
  0BF6  push 0xb0                               
  0BF9  les bx, ptr [bp + 0xa]                  
  0BFC  push word ptr es:[bx + 0xe]             
  0C00  push word ptr es:[bx + 0xe]             
  0C04  les bx, ptr [bp + 6]                    
  0C07  push word ptr es:[bx + 0x92]            
  0C0C  push word ptr es:[bx + 0x90]            
  0C11  les bx, ptr es:[bx + 0x90]              
  0C16  mov bx, word ptr es:[bx + 2]            
  0C1A  lcall [bx + 0xc]                        
L_0C1D:
  0C1D  add sp, 0xa                             
  0C20  jmp 0xc38                               
L_0C22:
  0C22  mov ax, word ptr [bp + 0xa]             
  0C25  or ax, word ptr [bp + 0xc]              
  0C28  je 0xc38                                
  0C2A  push word ptr [bp + 0xc]                
  0C2D  push word ptr [bp + 0xa]                
  0C30  lcall 0, 0xffff                         ; operator_delete_far
  0C35  add sp, 4                               
L_0C38:
  0C38  lcall 0, 0xffff                         ; PopErrorFrame
  0C3D  jmp 0xda5                               
L_0C40:
  0C40  mov ax, word ptr [bp - 0x44]            
  0C43  or ax, word ptr [bp - 0x42]             
  0C46  je 0xc56                                
  0C48  push word ptr [bp - 0x42]               
  0C4B  push word ptr [bp - 0x44]               
  0C4E  lcall 0, 0xffff                         ; operator_delete_far
  0C53  add sp, 4                               
L_0C56:
  0C56  mov ax, word ptr [bp - 0x48]            
  0C59  or ax, word ptr [bp - 0x46]             
  0C5C  je 0xc6c                                
  0C5E  push word ptr [bp - 0x46]               
  0C61  push word ptr [bp - 0x48]               
  0C64  lcall 0, 0xffff                         ; operator_delete_far
  0C69  add sp, 4                               
L_0C6C:
  0C6C  les bx, ptr [bp + 6]                    
  0C6F  mov ax, word ptr es:[bx + 0x7c]         
  0C73  or ax, word ptr es:[bx + 0x7e]          
  0C77  je 0xc98                                
  0C79  push word ptr es:[bx + 0x7e]            
  0C7D  push word ptr es:[bx + 0x7c]            
  0C81  lcall 0, 0xffff                         ; operator_delete_far
  0C86  add sp, 4                               
  0C89  les bx, ptr [bp + 6]                    
  0C8C  mov word ptr es:[bx + 0x7e], 0          
  0C92  mov word ptr es:[bx + 0x7c], 0          
L_0C98:
  0C98  les bx, ptr [bp + 6]                    
  0C9B  mov ax, word ptr es:[bx + 0x78]         
  0C9F  or ax, word ptr es:[bx + 0x7a]          
  0CA3  je 0xcc4                                
  0CA5  push word ptr es:[bx + 0x7a]            
  0CA9  push word ptr es:[bx + 0x78]            
  0CAD  lcall 0, 0xffff                         ; operator_delete_far
  0CB2  add sp, 4                               
  0CB5  les bx, ptr [bp + 6]                    
  0CB8  mov word ptr es:[bx + 0x7a], 0          
  0CBE  mov word ptr es:[bx + 0x78], 0          
L_0CC4:
  0CC4  les bx, ptr [bp + 6]                    
  0CC7  mov ax, word ptr es:[bx + 0x74]         
  0CCB  or ax, word ptr es:[bx + 0x76]          
  0CCF  je 0xcf0                                
  0CD1  push word ptr es:[bx + 0x76]            
  0CD5  push word ptr es:[bx + 0x74]            
  0CD9  lcall 0, 0xffff                         ; operator_delete_far
  0CDE  add sp, 4                               
  0CE1  les bx, ptr [bp + 6]                    
  0CE4  mov word ptr es:[bx + 0x76], 0          
  0CEA  mov word ptr es:[bx + 0x74], 0          
L_0CF0:
  0CF0  les bx, ptr [bp + 6]                    
  0CF3  mov ax, word ptr es:[bx + 0x88]         
  0CF8  or ax, word ptr es:[bx + 0x8a]          
  0CFD  je 0xd22                                
  0CFF  push word ptr es:[bx + 0x8a]            
  0D04  push word ptr es:[bx + 0x88]            
  0D09  lcall 0, 0xffff                         ; operator_delete_far
  0D0E  add sp, 4                               
  0D11  les bx, ptr [bp + 6]                    
  0D14  mov word ptr es:[bx + 0x8a], 0          
  0D1B  mov word ptr es:[bx + 0x88], 0          
L_0D22:
  0D22  les bx, ptr [bp + 6]                    
  0D25  mov ax, word ptr es:[bx + 0x8c]         
  0D2A  or ax, word ptr es:[bx + 0x8e]          
  0D2F  je 0xd54                                
  0D31  push word ptr es:[bx + 0x8e]            
  0D36  push word ptr es:[bx + 0x8c]            
  0D3B  lcall 0, 0xffff                         ; operator_delete_far
  0D40  add sp, 4                               
  0D43  les bx, ptr [bp + 6]                    
  0D46  mov word ptr es:[bx + 0x8e], 0          
  0D4D  mov word ptr es:[bx + 0x8c], 0          
L_0D54:
  0D54  les bx, ptr [bp + 6]                    
  0D57  mov ax, word ptr es:[bx + 0x90]         
  0D5C  or ax, word ptr es:[bx + 0x92]          
  0D61  je 0xd86                                
  0D63  push word ptr es:[bx + 0x92]            
  0D68  push word ptr es:[bx + 0x90]            
  0D6D  lcall 0, 0xffff                         ; operator_delete_far
  0D72  add sp, 4                               
  0D75  les bx, ptr [bp + 6]                    
  0D78  mov word ptr es:[bx + 0x92], 0          
  0D7F  mov word ptr es:[bx + 0x90], 0          
L_0D86:
  0D86  cmp byte ptr [bp - 0x67], 0             ; " Borland Intl."
  0D8A  je 0xda5                                
  0D8C  lcall 0, 0xffff                         ; PopErrorFrame
  0D91  push word ptr [0x9860]                  
  0D95  push word ptr [0x985e]                  
  0D99  push word ptr [0x985c]                  
  0D9D  lcall 0, 0xffff                         ; rtl_throw_helper
  0DA2  add sp, 6                               
L_0DA5:
  0DA5  mov ax, word ptr [bp - 0x40]            
  0DA8  mov word ptr ss:[0x14], ax              
  0DAC  pop di                                  
  0DAD  pop si                                  
  0DAE  lea sp, [bp - 2]                        
  0DB1  pop ds                                  
  0DB2  pop bp                                  
  0DB3  dec bp                                  
  0DB4  retf                                    
  0DB5  add al, 0                               
  0DB7  or ax, word ptr [bx + si]               
  0DB9  adc ax, word ptr [bx + si]              
  0DBB  pop ss                                  
  0DBC  add byte ptr [bx], bl                   
  0DBE  add byte ptr [di], ah                   
  0DC0  add byte ptr [0x2700], ah               
  0DC4  add ah, al                              
  0DC6  add ax, 0x8ff                           
  0DC9  or byte ptr cs:[bp + 7], bl             
  0DCD  jge 0xdd5                               
  0DCF  db 0xc7                                 
  0DD0  or word ptr [bp + si + 0x420a], ax      
  0DD4  or cx, word ptr [si - 0x6f30]           
  0DD8  inc bp                                  
  0DD9  push bp                                 
  0DDA  mov bp, sp                              
  0DDC  push ds                                 
  0DDD  mov ds, ax                              
  0DDF  sub sp, 8                               
  0DE2  push si                                 
  0DE3  push di                                 
  0DE4  les bx, ptr [bp + 6]                    
  0DE7  push word ptr es:[bx + 0x82]            
  0DEC  push word ptr es:[bx + 0x80]            
  0DF1  lcall 0, 0xffff                         ; cList::Count
  0DF6  add sp, 4                               
  0DF9  mov word ptr [bp - 4], ax               
  0DFC  mov word ptr [bp - 6], 0                
  0E01  jmp 0xe3a                               
L_0E03:
  0E03  push word ptr [bp - 6]                  
  0E06  les bx, ptr [bp + 6]                    
  0E09  push word ptr es:[bx + 0x82]            
  0E0E  push word ptr es:[bx + 0x80]            
  0E13  les bx, ptr es:[bx + 0x80]              
  0E18  mov bx, word ptr es:[bx + 2]            
  0E1C  lcall [bx + 0xc]                        
  0E1F  add sp, 6                               
  0E22  mov word ptr [bp - 8], dx               
  0E25  mov word ptr [bp - 0xa], ax             
  0E28  push dx                                 
  0E29  push ax                                 
  0E2A  les bx, ptr [bp - 0xa]                  
  0E2D  mov bx, word ptr es:[bx + 2]            
  0E31  lcall [bx + 0x10]                       
  0E34  add sp, 4                               
  0E37  inc word ptr [bp - 6]                   
L_0E3A:
  0E3A  mov ax, word ptr [bp - 6]               
  0E3D  cmp ax, word ptr [bp - 4]               
  0E40  jl 0xe03                                
  0E42  les bx, ptr [bp + 6]                    
  0E45  mov ax, word ptr es:[bx + 0x8c]         
  0E4A  or ax, word ptr es:[bx + 0x8e]          
  0E4F  je 0xe63                                
  0E51  push word ptr es:[bx + 0x8e]            
  0E56  push word ptr es:[bx + 0x8c]            
  0E5B  lcall 0, 0xffff                         ; cMoon::Draw
  0E60  add sp, 4                               
L_0E63:
  0E63  les bx, ptr [bp + 6]                    
  0E66  mov ax, word ptr es:[bx + 0x78]         
  0E6A  or ax, word ptr es:[bx + 0x7a]          
  0E6E  je 0xe7e                                
  0E70  push word ptr es:[bx + 0x7a]            
  0E74  push word ptr es:[bx + 0x78]            
  0E78  les bx, ptr es:[bx + 0x78]              
  0E7C  jmp 0xe97                               
L_0E7E:
  0E7E  les bx, ptr [bp + 6]                    
  0E81  mov ax, word ptr es:[bx + 0x74]         
  0E85  or ax, word ptr es:[bx + 0x76]          
  0E89  je 0xea1                                
  0E8B  push word ptr es:[bx + 0x76]            
  0E8F  push word ptr es:[bx + 0x74]            
  0E93  les bx, ptr es:[bx + 0x74]              
L_0E97:
  0E97  mov bx, word ptr es:[bx + 2]            
  0E9B  lcall [bx + 0x10]                       
  0E9E  add sp, 4                               
L_0EA1:
  0EA1  les bx, ptr [bp + 6]                    
  0EA4  mov ax, word ptr es:[bx + 0x7c]         
  0EA8  or ax, word ptr es:[bx + 0x7e]          
  0EAC  je 0xec4                                
  0EAE  push word ptr es:[bx + 0x7e]            
  0EB2  push word ptr es:[bx + 0x7c]            
  0EB6  les bx, ptr es:[bx + 0x7c]              
  0EBA  mov bx, word ptr es:[bx + 2]            
  0EBE  lcall [bx + 0x1c]                       
  0EC1  add sp, 4                               
L_0EC4:
  0EC4  les bx, ptr [bp + 6]                    
  0EC7  mov ax, word ptr es:[bx + 0x90]         
  0ECC  or ax, word ptr es:[bx + 0x92]          
  0ED1  je 0xeec                                
  0ED3  push word ptr es:[bx + 0x92]            
  0ED8  push word ptr es:[bx + 0x90]            
  0EDD  les bx, ptr es:[bx + 0x90]              
  0EE2  mov bx, word ptr es:[bx + 2]            
  0EE6  lcall [bx + 0x1c]                       
  0EE9  add sp, 4                               
L_0EEC:
  0EEC  les bx, ptr [bp + 6]                    
  0EEF  mov ax, word ptr es:[bx + 0x88]         
  0EF4  or ax, word ptr es:[bx + 0x8a]          
  0EF9  je 0xf0d                                
  0EFB  push word ptr es:[bx + 0x8a]            
  0F00  push word ptr es:[bx + 0x88]            
  0F05  lcall 0, 0xffff                         ; cMoon::Draw
  0F0A  add sp, 4                               
L_0F0D:
  0F0D  les bx, ptr [bp + 6]                    
  0F10  push word ptr es:[bx + 0x86]            
  0F15  push word ptr es:[bx + 0x84]            
  0F1A  lcall 0, 0xffff                         ; cList::Count
  0F1F  add sp, 4                               
  0F22  mov word ptr [bp - 4], ax               
  0F25  mov word ptr [bp - 6], 0                
  0F2A  jmp 0xf58                               
L_0F2C:
  0F2C  push word ptr [bp - 6]                  
  0F2F  les bx, ptr [bp + 6]                    
  0F32  push word ptr es:[bx + 0x86]            
  0F37  push word ptr es:[bx + 0x84]            
  0F3C  les bx, ptr es:[bx + 0x84]              
  0F41  mov bx, word ptr es:[bx + 2]            
  0F45  lcall [bx + 0xc]                        
  0F48  add sp, 6                               
  0F4B  push dx                                 
  0F4C  push ax                                 
  0F4D  lcall 0, 0xffff                         ; cCloud::Draw
  0F52  add sp, 4                               
  0F55  inc word ptr [bp - 6]                   
L_0F58:
  0F58  mov ax, word ptr [bp - 6]               
  0F5B  cmp ax, word ptr [bp - 4]               
  0F5E  jl 0xf2c                                
  0F60  les bx, ptr [bp + 6]                    
  0F63  mov ax, word ptr es:[bx + 0x78]         
  0F67  or ax, word ptr es:[bx + 0x7a]          
  0F6B  je 0xf7b                                
  0F6D  push word ptr es:[bx + 0x7a]            
  0F71  push word ptr es:[bx + 0x78]            
  0F75  les bx, ptr es:[bx + 0x78]              
  0F79  jmp 0xf94                               
L_0F7B:
  0F7B  les bx, ptr [bp + 6]                    
  0F7E  mov ax, word ptr es:[bx + 0x74]         
  0F82  or ax, word ptr es:[bx + 0x76]          
  0F86  je 0xf9e                                
  0F88  push word ptr es:[bx + 0x76]            
  0F8C  push word ptr es:[bx + 0x74]            
  0F90  les bx, ptr es:[bx + 0x74]              
L_0F94:
  0F94  mov bx, word ptr es:[bx + 2]            
  0F98  lcall [bx + 0x14]                       
  0F9B  add sp, 4                               
L_0F9E:
  0F9E  pop di                                  
  0F9F  pop si                                  
  0FA0  lea sp, [bp - 2]                        
  0FA3  pop ds                                  
  0FA4  pop bp                                  
  0FA5  dec bp                                  
  0FA6  retf                                    

;--- cOct::vf9 (seg18:0FA7) ------------------------------
  0FA7  mov ax, ss                              
  0FA9  nop                                     
  0FAA  inc bp                                  
  0FAB  push bp                                 
  0FAC  mov bp, sp                              
  0FAE  push ds                                 
  0FAF  mov ds, ax                              
  0FB1  push si                                 
  0FB2  push di                                 
  0FB3  les bx, ptr [bp + 6]                    
  0FB6  mov ax, word ptr es:[bx + 0x78]         
  0FBA  or ax, word ptr es:[bx + 0x7a]          
  0FBE  je 0xfdf                                
  0FC0  push word ptr es:[bx + 0x7a]            
  0FC4  push word ptr es:[bx + 0x78]            
  0FC8  lcall 0, 0xffff                         ; operator_delete_far
  0FCD  add sp, 4                               
  0FD0  les bx, ptr [bp + 6]                    
  0FD3  mov word ptr es:[bx + 0x7a], 0          
  0FD9  mov word ptr es:[bx + 0x78], 0          
L_0FDF:
  0FDF  les bx, ptr [bp + 6]                    
  0FE2  mov ax, word ptr es:[bx + 0x74]         
  0FE6  or ax, word ptr es:[bx + 0x76]          
  0FEA  je 0x100b                               
  0FEC  push word ptr es:[bx + 0x76]            
  0FF0  push word ptr es:[bx + 0x74]            
  0FF4  lcall 0, 0xffff                         ; operator_delete_far
  0FF9  add sp, 4                               
  0FFC  les bx, ptr [bp + 6]                    
  0FFF  mov word ptr es:[bx + 0x76], 0          
  1005  mov word ptr es:[bx + 0x74], 0          
L_100B:
  100B  les bx, ptr [bp + 6]                    
  100E  mov ax, word ptr es:[bx + 0x7c]         
  1012  or ax, word ptr es:[bx + 0x7e]          
  1016  je 0x1037                               
  1018  push word ptr es:[bx + 0x7e]            
  101C  push word ptr es:[bx + 0x7c]            
  1020  lcall 0, 0xffff                         ; operator_delete_far
  1025  add sp, 4                               
  1028  les bx, ptr [bp + 6]                    
  102B  mov word ptr es:[bx + 0x7e], 0          
  1031  mov word ptr es:[bx + 0x7c], 0          
L_1037:
  1037  les bx, ptr [bp + 6]                    
  103A  push word ptr es:[bx + 0x82]            
  103F  push word ptr es:[bx + 0x80]            
  1044  lcall 0, 0xffff                         ; cList::Clear
  1049  add sp, 4                               
  104C  les bx, ptr [bp + 6]                    
  104F  push word ptr es:[bx + 0x86]            
  1054  push word ptr es:[bx + 0x84]            
  1059  lcall 0, 0xffff                         ; cList::Clear
  105E  add sp, 4                               
  1061  les bx, ptr [bp + 6]                    
  1064  mov ax, word ptr es:[bx + 0x88]         
  1069  or ax, word ptr es:[bx + 0x8a]          
  106E  je 0x1093                               
  1070  push word ptr es:[bx + 0x8a]            
  1075  push word ptr es:[bx + 0x88]            
  107A  lcall 0, 0xffff                         ; operator_delete_far
  107F  add sp, 4                               
  1082  les bx, ptr [bp + 6]                    
  1085  mov word ptr es:[bx + 0x8a], 0          
  108C  mov word ptr es:[bx + 0x88], 0          
L_1093:
  1093  les bx, ptr [bp + 6]                    
  1096  mov ax, word ptr es:[bx + 0x8c]         
  109B  or ax, word ptr es:[bx + 0x8e]          
  10A0  je 0x10c5                               
  10A2  push word ptr es:[bx + 0x8e]            
  10A7  push word ptr es:[bx + 0x8c]            
  10AC  lcall 0, 0xffff                         ; operator_delete_far
  10B1  add sp, 4                               
  10B4  les bx, ptr [bp + 6]                    
  10B7  mov word ptr es:[bx + 0x8e], 0          
  10BE  mov word ptr es:[bx + 0x8c], 0          
L_10C5:
  10C5  les bx, ptr [bp + 6]                    
  10C8  mov ax, word ptr es:[bx + 0x90]         
  10CD  or ax, word ptr es:[bx + 0x92]          
  10D2  je 0x10f7                               
  10D4  push word ptr es:[bx + 0x92]            
  10D9  push word ptr es:[bx + 0x90]            
  10DE  lcall 0, 0xffff                         ; operator_delete_far
  10E3  add sp, 4                               
  10E6  les bx, ptr [bp + 6]                    
  10E9  mov word ptr es:[bx + 0x92], 0          
  10F0  mov word ptr es:[bx + 0x90], 0          
L_10F7:
  10F7  push word ptr [bp + 8]                  
  10FA  push word ptr [bp + 6]                  
  10FD  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1102  add sp, 4                               
  1105  pop di                                  
  1106  pop si                                  
  1107  pop ds                                  
  1108  pop bp                                  
  1109  dec bp                                  
  110A  retf                                    

;--- cOct::vf10 (seg18:110B) ------------------------------
  110B  mov ax, ss                              
  110D  nop                                     
  110E  inc bp                                  
  110F  push bp                                 
  1110  mov bp, sp                              
  1112  push ds                                 
  1113  mov ds, ax                              
  1115  sub sp, 4                               
  1118  push si                                 
  1119  push di                                 
  111A  les bx, ptr [bp + 6]                    
  111D  mov ax, word ptr es:[bx + 0x78]         
  1121  or ax, word ptr es:[bx + 0x7a]          
  1125  je 0x1172                               
  1127  push word ptr [bp + 0xc]                
  112A  push word ptr [bp + 0xa]                
  112D  push word ptr es:[bx + 0x7a]            
  1131  push word ptr es:[bx + 0x78]            
  1135  lcall 0, 0xffff                         ; cTDiss::Update
  113A  add sp, 8                               
  113D  or ax, ax                               
  113F  je 0x1144                               
  1141  jmp 0x11d3                              
L_1144:
  1144  les bx, ptr [bp + 6]                    
  1147  mov ax, word ptr es:[bx + 0x78]         
  114B  or ax, word ptr es:[bx + 0x7a]          
  114F  je 0x11c5                               
  1151  push word ptr es:[bx + 0x7a]            
  1155  push word ptr es:[bx + 0x78]            
  1159  lcall 0, 0xffff                         ; operator_delete_far
  115E  add sp, 4                               
  1161  les bx, ptr [bp + 6]                    
  1164  mov word ptr es:[bx + 0x7a], 0          
  116A  mov word ptr es:[bx + 0x78], 0          
  1170  jmp 0x11c5                              
L_1172:
  1172  les bx, ptr [bp + 6]                    
  1175  mov ax, word ptr es:[bx + 0x74]         
  1179  or ax, word ptr es:[bx + 0x76]          
  117D  je 0x11d3                               
  117F  push word ptr [bp + 0xc]                
  1182  push word ptr [bp + 0xa]                
  1185  push word ptr es:[bx + 0x76]            
  1189  push word ptr es:[bx + 0x74]            
  118D  lcall 0, 0xffff                         ; cTDiss::Update
  1192  add sp, 8                               
  1195  or ax, ax                               
  1197  jne 0x11d3                              
  1199  les bx, ptr [bp + 6]                    
  119C  mov ax, word ptr es:[bx + 0x74]         
  11A0  or ax, word ptr es:[bx + 0x76]          
  11A4  je 0x11c5                               
  11A6  push word ptr es:[bx + 0x76]            
  11AA  push word ptr es:[bx + 0x74]            
  11AE  lcall 0, 0xffff                         ; operator_delete_far
  11B3  add sp, 4                               
  11B6  les bx, ptr [bp + 6]                    
  11B9  mov word ptr es:[bx + 0x76], 0          
  11BF  mov word ptr es:[bx + 0x74], 0          
L_11C5:
  11C5  push word ptr [bp + 8]                  
  11C8  push word ptr [bp + 6]                  
  11CB  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  11D0  add sp, 4                               
L_11D3:
  11D3  les bx, ptr [bp + 6]                    
  11D6  push word ptr es:[bx + 0x82]            
  11DB  push word ptr es:[bx + 0x80]            
  11E0  lcall 0, 0xffff                         ; cList::Count
  11E5  add sp, 4                               
  11E8  mov word ptr [bp - 6], ax               
  11EB  mov word ptr [bp - 4], 0                
  11F0  jmp 0x1246                              
L_11F2:
  11F2  push word ptr [bp + 0xc]                
  11F5  push word ptr [bp + 0xa]                
  11F8  push word ptr [bp - 4]                  
  11FB  les bx, ptr [bp + 6]                    
  11FE  push word ptr es:[bx + 0x82]            
  1203  push word ptr es:[bx + 0x80]            
  1208  les bx, ptr es:[bx + 0x80]              
  120D  mov bx, word ptr es:[bx + 2]            
  1211  lcall [bx + 0xc]                        
  1214  add sp, 6                               
  1217  push dx                                 
  1218  push ax                                 
  1219  lcall 0, 0xffff                         ; cTOver::Update
  121E  add sp, 8                               
  1221  or ax, ax                               
  1223  jne 0x1243                              
  1225  push word ptr [bp - 4]                  
  1228  les bx, ptr [bp + 6]                    
  122B  push word ptr es:[bx + 0x82]            
  1230  push word ptr es:[bx + 0x80]            
  1235  lcall 0, 0xffff                         ; cList::RemoveAt
  123A  add sp, 6                               
  123D  dec word ptr [bp - 4]                   
  1240  dec word ptr [bp - 6]                   
L_1243:
  1243  inc word ptr [bp - 4]                   
L_1246:
  1246  mov ax, word ptr [bp - 4]               
  1249  cmp ax, word ptr [bp - 6]               
  124C  jl 0x11f2                               
  124E  les bx, ptr [bp + 6]                    
  1251  mov ax, word ptr es:[bx + 0x7c]         
  1255  or ax, word ptr es:[bx + 0x7e]          
  1259  je 0x12a7                               
  125B  push word ptr [bp + 0xc]                
  125E  push word ptr [bp + 0xa]                
  1261  push word ptr es:[bx + 0x7e]            
  1265  push word ptr es:[bx + 0x7c]            
  1269  les bx, ptr es:[bx + 0x7c]              
  126D  mov bx, word ptr es:[bx + 2]            
  1271  lcall [bx + 0x18]                       
  1274  add sp, 8                               
  1277  or ax, ax                               
  1279  jne 0x12a7                              
  127B  les bx, ptr [bp + 6]                    
  127E  mov ax, word ptr es:[bx + 0x7c]         
  1282  or ax, word ptr es:[bx + 0x7e]          
  1286  je 0x12a7                               
  1288  push word ptr es:[bx + 0x7e]            
  128C  push word ptr es:[bx + 0x7c]            
  1290  lcall 0, 0xffff                         ; operator_delete_far
  1295  add sp, 4                               
  1298  les bx, ptr [bp + 6]                    
  129B  mov word ptr es:[bx + 0x7e], 0          
  12A1  mov word ptr es:[bx + 0x7c], 0          
L_12A7:
  12A7  les bx, ptr [bp + 6]                    
  12AA  mov ax, word ptr es:[bx + 0x90]         
  12AF  or ax, word ptr es:[bx + 0x92]          
  12B4  je 0x130b                               
  12B6  push word ptr [bp + 0xc]                
  12B9  push word ptr [bp + 0xa]                
  12BC  push word ptr es:[bx + 0x92]            
  12C1  push word ptr es:[bx + 0x90]            
  12C6  les bx, ptr es:[bx + 0x90]              
  12CB  mov bx, word ptr es:[bx + 2]            
  12CF  lcall [bx + 0x18]                       
  12D2  add sp, 8                               
  12D5  or ax, ax                               
  12D7  jne 0x130b                              
  12D9  les bx, ptr [bp + 6]                    
  12DC  mov ax, word ptr es:[bx + 0x90]         
  12E1  or ax, word ptr es:[bx + 0x92]          
  12E6  je 0x130b                               
  12E8  push word ptr es:[bx + 0x92]            
  12ED  push word ptr es:[bx + 0x90]            
  12F2  lcall 0, 0xffff                         ; operator_delete_far
  12F7  add sp, 4                               
  12FA  les bx, ptr [bp + 6]                    
  12FD  mov word ptr es:[bx + 0x92], 0          
  1304  mov word ptr es:[bx + 0x90], 0          
L_130B:
  130B  les bx, ptr [bp + 6]                    
  130E  push word ptr es:[bx + 0x86]            
  1313  push word ptr es:[bx + 0x84]            
  1318  lcall 0, 0xffff                         ; cList::Count
  131D  add sp, 4                               
  1320  mov word ptr [bp - 6], ax               
  1323  mov word ptr [bp - 4], 0                
  1328  jmp 0x137e                              
L_132A:
  132A  push word ptr [bp + 0xc]                
  132D  push word ptr [bp + 0xa]                
  1330  push word ptr [bp - 4]                  
  1333  les bx, ptr [bp + 6]                    
  1336  push word ptr es:[bx + 0x86]            
  133B  push word ptr es:[bx + 0x84]            
  1340  les bx, ptr es:[bx + 0x84]              
  1345  mov bx, word ptr es:[bx + 2]            
  1349  lcall [bx + 0xc]                        
  134C  add sp, 6                               
  134F  push dx                                 
  1350  push ax                                 
  1351  lcall 0, 0xffff                         ; cCloud::Tick
  1356  add sp, 8                               
  1359  or ax, ax                               
  135B  jne 0x137b                              
  135D  push word ptr [bp - 4]                  
  1360  les bx, ptr [bp + 6]                    
  1363  push word ptr es:[bx + 0x86]            
  1368  push word ptr es:[bx + 0x84]            
  136D  lcall 0, 0xffff                         ; cList::RemoveAt
  1372  add sp, 6                               
  1375  dec word ptr [bp - 4]                   
  1378  dec word ptr [bp - 6]                   
L_137B:
  137B  inc word ptr [bp - 4]                   
L_137E:
  137E  mov ax, word ptr [bp - 4]               
  1381  cmp ax, word ptr [bp - 6]               
  1384  jl 0x132a                               
  1386  les bx, ptr [bp + 6]                    
  1389  mov ax, word ptr es:[bx + 0x88]         
  138E  or ax, word ptr es:[bx + 0x8a]          
  1393  je 0x13e3                               
  1395  push word ptr [bp + 0xc]                
  1398  push word ptr [bp + 0xa]                
  139B  push word ptr es:[bx + 0x8a]            
  13A0  push word ptr es:[bx + 0x88]            
  13A5  lcall 0, 0xffff                         ; cMoon::Tick
  13AA  add sp, 8                               
  13AD  or ax, ax                               
  13AF  jne 0x13e3                              
  13B1  les bx, ptr [bp + 6]                    
  13B4  mov ax, word ptr es:[bx + 0x88]         
  13B9  or ax, word ptr es:[bx + 0x8a]          
  13BE  je 0x13e3                               
  13C0  push word ptr es:[bx + 0x8a]            
  13C5  push word ptr es:[bx + 0x88]            
  13CA  lcall 0, 0xffff                         ; operator_delete_far
  13CF  add sp, 4                               
  13D2  les bx, ptr [bp + 6]                    
  13D5  mov word ptr es:[bx + 0x8a], 0          
  13DC  mov word ptr es:[bx + 0x88], 0          
L_13E3:
  13E3  les bx, ptr [bp + 6]                    
  13E6  mov ax, word ptr es:[bx + 0x8c]         
  13EB  or ax, word ptr es:[bx + 0x8e]          
  13F0  je 0x1440                               
  13F2  push word ptr [bp + 0xc]                
  13F5  push word ptr [bp + 0xa]                
  13F8  push word ptr es:[bx + 0x8e]            
  13FD  push word ptr es:[bx + 0x8c]            
  1402  lcall 0, 0xffff                         ; cMoon::Tick
  1407  add sp, 8                               
  140A  or ax, ax                               
  140C  jne 0x1440                              
  140E  les bx, ptr [bp + 6]                    
  1411  mov ax, word ptr es:[bx + 0x8c]         
  1416  or ax, word ptr es:[bx + 0x8e]          
  141B  je 0x1440                               
  141D  push word ptr es:[bx + 0x8e]            
  1422  push word ptr es:[bx + 0x8c]            
  1427  lcall 0, 0xffff                         ; operator_delete_far
  142C  add sp, 4                               
  142F  les bx, ptr [bp + 6]                    
  1432  mov word ptr es:[bx + 0x8e], 0          
  1439  mov word ptr es:[bx + 0x8c], 0          
L_1440:
  1440  pop di                                  
  1441  pop si                                  
  1442  pop cx                                  
  1443  pop cx                                  
  1444  pop ds                                  
  1445  pop bp                                  
  1446  dec bp                                  
  1447  retf                                    

;--- sub_18_1448 (seg18:1448) ------------------------------
  1448  add al, 0                               
  144A  nop                                     
  144B  and byte ptr [bp + si], cl              
  144D  add bh, bh                              ; seg18:145B
  144F  inc word ptr [bx + si]                  
  1451  add byte ptr [bp + di + 0x43], ah       
  1454  jns 0x14b9                              
  1456  dec si                                  
  1457  dec bp                                  
  1458  and byte ptr [bp + si], ch              
  145A  add byte ptr [0x300], ch                
  145E  add byte ptr [0x200], ah                
  1462  add byte ptr [bx], dh                   
  1465  add byte ptr cs:[bp + si], bh           
  1468  add byte ptr [bx + si], al              
  146A  add byte ptr [bx + si], al              
  146C  add byte ptr [bx + si], al              
  146E  add byte ptr [bx + si], al              
  1470  add byte ptr [bx + si], al              
  1472  add byte ptr [bx + si], al              
  1474  add byte ptr [si], al                   
  1476  add byte ptr [si], al                   
  1478  add bh, bh                              ; cCycNM::vf2
  147A  inc word ptr [bx + si]                  
  147C  add byte ptr [di], al                   
  147E  add byte ptr [0x6300], bh               
  1482  inc bx                                  
  1483  jns 0x14e8                              
  1485  dec si                                  
  1486  dec bp                                  
  1487  add byte ptr [bx + si], al              
  1489  db 0xff                                 
  148A  inc word ptr [bx + si]                  
  148C  add byte ptr [bx + si], al              
  148E  add byte ptr [bp + di], al              
  1490  add byte ptr [bx + si], al              
  1492  add byte ptr [bx + si], al              
  1494  add byte ptr [bx + si], al              
  1496  add byte ptr [bx + si], al              
  1498  add byte ptr [bx + si], al              
  149A  add byte ptr [bx + si], al              
  149C  add byte ptr [si - 0x6f30], cl          
  14A0  inc bp                                  
  14A1  push bp                                 
  14A2  mov bp, sp                              
  14A4  push ds                                 
  14A5  mov ds, ax                              
  14A7  push si                                 
  14A8  push di                                 
  14A9  mov ax, word ptr [bp + 6]               
  14AC  or ax, word ptr [bp + 8]                
  14AF  je 0x14e5                               
  14B1  sub word ptr ss:[0x10], 1               
  14B7  sbb word ptr ss:[0x12], 0               
  14BD  push 0                                  
  14BF  push word ptr [bp + 8]                  
  14C2  push word ptr [bp + 6]                  
  14C5  lcall 0, 0xffff                         ; cCycOver::~cCycOver
  14CA  add sp, 6                               
  14CD  test byte ptr [bp + 0xa], 1             
  14D1  je 0x14e3                               
  14D3  push word ptr [bp + 8]                  
  14D6  push word ptr [bp + 6]                  
  14D9  lcall 0, 0xffff                         ; operator_delete
  14DE  add sp, 4                               
  14E1  jmp 0x14e7                              
L_14E3:
  14E3  jmp 0x14e7                              
L_14E5:
  14E5  xor ax, ax                              
L_14E7:
  14E7  pop di                                  
L_14E8:
  14E8  pop si                                  
  14E9  pop ds                                  
  14EA  pop bp                                  
  14EB  dec bp                                  
  14EC  retf                                    
  14ED  add byte ptr [si - 0x6f30], cl          
  14F1  inc bp                                  
  14F2  push bp                                 
  14F3  mov bp, sp                              
  14F5  push ds                                 
  14F6  mov ds, ax                              
  14F8  push si                                 
  14F9  push di                                 
  14FA  push word ptr [bp + 8]                  
  14FD  push word ptr [bp + 6]                  
  1500  lcall 0, 0xffff                         ; cObject::vf0_nop
  1505  add sp, 4                               
  1508  les bx, ptr [bp + 6]                    
  150B  mov word ptr es:[bx + 0xa], 0           
  1511  pop di                                  
  1512  pop si                                  
  1513  pop ds                                  
  1514  pop bp                                  
  1515  dec bp                                  
  1516  retf                                    

;--- dead_cColorInfo_Set (seg18:1517) ------------------------------
  1517  mov ax, ss                              
  1519  nop                                     
  151A  inc bp                                  
  151B  push bp                                 
  151C  mov bp, sp                              
  151E  push ds                                 
  151F  mov ds, ax                              
  1521  push si                                 
  1522  push di                                 
  1523  les bx, ptr [bp + 6]                    
  1526  mov ax, word ptr [bp + 0xa]             
  1529  mov word ptr es:[bx + 8], ax            
  152D  mov dx, word ptr [bp + 0xe]             
  1530  mov ax, word ptr [bp + 0xc]             
  1533  mov word ptr es:[bx + 6], dx            
  1537  mov word ptr es:[bx + 4], ax            
  153B  pop di                                  
  153C  pop si                                  
  153D  pop ds                                  
  153E  pop bp                                  
  153F  dec bp                                  
  1540  retf                                    

;--- dead_cColorInfo_SetBlend (seg18:1541) ------------------------------
  1541  mov ax, ss                              
  1543  nop                                     
  1544  inc bp                                  
  1545  push bp                                 
  1546  mov bp, sp                              
  1548  push ds                                 
  1549  mov ds, ax                              
  154B  push si                                 
  154C  push di                                 
  154D  les bx, ptr [bp + 6]                    
  1550  mov ax, word ptr [bp + 0xa]             
  1553  mov word ptr es:[bx + 8], ax            
  1557  mov ax, word ptr [bp + 0xc]             
  155A  mov word ptr es:[bx + 0xa], ax          
  155E  mov ax, word ptr [bp + 0xe]             
  1561  mov word ptr es:[bx + 0xc], ax          
  1565  mov dx, word ptr [bp + 0x12]            
  1568  mov ax, word ptr [bp + 0x10]            
  156B  mov word ptr es:[bx + 6], dx            
  156F  mov word ptr es:[bx + 4], ax            
  1573  pop di                                  
  1574  pop si                                  
  1575  pop ds                                  
  1576  pop bp                                  
  1577  dec bp                                  
  1578  retf                                    
  1579  add byte ptr [si - 0x6f30], cl          
  157D  inc bp                                  
  157E  push bp                                 
  157F  mov bp, sp                              
  1581  push ds                                 
  1582  mov ds, ax                              
  1584  sub sp, 8                               
  1587  push si                                 
  1588  push di                                 
  1589  push word ptr [bp + 8]                  
  158C  push word ptr [bp + 6]                  
  158F  lcall 0, 0xffff                         ; cList::Count
  1594  add sp, 4                               
  1597  mov word ptr [bp - 6], ax               
  159A  push ax                                 
  159B  push word ptr [bp + 0xc]                
  159E  push word ptr [bp + 0xa]                
  15A1  lcall 0, 0xffff                         ; cStream::WriteU16
  15A6  add sp, 6                               
  15A9  mov word ptr [bp - 4], 0                
  15AE  jmp 0x163b                              
L_15B1:
  15B1  push word ptr [bp - 4]                  
  15B4  push word ptr [bp + 8]                  
  15B7  push word ptr [bp + 6]                  
  15BA  les bx, ptr [bp + 6]                    
  15BD  mov bx, word ptr es:[bx + 2]            
  15C1  lcall [bx + 0xc]                        
  15C4  add sp, 6                               
  15C7  mov word ptr [bp - 8], dx               
  15CA  mov word ptr [bp - 0xa], ax             
  15CD  les bx, ptr [bp - 0xa]                  
  15D0  cmp word ptr es:[bx + 0xa], 0           
  15D5  je 0x160a                               
  15D7  mov ax, word ptr es:[bx + 8]            
  15DB  neg ax                                  
  15DD  push ax                                 
  15DE  push word ptr [bp + 0xc]                
  15E1  push word ptr [bp + 0xa]                
  15E4  lcall 0, 0xffff                         ; cStream::WriteU16
  15E9  add sp, 6                               
  15EC  les bx, ptr [bp - 0xa]                  
  15EF  push word ptr es:[bx + 0xa]             
  15F3  push word ptr [bp + 0xc]                
  15F6  push word ptr [bp + 0xa]                
  15F9  lcall 0, 0xffff                         ; cStream::WriteU16
  15FE  add sp, 6                               
  1601  les bx, ptr [bp - 0xa]                  
  1604  push word ptr es:[bx + 0xc]             
  1608  jmp 0x1611                              
L_160A:
  160A  les bx, ptr [bp - 0xa]                  
  160D  push word ptr es:[bx + 8]               
L_1611:
  1611  push word ptr [bp + 0xc]                
  1614  push word ptr [bp + 0xa]                
  1617  lcall 0, 0xffff                         ; cStream::WriteU16
  161C  add sp, 6                               
  161F  les bx, ptr [bp - 0xa]                  
  1622  push word ptr es:[bx + 6]               
  1626  push word ptr es:[bx + 4]               
  162A  push word ptr [bp + 0xc]                
  162D  push word ptr [bp + 0xa]                
  1630  lcall 0, 0xffff                         ; cStream::WriteU32
  1635  add sp, 8                               
  1638  inc word ptr [bp - 4]                   
L_163B:
  163B  mov ax, word ptr [bp - 4]               
  163E  cmp ax, word ptr [bp - 6]               
  1641  jge 0x1646                              
  1643  jmp 0x15b1                              
L_1646:
  1646  pop di                                  
  1647  pop si                                  
  1648  lea sp, [bp - 2]                        
  164B  pop ds                                  
  164C  pop bp                                  
  164D  dec bp                                  
  164E  retf                                    

;--- sub_18_164F (seg18:164F) ------------------------------
  164F  db 0xff                                 
  1650  inc word ptr [bx + si]                  
  1652  add byte ptr [bx - 0x5e0], al           
  1656  inc word ptr [bx + si]                  
  1658  add byte ptr [bx + si], al              
  165A  add byte ptr [bx + si], al              
  165C  add byte ptr [bx + si], al              
  165E  add byte ptr [bx + si], al              
  1660  add ah, bl                              
  1662  inc word ptr [bx + si]                  
  1664  add byte ptr [di], al                   
  1666  add byte ptr [bx + si], al              
  1668  add bh, bh                              
  166A  inc word ptr [0x500]                    
  166E  add byte ptr [bx + si], al              
  1670  add bh, bh                              ; seg18:164F
  1672  dec word ptr [si - 0x6f30]              
  1676  inc bp                                  
  1677  push bp                                 
  1678  mov bp, sp                              
  167A  push ds                                 
  167B  mov ds, ax                              
  167D  sub sp, 0x2a                            
  1680  push si                                 
  1681  push di                                 
  1682  mov ax, 0xffff                          ; SEG dead_cColorList_SaveToStream
  1685  mov bx, 0xffff                          ; seg18:165D
  1688  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  168D  push word ptr [bp + 8]                  
  1690  push word ptr [bp + 6]                  
  1693  lcall 0, 0xffff                         ; cList::Clear
  1698  add sp, 4                               
  169B  push word ptr [bp + 0xc]                
  169E  push word ptr [bp + 0xa]                
  16A1  lcall 0, 0xffff                         ; cStream::ReadU16
  16A6  add sp, 4                               
  16A9  mov word ptr [bp - 0x28], ax            
  16AC  mov word ptr [bp - 0x26], 0             
  16B1  jmp 0x1795                              
L_16B4:
  16B4  push 0xe                                
  16B6  lcall 0, 0xffff                         ; operator_new
  16BB  pop cx                                  
  16BC  mov word ptr [bp - 4], dx               
  16BF  mov word ptr [bp - 6], ax               
  16C2  or ax, dx                               
  16C4  je 0x1703                               
  16C6  mov word ptr [bp - 0x18], 0xe           
  16CB  les bx, ptr [bp - 6]                    
  16CE  mov word ptr es:[bx + 2], 0x82c9        
  16D4  add word ptr ss:[0x10], 1               
  16DA  adc word ptr ss:[0x12], 0               
  16E0  mov word ptr es:[bx + 2], 0x8a3a        
  16E6  add word ptr ss:[0x10], 1               
  16EC  adc word ptr ss:[0x12], 0               
  16F2  sub word ptr ss:[0x10], 2               
  16F8  sbb word ptr ss:[0x12], 0               
  16FE  mov word ptr [bp - 0x18], 6             
L_1703:
  1703  mov dx, word ptr [bp - 4]               
  1706  mov ax, word ptr [bp - 6]               
  1709  push dx                                 
  170A  push ax                                 
  170B  lcall 0, 0xffff                         ; ConstructObject
  1710  add sp, 4                               
  1713  push dx                                 
  1714  push ax                                 
  1715  push word ptr [bp + 8]                  
  1718  push word ptr [bp + 6]                  
  171B  lcall 0, 0xffff                         ; cList::Add
  1720  add sp, 8                               
  1723  mov word ptr [bp - 0x2a], dx            
  1726  mov word ptr [bp - 0x2c], ax            
  1729  push word ptr [bp + 0xc]                
  172C  push word ptr [bp + 0xa]                
  172F  lcall 0, 0xffff                         ; cStream::ReadU16
  1734  add sp, 4                               
  1737  les bx, ptr [bp - 0x2c]                 
  173A  mov word ptr es:[bx + 8], ax            
  173E  cmp word ptr es:[bx + 8], 0             
  1743  jge 0x1779                              
  1745  mov ax, word ptr es:[bx + 8]            
  1749  neg ax                                  
  174B  mov word ptr es:[bx + 8], ax            
  174F  push word ptr [bp + 0xc]                
  1752  push word ptr [bp + 0xa]                
  1755  lcall 0, 0xffff                         ; cStream::ReadU16
  175A  add sp, 4                               
  175D  les bx, ptr [bp - 0x2c]                 
  1760  mov word ptr es:[bx + 0xa], ax          
  1764  push word ptr [bp + 0xc]                
  1767  push word ptr [bp + 0xa]                
  176A  lcall 0, 0xffff                         ; cStream::ReadU16
  176F  add sp, 4                               
  1772  les bx, ptr [bp - 0x2c]                 
  1775  mov word ptr es:[bx + 0xc], ax          
L_1779:
  1779  push word ptr [bp + 0xc]                
  177C  push word ptr [bp + 0xa]                
  177F  lcall 0, 0xffff                         ; cStream::ReadU32
  1784  add sp, 4                               
  1787  les bx, ptr [bp - 0x2c]                 
  178A  mov word ptr es:[bx + 6], dx            
  178E  mov word ptr es:[bx + 4], ax            
  1792  inc word ptr [bp - 0x26]                
L_1795:
  1795  mov ax, word ptr [bp - 0x26]            
  1798  cmp ax, word ptr [bp - 0x28]            
  179B  jge 0x17a0                              
  179D  jmp 0x16b4                              
L_17A0:
  17A0  mov ax, word ptr [bp - 0x24]            
  17A3  mov word ptr ss:[0x14], ax              
  17A7  pop di                                  
  17A8  pop si                                  
  17A9  lea sp, [bp - 2]                        
  17AC  pop ds                                  
  17AD  pop bp                                  
  17AE  dec bp                                  
  17AF  retf                                    

;--- sub_18_17B0 (seg18:17B0) ------------------------------
  17B0  db 0xff                                 
  17B1  inc word ptr [bx + si]                  
  17B3  add byte ptr [bx - 0x5e0], al           
  17B7  inc word ptr [bx + si]                  
  17B9  add byte ptr [bx + si], al              
  17BB  add byte ptr [bx + si], al              
  17BD  add byte ptr [bx + si], al              
  17BF  add byte ptr [bx + si], al              
  17C1  add ah, bl                              
  17C3  inc word ptr [bx + si]                  
  17C5  add byte ptr [di], al                   
  17C7  add byte ptr [bx + si], al              
  17C9  add bh, bh                              
  17CB  inc word ptr [0x500]                    
  17CF  add byte ptr [bx + si], al              
  17D1  add bh, bh                              ; seg18:17B0
  17D3  dec word ptr [si - 0x6f30]              
  17D7  inc bp                                  
  17D8  push bp                                 
  17D9  mov bp, sp                              
  17DB  push ds                                 
  17DC  mov ds, ax                              
  17DE  sub sp, 0x46                            
  17E1  push si                                 
  17E2  push di                                 
  17E3  mov ax, 0xffff                          ; SEG dead_cColorList_SaveToStream
  17E6  mov bx, 0xffff                          ; seg18:17BE
  17E9  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  17EE  mov word ptr [bp - 0x26], 0             
  17F3  mov word ptr [bp - 0x28], 0             
  17F8  push ss                                 
  17F9  lea ax, [bp - 0x48]                     
  17FC  push ax                                 
  17FD  lcall 0, 0xffff                         ; PushErrorFrame
  1802  add sp, 4                               
  1805  push ss                                 
  1806  lea ax, [bp - 0x46]                     
  1809  push ax                                 
  180A  lcall 0, 0xffff                         ; rtl_setjmp
  180F  or ax, ax                               
  1811  je 0x1816                               
  1813  jmp 0x18d5                              
L_1816:
  1816  push 0xe                                
  1818  lcall 0, 0xffff                         ; operator_new
  181D  pop cx                                  
  181E  mov word ptr [bp - 4], dx               
  1821  mov word ptr [bp - 6], ax               
  1824  or ax, dx                               
  1826  je 0x1865                               
  1828  mov word ptr [bp - 0x18], 0xe           
  182D  les bx, ptr [bp - 6]                    
  1830  mov word ptr es:[bx + 2], 0x82c9        
  1836  add word ptr ss:[0x10], 1               
  183C  adc word ptr ss:[0x12], 0               
  1842  mov word ptr es:[bx + 2], 0x8a3a        
  1848  add word ptr ss:[0x10], 1               
  184E  adc word ptr ss:[0x12], 0               
  1854  sub word ptr ss:[0x10], 2               
  185A  sbb word ptr ss:[0x12], 0               
  1860  mov word ptr [bp - 0x18], 6             
L_1865:
  1865  mov dx, word ptr [bp - 4]               
  1868  mov ax, word ptr [bp - 6]               
  186B  push dx                                 
  186C  push ax                                 
  186D  lcall 0, 0xffff                         ; ConstructObject
  1872  add sp, 4                               
  1875  mov word ptr [bp - 0x26], dx            
  1878  mov word ptr [bp - 0x28], ax            
  187B  les bx, ptr [bp - 0x28]                 
  187E  mov dx, word ptr [bp + 0xc]             
  1881  mov ax, word ptr [bp + 0xa]             
  1884  mov word ptr es:[bx + 6], dx            
  1888  mov word ptr es:[bx + 4], ax            
  188C  mov ax, word ptr [bp + 0xe]             
  188F  mov word ptr es:[bx + 8], ax            
  1893  push dx                                 
  1894  push word ptr [bp + 0xa]                
  1897  push word ptr [bp + 8]                  
  189A  push word ptr [bp + 6]                  
  189D  lcall 0, 0xffff                         ; dead_cColorList_IndexAfterTime
  18A2  add sp, 8                               
  18A5  mov word ptr [bp - 0x2a], ax            
  18A8  push ax                                 
  18A9  push word ptr [bp + 8]                  
  18AC  push word ptr [bp + 6]                  
  18AF  lcall 0, 0xffff                         ; cList::InsertGap
  18B4  add sp, 6                               
  18B7  push word ptr [bp - 0x26]               
  18BA  push word ptr [bp - 0x28]               
  18BD  push word ptr [bp - 0x2a]               
  18C0  push word ptr [bp + 8]                  
  18C3  push word ptr [bp + 6]                  
  18C6  lcall 0, 0xffff                         ; cList::SetAt
  18CB  add sp, 0xa                             
  18CE  lcall 0, 0xffff                         ; PopErrorFrame
  18D3  jmp 0x190a                              
L_18D5:
  18D5  mov ax, word ptr [bp - 0x28]            
  18D8  or ax, word ptr [bp - 0x26]             
  18DB  je 0x18eb                               
  18DD  push word ptr [bp - 0x26]               
  18E0  push word ptr [bp - 0x28]               
  18E3  lcall 0, 0xffff                         ; operator_delete_far
  18E8  add sp, 4                               
L_18EB:
  18EB  cmp byte ptr [bp - 0x47], 0             
  18EF  je 0x190a                               
  18F1  lcall 0, 0xffff                         ; PopErrorFrame
  18F6  push word ptr [0x9860]                  
  18FA  push word ptr [0x985e]                  
  18FE  push word ptr [0x985c]                  
  1902  lcall 0, 0xffff                         ; rtl_throw_helper
  1907  add sp, 6                               
L_190A:
  190A  mov ax, word ptr [bp - 0x24]            
  190D  mov word ptr ss:[0x14], ax              
  1911  pop di                                  
  1912  pop si                                  
  1913  lea sp, [bp - 2]                        
  1916  pop ds                                  
  1917  pop bp                                  
  1918  dec bp                                  
  1919  retf                                    

;--- dead_cColorList_IndexAfterTime (seg18:191A) ------------------------------
  191A  mov ax, ss                              
  191C  nop                                     
  191D  inc bp                                  
  191E  push bp                                 
  191F  mov bp, sp                              
  1921  push ds                                 
  1922  mov ds, ax                              
  1924  sub sp, 8                               
  1927  push si                                 
  1928  push di                                 
  1929  push word ptr [bp + 8]                  
  192C  push word ptr [bp + 6]                  
  192F  lcall 0, 0xffff                         ; cList::Count
  1934  add sp, 4                               
  1937  mov word ptr [bp - 0xa], ax             
  193A  mov word ptr [bp - 8], 0                
  193F  jmp 0x197c                              
L_1941:
  1941  push word ptr [bp - 8]                  
  1944  push word ptr [bp + 8]                  
  1947  push word ptr [bp + 6]                  
  194A  les bx, ptr [bp + 6]                    
  194D  mov bx, word ptr es:[bx + 2]            
  1951  lcall [bx + 0xc]                        
  1954  add sp, 6                               
  1957  mov word ptr [bp - 4], dx               
  195A  mov word ptr [bp - 6], ax               
  195D  les bx, ptr [bp - 6]                    
  1960  mov dx, word ptr es:[bx + 6]            
  1964  mov ax, word ptr es:[bx + 4]            
  1968  cmp dx, word ptr [bp + 0xc]             
  196B  jl 0x1979                               
  196D  jg 0x1974                               
  196F  cmp ax, word ptr [bp + 0xa]             
  1972  jbe 0x1979                              
L_1974:
  1974  mov ax, word ptr [bp - 8]               
  1977  jmp 0x1987                              
L_1979:
  1979  inc word ptr [bp - 8]                   
L_197C:
  197C  mov ax, word ptr [bp - 8]               
  197F  cmp ax, word ptr [bp - 0xa]             
  1982  jl 0x1941                               
  1984  mov ax, word ptr [bp - 0xa]             
L_1987:
  1987  pop di                                  
  1988  pop si                                  
  1989  lea sp, [bp - 2]                        
  198C  pop ds                                  
  198D  pop bp                                  
  198E  dec bp                                  
  198F  retf                                    

;--- sub_18_1990 (seg18:1990) ------------------------------
  1990  add al, 0                               
  1992  nop                                     
  1993  and byte ptr [bp + si], cl              
  1995  add bh, bh                              ; seg18:19A7
  1997  inc word ptr [bx + si]                  
  1999  add byte ptr [bp + di + 0x43], ah       
  199C  outsw dx, word ptr [si]                 
  199D  insb byte ptr es:[di], dx               
  199E  outsw dx, word ptr [si]                 
  199F  jb 0x19ea                               
  19A1  outsb dx, byte ptr [si]                 
  19A2  outsd dx, dword ptr [si]                
  19A4  and byte ptr [bp + si], ch              
  19A6  add byte ptr [0x300], cl                
  19AA  add byte ptr [0x200], ah                
  19AE  add byte ptr [bx], dh                   
  19B1  xor al, byte ptr [bx + si]              
  19B3  add byte ptr ds:[bx + si], al           
  19B6  add byte ptr [bx + si], al              
  19B8  add byte ptr [bx + si], al              
  19BA  add byte ptr [bx + si], al              
  19BC  add byte ptr [bx + si], al              
  19BE  add byte ptr [bx + si], al              
  19C0  add byte ptr [bp + si], al              
  19C2  add byte ptr [bp + si], al              
  19C4  add bh, bh                              ; cColorInfo::vf2
  19C6  inc word ptr [bx + si]                  
  19C8  add byte ptr [di], al                   
  19CA  add byte ptr [bp + si], al              
  19CD  arpl word ptr [bp + di + 0x6f], ax      ; " Intl."
  19D0  insb byte ptr es:[di], dx               
  19D1  outsw dx, word ptr [si]                 
  19D2  jb 0x1a1d                               
  19D4  outsb dx, byte ptr [si]                 
  19D5  outsd dx, dword ptr [si]                
  19D7  add byte ptr [bx + si], al              
  19D9  db 0xff                                 
  19DA  inc word ptr [bx + si]                  
  19DC  add byte ptr [bx + si], al              
  19DE  add byte ptr [bp + di], al              
  19E0  add byte ptr [bx + si], al              
  19E2  add byte ptr [bx + si], al              
  19E4  add byte ptr [bx + si], al              
  19E6  add byte ptr [bx + si], al              
  19E8  add byte ptr [bx + si], al              
L_19EA:
  19EA  add byte ptr [bx + si], al              
  19EC  add byte ptr [si - 0x6f30], cl          
  19F0  inc bp                                  
  19F1  push bp                                 
  19F2  mov bp, sp                              
  19F4  push ds                                 
  19F5  mov ds, ax                              
  19F7  push si                                 
  19F8  push di                                 
  19F9  mov ax, word ptr [bp + 6]               
  19FC  or ax, word ptr [bp + 8]                
  19FF  je 0x1a35                               
  1A01  sub word ptr ss:[0x10], 1               
  1A07  sbb word ptr ss:[0x12], 0               
  1A0D  push 0                                  
  1A0F  push word ptr [bp + 8]                  
  1A12  push word ptr [bp + 6]                  
  1A15  lcall 0, 0xffff                         ; cObject::~cObject
  1A1A  add sp, 6                               
L_1A1D:
  1A1D  test byte ptr [bp + 0xa], 1             
  1A21  je 0x1a33                               
  1A23  push word ptr [bp + 8]                  
  1A26  push word ptr [bp + 6]                  
  1A29  lcall 0, 0xffff                         ; operator_delete
  1A2E  add sp, 4                               
  1A31  jmp 0x1a37                              
L_1A33:
  1A33  jmp 0x1a37                              
L_1A35:
  1A35  xor ax, ax                              
L_1A37:
  1A37  pop di                                  
  1A38  pop si                                  
  1A39  pop ds                                  
  1A3A  pop bp                                  
  1A3B  dec bp                                  
  1A3C  retf                                    
  1A3D  add bh, bh                              ; seg7:09A1
  1A3F  inc word ptr [bx + si]                  
  1A41  add byte ptr [bx - 0x5e0], al           
  1A45  inc word ptr [bx + si]                  
  1A47  add byte ptr [bx + si], al              
  1A49  add byte ptr [bx + si], al              
  1A4B  add byte ptr [bx + si], al              
  1A4D  add byte ptr [bx + si], al              
  1A4F  add ah, bl                              
  1A51  inc word ptr [bx + si]                  
  1A53  add byte ptr [di], al                   
  1A55  add byte ptr [bx + si], al              
  1A57  add bh, bh                              
  1A59  inc word ptr [0x500]                    
  1A5D  add byte ptr [bx + si], al              
  1A5F  add bh, bh                              ; seg18:1A3E
  1A61  dec word ptr [si - 0x6f30]              
  1A65  inc bp                                  
  1A66  push bp                                 
  1A67  mov bp, sp                              
  1A69  push ds                                 
  1A6A  mov ds, ax                              
  1A6C  sub sp, 0x44                            
  1A6F  push si                                 
  1A70  push di                                 
  1A71  mov ax, 0xffff                          ; SEG seg18:1A3E
  1A74  mov bx, 0xffff                          ; seg18:1A4C
  1A77  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1A7C  mov word ptr [bp - 0x26], 0             
  1A81  mov word ptr [bp - 0x28], 0             
  1A86  push ss                                 
  1A87  lea ax, [bp - 0x46]                     
  1A8A  push ax                                 
  1A8B  lcall 0, 0xffff                         ; PushErrorFrame
  1A90  add sp, 4                               
  1A93  push ss                                 
  1A94  lea ax, [bp - 0x44]                     
  1A97  push ax                                 
  1A98  lcall 0, 0xffff                         ; rtl_setjmp
  1A9D  or ax, ax                               
  1A9F  je 0x1aa4                               
  1AA1  jmp 0x1b25                              
L_1AA4:
  1AA4  push 8                                  
  1AA6  lcall 0, 0xffff                         ; operator_new
  1AAB  pop cx                                  
  1AAC  mov word ptr [bp - 4], dx               
  1AAF  mov word ptr [bp - 6], ax               
  1AB2  or ax, dx                               
  1AB4  je 0x1af3                               
  1AB6  mov word ptr [bp - 0x18], 0xe           
  1ABB  les bx, ptr [bp - 6]                    
  1ABE  mov word ptr es:[bx + 2], 0x82c9        
  1AC4  add word ptr ss:[0x10], 1               
  1ACA  adc word ptr ss:[0x12], 0               
  1AD0  mov word ptr es:[bx + 2], 0x85ee        
  1AD6  add word ptr ss:[0x10], 1               
  1ADC  adc word ptr ss:[0x12], 0               
  1AE2  sub word ptr ss:[0x10], 2               
  1AE8  sbb word ptr ss:[0x12], 0               
  1AEE  mov word ptr [bp - 0x18], 6             
L_1AF3:
  1AF3  mov dx, word ptr [bp - 4]               
  1AF6  mov ax, word ptr [bp - 6]               
  1AF9  push dx                                 
  1AFA  push ax                                 
  1AFB  lcall 0, 0xffff                         ; ConstructObject
  1B00  add sp, 4                               
  1B03  mov word ptr [bp - 0x26], dx            
  1B06  mov word ptr [bp - 0x28], ax            
  1B09  les bx, ptr [bp + 6]                    
  1B0C  push word ptr es:[bx + 6]               
  1B10  push word ptr es:[bx + 4]               
  1B14  push dx                                 
  1B15  push ax                                 
  1B16  lcall 0, 0xffff                         ; cPoint::LoadFromStream
  1B1B  add sp, 8                               
  1B1E  lcall 0, 0xffff                         ; PopErrorFrame
  1B23  jmp 0x1b64                              
L_1B25:
  1B25  mov ax, word ptr [bp - 0x28]            
  1B28  or ax, word ptr [bp - 0x26]             
  1B2B  je 0x1b45                               
  1B2D  push word ptr [bp - 0x26]               
  1B30  push word ptr [bp - 0x28]               
  1B33  lcall 0, 0xffff                         ; operator_delete_far
  1B38  add sp, 4                               
  1B3B  mov word ptr [bp - 0x26], 0             
  1B40  mov word ptr [bp - 0x28], 0             
L_1B45:
  1B45  cmp byte ptr [bp - 0x45], 0             
  1B49  je 0x1b64                               
  1B4B  lcall 0, 0xffff                         ; PopErrorFrame
  1B50  push word ptr [0x9860]                  
  1B54  push word ptr [0x985e]                  
  1B58  push word ptr [0x985c]                  
  1B5C  lcall 0, 0xffff                         ; rtl_throw_helper
  1B61  add sp, 6                               
L_1B64:
  1B64  mov dx, word ptr [bp - 0x26]            
  1B67  mov ax, word ptr [bp - 0x28]            
  1B6A  mov bx, word ptr [bp - 0x24]            
  1B6D  mov word ptr ss:[0x14], bx              
  1B72  pop di                                  
  1B73  pop si                                  
  1B74  lea sp, [bp - 2]                        
  1B77  pop ds                                  
  1B78  pop bp                                  
  1B79  dec bp                                  
  1B7A  retf                                    

;--- cPointList::RecordSize (seg18:1B7B) ------------------------------
  1B7B  mov ax, ss                              
  1B7D  nop                                     
  1B7E  push ds                                 
  1B7F  mov ds, ax                              
  1B81  push si                                 
  1B82  push di                                 
  1B83  lcall 0, 0xffff                         ; PointRecordSize
  1B88  pop di                                  
  1B89  pop si                                  
  1B8A  pop ds                                  
  1B8B  retf                                    

;--- cRect::vf0 (seg18:1B8C) ------------------------------
  1B8C  mov ax, ss                              
  1B8E  nop                                     
  1B8F  inc bp                                  
  1B90  push bp                                 
  1B91  mov bp, sp                              
  1B93  push ds                                 
  1B94  mov ds, ax                              
  1B96  push si                                 
  1B97  push di                                 
  1B98  push word ptr [bp + 8]                  
  1B9B  push word ptr [bp + 6]                  
  1B9E  lcall 0, 0xffff                         ; cObject::vf0_nop
  1BA3  add sp, 4                               
  1BA6  les bx, ptr [bp + 6]                    
  1BA9  mov word ptr es:[bx + 4], 0             
  1BAF  mov word ptr es:[bx + 6], 0             
  1BB5  mov word ptr es:[bx + 8], 1             
  1BBB  mov word ptr es:[bx + 0xa], 1           
  1BC1  pop di                                  
  1BC2  pop si                                  
  1BC3  pop ds                                  
  1BC4  pop bp                                  
  1BC5  dec bp                                  
  1BC6  retf                                    

;--- cRect::Set (seg18:1BC7) ------------------------------
  1BC7  mov ax, ss                              
  1BC9  nop                                     
  1BCA  inc bp                                  
  1BCB  push bp                                 
  1BCC  mov bp, sp                              
  1BCE  push ds                                 
  1BCF  mov ds, ax                              
  1BD1  push si                                 
  1BD2  push di                                 
  1BD3  les bx, ptr [bp + 6]                    
  1BD6  mov ax, word ptr [bp + 0xa]             
  1BD9  mov word ptr es:[bx + 4], ax            
  1BDD  mov ax, word ptr [bp + 0xc]             
  1BE0  mov word ptr es:[bx + 6], ax            
  1BE4  mov ax, word ptr [bp + 0xe]             
  1BE7  mov word ptr es:[bx + 8], ax            
  1BEB  mov ax, word ptr [bp + 0x10]            
  1BEE  mov word ptr es:[bx + 0xa], ax          
  1BF2  pop di                                  
  1BF3  pop si                                  
  1BF4  pop ds                                  
  1BF5  pop bp                                  
  1BF6  dec bp                                  
  1BF7  retf                                    

;--- cRect::Offset (seg18:1BF8) ------------------------------
  1BF8  mov ax, ss                              
  1BFA  nop                                     
  1BFB  inc bp                                  
  1BFC  push bp                                 
  1BFD  mov bp, sp                              
  1BFF  push ds                                 
  1C00  mov ds, ax                              
  1C02  push si                                 
  1C03  push di                                 
  1C04  mov dx, word ptr [bp + 0xa]             
  1C07  mov cx, word ptr [bp + 0xc]             
  1C0A  les bx, ptr [bp + 6]                    
  1C0D  add word ptr es:[bx + 4], dx            
  1C11  add word ptr es:[bx + 8], dx            
  1C15  add word ptr es:[bx + 6], cx            
  1C19  add word ptr es:[bx + 0xa], cx          
  1C1D  pop di                                  
  1C1E  pop si                                  
  1C1F  pop ds                                  
  1C20  pop bp                                  
  1C21  dec bp                                  
  1C22  retf                                    

;--- dead_cRect_SaveToStream (seg18:1C23) ------------------------------
  1C23  mov ax, ss                              
  1C25  nop                                     
  1C26  inc bp                                  
  1C27  push bp                                 
  1C28  mov bp, sp                              
  1C2A  push ds                                 
  1C2B  mov ds, ax                              
  1C2D  push si                                 
  1C2E  push di                                 
  1C2F  les bx, ptr [bp + 6]                    
  1C32  push word ptr es:[bx + 4]               
  1C36  push word ptr [bp + 0xc]                
  1C39  push word ptr [bp + 0xa]                
  1C3C  lcall 0, 0xffff                         ; cStream::WriteU16
  1C41  add sp, 6                               
  1C44  les bx, ptr [bp + 6]                    
  1C47  push word ptr es:[bx + 6]               
  1C4B  push word ptr [bp + 0xc]                
  1C4E  push word ptr [bp + 0xa]                
  1C51  lcall 0, 0xffff                         ; cStream::WriteU16
  1C56  add sp, 6                               
  1C59  les bx, ptr [bp + 6]                    
  1C5C  push word ptr es:[bx + 8]               
  1C60  push word ptr [bp + 0xc]                
  1C63  push word ptr [bp + 0xa]                
  1C66  lcall 0, 0xffff                         ; cStream::WriteU16
  1C6B  add sp, 6                               
  1C6E  les bx, ptr [bp + 6]                    
  1C71  push word ptr es:[bx + 0xa]             
  1C75  push word ptr [bp + 0xc]                
  1C78  push word ptr [bp + 0xa]                
  1C7B  lcall 0, 0xffff                         ; cStream::WriteU16
  1C80  add sp, 6                               
  1C83  pop di                                  
  1C84  pop si                                  
  1C85  pop ds                                  
  1C86  pop bp                                  
  1C87  dec bp                                  
  1C88  retf                                    

;--- cRect::LoadFromStream (seg18:1C89) ------------------------------
  1C89  mov ax, ss                              
  1C8B  nop                                     
  1C8C  inc bp                                  
  1C8D  push bp                                 
  1C8E  mov bp, sp                              
  1C90  push ds                                 
  1C91  mov ds, ax                              
  1C93  push si                                 
  1C94  push di                                 
  1C95  push word ptr [bp + 0xc]                
  1C98  push word ptr [bp + 0xa]                
  1C9B  lcall 0, 0xffff                         ; cStream::ReadU16
  1CA0  add sp, 4                               
  1CA3  les bx, ptr [bp + 6]                    
  1CA6  mov word ptr es:[bx + 4], ax            
  1CAA  push word ptr [bp + 0xc]                
  1CAD  push word ptr [bp + 0xa]                
  1CB0  lcall 0, 0xffff                         ; cStream::ReadU16
  1CB5  add sp, 4                               
  1CB8  les bx, ptr [bp + 6]                    
  1CBB  mov word ptr es:[bx + 6], ax            
  1CBF  push word ptr [bp + 0xc]                
  1CC2  push word ptr [bp + 0xa]                
  1CC5  lcall 0, 0xffff                         ; cStream::ReadU16
  1CCA  add sp, 4                               
  1CCD  les bx, ptr [bp + 6]                    
  1CD0  mov word ptr es:[bx + 8], ax            
  1CD4  push word ptr [bp + 0xc]                
  1CD7  push word ptr [bp + 0xa]                
  1CDA  lcall 0, 0xffff                         ; cStream::ReadU16
  1CDF  add sp, 4                               
  1CE2  les bx, ptr [bp + 6]                    
  1CE5  mov word ptr es:[bx + 0xa], ax          
  1CE9  pop di                                  
  1CEA  pop si                                  
  1CEB  pop ds                                  
  1CEC  pop bp                                  
  1CED  dec bp                                  
  1CEE  retf                                    

;--- cRect::CopyOut (seg18:1CEF) ------------------------------
  1CEF  mov ax, ss                              
  1CF1  nop                                     
  1CF2  inc bp                                  
  1CF3  push bp                                 
  1CF4  mov bp, sp                              
  1CF6  push ds                                 
  1CF7  mov ds, ax                              
  1CF9  push si                                 
  1CFA  push di                                 
  1CFB  push word ptr [bp + 8]                  
  1CFE  push word ptr [bp + 6]                  
  1D01  mov ax, word ptr [bp + 0xa]             
  1D04  add ax, 4                               
  1D07  push word ptr [bp + 0xc]                
  1D0A  push ax                                 
  1D0B  mov cx, 8                               
  1D0E  lcall 0, 0xffff                         ; rtl_memcpy
  1D13  mov dx, word ptr [bp + 8]               
  1D16  mov ax, word ptr [bp + 6]               
  1D19  pop di                                  
  1D1A  pop si                                  
  1D1B  pop ds                                  
  1D1C  pop bp                                  
  1D1D  dec bp                                  
  1D1E  retf                                    

;--- cRect::SetRect (seg18:1D1F) ------------------------------
  1D1F  mov ax, ss                              
  1D21  nop                                     
  1D22  inc bp                                  
  1D23  push bp                                 
  1D24  mov bp, sp                              
  1D26  push ds                                 
  1D27  mov ds, ax                              
  1D29  push si                                 
  1D2A  push di                                 
  1D2B  mov ax, word ptr [bp + 6]               
  1D2E  add ax, 4                               
  1D31  push word ptr [bp + 8]                  
  1D34  push ax                                 
  1D35  lea ax, [bp + 0xa]                      
  1D38  push ss                                 
  1D39  push ax                                 
  1D3A  mov cx, 8                               
  1D3D  lcall 0, 0xffff                         ; rtl_memcpy
  1D42  pop di                                  
  1D43  pop si                                  
  1D44  pop ds                                  
  1D45  pop bp                                  
  1D46  dec bp                                  
  1D47  retf                                    

;--- cRect::SetFrom (seg18:1D48) ------------------------------
  1D48  mov ax, ss                              
  1D4A  nop                                     
  1D4B  inc bp                                  
  1D4C  push bp                                 
  1D4D  mov bp, sp                              
  1D4F  push ds                                 
  1D50  mov ds, ax                              
  1D52  push si                                 
  1D53  push di                                 
  1D54  push word ptr [bp + 0x10]               
  1D57  push word ptr [bp + 0xe]                
  1D5A  push word ptr [bp + 0xc]                
  1D5D  push word ptr [bp + 0xa]                
  1D60  push word ptr [bp + 8]                  
  1D63  push word ptr [bp + 6]                  
  1D66  push cs                                 
  1D67  call 0x1bc7                             
  1D6A  add sp, 0xc                             
  1D6D  pop di                                  
  1D6E  pop si                                  
  1D6F  pop ds                                  
  1D70  pop bp                                  
  1D71  dec bp                                  
  1D72  retf                                    

;--- cRect::SetExtent (seg18:1D73) ------------------------------
  1D73  mov ax, ss                              
  1D75  nop                                     
  1D76  inc bp                                  
  1D77  push bp                                 
  1D78  mov bp, sp                              
  1D7A  push ds                                 
  1D7B  mov ds, ax                              
  1D7D  push si                                 
  1D7E  push di                                 
  1D7F  push word ptr [bp + 0xc]                
  1D82  push word ptr [bp + 0xa]                
  1D85  lcall 0, 0xffff                         ; cRect::Bottom
  1D8A  add sp, 4                               
  1D8D  push ax                                 
  1D8E  push word ptr [bp + 0xc]                
  1D91  push word ptr [bp + 0xa]                
  1D94  lcall 0, 0xffff                         ; cRect::Right
  1D99  add sp, 4                               
  1D9C  push ax                                 
  1D9D  push word ptr [bp + 0xc]                
  1DA0  push word ptr [bp + 0xa]                
  1DA3  lcall 0, 0xffff                         ; cRect::Top
  1DA8  add sp, 4                               
  1DAB  push ax                                 
  1DAC  push word ptr [bp + 0xc]                
  1DAF  push word ptr [bp + 0xa]                
  1DB2  lcall 0, 0xffff                         ; cRect::Left
  1DB7  add sp, 4                               
  1DBA  push ax                                 
  1DBB  push word ptr [bp + 8]                  
  1DBE  push word ptr [bp + 6]                  
  1DC1  push cs                                 
  1DC2  call 0x1bc7                             
  1DC5  add sp, 0xc                             
  1DC8  pop di                                  
  1DC9  pop si                                  
  1DCA  pop ds                                  
  1DCB  pop bp                                  
  1DCC  dec bp                                  
  1DCD  retf                                    

;--- cRect::Copy (seg18:1DCE) ------------------------------
  1DCE  mov ax, ss                              
  1DD0  nop                                     
  1DD1  inc bp                                  
  1DD2  push bp                                 
  1DD3  mov bp, sp                              
  1DD5  push ds                                 
  1DD6  mov ds, ax                              
  1DD8  push si                                 
  1DD9  push di                                 
  1DDA  mov ax, word ptr [bp + 0xa]             
  1DDD  add ax, 4                               
  1DE0  push word ptr [bp + 0xc]                
  1DE3  push ax                                 
  1DE4  mov ax, word ptr [bp + 6]               
  1DE7  add ax, 4                               
  1DEA  push word ptr [bp + 8]                  
  1DED  push ax                                 
  1DEE  mov cx, 8                               
  1DF1  lcall 0, 0xffff                         ; rtl_memcpy
  1DF6  pop di                                  
  1DF7  pop si                                  
  1DF8  pop ds                                  
  1DF9  pop bp                                  
  1DFA  dec bp                                  
  1DFB  retf                                    

;--- cRect::Top (seg18:1DFC) ------------------------------
  1DFC  mov ax, ss                              
  1DFE  nop                                     
  1DFF  inc bp                                  
  1E00  push bp                                 
  1E01  mov bp, sp                              
  1E03  push ds                                 
  1E04  mov ds, ax                              
  1E06  push si                                 
  1E07  push di                                 
  1E08  les bx, ptr [bp + 6]                    
  1E0B  mov ax, word ptr es:[bx + 6]            
  1E0F  pop di                                  
  1E10  pop si                                  
  1E11  pop ds                                  
  1E12  pop bp                                  
  1E13  dec bp                                  
  1E14  retf                                    

;--- cRect::Left (seg18:1E15) ------------------------------
  1E15  mov ax, ss                              
  1E17  nop                                     
  1E18  inc bp                                  
  1E19  push bp                                 
  1E1A  mov bp, sp                              
  1E1C  push ds                                 
  1E1D  mov ds, ax                              
  1E1F  push si                                 
  1E20  push di                                 
  1E21  les bx, ptr [bp + 6]                    
  1E24  mov ax, word ptr es:[bx + 4]            
  1E28  pop di                                  
  1E29  pop si                                  
  1E2A  pop ds                                  
  1E2B  pop bp                                  
  1E2C  dec bp                                  
  1E2D  retf                                    

;--- cRect::Right (seg18:1E2E) ------------------------------
  1E2E  mov ax, ss                              
  1E30  nop                                     
  1E31  inc bp                                  
  1E32  push bp                                 
  1E33  mov bp, sp                              
  1E35  push ds                                 
  1E36  mov ds, ax                              
  1E38  push si                                 
  1E39  push di                                 
  1E3A  les bx, ptr [bp + 6]                    
  1E3D  mov ax, word ptr es:[bx + 8]            
  1E41  pop di                                  
  1E42  pop si                                  
  1E43  pop ds                                  
  1E44  pop bp                                  
  1E45  dec bp                                  
  1E46  retf                                    

;--- cRect::Bottom (seg18:1E47) ------------------------------
  1E47  mov ax, ss                              
  1E49  nop                                     
  1E4A  inc bp                                  
  1E4B  push bp                                 
  1E4C  mov bp, sp                              
  1E4E  push ds                                 
  1E4F  mov ds, ax                              
  1E51  push si                                 
  1E52  push di                                 
  1E53  les bx, ptr [bp + 6]                    
  1E56  mov ax, word ptr es:[bx + 0xa]          
  1E5A  pop di                                  
  1E5B  pop si                                  
  1E5C  pop ds                                  
  1E5D  pop bp                                  
  1E5E  dec bp                                  
  1E5F  retf                                    

;--- cRect::Intersect (seg18:1E60) ------------------------------
  1E60  mov ax, ss                              
  1E62  nop                                     
  1E63  inc bp                                  
  1E64  push bp                                 
  1E65  mov bp, sp                              
  1E67  push ds                                 
  1E68  mov ds, ax                              
  1E6A  sub sp, 0x18                            
  1E6D  push si                                 
  1E6E  push di                                 
  1E6F  push word ptr [bp + 0xc]                
  1E72  push word ptr [bp + 0xa]                
  1E75  push ss                                 
  1E76  lea ax, [bp - 0xa]                      
  1E79  push ax                                 
  1E7A  push cs                                 
  1E7B  call 0x1cef                             
  1E7E  add sp, 8                               
  1E81  push word ptr [bp + 8]                  
  1E84  push word ptr [bp + 6]                  
  1E87  push ss                                 
  1E88  lea ax, [bp - 0x12]                     
  1E8B  push ax                                 
  1E8C  push cs                                 
  1E8D  call 0x1cef                             
  1E90  add sp, 8                               
  1E93  push ss                                 
  1E94  lea ax, [bp - 0x1a]                     
  1E97  push ax                                 
  1E98  push ss                                 
  1E99  lea ax, [bp - 0x12]                     
  1E9C  push ax                                 
  1E9D  push ss                                 
  1E9E  lea ax, [bp - 0xa]                      
  1EA1  push ax                                 
  1EA2  lcall 0, 0xffff                         ; USER.IntersectRect
  1EA7  or ax, ax                               
  1EA9  je 0x1eca                               
  1EAB  lea ax, [bp - 0x1a]                     
  1EAE  mov dx, ss                              
  1EB0  mov cx, 8                               
  1EB3  lcall 0, 0xffff                         ; rtl_push_struct_arg
  1EB8  push word ptr [bp + 0x10]               
  1EBB  push word ptr [bp + 0xe]                
  1EBE  push cs                                 
  1EBF  call 0x1d48                             
  1EC2  add sp, 0xc                             
  1EC5  mov ax, 1                               
  1EC8  jmp 0x1ee6                              
L_1ECA:
  1ECA  lea ax, [bp - 0x1a]                     
  1ECD  mov dx, ss                              
  1ECF  mov cx, 8                               
  1ED2  lcall 0, 0xffff                         ; rtl_push_struct_arg
  1ED7  push word ptr [bp + 0x10]               
  1EDA  push word ptr [bp + 0xe]                
  1EDD  push cs                                 
  1EDE  call 0x1d48                             
  1EE1  add sp, 0xc                             
  1EE4  xor ax, ax                              
L_1EE6:
  1EE6  pop di                                  
  1EE7  pop si                                  
  1EE8  lea sp, [bp - 2]                        
  1EEB  pop ds                                  
  1EEC  pop bp                                  
  1EED  dec bp                                  
  1EEE  retf                                    

;--- cRect::Union (seg18:1EEF) ------------------------------
  1EEF  mov ax, ss                              
  1EF1  nop                                     
  1EF2  inc bp                                  
  1EF3  push bp                                 
  1EF4  mov bp, sp                              
  1EF6  push ds                                 
  1EF7  mov ds, ax                              
  1EF9  sub sp, 0x18                            
  1EFC  push si                                 
  1EFD  push di                                 
  1EFE  push word ptr [bp + 0xc]                
  1F01  push word ptr [bp + 0xa]                
  1F04  push ss                                 
  1F05  lea ax, [bp - 0xa]                      
  1F08  push ax                                 
  1F09  push cs                                 
  1F0A  call 0x1cef                             
  1F0D  add sp, 8                               
  1F10  push word ptr [bp + 8]                  
  1F13  push word ptr [bp + 6]                  
  1F16  push ss                                 
  1F17  lea ax, [bp - 0x12]                     
  1F1A  push ax                                 
  1F1B  push cs                                 
  1F1C  call 0x1cef                             
  1F1F  add sp, 8                               
  1F22  push ss                                 
  1F23  lea ax, [bp - 0x1a]                     
  1F26  push ax                                 
  1F27  push ss                                 
  1F28  lea ax, [bp - 0x12]                     
  1F2B  push ax                                 
  1F2C  push ss                                 
  1F2D  lea ax, [bp - 0xa]                      
  1F30  push ax                                 
  1F31  lcall 0, 0xffff                         ; USER.UnionRect
  1F36  lea ax, [bp - 0x1a]                     
  1F39  mov dx, ss                              
  1F3B  mov cx, 8                               
  1F3E  lcall 0, 0xffff                         ; rtl_push_struct_arg
  1F43  push word ptr [bp + 0x10]               
  1F46  push word ptr [bp + 0xe]                
  1F49  push cs                                 
  1F4A  call 0x1d48                             
  1F4D  add sp, 0xc                             
  1F50  pop di                                  
  1F51  pop si                                  
  1F52  lea sp, [bp - 2]                        
  1F55  pop ds                                  
  1F56  pop bp                                  
  1F57  dec bp                                  
  1F58  retf                                    

;--- cRect::Width (seg18:1F59) ------------------------------
  1F59  mov ax, ss                              
  1F5B  nop                                     
  1F5C  inc bp                                  
  1F5D  push bp                                 
  1F5E  mov bp, sp                              
  1F60  push ds                                 
  1F61  mov ds, ax                              
  1F63  push si                                 
  1F64  push di                                 
  1F65  les bx, ptr [bp + 6]                    
  1F68  mov ax, word ptr es:[bx + 8]            
  1F6C  sub ax, word ptr es:[bx + 4]            
  1F70  pop di                                  
  1F71  pop si                                  
  1F72  pop ds                                  
  1F73  pop bp                                  
  1F74  dec bp                                  
  1F75  retf                                    

;--- cRect::Equals (seg18:1F76) ------------------------------
  1F76  mov ax, ss                              
  1F78  nop                                     
  1F79  inc bp                                  
  1F7A  push bp                                 
  1F7B  mov bp, sp                              
  1F7D  push ds                                 
  1F7E  mov ds, ax                              
  1F80  sub sp, 8                               
  1F83  push si                                 
  1F84  push di                                 
  1F85  mov dx, word ptr [bp + 8]               
  1F88  mov ax, word ptr [bp + 6]               
  1F8B  add ax, 4                               
  1F8E  mov word ptr [bp - 4], dx               
  1F91  mov word ptr [bp - 6], ax               
  1F94  mov dx, word ptr [bp + 0xc]             
  1F97  mov ax, word ptr [bp + 0xa]             
  1F9A  add ax, 4                               
  1F9D  mov word ptr [bp - 8], dx               
  1FA0  mov word ptr [bp - 0xa], ax             
  1FA3  les bx, ptr [bp - 6]                    
  1FA6  mov ax, word ptr es:[bx]                
  1FA9  les bx, ptr [bp - 0xa]                  
  1FAC  cmp ax, word ptr es:[bx]                
  1FAF  jne 0x1fe6                              
  1FB1  les bx, ptr [bp - 6]                    
  1FB4  mov ax, word ptr es:[bx + 2]            
  1FB8  les bx, ptr [bp - 0xa]                  
  1FBB  cmp ax, word ptr es:[bx + 2]            
  1FBF  jne 0x1fe6                              
  1FC1  les bx, ptr [bp - 6]                    
  1FC4  mov ax, word ptr es:[bx + 4]            
  1FC8  les bx, ptr [bp - 0xa]                  
  1FCB  cmp ax, word ptr es:[bx + 4]            
  1FCF  jne 0x1fe6                              
  1FD1  les bx, ptr [bp - 6]                    
  1FD4  mov ax, word ptr es:[bx + 6]            
  1FD8  les bx, ptr [bp - 0xa]                  
  1FDB  cmp ax, word ptr es:[bx + 6]            
  1FDF  jne 0x1fe6                              
  1FE1  mov ax, 1                               
  1FE4  jmp 0x1fe8                              
L_1FE6:
  1FE6  xor ax, ax                              
L_1FE8:
  1FE8  pop di                                  
  1FE9  pop si                                  
  1FEA  lea sp, [bp - 2]                        
  1FED  pop ds                                  
  1FEE  pop bp                                  
  1FEF  dec bp                                  
  1FF0  retf                                    
