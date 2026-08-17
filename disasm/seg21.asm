; ================ SEGMENT 21 (CODE) len=0x1CFC file=0x2B000 ================

;--- cStream::Init (seg21:0000) ------------------------------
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
  0012  lcall 0, 0xffff                         ; cObject::vf0_nop
  0017  add sp, 4                               
  001A  les bx, ptr [bp + 6]                    
  001D  mov word ptr es:[bx + 6], 0             
  0023  mov word ptr es:[bx + 4], 0             
  0029  mov word ptr es:[bx + 0xa], 0           
  002F  mov word ptr es:[bx + 8], 0             
  0035  mov word ptr es:[bx + 0xc], 1           
  003B  pop di                                  
  003C  pop si                                  
  003D  pop ds                                  
  003E  pop bp                                  
  003F  dec bp                                  
  0040  retf                                    

;--- cStream::Read (seg21:0041) ------------------------------
  0041  mov ax, ss                              
  0043  nop                                     
  0044  inc bp                                  
  0045  push bp                                 
  0046  mov bp, sp                              
  0048  push ds                                 
  0049  mov ds, ax                              
  004B  sub sp, 8                               
  004E  push si                                 
  004F  push di                                 
  0050  mov dx, word ptr [bp + 0x10]            
  0053  mov ax, word ptr [bp + 0xe]             
  0056  mov word ptr [bp - 8], dx               
  0059  mov word ptr [bp - 0xa], ax             
  005C  mov dx, word ptr [bp + 0xc]             
  005F  mov ax, word ptr [bp + 0xa]             
  0062  mov word ptr [bp - 4], dx               
  0065  mov word ptr [bp - 6], ax               
  0068  jmp 0x84                                
L_006A:
  006A  mov dx, word ptr [bp - 4]               
  006D  mov bx, word ptr [bp - 6]               
  0070  add bx, word ptr [bp - 0xa]             
  0073  adc dx, 0                               
  0076  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  0079  shl dx, cl                              
  007B  add dx, word ptr [bp - 8]               
  007E  mov es, dx                              
  0080  mov byte ptr es:[bx], 0                 
L_0084:
  0084  mov ax, word ptr [bp - 4]               
  0087  mov dx, word ptr [bp - 6]               
  008A  sub word ptr [bp - 6], 1                
  008E  sbb word ptr [bp - 4], 0                
  0092  or dx, ax                               
  0094  jne 0x6a                                ; "rland Intl."
  0096  pop di                                  
  0097  pop si                                  
  0098  lea sp, [bp - 2]                        
  009B  pop ds                                  
  009C  pop bp                                  
  009D  dec bp                                  
  009E  retf                                    

;--- cStream::ReadU16 (seg21:009F) ------------------------------
  009F  mov ax, ss                              
  00A1  nop                                     
  00A2  inc bp                                  
  00A3  push bp                                 
  00A4  mov bp, sp                              
  00A6  push ds                                 
  00A7  mov ds, ax                              
  00A9  push si                                 
  00AA  push di                                 
  00AB  push word ptr [bp + 8]                  
  00AE  push word ptr [bp + 6]                  
  00B1  les bx, ptr [bp + 6]                    
  00B4  mov bx, word ptr es:[bx + 2]            
  00B8  lcall [bx + 0x10]                       
  00BB  add sp, 4                               
  00BE  mov cx, ax                              
  00C0  les bx, ptr [bp + 6]                    
  00C3  cmp word ptr es:[bx + 0xc], 1           
  00C8  je 0xdd                                 
  00CA  sar ax, 8                               
  00CD  and ax, 0xff                            
  00D0  mov dx, cx                              
  00D2  shl dx, 8                               
  00D5  and dx, 0xff00                          
  00D9  add ax, dx                              
  00DB  jmp 0xdf                                
L_00DD:
  00DD  mov ax, cx                              
L_00DF:
  00DF  pop di                                  
  00E0  pop si                                  
  00E1  pop ds                                  
  00E2  pop bp                                  
  00E3  dec bp                                  
  00E4  retf                                    

;--- cStream::ReadRawU16 (seg21:00E5) ------------------------------
  00E5  mov ax, ss                              
  00E7  nop                                     
  00E8  inc bp                                  
  00E9  push bp                                 
  00EA  mov bp, sp                              
  00EC  push ds                                 
  00ED  mov ds, ax                              
  00EF  sub sp, 2                               
  00F2  push si                                 
  00F3  push di                                 
  00F4  push ss                                 
  00F5  lea ax, [bp - 4]                        
  00F8  push ax                                 
  00F9  push 0                                  
  00FB  push 2                                  
  00FD  push word ptr [bp + 8]                  
  0100  push word ptr [bp + 6]                  
  0103  les bx, ptr [bp + 6]                    
  0106  mov bx, word ptr es:[bx + 2]            
  010A  lcall [bx + 0xc]                        
  010D  add sp, 0xc                             
  0110  mov ax, word ptr [bp - 4]               
  0113  pop di                                  
  0114  pop si                                  
  0115  pop cx                                  
  0116  pop ds                                  
  0117  pop bp                                  
  0118  dec bp                                  
  0119  retf                                    

;--- cStream::Write (seg21:011A) ------------------------------
  011A  mov ax, ss                              
  011C  nop                                     
  011D  push ds                                 
  011E  mov ds, ax                              
  0120  push si                                 
  0121  push di                                 
  0122  pop di                                  
  0123  pop si                                  
  0124  pop ds                                  
  0125  retf                                    

;--- cStream::WriteU16 (seg21:0126) ------------------------------
  0126  mov ax, ss                              
  0128  nop                                     
  0129  inc bp                                  
  012A  push bp                                 
  012B  mov bp, sp                              
  012D  push ds                                 
  012E  mov ds, ax                              
  0130  sub sp, 4                               
  0133  push si                                 
  0134  push di                                 
  0135  les bx, ptr [bp + 6]                    
  0138  cmp word ptr es:[bx + 0xc], 1           
  013D  jne 0x14a                               
  013F  push ss                                 
  0140  lea ax, [bp + 0xa]                      
  0143  push ax                                 
  0144  push 0                                  
  0146  push 2                                  
  0148  jmp 0x179                               
L_014A:
  014A  lea ax, [bp + 0xa]                      
  014D  mov word ptr [bp - 4], ss               
  0150  mov word ptr [bp - 6], ax               
  0153  inc ax                                  
  0154  push word ptr [bp - 4]                  
  0157  push ax                                 
  0158  push 0                                  
  015A  push 1                                  
  015C  push word ptr [bp + 8]                  
  015F  push word ptr [bp + 6]                  
  0162  les bx, ptr [bp + 6]                    
  0165  mov bx, word ptr es:[bx + 2]            
  0169  lcall [bx + 0x14]                       
  016C  add sp, 0xc                             
  016F  push word ptr [bp - 4]                  
  0172  push word ptr [bp - 6]                  
  0175  push 0                                  
  0177  push 1                                  
L_0179:
  0179  push word ptr [bp + 8]                  
  017C  push word ptr [bp + 6]                  
  017F  les bx, ptr [bp + 6]                    
  0182  mov bx, word ptr es:[bx + 2]            
  0186  lcall [bx + 0x14]                       
  0189  add sp, 0xc                             
  018C  pop di                                  
  018D  pop si                                  
  018E  pop cx                                  
  018F  pop cx                                  
  0190  pop ds                                  
  0191  pop bp                                  
  0192  dec bp                                  
  0193  retf                                    

;--- cStream::Tell (seg21:0194) ------------------------------
  0194  mov ax, ss                              
  0196  nop                                     
  0197  inc bp                                  
  0198  push bp                                 
  0199  mov bp, sp                              
  019B  push ds                                 
  019C  mov ds, ax                              
  019E  push si                                 
  019F  push di                                 
  01A0  les bx, ptr [bp + 6]                    
  01A3  mov dx, word ptr es:[bx + 0xa]          
  01A7  mov ax, word ptr es:[bx + 8]            
  01AB  pop di                                  
  01AC  pop si                                  
  01AD  pop ds                                  
  01AE  pop bp                                  
  01AF  dec bp                                  
  01B0  retf                                    

;--- cStream::Seek (seg21:01B1) ------------------------------
  01B1  mov ax, ss                              
  01B3  nop                                     
  01B4  inc bp                                  
  01B5  push bp                                 
  01B6  mov bp, sp                              
  01B8  push ds                                 
  01B9  mov ds, ax                              
  01BB  push si                                 
  01BC  push di                                 
  01BD  cmp word ptr [bp + 0xc], 0              
  01C1  jg 0x1de                                
  01C3  jl 0x1cb                                
  01C5  cmp word ptr [bp + 0xa], 0              
  01C9  jae 0x1de                               
L_01CB:
  01CB  les bx, ptr [bp + 6]                    
  01CE  mov word ptr es:[bx + 0xa], 0           
  01D4  mov word ptr es:[bx + 8], 0             
  01DA  push 0                                  
  01DC  jmp 0x20a                               
L_01DE:
  01DE  les bx, ptr [bp + 6]                    
  01E1  mov dx, word ptr es:[bx + 6]            
  01E5  mov ax, word ptr es:[bx + 4]            
  01E9  cmp dx, word ptr [bp + 0xc]             
  01EC  jg 0x210                                
  01EE  jl 0x1f5                                
  01F0  cmp ax, word ptr [bp + 0xa]             
  01F3  jae 0x210                               
L_01F5:
  01F5  les bx, ptr [bp + 6]                    
  01F8  mov dx, word ptr es:[bx + 6]            
  01FC  mov ax, word ptr es:[bx + 4]            
  0200  mov word ptr es:[bx + 0xa], dx          
  0204  mov word ptr es:[bx + 8], ax            
  0208  push 1                                  
L_020A:
  020A  lcall 0, 0xffff                         ; ThrowCode
  020F  pop cx                                  
L_0210:
  0210  les bx, ptr [bp + 6]                    
  0213  mov dx, word ptr [bp + 0xc]             
  0216  mov ax, word ptr [bp + 0xa]             
  0219  mov word ptr es:[bx + 0xa], dx          
  021D  mov word ptr es:[bx + 8], ax            
  0221  pop di                                  
  0222  pop si                                  
  0223  pop ds                                  
  0224  pop bp                                  
  0225  dec bp                                  
  0226  retf                                    

;--- cStream::SeekRelative (seg21:0227) ------------------------------
  0227  mov ax, ss                              
  0229  nop                                     
  022A  inc bp                                  
  022B  push bp                                 
  022C  mov bp, sp                              
  022E  push ds                                 
  022F  mov ds, ax                              
  0231  push si                                 
  0232  push di                                 
  0233  push word ptr [bp + 8]                  
  0236  push word ptr [bp + 6]                  
  0239  les bx, ptr [bp + 6]                    
  023C  mov bx, word ptr es:[bx + 2]            
  0240  lcall [bx + 0x18]                       
  0243  add sp, 4                               
  0246  add ax, word ptr [bp + 0xa]             
  0249  adc dx, word ptr [bp + 0xc]             
  024C  push dx                                 
  024D  push ax                                 
  024E  push word ptr [bp + 8]                  
  0251  push word ptr [bp + 6]                  
  0254  les bx, ptr [bp + 6]                    
  0257  mov bx, word ptr es:[bx + 2]            
  025B  lcall [bx + 0x1c]                       
  025E  add sp, 8                               
  0261  pop di                                  
  0262  pop si                                  
  0263  pop ds                                  
  0264  pop bp                                  
  0265  dec bp                                  
  0266  retf                                    

;--- cStream::Rewind (seg21:0267) ------------------------------
  0267  mov ax, ss                              
  0269  nop                                     
  026A  inc bp                                  
  026B  push bp                                 
  026C  mov bp, sp                              
  026E  push ds                                 
  026F  mov ds, ax                              
  0271  push si                                 
  0272  push di                                 
  0273  push 0                                  
  0275  push 0                                  
  0277  push word ptr [bp + 8]                  
  027A  push word ptr [bp + 6]                  
  027D  les bx, ptr [bp + 6]                    
  0280  mov bx, word ptr es:[bx + 2]            
  0284  lcall [bx + 0x1c]                       
  0287  add sp, 8                               
  028A  pop di                                  
  028B  pop si                                  
  028C  pop ds                                  
  028D  pop bp                                  
  028E  dec bp                                  
  028F  retf                                    

;--- cStream::SeekToEnd (seg21:0290) ------------------------------
  0290  mov ax, ss                              
  0292  nop                                     
  0293  inc bp                                  
  0294  push bp                                 
  0295  mov bp, sp                              
  0297  push ds                                 
  0298  mov ds, ax                              
  029A  push si                                 
  029B  push di                                 
  029C  push word ptr [bp + 8]                  
  029F  push word ptr [bp + 6]                  
  02A2  les bx, ptr [bp + 6]                    
  02A5  mov bx, word ptr es:[bx + 2]            
  02A9  lcall [bx + 0x28]                       
  02AC  add sp, 4                               
  02AF  push dx                                 
  02B0  push ax                                 
  02B1  push word ptr [bp + 8]                  
  02B4  push word ptr [bp + 6]                  
  02B7  les bx, ptr [bp + 6]                    
  02BA  mov bx, word ptr es:[bx + 2]            
  02BE  lcall [bx + 0x1c]                       
  02C1  add sp, 8                               
  02C4  pop di                                  
  02C5  pop si                                  
  02C6  pop ds                                  
  02C7  pop bp                                  
  02C8  dec bp                                  
  02C9  retf                                    

;--- cStream::Size (seg21:02CA) ------------------------------
  02CA  mov ax, ss                              
  02CC  nop                                     
  02CD  inc bp                                  
  02CE  push bp                                 
  02CF  mov bp, sp                              
  02D1  push ds                                 
  02D2  mov ds, ax                              
  02D4  push si                                 
  02D5  push di                                 
  02D6  les bx, ptr [bp + 6]                    
  02D9  mov dx, word ptr es:[bx + 6]            
  02DD  mov ax, word ptr es:[bx + 4]            
  02E1  pop di                                  
  02E2  pop si                                  
  02E3  pop ds                                  
  02E4  pop bp                                  
  02E5  dec bp                                  
  02E6  retf                                    

;--- cStream::SetSize (seg21:02E7) ------------------------------
  02E7  mov ax, ss                              
  02E9  nop                                     
  02EA  inc bp                                  
  02EB  push bp                                 
  02EC  mov bp, sp                              
  02EE  push ds                                 
  02EF  mov ds, ax                              
  02F1  sub sp, 0x1e                            
  02F4  push si                                 
  02F5  push di                                 
  02F6  push ss                                 
  02F7  lea ax, [bp - 0x20]                     
  02FA  push ax                                 
  02FB  lcall 0, 0xffff                         ; PushErrorFrame
  0300  add sp, 4                               
  0303  push ss                                 
  0304  lea ax, [bp - 0x1e]                     
  0307  push ax                                 
  0308  lcall 0, 0xffff                         ; rtl_setjmp
  030D  or ax, ax                               
  030F  jne 0x34c                               
  0311  les bx, ptr [bp + 6]                    
  0314  mov dx, word ptr [bp + 0xc]             
  0317  mov ax, word ptr [bp + 0xa]             
  031A  mov word ptr es:[bx + 6], dx            
  031E  mov word ptr es:[bx + 4], ax            
  0322  push word ptr [bp + 8]                  
  0325  push bx                                 
  0326  mov bx, word ptr es:[bx + 2]            
  032A  lcall [bx + 0x18]                       
  032D  add sp, 4                               
  0330  push dx                                 
  0331  push ax                                 
  0332  push word ptr [bp + 8]                  
  0335  push word ptr [bp + 6]                  
  0338  les bx, ptr [bp + 6]                    
  033B  mov bx, word ptr es:[bx + 2]            
  033F  lcall [bx + 0x1c]                       
  0342  add sp, 8                               
  0345  lcall 0, 0xffff                         ; PopErrorFrame
  034A  jmp 0x376                               
L_034C:
  034C  cmp word ptr [0x985c], 1                
  0351  jne 0x357                               
  0353  mov byte ptr [bp - 0x1f], 0             
L_0357:
  0357  cmp byte ptr [bp - 0x1f], 0             
  035B  je 0x376                                
  035D  lcall 0, 0xffff                         ; PopErrorFrame
  0362  push word ptr [0x9860]                  
  0366  push word ptr [0x985e]                  
  036A  push word ptr [0x985c]                  
  036E  lcall 0, 0xffff                         ; rtl_throw_helper
  0373  add sp, 6                               
L_0376:
  0376  pop di                                  
  0377  pop si                                  
  0378  lea sp, [bp - 2]                        
  037B  pop ds                                  
  037C  pop bp                                  
  037D  dec bp                                  
  037E  retf                                    

;--- dead_cStream_CopyTo (seg21:037F) ------------------------------
  037F  mov ax, ss                              
  0381  nop                                     
  0382  inc bp                                  
  0383  push bp                                 
  0384  mov bp, sp                              
  0386  push ds                                 
  0387  mov ds, ax                              
  0389  sub sp, 4                               
  038C  push si                                 
  038D  push di                                 
  038E  push word ptr [bp + 8]                  
  0391  push word ptr [bp + 6]                  
  0394  les bx, ptr [bp + 6]                    
  0397  mov bx, word ptr es:[bx + 2]            
  039B  lcall [bx + 0x28]                       
  039E  add sp, 4                               
  03A1  mov word ptr [bp - 4], dx               
  03A4  mov word ptr [bp - 6], ax               
  03A7  push word ptr [bp + 0xc]                
  03AA  push word ptr [bp + 0xa]                
  03AD  nop                                     
  03AE  push cs                                 
  03AF  call 0x3f6                              
  03B2  add sp, 4                               
  03B5  push word ptr [bp + 8]                  
  03B8  push word ptr [bp + 6]                  
  03BB  les bx, ptr [bp + 6]                    
  03BE  mov bx, word ptr es:[bx + 2]            
  03C2  lcall [bx + 0x20]                       
  03C5  add sp, 4                               
  03C8  push word ptr [bp - 4]                  
  03CB  push word ptr [bp - 6]                  
  03CE  push word ptr [bp + 0xc]                
  03D1  push word ptr [bp + 0xa]                
  03D4  push word ptr [bp + 8]                  
  03D7  push word ptr [bp + 6]                  
  03DA  nop                                     
  03DB  push cs                                 
  03DC  call 0x3ea                              
  03DF  add sp, 0xc                             
  03E2  pop di                                  
  03E3  pop si                                  
  03E4  pop cx                                  
  03E5  pop cx                                  
  03E6  pop ds                                  
  03E7  pop bp                                  
  03E8  dec bp                                  
  03E9  retf                                    

;--- sub_21_03EA (seg21:03EA) ------------------------------
  03EA  mov ax, ss                              
  03EC  nop                                     
  03ED  push ds                                 
  03EE  mov ds, ax                              
  03F0  push si                                 
  03F1  push di                                 
  03F2  pop di                                  
  03F3  pop si                                  
  03F4  pop ds                                  
  03F5  retf                                    

;--- cStream::Clear (seg21:03F6) ------------------------------
  03F6  mov ax, ss                              
  03F8  nop                                     
  03F9  inc bp                                  
  03FA  push bp                                 
  03FB  mov bp, sp                              
  03FD  push ds                                 
  03FE  mov ds, ax                              
  0400  push si                                 
  0401  push di                                 
  0402  push 0                                  
  0404  push 0                                  
  0406  push word ptr [bp + 8]                  
  0409  push word ptr [bp + 6]                  
  040C  les bx, ptr [bp + 6]                    
  040F  mov bx, word ptr es:[bx + 2]            
  0413  lcall [bx + 0x2c]                       
  0416  add sp, 8                               
  0419  pop di                                  
  041A  pop si                                  
  041B  pop ds                                  
  041C  pop bp                                  
  041D  dec bp                                  
  041E  retf                                    

;--- cStream::WriteStringBody (seg21:041F) ------------------------------
  041F  mov ax, ss                              
  0421  nop                                     
  0422  inc bp                                  
  0423  push bp                                 
  0424  mov bp, sp                              
  0426  push ds                                 
  0427  mov ds, ax                              
  0429  push si                                 
  042A  push di                                 
  042B  mov ax, word ptr [bp + 0xa]             
  042E  inc ax                                  
  042F  push word ptr [bp + 0xc]                
  0432  push ax                                 
  0433  les bx, ptr [bp + 0xa]                  
  0436  mov al, byte ptr es:[bx]                
  0439  cwde                                    
  043A  cdq                                     
  043B  push dx                                 
  043C  push ax                                 
  043D  push word ptr [bp + 8]                  
  0440  push word ptr [bp + 6]                  
  0443  les bx, ptr [bp + 6]                    
  0446  mov bx, word ptr es:[bx + 2]            
  044A  lcall [bx + 0x14]                       
  044D  add sp, 0xc                             
  0450  pop di                                  
  0451  pop si                                  
  0452  pop ds                                  
  0453  pop bp                                  
  0454  dec bp                                  
  0455  retf                                    

;--- cStream::ReadPascalString (seg21:0456) ------------------------------
  0456  mov ax, ss                              
  0458  nop                                     
  0459  inc bp                                  
  045A  push bp                                 
  045B  mov bp, sp                              
  045D  push ds                                 
  045E  mov ds, ax                              
  0460  push si                                 
  0461  push di                                 
  0462  push word ptr [bp + 0xc]                
  0465  push word ptr [bp + 0xa]                
  0468  push 0                                  
  046A  push 1                                  
  046C  push word ptr [bp + 8]                  
  046F  push word ptr [bp + 6]                  
  0472  les bx, ptr [bp + 6]                    
  0475  mov bx, word ptr es:[bx + 2]            
  0479  lcall [bx + 0xc]                        
  047C  add sp, 0xc                             
  047F  mov ax, word ptr [bp + 0xa]             
  0482  inc ax                                  
  0483  push word ptr [bp + 0xc]                
  0486  push ax                                 
  0487  les bx, ptr [bp + 0xa]                  
  048A  mov al, byte ptr es:[bx]                
  048D  cwde                                    
  048E  cdq                                     
  048F  push dx                                 
  0490  push ax                                 
  0491  push word ptr [bp + 8]                  
  0494  push word ptr [bp + 6]                  
  0497  les bx, ptr [bp + 6]                    
  049A  mov bx, word ptr es:[bx + 2]            
  049E  lcall [bx + 0xc]                        
  04A1  add sp, 0xc                             
  04A4  pop di                                  
  04A5  pop si                                  
  04A6  pop ds                                  
  04A7  pop bp                                  
  04A8  dec bp                                  
  04A9  retf                                    

;--- cStream::WritePascalString (seg21:04AA) ------------------------------
  04AA  mov ax, ss                              
  04AC  nop                                     
  04AD  inc bp                                  
  04AE  push bp                                 
  04AF  mov bp, sp                              
  04B1  push ds                                 
  04B2  mov ds, ax                              
  04B4  push si                                 
  04B5  push di                                 
  04B6  push word ptr [bp + 0xc]                
  04B9  push word ptr [bp + 0xa]                
  04BC  push 0                                  
  04BE  push 1                                  
  04C0  push word ptr [bp + 8]                  
  04C3  push word ptr [bp + 6]                  
  04C6  les bx, ptr [bp + 6]                    
  04C9  mov bx, word ptr es:[bx + 2]            
  04CD  lcall [bx + 0x14]                       
  04D0  add sp, 0xc                             
  04D3  mov ax, word ptr [bp + 0xa]             
  04D6  inc ax                                  
  04D7  push word ptr [bp + 0xc]                
  04DA  push ax                                 
  04DB  les bx, ptr [bp + 0xa]                  
  04DE  mov al, byte ptr es:[bx]                
  04E1  cwde                                    
  04E2  cdq                                     
  04E3  push dx                                 
  04E4  push ax                                 
  04E5  push word ptr [bp + 8]                  
  04E8  push word ptr [bp + 6]                  
  04EB  les bx, ptr [bp + 6]                    
  04EE  mov bx, word ptr es:[bx + 2]            
  04F2  lcall [bx + 0x14]                       
  04F5  add sp, 0xc                             
  04F8  pop di                                  
  04F9  pop si                                  
  04FA  pop ds                                  
  04FB  pop bp                                  
  04FC  dec bp                                  
  04FD  retf                                    

;--- dead_cStream_WriteString (seg21:04FE) ------------------------------
  04FE  mov ax, ss                              
  0500  nop                                     
  0501  inc bp                                  
  0502  push bp                                 
  0503  mov bp, sp                              
  0505  push ds                                 
  0506  mov ds, ax                              
  0508  push si                                 
  0509  push di                                 
  050A  push word ptr [bp + 0xc]                
  050D  push word ptr [bp + 0xa]                
  0510  push word ptr [bp + 8]                  
  0513  push word ptr [bp + 6]                  
  0516  push cs                                 
  0517  call 0x41f                              
  051A  add sp, 8                               
  051D  pop di                                  
  051E  pop si                                  
  051F  pop ds                                  
  0520  pop bp                                  
  0521  dec bp                                  
  0522  retf                                    

;--- sub_21_0523 (seg21:0523) ------------------------------
  0523  mov ax, ss                              
  0525  nop                                     
  0526  push ds                                 
  0527  mov ds, ax                              
  0529  push si                                 
  052A  push di                                 
  052B  pop di                                  
  052C  pop si                                  
  052D  pop ds                                  
  052E  retf                                    

;--- cStream::WriteU8 (seg21:052F) ------------------------------
  052F  mov ax, ss                              
  0531  nop                                     
  0532  inc bp                                  
  0533  push bp                                 
  0534  mov bp, sp                              
  0536  push ds                                 
  0537  mov ds, ax                              
  0539  push si                                 
  053A  push di                                 
  053B  push ss                                 
  053C  lea ax, [bp + 0xa]                      
  053F  push ax                                 
  0540  push 0                                  
  0542  push 1                                  
  0544  push word ptr [bp + 8]                  
  0547  push word ptr [bp + 6]                  
  054A  les bx, ptr [bp + 6]                    
  054D  mov bx, word ptr es:[bx + 2]            
  0551  lcall [bx + 0x14]                       
  0554  add sp, 0xc                             
  0557  pop di                                  
  0558  pop si                                  
  0559  pop ds                                  
  055A  pop bp                                  
  055B  dec bp                                  
  055C  retf                                    

;--- cStream::ReadU8 (seg21:055D) ------------------------------
  055D  mov ax, ss                              
  055F  nop                                     
  0560  inc bp                                  
  0561  push bp                                 
  0562  mov bp, sp                              
  0564  push ds                                 
  0565  mov ds, ax                              
  0567  sub sp, 2                               
  056A  push si                                 
  056B  push di                                 
  056C  push ss                                 
  056D  lea ax, [bp - 3]                        
  0570  push ax                                 
  0571  push 0                                  
  0573  push 1                                  
  0575  push word ptr [bp + 8]                  
  0578  push word ptr [bp + 6]                  
  057B  les bx, ptr [bp + 6]                    
  057E  mov bx, word ptr es:[bx + 2]            
  0582  lcall [bx + 0xc]                        
  0585  add sp, 0xc                             
  0588  mov al, byte ptr [bp - 3]               
  058B  pop di                                  
  058C  pop si                                  
  058D  pop cx                                  
  058E  pop ds                                  
  058F  pop bp                                  
  0590  dec bp                                  
  0591  retf                                    

;--- cStream::WriteU32 (seg21:0592) ------------------------------
  0592  mov ax, ss                              
  0594  nop                                     
  0595  inc bp                                  
  0596  push bp                                 
  0597  mov bp, sp                              
  0599  push ds                                 
  059A  mov ds, ax                              
  059C  sub sp, 4                               
  059F  push si                                 
  05A0  push di                                 
  05A1  les bx, ptr [bp + 6]                    
  05A4  cmp word ptr es:[bx + 0xc], 1           
  05A9  jne 0x5b6                               
  05AB  push ss                                 
  05AC  lea ax, [bp + 0xa]                      
  05AF  push ax                                 
  05B0  push 0                                  
  05B2  push 4                                  
  05B4  jmp 0x627                               
L_05B6:
  05B6  lea ax, [bp + 0xa]                      
  05B9  mov word ptr [bp - 4], ss               
  05BC  mov word ptr [bp - 6], ax               
  05BF  add ax, 3                               
  05C2  push word ptr [bp - 4]                  
  05C5  push ax                                 
  05C6  push 0                                  
  05C8  push 1                                  
  05CA  push word ptr [bp + 8]                  
  05CD  push word ptr [bp + 6]                  
  05D0  les bx, ptr [bp + 6]                    
  05D3  mov bx, word ptr es:[bx + 2]            
  05D7  lcall [bx + 0x14]                       
  05DA  add sp, 0xc                             
  05DD  mov ax, word ptr [bp - 6]               
  05E0  add ax, 2                               
  05E3  push word ptr [bp - 4]                  
  05E6  push ax                                 
  05E7  push 0                                  
  05E9  push 1                                  
  05EB  push word ptr [bp + 8]                  
  05EE  push word ptr [bp + 6]                  
  05F1  les bx, ptr [bp + 6]                    
  05F4  mov bx, word ptr es:[bx + 2]            
  05F8  lcall [bx + 0x14]                       
  05FB  add sp, 0xc                             
  05FE  mov ax, word ptr [bp - 6]               
  0601  inc ax                                  
  0602  push word ptr [bp - 4]                  
  0605  push ax                                 
  0606  push 0                                  
  0608  push 1                                  
  060A  push word ptr [bp + 8]                  
  060D  push word ptr [bp + 6]                  
  0610  les bx, ptr [bp + 6]                    
  0613  mov bx, word ptr es:[bx + 2]            
  0617  lcall [bx + 0x14]                       
  061A  add sp, 0xc                             
  061D  push word ptr [bp - 4]                  
  0620  push word ptr [bp - 6]                  
  0623  push 0                                  
  0625  push 1                                  
L_0627:
  0627  push word ptr [bp + 8]                  
  062A  push word ptr [bp + 6]                  
  062D  les bx, ptr [bp + 6]                    
  0630  mov bx, word ptr es:[bx + 2]            
  0634  lcall [bx + 0x14]                       
  0637  add sp, 0xc                             
  063A  pop di                                  
  063B  pop si                                  
  063C  pop cx                                  
  063D  pop cx                                  
  063E  pop ds                                  
  063F  pop bp                                  
  0640  dec bp                                  
  0641  retf                                    

;--- dead_cStream_WriteString_2arg (seg21:0642) ------------------------------
  0642  mov ax, ss                              
  0644  nop                                     
  0645  inc bp                                  
  0646  push bp                                 
  0647  mov bp, sp                              
  0649  push ds                                 
  064A  mov ds, ax                              
  064C  push si                                 
  064D  push di                                 
  064E  push word ptr [bp + 0xa]                
  0651  push word ptr [bp + 8]                  
  0654  push word ptr [bp + 6]                  
  0657  push cs                                 
  0658  call 0x523                              
  065B  add sp, 6                               
  065E  push word ptr [bp + 0xe]                
  0661  push word ptr [bp + 0xc]                
  0664  push word ptr [bp + 8]                  
  0667  push word ptr [bp + 6]                  
  066A  push cs                                 
  066B  call 0x4fe                              
  066E  add sp, 8                               
  0671  pop di                                  
  0672  pop si                                  
  0673  pop ds                                  
  0674  pop bp                                  
  0675  dec bp                                  
  0676  retf                                    

;--- dead_cStream_WriteU8_2arg (seg21:0677) ------------------------------
  0677  mov ax, ss                              
  0679  nop                                     
  067A  inc bp                                  
  067B  push bp                                 
  067C  mov bp, sp                              
  067E  push ds                                 
  067F  mov ds, ax                              
  0681  push si                                 
  0682  push di                                 
  0683  push word ptr [bp + 0xa]                
  0686  push word ptr [bp + 8]                  
  0689  push word ptr [bp + 6]                  
  068C  push cs                                 
  068D  call 0x523                              
  0690  add sp, 6                               
  0693  push word ptr [bp + 0xc]                
  0696  push word ptr [bp + 8]                  
  0699  push word ptr [bp + 6]                  
  069C  push cs                                 
  069D  call 0x52f                              
  06A0  add sp, 6                               
  06A3  pop di                                  
  06A4  pop si                                  
  06A5  pop ds                                  
  06A6  pop bp                                  
  06A7  dec bp                                  
  06A8  retf                                    

;--- dead_cStream_WriteU8_1arg (seg21:06A9) ------------------------------
  06A9  mov ax, ss                              
  06AB  nop                                     
  06AC  inc bp                                  
  06AD  push bp                                 
  06AE  mov bp, sp                              
  06B0  push ds                                 
  06B1  mov ds, ax                              
  06B3  push si                                 
  06B4  push di                                 
  06B5  push word ptr [bp + 0xa]                
  06B8  push word ptr [bp + 8]                  
  06BB  push word ptr [bp + 6]                  
  06BE  push cs                                 
  06BF  call 0x52f                              
  06C2  add sp, 6                               
  06C5  pop di                                  
  06C6  pop si                                  
  06C7  pop ds                                  
  06C8  pop bp                                  
  06C9  dec bp                                  
  06CA  retf                                    

;--- cStream::ReadS8 (seg21:06CB) ------------------------------
  06CB  mov ax, ss                              
  06CD  nop                                     
  06CE  inc bp                                  
  06CF  push bp                                 
  06D0  mov bp, sp                              
  06D2  push ds                                 
  06D3  mov ds, ax                              
  06D5  push si                                 
  06D6  push di                                 
  06D7  push word ptr [bp + 8]                  
  06DA  push word ptr [bp + 6]                  
  06DD  push cs                                 
  06DE  call 0x55d                              
  06E1  add sp, 4                               
  06E4  cwde                                    
  06E5  pop di                                  
  06E6  pop si                                  
  06E7  pop ds                                  
  06E8  pop bp                                  
  06E9  dec bp                                  
  06EA  retf                                    

;--- sub_21_06EB (seg21:06EB) ------------------------------
  06EB  mov ax, ss                              
  06ED  nop                                     
  06EE  push ds                                 
  06EF  mov ds, ax                              
  06F1  push si                                 
  06F2  push di                                 
  06F3  xor dx, dx                              
  06F5  xor ax, ax                              
  06F7  pop di                                  
  06F8  pop si                                  
  06F9  pop ds                                  
  06FA  retf                                    

;--- cStream::ReadToken (seg21:06FB) ------------------------------
  06FB  mov ax, ss                              
  06FD  nop                                     
  06FE  inc bp                                  
  06FF  push bp                                 
  0700  mov bp, sp                              
  0702  push ds                                 
  0703  mov ds, ax                              
  0705  sub sp, 8                               
  0708  push si                                 
  0709  push di                                 
  070A  les bx, ptr [bp + 0xa]                  
  070D  mov byte ptr es:[bx], 0                 
  0711  push word ptr [bp + 8]                  
  0714  push word ptr [bp + 6]                  
  0717  les bx, ptr [bp + 6]                    
  071A  mov bx, word ptr es:[bx + 2]            
  071E  lcall [bx + 0x28]                       
  0721  add sp, 4                               
  0724  mov word ptr [bp - 8], dx               
  0727  mov word ptr [bp - 0xa], ax             
  072A  push word ptr [bp + 8]                  
  072D  push word ptr [bp + 6]                  
  0730  les bx, ptr [bp + 6]                    
  0733  mov bx, word ptr es:[bx + 2]            
  0737  lcall [bx + 0x18]                       
  073A  add sp, 4                               
  073D  mov word ptr [bp - 4], dx               
  0740  mov word ptr [bp - 6], ax               
  0743  cmp dx, word ptr [bp - 8]               
  0746  jl 0x74f                                
  0748  jne 0x7b3                               
  074A  cmp ax, word ptr [bp - 0xa]             
  074D  jae 0x7b3                               
L_074F:
  074F  push word ptr [bp + 8]                  
  0752  push word ptr [bp + 6]                  
  0755  push cs                                 
  0756  call 0x55d                              
  0759  add sp, 4                               
  075C  mov dl, al                              
  075E  cmp dl, 0x20                            
  0761  je 0x772                                
  0763  cmp dl, 0xd                             
  0766  je 0x772                                
  0768  cmp dl, 9                               
  076B  je 0x772                                
  076D  cmp dl, 0xa                             
  0770  jne 0x77f                               
L_0772:
  0772  les bx, ptr [bp + 0xa]                  
  0775  mov al, byte ptr es:[bx]                
  0778  cwde                                    
  0779  or ax, ax                               
  077B  jg 0x7b3                                
  077D  jmp 0x78e                               
L_077F:
  077F  les bx, ptr [bp + 0xa]                  
  0782  inc byte ptr es:[bx]                    
  0785  mov al, byte ptr es:[bx]                
  0788  cwde                                    
  0789  add bx, ax                              
  078B  mov byte ptr es:[bx], dl                
L_078E:
  078E  push word ptr [bp + 8]                  
  0791  push word ptr [bp + 6]                  
  0794  les bx, ptr [bp + 6]                    
  0797  mov bx, word ptr es:[bx + 2]            
  079B  lcall [bx + 0x18]                       
  079E  add sp, 4                               
  07A1  mov word ptr [bp - 4], dx               
  07A4  mov word ptr [bp - 6], ax               
  07A7  cmp dx, word ptr [bp - 8]               
  07AA  jl 0x74f                                
  07AC  jne 0x7b3                               
  07AE  cmp ax, word ptr [bp - 0xa]             
  07B1  jb 0x74f                                
L_07B3:
  07B3  pop di                                  
  07B4  pop si                                  
  07B5  lea sp, [bp - 2]                        
  07B8  pop ds                                  
  07B9  pop bp                                  
  07BA  dec bp                                  
  07BB  retf                                    

;--- cStream::ReadUntil (seg21:07BC) ------------------------------
  07BC  mov ax, ss                              
  07BE  nop                                     
  07BF  inc bp                                  
  07C0  push bp                                 
  07C1  mov bp, sp                              
  07C3  push ds                                 
  07C4  mov ds, ax                              
  07C6  sub sp, 0xc                             
  07C9  push si                                 
  07CA  push di                                 
  07CB  push word ptr [bp + 0xc]                
  07CE  push word ptr [bp + 0xa]                
  07D1  push cs                                 
  07D2  call 0x3f6                              
  07D5  add sp, 4                               
  07D8  push word ptr [bp + 8]                  
  07DB  push word ptr [bp + 6]                  
  07DE  les bx, ptr [bp + 6]                    
  07E1  mov bx, word ptr es:[bx + 2]            
  07E5  lcall [bx + 0x28]                       
  07E8  add sp, 4                               
  07EB  mov word ptr [bp - 8], dx               
  07EE  mov word ptr [bp - 0xa], ax             
  07F1  push word ptr [bp + 8]                  
  07F4  push word ptr [bp + 6]                  
  07F7  les bx, ptr [bp + 6]                    
  07FA  mov bx, word ptr es:[bx + 2]            
  07FE  lcall [bx + 0x18]                       
  0801  add sp, 4                               
  0804  mov word ptr [bp - 4], dx               
  0807  mov word ptr [bp - 6], ax               
  080A  cmp dx, word ptr [bp - 8]               
  080D  jl 0x816                                
  080F  jne 0x88d                               
  0811  cmp ax, word ptr [bp - 0xa]             
  0814  jae 0x88d                               
L_0816:
  0816  push word ptr [bp + 8]                  
  0819  push word ptr [bp + 6]                  
  081C  push cs                                 
  081D  call 0x55d                              
  0820  add sp, 4                               
  0823  mov bl, al                              
  0825  mov ah, 0                               
  0827  push ax                                 
  0828  mov al, byte ptr [bp + 0xe]             
  082B  cwde                                    
  082C  pop dx                                  
  082D  cmp dx, ax                              
  082F  jne 0x85a                               
  0831  push word ptr [bp + 0xc]                
  0834  push word ptr [bp + 0xa]                
  0837  les bx, ptr [bp + 0xa]                  
  083A  mov bx, word ptr es:[bx + 2]            
  083E  lcall [bx + 0x28]                       
  0841  add sp, 4                               
  0844  mov word ptr [bp - 0xc], dx             
  0847  mov word ptr [bp - 0xe], ax             
  084A  cmp word ptr [bp - 0xc], 0              
  084E  jg 0x88d                                
  0850  jne 0x868                               
  0852  cmp word ptr [bp - 0xe], 0              
  0856  ja 0x88d                                
  0858  jmp 0x868                               
L_085A:
  085A  push bx                                 
  085B  push word ptr [bp + 0xc]                
  085E  push word ptr [bp + 0xa]                
  0861  push cs                                 
  0862  call 0x52f                              
  0865  add sp, 6                               
L_0868:
  0868  push word ptr [bp + 8]                  
  086B  push word ptr [bp + 6]                  
  086E  les bx, ptr [bp + 6]                    
  0871  mov bx, word ptr es:[bx + 2]            
  0875  lcall [bx + 0x18]                       
  0878  add sp, 4                               
  087B  mov word ptr [bp - 4], dx               
  087E  mov word ptr [bp - 6], ax               
  0881  cmp dx, word ptr [bp - 8]               
  0884  jl 0x816                                
  0886  jne 0x88d                               
  0888  cmp ax, word ptr [bp - 0xa]             
  088B  jb 0x816                                
L_088D:
  088D  pop di                                  
  088E  pop si                                  
  088F  lea sp, [bp - 2]                        
  0892  pop ds                                  
  0893  pop bp                                  
  0894  dec bp                                  
  0895  retf                                    

;--- cStream::WriteRawU16 (seg21:0896) ------------------------------
  0896  mov ax, ss                              
  0898  nop                                     
  0899  inc bp                                  
  089A  push bp                                 
  089B  mov bp, sp                              
  089D  push ds                                 
  089E  mov ds, ax                              
  08A0  sub sp, 4                               
  08A3  push si                                 
  08A4  push di                                 
  08A5  lea ax, [bp + 0xa]                      
  08A8  mov word ptr [bp - 4], ss               
  08AB  mov word ptr [bp - 6], ax               
  08AE  inc ax                                  
  08AF  push word ptr [bp - 4]                  
  08B2  push ax                                 
  08B3  push 0                                  
  08B5  push 1                                  
  08B7  push word ptr [bp + 8]                  
  08BA  push word ptr [bp + 6]                  
  08BD  les bx, ptr [bp + 6]                    
  08C0  mov bx, word ptr es:[bx + 2]            
  08C4  lcall [bx + 0x14]                       
  08C7  add sp, 0xc                             
  08CA  push word ptr [bp - 4]                  
  08CD  push word ptr [bp - 6]                  
  08D0  push 0                                  
  08D2  push 1                                  
  08D4  push word ptr [bp + 8]                  
  08D7  push word ptr [bp + 6]                  
  08DA  les bx, ptr [bp + 6]                    
  08DD  mov bx, word ptr es:[bx + 2]            
  08E1  lcall [bx + 0x14]                       
  08E4  add sp, 0xc                             
  08E7  pop di                                  
  08E8  pop si                                  
  08E9  pop cx                                  
  08EA  pop cx                                  
  08EB  pop ds                                  
  08EC  pop bp                                  
  08ED  dec bp                                  
  08EE  retf                                    

;--- cStream::WriteRawU32 (seg21:08EF) ------------------------------
  08EF  mov ax, ss                              
  08F1  nop                                     
  08F2  inc bp                                  
  08F3  push bp                                 
  08F4  mov bp, sp                              
  08F6  push ds                                 
  08F7  mov ds, ax                              
  08F9  sub sp, 4                               
  08FC  push si                                 
  08FD  push di                                 
  08FE  lea ax, [bp + 0xa]                      
  0901  mov word ptr [bp - 4], ss               
  0904  mov word ptr [bp - 6], ax               
  0907  add ax, 3                               
  090A  push word ptr [bp - 4]                  
  090D  push ax                                 
  090E  push 0                                  
  0910  push 1                                  
  0912  push word ptr [bp + 8]                  
  0915  push word ptr [bp + 6]                  
  0918  les bx, ptr [bp + 6]                    
  091B  mov bx, word ptr es:[bx + 2]            
  091F  lcall [bx + 0x14]                       
  0922  add sp, 0xc                             
  0925  mov ax, word ptr [bp - 6]               
  0928  add ax, 2                               
  092B  push word ptr [bp - 4]                  
  092E  push ax                                 
  092F  push 0                                  
  0931  push 1                                  
  0933  push word ptr [bp + 8]                  
  0936  push word ptr [bp + 6]                  
  0939  les bx, ptr [bp + 6]                    
  093C  mov bx, word ptr es:[bx + 2]            
  0940  lcall [bx + 0x14]                       
  0943  add sp, 0xc                             
  0946  mov ax, word ptr [bp - 6]               
  0949  inc ax                                  
  094A  push word ptr [bp - 4]                  
  094D  push ax                                 
  094E  push 0                                  
  0950  push 1                                  
  0952  push word ptr [bp + 8]                  
  0955  push word ptr [bp + 6]                  
  0958  les bx, ptr [bp + 6]                    
  095B  mov bx, word ptr es:[bx + 2]            
  095F  lcall [bx + 0x14]                       
  0962  add sp, 0xc                             
  0965  push word ptr [bp - 4]                  
  0968  push word ptr [bp - 6]                  
  096B  push 0                                  
  096D  push 1                                  
  096F  push word ptr [bp + 8]                  
  0972  push word ptr [bp + 6]                  
  0975  les bx, ptr [bp + 6]                    
  0978  mov bx, word ptr es:[bx + 2]            
  097C  lcall [bx + 0x14]                       
  097F  add sp, 0xc                             
  0982  pop di                                  
  0983  pop si                                  
  0984  pop cx                                  
  0985  pop cx                                  
  0986  pop ds                                  
  0987  pop bp                                  
  0988  dec bp                                  
  0989  retf                                    

;--- cStream::ReadU32 (seg21:098A) ------------------------------
  098A  mov ax, ss                              
  098C  nop                                     
  098D  inc bp                                  
  098E  push bp                                 
  098F  mov bp, sp                              
  0991  push ds                                 
  0992  mov ds, ax                              
  0994  sub sp, 4                               
  0997  push si                                 
  0998  push di                                 
  0999  push word ptr [bp + 8]                  
  099C  push word ptr [bp + 6]                  
  099F  les bx, ptr [bp + 6]                    
  09A2  mov bx, word ptr es:[bx + 2]            
  09A6  lcall [bx + 0x30]                       
  09A9  add sp, 4                               
  09AC  mov word ptr [bp - 4], dx               
  09AF  mov word ptr [bp - 6], ax               
  09B2  les bx, ptr [bp + 6]                    
  09B5  cmp word ptr es:[bx + 0xc], 1           
  09BA  je 0xa2a                                
  09BC  mov cl, 0x18                            
  09BE  lcall 0, 0xffff                         ; rtl_larshift
  09C3  and ax, 0xff                            
  09C6  and dx, 0                               
  09C9  push ax                                 
  09CA  push dx                                 
  09CB  mov dx, word ptr [bp - 4]               
  09CE  mov ax, word ptr [bp - 6]               
  09D1  mov cl, 8                               
  09D3  lcall 0, 0xffff                         ; rtl_larshift
  09D8  and ax, 0xff00                          
  09DB  and dx, 0                               
  09DE  mov bx, dx                              
  09E0  pop dx                                  
  09E1  mov cx, ax                              
  09E3  pop ax                                  
  09E4  add ax, cx                              
  09E6  adc dx, bx                              
  09E8  push ax                                 
  09E9  push dx                                 
  09EA  mov dx, word ptr [bp - 4]               
  09ED  mov ax, word ptr [bp - 6]               
  09F0  mov cl, 8                               
  09F2  lcall 0, 0xffff                         ; rtl_llshift
  09F7  and ax, 0                               
  09FA  and dx, 0xff                            
  09FE  mov bx, dx                              
  0A00  pop dx                                  
  0A01  mov cx, ax                              
  0A03  pop ax                                  
  0A04  add ax, cx                              
  0A06  adc dx, bx                              
  0A08  push ax                                 
  0A09  push dx                                 
  0A0A  mov dx, word ptr [bp - 4]               
  0A0D  mov ax, word ptr [bp - 6]               
  0A10  mov cl, 0x18                            
  0A12  lcall 0, 0xffff                         ; rtl_llshift
  0A17  and ax, 0                               
  0A1A  and dx, 0xff00                          
  0A1E  mov bx, dx                              
  0A20  pop dx                                  
  0A21  mov cx, ax                              
  0A23  pop ax                                  
  0A24  add ax, cx                              
  0A26  adc dx, bx                              
  0A28  jmp 0xa30                               
L_0A2A:
  0A2A  mov dx, word ptr [bp - 4]               
  0A2D  mov ax, word ptr [bp - 6]               
L_0A30:
  0A30  pop di                                  
  0A31  pop si                                  
  0A32  pop cx                                  
  0A33  pop cx                                  
  0A34  pop ds                                  
  0A35  pop bp                                  
  0A36  dec bp                                  
  0A37  retf                                    

;--- cStream::ReadRawU32 (seg21:0A38) ------------------------------
  0A38  mov ax, ss                              
  0A3A  nop                                     
  0A3B  inc bp                                  
  0A3C  push bp                                 
  0A3D  mov bp, sp                              
  0A3F  push ds                                 
  0A40  mov ds, ax                              
  0A42  sub sp, 4                               
  0A45  push si                                 
  0A46  push di                                 
  0A47  push ss                                 
  0A48  lea ax, [bp - 6]                        
  0A4B  push ax                                 
  0A4C  push 0                                  
  0A4E  push 4                                  
  0A50  push word ptr [bp + 8]                  
  0A53  push word ptr [bp + 6]                  
  0A56  les bx, ptr [bp + 6]                    
  0A59  mov bx, word ptr es:[bx + 2]            
  0A5D  lcall [bx + 0xc]                        
  0A60  add sp, 0xc                             
  0A63  mov dx, word ptr [bp - 4]               
  0A66  mov ax, word ptr [bp - 6]               
  0A69  pop di                                  
  0A6A  pop si                                  
  0A6B  pop cx                                  
  0A6C  pop cx                                  
  0A6D  pop ds                                  
  0A6E  pop bp                                  
  0A6F  dec bp                                  
  0A70  retf                                    

;--- cStream::SetByteOrder (seg21:0A71) ------------------------------
  0A71  mov ax, ss                              
  0A73  nop                                     
  0A74  inc bp                                  
  0A75  push bp                                 
  0A76  mov bp, sp                              
  0A78  push ds                                 
  0A79  mov ds, ax                              
  0A7B  push si                                 
  0A7C  push di                                 
  0A7D  cmp word ptr [bp + 0xa], 1              
  0A81  jne 0xa8e                               
  0A83  les bx, ptr [bp + 6]                    
  0A86  mov word ptr es:[bx + 0xc], 1           
  0A8C  jmp 0xa97                               
L_0A8E:
  0A8E  les bx, ptr [bp + 6]                    
  0A91  mov word ptr es:[bx + 0xc], 0           
L_0A97:
  0A97  pop di                                  
  0A98  pop si                                  
  0A99  pop ds                                  
  0A9A  pop bp                                  
  0A9B  dec bp                                  
  0A9C  retf                                    
  0A9D  add byte ptr [si - 0x6f30], cl          
  0AA1  inc bp                                  
  0AA2  push bp                                 
  0AA3  mov bp, sp                              
  0AA5  push ds                                 
  0AA6  mov ds, ax                              
  0AA8  push si                                 
  0AA9  push di                                 
  0AAA  les bx, ptr [bp + 6]                    
  0AAD  push word ptr es:[bx + 4]               
  0AB1  push word ptr [bp + 0xc]                
  0AB4  push word ptr [bp + 0xa]                
  0AB7  nop                                     
  0AB8  push cs                                 
  0AB9  call 0x126                              
  0ABC  add sp, 6                               
  0ABF  les bx, ptr [bp + 6]                    
  0AC2  push word ptr es:[bx + 8]               
  0AC6  push word ptr es:[bx + 6]               
  0ACA  push word ptr [bp + 0xc]                
  0ACD  push word ptr [bp + 0xa]                
  0AD0  nop                                     
  0AD1  push cs                                 
  0AD2  call 0x592                              
  0AD5  add sp, 8                               
  0AD8  les bx, ptr [bp + 6]                    
  0ADB  push word ptr es:[bx + 0xc]             
  0ADF  push word ptr es:[bx + 0xa]             
  0AE3  push word ptr [bp + 0xc]                
  0AE6  push word ptr [bp + 0xa]                
  0AE9  nop                                     
  0AEA  push cs                                 
  0AEB  call 0x592                              
  0AEE  add sp, 8                               
  0AF1  pop di                                  
  0AF2  pop si                                  
  0AF3  pop ds                                  
  0AF4  pop bp                                  
  0AF5  dec bp                                  
  0AF6  retf                                    

;--- cArtFile::RecordSize (seg21:0AF7) ------------------------------
  0AF7  mov ax, ss                              
  0AF9  nop                                     
  0AFA  push ds                                 
  0AFB  mov ds, ax                              
  0AFD  push si                                 
  0AFE  push di                                 
  0AFF  xor dx, dx                              
  0B01  mov ax, 0xa                             
  0B04  pop di                                  
  0B05  pop si                                  
  0B06  pop ds                                  
  0B07  retf                                    

;--- cTDiss::vf0 (seg21:0B08) ------------------------------
  0B08  mov ax, ss                              
  0B0A  nop                                     
  0B0B  inc bp                                  
  0B0C  push bp                                 
  0B0D  mov bp, sp                              
  0B0F  push ds                                 
  0B10  mov ds, ax                              
  0B12  push si                                 
  0B13  push di                                 
  0B14  push word ptr [bp + 8]                  
  0B17  push word ptr [bp + 6]                  
  0B1A  lcall 0, 0xffff                         ; cGraphic::vf0
  0B1F  add sp, 4                               
  0B22  les bx, ptr [bp + 6]                    
  0B25  mov word ptr es:[bx + 0x18], 0          
  0B2B  mov word ptr es:[bx + 0x16], 0          
  0B31  mov word ptr es:[bx + 0x1c], 0          
  0B37  mov word ptr es:[bx + 0x1a], 0          
  0B3D  mov word ptr es:[bx + 0x1e], 0xffff     
  0B43  mov word ptr es:[bx + 0x2c], 0          
  0B49  mov word ptr es:[bx + 0x2a], 0          
  0B4F  mov word ptr es:[bx + 0x34], 0          
  0B55  mov word ptr es:[bx + 0x32], 0          
  0B5B  mov word ptr es:[bx + 0x30], 0          
  0B61  mov word ptr es:[bx + 0x2e], 0          
  0B67  mov word ptr es:[bx + 0x36], 1          
  0B6D  pop di                                  
  0B6E  pop si                                  
  0B6F  pop ds                                  
  0B70  pop bp                                  
  0B71  dec bp                                  
  0B72  retf                                    

;--- sub_21_0B73 (seg21:0B73) ------------------------------
  0B73  db 0xff                                 
  0B74  inc word ptr [bx + si]                  
  0B76  add byte ptr [bx - 0x5e0], al           
  0B7A  inc word ptr [bx + si]                  
  0B7C  add byte ptr [bx + si], al              
  0B7E  add byte ptr [bx + si], al              
  0B80  add bh, bh                              ; seg21:1AE1
  0B82  inc word ptr [bx + si]                  
  0B84  add byte ptr [bx - 0x9e0], al           
  0B88  inc word ptr [bx + si]                  
  0B8A  add byte ptr [bx + si], al              
  0B8C  add byte ptr [bx + si], al              
  0B8E  add bh, bh                              ; seg7:09A1
  0B90  inc word ptr [bx + si]                  
  0B92  add byte ptr [bx - 0xde0], al           
  0B96  inc word ptr [bx + si]                  
  0B98  add byte ptr [bx + si], al              
  0B9A  add byte ptr [bx + si], al              
  0B9C  add bh, bh                              ; seg3:13C9
  0B9E  inc word ptr [bx + si]                  
  0BA0  add byte ptr [bx - 0x11e0], al          
  0BA4  inc word ptr [bx + si]                  
  0BA6  add byte ptr [bx + si], al              
  0BA8  add byte ptr [bx + si], al              
  0BAA  add bh, bh                              ; seg3:13C9
  0BAC  inc word ptr [bx + si]                  
  0BAE  add byte ptr [bx - 0x15e0], al          
  0BB2  inc word ptr [bx + si]                  
  0BB4  add byte ptr [bx + si], al              
  0BB6  add byte ptr [bx + si], al              
  0BB8  add byte ptr [bx + si], al              
  0BBA  add byte ptr [bx + si], al              
  0BBC  add ah, cl                              
  0BBE  inc word ptr [bx + si]                  
  0BC0  add byte ptr [di], al                   
  0BC2  add byte ptr [bx + si], al              
  0BC4  add bh, bh                              
  0BC6  inc word ptr [0x500]                    
  0BCA  add byte ptr [bx + si], al              
  0BCC  add bh, bh                              ; seg21:0B73
  0BCE  inc word ptr [bx + si]                  
  0BD0  add byte ptr [di], al                   
  0BD2  add byte ptr [bx + si], al              
  0BD4  add bh, bh                              
  0BD6  call word ptr [0x500]                   
  0BDA  add byte ptr [bx + si], al              
  0BDC  add bh, bh                              ; seg21:0B81
  0BDE  inc word ptr [bx + si]                  
  0BE0  add byte ptr [di], al                   
  0BE2  add byte ptr [bx + si], al              
  0BE4  add bh, bh                              
  0BE6  jmp word ptr [0x500]                    
  0BEA  add byte ptr [bx + si], al              
  0BEC  add bh, bh                              ; seg21:0B8F
  0BEE  inc word ptr [bx + si]                  
  0BF0  add byte ptr [di], al                   
  0BF2  add byte ptr [bx + si], al              
  0BF4  add bh, bh                              
  0BF6  push word ptr [0x500]                   
  0BFA  add byte ptr [bx + si], al              
  0BFC  add bh, bh                              ; seg21:0B9D
  0BFE  inc word ptr [bx + si]                  
  0C00  add byte ptr [di], al                   
  0C02  add byte ptr [bx + si], al              
  0C04  add bh, bh                              
  0C06  inc word ptr [bp]                       
  0C09  add ax, 0                               
  0C0C  add bh, bh                              ; seg21:0BAB
  0C0E  dec word ptr [si - 0x6f30]              
  0C12  inc bp                                  
  0C13  push bp                                 
  0C14  mov bp, sp                              
  0C16  push ds                                 
  0C17  mov ds, ax                              
  0C19  sub sp, 0x32                            
  0C1C  push si                                 
  0C1D  push di                                 
  0C1E  mov ax, 0xffff                          ; SEG cTDiss::vf0
  0C21  mov bx, 0xffff                          ; seg21:0BB9
  0C24  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0C29  push word ptr [bp + 8]                  
  0C2C  push word ptr [bp + 6]                  
  0C2F  lcall 0, 0xffff                         ; cObject::vf1_nop
  0C34  add sp, 4                               
  0C37  push 0x15                               
  0C39  lcall 0, 0xffff                         ; operator_new
  0C3E  pop cx                                  
  0C3F  mov word ptr [bp - 4], dx               
  0C42  mov word ptr [bp - 6], ax               
  0C45  or ax, dx                               
  0C47  je 0xc86                                
  0C49  mov word ptr [bp - 0x28], 0xe           
  0C4E  les bx, ptr [bp - 6]                    
  0C51  mov word ptr es:[bx + 2], 0x82c9        
  0C57  add word ptr ss:[0x10], 1               
  0C5D  adc word ptr ss:[0x12], 0               
  0C63  mov word ptr es:[bx + 2], 0x82f4        
  0C69  add word ptr ss:[0x10], 1               
  0C6F  adc word ptr ss:[0x12], 0               
  0C75  sub word ptr ss:[0x10], 2               
  0C7B  sbb word ptr ss:[0x12], 0               
  0C81  mov word ptr [bp - 0x28], 6             
L_0C86:
  0C86  mov dx, word ptr [bp - 4]               
  0C89  mov ax, word ptr [bp - 6]               
  0C8C  push dx                                 
  0C8D  push ax                                 
  0C8E  lcall 0, 0xffff                         ; ConstructObject
  0C93  add sp, 4                               
  0C96  les bx, ptr [bp + 6]                    
  0C99  mov word ptr es:[bx + 0x18], dx         
  0C9D  mov word ptr es:[bx + 0x16], ax         
  0CA1  push 0x2e                               
  0CA3  lcall 0, 0xffff                         ; operator_new
  0CA8  pop cx                                  
  0CA9  mov word ptr [bp - 8], dx               
  0CAC  mov word ptr [bp - 0xa], ax             
  0CAF  or ax, dx                               
  0CB1  je 0xcf0                                
  0CB3  mov word ptr [bp - 0x28], 0x1e          
  0CB8  les bx, ptr [bp - 0xa]                  
  0CBB  mov word ptr es:[bx + 2], 0x82c9        
  0CC1  add word ptr ss:[0x10], 1               
  0CC7  adc word ptr ss:[0x12], 0               
  0CCD  mov word ptr es:[bx + 2], 0x8a4e        
  0CD3  add word ptr ss:[0x10], 1               
  0CD9  adc word ptr ss:[0x12], 0               
  0CDF  sub word ptr ss:[0x10], 2               
  0CE5  sbb word ptr ss:[0x12], 0               
  0CEB  mov word ptr [bp - 0x28], 0x16          
L_0CF0:
  0CF0  mov dx, word ptr [bp - 8]               
  0CF3  mov ax, word ptr [bp - 0xa]             
  0CF6  push dx                                 
  0CF7  push ax                                 
  0CF8  lcall 0, 0xffff                         ; ConstructObject
  0CFD  add sp, 4                               
  0D00  les bx, ptr [bp + 6]                    
  0D03  mov word ptr es:[bx + 0x1c], dx         
  0D07  mov word ptr es:[bx + 0x1a], ax         
  0D0B  push 8                                  
  0D0D  lcall 0, 0xffff                         ; operator_new
  0D12  pop cx                                  
  0D13  mov word ptr [bp - 0xc], dx             
  0D16  mov word ptr [bp - 0xe], ax             
  0D19  or ax, dx                               
  0D1B  je 0xd5a                                
  0D1D  mov word ptr [bp - 0x28], 0x2e          
  0D22  les bx, ptr [bp - 0xe]                  
  0D25  mov word ptr es:[bx + 2], 0x82c9        
  0D2B  add word ptr ss:[0x10], 1               
  0D31  adc word ptr ss:[0x12], 0               
  0D37  mov word ptr es:[bx + 2], 0x85ee        
  0D3D  add word ptr ss:[0x10], 1               
  0D43  adc word ptr ss:[0x12], 0               
  0D49  sub word ptr ss:[0x10], 2               
  0D4F  sbb word ptr ss:[0x12], 0               
  0D55  mov word ptr [bp - 0x28], 0x26          
L_0D5A:
  0D5A  mov dx, word ptr [bp - 0xc]             
  0D5D  mov ax, word ptr [bp - 0xe]             
  0D60  push dx                                 
  0D61  push ax                                 
  0D62  lcall 0, 0xffff                         ; ConstructObject
  0D67  add sp, 4                               
  0D6A  les bx, ptr [bp + 6]                    
  0D6D  mov word ptr es:[bx + 0x2c], dx         
  0D71  mov word ptr es:[bx + 0x2a], ax         
  0D75  push 0xc                                
  0D77  lcall 0, 0xffff                         ; operator_new
  0D7C  pop cx                                  
  0D7D  mov word ptr [bp - 0x10], dx            
  0D80  mov word ptr [bp - 0x12], ax            
  0D83  or ax, dx                               
  0D85  je 0xdc4                                
  0D87  mov word ptr [bp - 0x28], 0x3e          
  0D8C  les bx, ptr [bp - 0x12]                 
  0D8F  mov word ptr es:[bx + 2], 0x82c9        
  0D95  add word ptr ss:[0x10], 1               
  0D9B  adc word ptr ss:[0x12], 0               
  0DA1  mov word ptr es:[bx + 2], 0x8308        
  0DA7  add word ptr ss:[0x10], 1               
  0DAD  adc word ptr ss:[0x12], 0               
  0DB3  sub word ptr ss:[0x10], 2               
  0DB9  sbb word ptr ss:[0x12], 0               
  0DBF  mov word ptr [bp - 0x28], 0x36          
L_0DC4:
  0DC4  mov dx, word ptr [bp - 0x10]            
  0DC7  mov ax, word ptr [bp - 0x12]            
  0DCA  push dx                                 
  0DCB  push ax                                 
  0DCC  lcall 0, 0xffff                         ; ConstructObject
  0DD1  add sp, 4                               
  0DD4  les bx, ptr [bp + 6]                    
  0DD7  mov word ptr es:[bx + 0x34], dx         
  0DDB  mov word ptr es:[bx + 0x32], ax         
  0DDF  push 0xc                                
  0DE1  lcall 0, 0xffff                         ; operator_new
  0DE6  pop cx                                  
  0DE7  mov word ptr [bp - 0x14], dx            
  0DEA  mov word ptr [bp - 0x16], ax            
  0DED  or ax, dx                               
  0DEF  je 0xe2e                                
  0DF1  mov word ptr [bp - 0x28], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  0DF6  les bx, ptr [bp - 0x16]                 
  0DF9  mov word ptr es:[bx + 2], 0x82c9        
  0DFF  add word ptr ss:[0x10], 1               
  0E05  adc word ptr ss:[0x12], 0               
  0E0B  mov word ptr es:[bx + 2], 0x8308        
  0E11  add word ptr ss:[0x10], 1               
  0E17  adc word ptr ss:[0x12], 0               
  0E1D  sub word ptr ss:[0x10], 2               
  0E23  sbb word ptr ss:[0x12], 0               
  0E29  mov word ptr [bp - 0x28], 0x46          
L_0E2E:
  0E2E  mov dx, word ptr [bp - 0x14]            
  0E31  mov ax, word ptr [bp - 0x16]            
  0E34  push dx                                 
  0E35  push ax                                 
  0E36  lcall 0, 0xffff                         ; ConstructObject
  0E3B  add sp, 4                               
  0E3E  les bx, ptr [bp + 6]                    
  0E41  mov word ptr es:[bx + 0x30], dx         
  0E45  mov word ptr es:[bx + 0x2e], ax         
  0E49  mov ax, word ptr [bp - 0x34]            
  0E4C  mov word ptr ss:[0x14], ax              
  0E50  pop di                                  
  0E51  pop si                                  
  0E52  lea sp, [bp - 2]                        
  0E55  pop ds                                  
  0E56  pop bp                                  
  0E57  dec bp                                  
  0E58  retf                                    

;--- cTDiss::~cTDiss (seg21:0E59) ------------------------------
  0E59  mov ax, ss                              
  0E5B  nop                                     
  0E5C  inc bp                                  
  0E5D  push bp                                 
  0E5E  mov bp, sp                              
  0E60  push ds                                 
  0E61  mov ds, ax                              
  0E63  push si                                 
  0E64  push di                                 
  0E65  sub word ptr ss:[0x10], 1               
  0E6B  sbb word ptr ss:[0x12], 0               
  0E71  mov ax, word ptr [bp + 6]               
  0E74  or ax, word ptr [bp + 8]                
  0E77  jne 0xe7c                               
  0E79  jmp 0xf82                               
L_0E7C:
  0E7C  les bx, ptr [bp + 6]                    
  0E7F  mov word ptr es:[bx + 2], 0x854e        
  0E85  mov ax, word ptr es:[bx + 0x16]         
  0E89  or ax, word ptr es:[bx + 0x18]          
  0E8D  je 0xeae                                
  0E8F  push word ptr es:[bx + 0x18]            
  0E93  push word ptr es:[bx + 0x16]            
  0E97  lcall 0, 0xffff                         ; operator_delete_far
  0E9C  add sp, 4                               
  0E9F  les bx, ptr [bp + 6]                    
  0EA2  mov word ptr es:[bx + 0x18], 0          
  0EA8  mov word ptr es:[bx + 0x16], 0          
L_0EAE:
  0EAE  les bx, ptr [bp + 6]                    
  0EB1  mov ax, word ptr es:[bx + 0x1a]         
  0EB5  or ax, word ptr es:[bx + 0x1c]          
  0EB9  je 0xeda                                
  0EBB  push word ptr es:[bx + 0x1c]            
  0EBF  push word ptr es:[bx + 0x1a]            
  0EC3  lcall 0, 0xffff                         ; operator_delete_far
  0EC8  add sp, 4                               
  0ECB  les bx, ptr [bp + 6]                    
  0ECE  mov word ptr es:[bx + 0x1c], 0          
  0ED4  mov word ptr es:[bx + 0x1a], 0          
L_0EDA:
  0EDA  les bx, ptr [bp + 6]                    
  0EDD  mov ax, word ptr es:[bx + 0x2a]         
  0EE1  or ax, word ptr es:[bx + 0x2c]          
  0EE5  je 0xf06                                
  0EE7  push word ptr es:[bx + 0x2c]            
  0EEB  push word ptr es:[bx + 0x2a]            
  0EEF  lcall 0, 0xffff                         ; operator_delete_far
  0EF4  add sp, 4                               
  0EF7  les bx, ptr [bp + 6]                    
  0EFA  mov word ptr es:[bx + 0x2c], 0          
  0F00  mov word ptr es:[bx + 0x2a], 0          
L_0F06:
  0F06  les bx, ptr [bp + 6]                    
  0F09  mov ax, word ptr es:[bx + 0x32]         
  0F0D  or ax, word ptr es:[bx + 0x34]          
  0F11  je 0xf32                                
  0F13  push word ptr es:[bx + 0x34]            
  0F17  push word ptr es:[bx + 0x32]            
  0F1B  lcall 0, 0xffff                         ; operator_delete_far
  0F20  add sp, 4                               
  0F23  les bx, ptr [bp + 6]                    
  0F26  mov word ptr es:[bx + 0x34], 0          
  0F2C  mov word ptr es:[bx + 0x32], 0          
L_0F32:
  0F32  les bx, ptr [bp + 6]                    
  0F35  mov ax, word ptr es:[bx + 0x2e]         
  0F39  or ax, word ptr es:[bx + 0x30]          
  0F3D  je 0xf5e                                
  0F3F  push word ptr es:[bx + 0x30]            
  0F43  push word ptr es:[bx + 0x2e]            
  0F47  lcall 0, 0xffff                         ; operator_delete_far
  0F4C  add sp, 4                               
  0F4F  les bx, ptr [bp + 6]                    
  0F52  mov word ptr es:[bx + 0x30], 0          
  0F58  mov word ptr es:[bx + 0x2e], 0          
L_0F5E:
  0F5E  push 0                                  
  0F60  push word ptr [bp + 8]                  
  0F63  push word ptr [bp + 6]                  
  0F66  lcall 0, 0xffff                         ; cGraphic::vf2
  0F6B  add sp, 6                               
  0F6E  test byte ptr [bp + 0xa], 1             
  0F72  je 0xf82                                
  0F74  push word ptr [bp + 8]                  
  0F77  push word ptr [bp + 6]                  
  0F7A  lcall 0, 0xffff                         ; operator_delete
  0F7F  add sp, 4                               
L_0F82:
  0F82  pop di                                  
  0F83  pop si                                  
  0F84  pop ds                                  
  0F85  pop bp                                  
  0F86  dec bp                                  
  0F87  retf                                    

;--- cTDiss::Spawn (seg21:0F88) ------------------------------
  0F88  mov ax, ss                              
  0F8A  nop                                     
  0F8B  inc bp                                  
  0F8C  push bp                                 
  0F8D  mov bp, sp                              
  0F8F  push ds                                 
  0F90  mov ds, ax                              
  0F92  sub sp, 4                               
  0F95  push si                                 
  0F96  push di                                 
  0F97  mov cx, word ptr [bp + 0x10]            
  0F9A  les bx, ptr [bp + 6]                    
  0F9D  mov ax, word ptr [bp + 0xa]             
  0FA0  mov word ptr es:[bx + 0x14], ax         
  0FA4  mov ax, cx                              
  0FA6  imul ax, ax, 0x3c                       
  0FA9  cdq                                     
  0FAA  les bx, ptr es:[bx + 0xc]               
  0FAE  add ax, word ptr es:[bx + 4]            
  0FB2  adc dx, word ptr es:[bx + 6]            
  0FB6  les bx, ptr [bp + 6]                    
  0FB9  mov word ptr es:[bx + 0x22], dx         
  0FBD  mov word ptr es:[bx + 0x20], ax         
  0FC1  mov ax, cx                              
  0FC3  imul ax, ax, 0x3c                       
  0FC6  cdq                                     
  0FC7  mov cx, word ptr es:[bx + 0x12]         
  0FCB  mov bx, word ptr es:[bx + 0x10]         
  0FCF  sub bx, ax                              
  0FD1  sbb cx, dx                              
  0FD3  mov si, word ptr [bp + 6]               
  0FD6  mov word ptr es:[si + 0x26], cx         
  0FDA  mov word ptr es:[si + 0x24], bx         
  0FDE  mov bx, word ptr [bp + 6]               
  0FE1  les bx, ptr es:[bx + 0xc]               
  0FE5  mov dx, word ptr es:[bx + 6]            
  0FE9  mov ax, word ptr es:[bx + 4]            
  0FED  les bx, ptr [bp + 6]                    
  0FF0  mov word ptr es:[bx + 0x22], dx         
  0FF4  mov word ptr es:[bx + 0x20], ax         
  0FF8  mov dx, word ptr es:[bx + 0x12]         
  0FFC  mov ax, word ptr es:[bx + 0x10]         
  1000  mov word ptr es:[bx + 0x26], dx         
  1004  mov word ptr es:[bx + 0x24], ax         
  1008  mov dx, word ptr es:[bx + 0x22]         
  100C  mov ax, word ptr es:[bx + 0x20]         
  1010  les bx, ptr es:[bx + 0xc]               
  1014  sub ax, word ptr es:[bx + 4]            
  1018  sbb dx, word ptr es:[bx + 6]            
  101C  les bx, ptr [bp + 6]                    
  101F  mov cx, word ptr es:[bx + 0x12]         
  1023  mov bx, word ptr es:[bx + 0x10]         
  1027  sub bx, word ptr es:[si + 0x24]         
  102B  sbb cx, word ptr es:[si + 0x26]         
  102F  add ax, bx                              
  1031  adc dx, cx                              
  1033  mov bx, word ptr [bp + 6]               
  1036  les bx, ptr es:[bx + 0xc]               
  103A  cmp dx, word ptr es:[bx + 0xc]          
  103E  jl 0x109c                               
  1040  jg 0x1048                               
  1042  cmp ax, word ptr es:[bx + 0xa]          
  1046  jbe 0x109c                              
L_1048:
  1048  push 0                                  
  104A  push 3                                  
  104C  les bx, ptr [bp + 6]                    
  104F  les bx, ptr es:[bx + 0xc]               
  1053  push word ptr es:[bx + 0xc]             
  1057  push word ptr es:[bx + 0xa]             
  105B  lcall 0, 0xffff                         ; rtl_ldiv
  1060  mov word ptr [bp - 4], dx               
  1063  mov word ptr [bp - 6], ax               
  1066  les bx, ptr [bp + 6]                    
  1069  les bx, ptr es:[bx + 0xc]               
  106D  mov dx, word ptr es:[bx + 6]            
  1071  mov ax, word ptr es:[bx + 4]            
  1075  add ax, word ptr [bp - 6]               
  1078  adc dx, word ptr [bp - 4]               
  107B  les bx, ptr [bp + 6]                    
  107E  mov word ptr es:[bx + 0x22], dx         
  1082  mov word ptr es:[bx + 0x20], ax         
  1086  mov dx, word ptr es:[bx + 0x12]         
  108A  mov ax, word ptr es:[bx + 0x10]         
  108E  sub ax, word ptr [bp - 6]               
  1091  sbb dx, word ptr [bp - 4]               
  1094  mov word ptr es:[bx + 0x26], dx         
  1098  mov word ptr es:[bx + 0x24], ax         
L_109C:
  109C  cmp word ptr [bp + 0x12], 1             
  10A0  jne 0x10c0                              
  10A2  les bx, ptr [bp + 6]                    
  10A5  push word ptr es:[bx + 0x2c]            
  10A9  push word ptr es:[bx + 0x2a]            
  10AD  push word ptr es:[bx + 0x14]            
  10B1  push word ptr es:[bx + 6]               
  10B5  push word ptr es:[bx + 4]               
  10B9  lcall 0, 0xffff                         ; cArtFile::LoadPoint
  10BE  jmp 0x10e9                              
L_10C0:
  10C0  cmp word ptr [bp + 0x12], 2             
  10C4  jne 0x10ee                              
  10C6  les bx, ptr [bp + 6]                    
  10C9  push word ptr es:[bx + 0x2c]            
  10CD  push word ptr es:[bx + 0x2a]            
  10D1  les bx, ptr es:[bx + 0xc]               
  10D5  push word ptr es:[bx + 0x10]            
  10D9  les bx, ptr [bp + 6]                    
  10DC  push word ptr es:[bx + 6]               
  10E0  push word ptr es:[bx + 4]               
  10E4  lcall 0, 0xffff                         ; cArtFile::LoadRandomPointInto
L_10E9:
  10E9  add sp, 0xa                             
  10EC  jmp 0x110b                              
L_10EE:
  10EE  cmp word ptr [bp + 0x12], 3             
  10F2  jne 0x110b                              
  10F4  push 0                                  
  10F6  push 0                                  
  10F8  les bx, ptr [bp + 6]                    
  10FB  push word ptr es:[bx + 0x2c]            
  10FF  push word ptr es:[bx + 0x2a]            
  1103  lcall 0, 0xffff                         ; cPoint::Set
  1108  add sp, 8                               
L_110B:
  110B  push word ptr [bp + 0xe]                
  110E  push word ptr [bp + 0xc]                
  1111  push word ptr [bp + 8]                  
  1114  push word ptr [bp + 6]                  
  1117  lcall 0, 0xffff                         ; cTDiss::PhaseAt
  111C  add sp, 8                               
  111F  les bx, ptr [bp + 6]                    
  1122  mov word ptr es:[bx + 0x28], ax         
  1126  push word ptr [bp + 8]                  
  1129  push bx                                 
  112A  mov bx, word ptr es:[bx + 2]            
  112E  lcall [bx + 0xc]                        
  1131  add sp, 4                               
  1134  les bx, ptr [bp + 6]                    
  1137  mov word ptr es:[bx + 0x36], 0          
  113D  pop di                                  
  113E  pop si                                  
  113F  pop cx                                  
  1140  pop cx                                  
  1141  pop ds                                  
  1142  pop bp                                  
  1143  dec bp                                  
  1144  retf                                    

;--- cTDiss::PhaseAt (seg21:1145) ------------------------------
  1145  mov ax, ss                              
  1147  nop                                     
  1148  inc bp                                  
  1149  push bp                                 
  114A  mov bp, sp                              
  114C  push ds                                 
  114D  mov ds, ax                              
  114F  push si                                 
  1150  push di                                 
  1151  les bx, ptr [bp + 6]                    
  1154  mov dx, word ptr es:[bx + 0x22]         
  1158  mov ax, word ptr es:[bx + 0x20]         
  115C  cmp dx, word ptr [bp + 0xc]             
  115F  jg 0x1184                               
  1161  jne 0x1168                              
  1163  cmp ax, word ptr [bp + 0xa]             
  1166  ja 0x1184                               
L_1168:
  1168  les bx, ptr [bp + 6]                    
  116B  mov dx, word ptr es:[bx + 0x26]         
  116F  mov ax, word ptr es:[bx + 0x24]         
  1173  cmp dx, word ptr [bp + 0xc]             
  1176  jl 0x1184                               
  1178  jne 0x117f                              
  117A  cmp ax, word ptr [bp + 0xa]             
  117D  jb 0x1184                               
L_117F:
  117F  mov ax, 3                               
  1182  jmp 0x11be                              
L_1184:
  1184  les bx, ptr [bp + 6]                    
  1187  mov dx, word ptr es:[bx + 0x22]         
  118B  mov ax, word ptr es:[bx + 0x20]         
  118F  cmp dx, word ptr [bp + 0xc]             
  1192  jl 0x11a0                               
  1194  jg 0x119b                               
  1196  cmp ax, word ptr [bp + 0xa]             
  1199  jbe 0x11a0                              
L_119B:
  119B  mov ax, 1                               
  119E  jmp 0x11be                              
L_11A0:
  11A0  les bx, ptr [bp + 6]                    
  11A3  mov dx, word ptr es:[bx + 0x26]         
  11A7  mov ax, word ptr es:[bx + 0x24]         
  11AB  cmp dx, word ptr [bp + 0xc]             
  11AE  jg 0x11bc                               
  11B0  jl 0x11b7                               
  11B2  cmp ax, word ptr [bp + 0xa]             
  11B5  jae 0x11bc                              
L_11B7:
  11B7  mov ax, 2                               
  11BA  jmp 0x11be                              
L_11BC:
  11BC  xor ax, ax                              
L_11BE:
  11BE  pop di                                  
  11BF  pop si                                  
  11C0  pop ds                                  
  11C1  pop bp                                  
  11C2  dec bp                                  
  11C3  retf                                    

;--- sub_21_11C4 (seg21:11C4) ------------------------------
  11C4  db 0xff                                 
  11C5  inc word ptr [bx + si]                  
  11C7  add byte ptr [bx - 0x5e0], al           
  11CB  inc word ptr [bx + si]                  
  11CD  add byte ptr [bx + si], al              
  11CF  add byte ptr [bx + si], al              
  11D1  add byte ptr [bx + si], al              
  11D3  add byte ptr [bx + si], al              
  11D5  add ah, bl                              
  11D7  inc word ptr [bx + si]                  
  11D9  add byte ptr [di], al                   
  11DB  add byte ptr [bx + si], al              
  11DD  add bh, bh                              
  11DF  inc word ptr [0x500]                    
  11E3  add byte ptr [bx + si], al              
  11E5  add bh, bh                              ; seg21:11C4
  11E7  dec word ptr [si - 0x6f30]              
  11EB  inc bp                                  
  11EC  push bp                                 
  11ED  mov bp, sp                              
  11EF  push ds                                 
  11F0  mov ds, ax                              
  11F2  sub sp, 0x4c                            ; "orland C++ - Copyright 1994 Borland Intl."
  11F5  push si                                 
  11F6  push di                                 
  11F7  mov ax, 0xffff                          ; SEG cTDiss::vf0
  11FA  mov bx, 0xffff                          ; seg21:11D2
  11FD  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1202  mov word ptr [bp - 0x26], 0             
  1207  mov word ptr [bp - 0x28], 0             
  120C  push ss                                 
  120D  lea ax, [bp - 0x4e]                     ; "land C++ - Copyright 1994 Borland Intl."
  1210  push ax                                 
  1211  lcall 0, 0xffff                         ; PushErrorFrame
  1216  add sp, 4                               
  1219  push ss                                 
  121A  lea ax, [bp - 0x4c]                     ; "orland C++ - Copyright 1994 Borland Intl."
  121D  push ax                                 
  121E  lcall 0, 0xffff                         ; rtl_setjmp
  1223  or ax, ax                               
  1225  je 0x122a                               
  1227  jmp 0x161d                              
L_122A:
  122A  push 0x15                               
  122C  lcall 0, 0xffff                         ; operator_new
  1231  pop cx                                  
  1232  mov word ptr [bp - 4], dx               
  1235  mov word ptr [bp - 6], ax               
  1238  or ax, dx                               
  123A  je 0x1279                               
  123C  mov word ptr [bp - 0x18], 0xe           
  1241  les bx, ptr [bp - 6]                    
  1244  mov word ptr es:[bx + 2], 0x82c9        
  124A  add word ptr ss:[0x10], 1               
  1250  adc word ptr ss:[0x12], 0               
  1256  mov word ptr es:[bx + 2], 0x82f4        
  125C  add word ptr ss:[0x10], 1               
  1262  adc word ptr ss:[0x12], 0               
  1268  sub word ptr ss:[0x10], 2               
  126E  sbb word ptr ss:[0x12], 0               
  1274  mov word ptr [bp - 0x18], 6             
L_1279:
  1279  mov dx, word ptr [bp - 4]               
  127C  mov ax, word ptr [bp - 6]               
  127F  push dx                                 
  1280  push ax                                 
  1281  lcall 0, 0xffff                         ; ConstructObject
  1286  add sp, 4                               
  1289  mov word ptr [bp - 0x26], dx            
  128C  mov word ptr [bp - 0x28], ax            
  128F  push dx                                 
  1290  push ax                                 
  1291  les bx, ptr [bp + 6]                    
  1294  push word ptr es:[bx + 0x14]            
  1298  push word ptr es:[bx + 6]               
  129C  push word ptr es:[bx + 4]               
  12A0  lcall 0, 0xffff                         ; cArtFile::LoadImage
  12A5  add sp, 0xa                             
  12A8  les bx, ptr [bp + 6]                    
  12AB  push word ptr es:[bx + 0x30]            
  12AF  push word ptr es:[bx + 0x2e]            
  12B3  push word ptr [bp - 0x26]               
  12B6  push word ptr [bp - 0x28]               
  12B9  lcall 0, 0xffff                         ; cImage::Rect
  12BE  add sp, 4                               
  12C1  push dx                                 
  12C2  push ax                                 
  12C3  lcall 0, 0xffff                         ; cRect::Copy
  12C8  add sp, 8                               
  12CB  les bx, ptr [bp + 6]                    
  12CE  push word ptr es:[bx + 0x2c]            
  12D2  push word ptr es:[bx + 0x2a]            
  12D6  lcall 0, 0xffff                         ; cPoint::Y
  12DB  add sp, 4                               
  12DE  push ax                                 
  12DF  les bx, ptr [bp + 6]                    
  12E2  push word ptr es:[bx + 0x2c]            
  12E6  push word ptr es:[bx + 0x2a]            
  12EA  lcall 0, 0xffff                         ; cPoint::X
  12EF  add sp, 4                               
  12F2  push ax                                 
  12F3  les bx, ptr [bp + 6]                    
  12F6  push word ptr es:[bx + 0x30]            
  12FA  push word ptr es:[bx + 0x2e]            
  12FE  lcall 0, 0xffff                         ; cRect::Offset
  1303  add sp, 8                               
  1306  les bx, ptr [bp + 6]                    
  1309  cmp word ptr es:[bx + 0x28], 3          
  130E  jne 0x1388                              
  1310  push word ptr [bp - 0x26]               
  1313  push word ptr [bp - 0x28]               
  1316  push ss                                 
  1317  lea ax, [bp - 0x30]                     
  131A  push ax                                 
  131B  lcall 0, 0xffff                         ; cImage::GetRect
  1320  add sp, 8                               
  1323  push 8                                  
  1325  lea ax, [bp - 0x30]                     
  1328  mov dx, ss                              
  132A  mov cx, 8                               
  132D  lcall 0, 0xffff                         ; rtl_push_struct_arg
  1332  les bx, ptr [bp + 6]                    
  1335  push word ptr es:[bx + 0x18]            
  1339  push word ptr es:[bx + 0x16]            
  133D  lcall 0, 0xffff                         ; MakeDIBitmap
  1342  add sp, 0xe                             
  1345  push 0                                  
  1347  les bx, ptr [bp + 6]                    
  134A  push word ptr es:[bx + 0x18]            
  134E  push word ptr es:[bx + 0x16]            
  1352  lcall 0, 0xffff                         ; cImage::Rect
  1357  add sp, 4                               
  135A  push dx                                 
  135B  push ax                                 
  135C  push word ptr [bp - 0x26]               
  135F  push word ptr [bp - 0x28]               
  1362  lcall 0, 0xffff                         ; cImage::Rect
  1367  add sp, 4                               
  136A  push dx                                 
  136B  push ax                                 
  136C  les bx, ptr [bp + 6]                    
  136F  push word ptr es:[bx + 0x18]            
  1373  push word ptr es:[bx + 0x16]            
  1377  push word ptr [bp - 0x26]               
  137A  push word ptr [bp - 0x28]               
  137D  lcall 0, 0xffff                         ; BlitClipped
  1382  add sp, 0x12                            
  1385  jmp 0x15f7                              
L_1388:
  1388  les bx, ptr [bp + 6]                    
  138B  cmp word ptr es:[bx + 0x28], 1          
  1390  je 0x1395                               
  1392  jmp 0x1470                              
L_1395:
  1395  les bx, ptr es:[bx + 8]                 
  1399  push word ptr es:[bx + 0x1c]            
  139D  push word ptr es:[bx + 0x1a]            
  13A1  push ss                                 
  13A2  lea ax, [bp - 0x30]                     
  13A5  push ax                                 
  13A6  lcall 0, 0xffff                         ; cImage::GetRect
  13AB  add sp, 8                               
  13AE  push 8                                  
  13B0  lea ax, [bp - 0x30]                     
  13B3  mov dx, ss                              
  13B5  mov cx, 8                               
  13B8  lcall 0, 0xffff                         ; rtl_push_struct_arg
  13BD  les bx, ptr [bp + 6]                    
  13C0  push word ptr es:[bx + 0x18]            
  13C4  push word ptr es:[bx + 0x16]            
  13C8  lcall 0, 0xffff                         ; MakeDIBitmap
  13CD  add sp, 0xe                             
  13D0  push 0                                  
  13D2  push 0                                  
  13D4  les bx, ptr [bp + 6]                    
  13D7  push word ptr es:[bx + 0xa]             
  13DB  push word ptr es:[bx + 8]               
  13DF  lcall 0, 0xffff                         ; cMonth::RestoreBackdrop
  13E4  add sp, 8                               
  13E7  les bx, ptr [bp + 6]                    
  13EA  push word ptr es:[bx + 0xa]             
  13EE  push word ptr es:[bx + 8]               
  13F2  les bx, ptr es:[bx + 8]                 
  13F6  mov bx, word ptr es:[bx + 2]            
  13FA  lcall [bx + 0x18]                       
  13FD  add sp, 4                               
  1400  push 0                                  
  1402  les bx, ptr [bp + 6]                    
  1405  push word ptr es:[bx + 0x18]            
  1409  push word ptr es:[bx + 0x16]            
  140D  lcall 0, 0xffff                         ; cImage::Rect
  1412  add sp, 4                               
  1415  push dx                                 
  1416  push ax                                 
  1417  les bx, ptr [bp + 6]                    
  141A  les bx, ptr es:[bx + 8]                 
  141E  push word ptr es:[bx + 0x18]            
  1422  push word ptr es:[bx + 0x16]            
  1426  lcall 0, 0xffff                         ; cImage::Rect
  142B  add sp, 4                               
  142E  push dx                                 
  142F  push ax                                 
  1430  les bx, ptr [bp + 6]                    
  1433  push word ptr es:[bx + 0x18]            
  1437  push word ptr es:[bx + 0x16]            
  143B  les bx, ptr es:[bx + 8]                 
  143F  push word ptr es:[bx + 0x18]            
  1443  push word ptr es:[bx + 0x16]            
  1447  lcall 0, 0xffff                         ; BlitClipped
  144C  add sp, 0x12                            
  144F  les bx, ptr [bp + 6]                    
  1452  push word ptr es:[bx + 0x30]            
  1456  push word ptr es:[bx + 0x2e]            
  145A  push word ptr [bp - 0x26]               
  145D  push word ptr [bp - 0x28]               
  1460  lcall 0, 0xffff                         ; cImage::Rect
  1465  add sp, 4                               
  1468  push dx                                 
  1469  push ax                                 
  146A  les bx, ptr [bp + 6]                    
  146D  jmp 0x1559                              
L_1470:
  1470  les bx, ptr [bp + 6]                    
  1473  cmp word ptr es:[bx + 0x28], 2          
  1478  je 0x147d                               
  147A  jmp 0x15f7                              
L_147D:
  147D  les bx, ptr es:[bx + 8]                 
  1481  push word ptr es:[bx + 0x1c]            
  1485  push word ptr es:[bx + 0x1a]            
  1489  push ss                                 
  148A  lea ax, [bp - 0x30]                     
  148D  push ax                                 
  148E  lcall 0, 0xffff                         ; cImage::GetRect
  1493  add sp, 8                               
  1496  push 8                                  
  1498  lea ax, [bp - 0x30]                     
  149B  mov dx, ss                              
  149D  mov cx, 8                               
  14A0  lcall 0, 0xffff                         ; rtl_push_struct_arg
  14A5  les bx, ptr [bp + 6]                    
  14A8  push word ptr es:[bx + 0x18]            
  14AC  push word ptr es:[bx + 0x16]            
  14B0  lcall 0, 0xffff                         ; MakeDIBitmap
  14B5  add sp, 0xe                             
  14B8  push 0                                  
  14BA  push 0                                  
  14BC  les bx, ptr [bp + 6]                    
  14BF  push word ptr es:[bx + 0xa]             
  14C3  push word ptr es:[bx + 8]               
  14C7  lcall 0, 0xffff                         ; cMonth::RestoreBackdrop
  14CC  add sp, 8                               
  14CF  les bx, ptr [bp + 6]                    
  14D2  push word ptr es:[bx + 0xa]             
  14D6  push word ptr es:[bx + 8]               
  14DA  les bx, ptr es:[bx + 8]                 
  14DE  mov bx, word ptr es:[bx + 2]            
  14E2  lcall [bx + 0x18]                       
  14E5  add sp, 4                               
  14E8  push 0                                  
  14EA  les bx, ptr [bp + 6]                    
  14ED  push word ptr es:[bx + 0x18]            
  14F1  push word ptr es:[bx + 0x16]            
  14F5  lcall 0, 0xffff                         ; cImage::Rect
  14FA  add sp, 4                               
  14FD  push dx                                 
  14FE  push ax                                 
  14FF  les bx, ptr [bp + 6]                    
  1502  les bx, ptr es:[bx + 8]                 
  1506  push word ptr es:[bx + 0x18]            
  150A  push word ptr es:[bx + 0x16]            
  150E  lcall 0, 0xffff                         ; cImage::Rect
  1513  add sp, 4                               
  1516  push dx                                 
  1517  push ax                                 
  1518  les bx, ptr [bp + 6]                    
  151B  push word ptr es:[bx + 0x18]            
  151F  push word ptr es:[bx + 0x16]            
  1523  les bx, ptr es:[bx + 8]                 
  1527  push word ptr es:[bx + 0x18]            
  152B  push word ptr es:[bx + 0x16]            
  152F  lcall 0, 0xffff                         ; BlitClipped
  1534  add sp, 0x12                            
  1537  les bx, ptr [bp + 6]                    
  153A  push word ptr es:[bx + 0x30]            
  153E  push word ptr es:[bx + 0x2e]            
  1542  push word ptr [bp - 0x26]               
  1545  push word ptr [bp - 0x28]               
  1548  lcall 0, 0xffff                         ; cImage::Rect
  154D  add sp, 4                               
  1550  push dx                                 
  1551  push ax                                 
  1552  les bx, ptr [bp + 6]                    
  1555  les bx, ptr es:[bx + 8]                 
L_1559:
  1559  push word ptr es:[bx + 0x18]            
  155D  push word ptr es:[bx + 0x16]            
  1561  push word ptr [bp - 0x26]               
  1564  push word ptr [bp - 0x28]               
  1567  lcall 0, 0xffff                         ; DrawMasked
  156C  add sp, 0x10                            
  156F  les bx, ptr [bp + 6]                    
  1572  push word ptr es:[bx + 0x34]            
  1576  push word ptr es:[bx + 0x32]            
  157A  push word ptr es:[bx + 0x30]            
  157E  push word ptr es:[bx + 0x2e]            
  1582  lcall 0, 0xffff                         ; cRect::Copy
  1587  add sp, 8                               
  158A  les bx, ptr [bp + 6]                    
  158D  les bx, ptr es:[bx + 8]                 
  1591  push word ptr es:[bx + 0x14]            
  1595  push word ptr es:[bx + 0x12]            
  1599  lcall 0, 0xffff                         ; cRect::Top
  159E  add sp, 4                               
  15A1  push ax                                 
  15A2  les bx, ptr [bp + 6]                    
  15A5  les bx, ptr es:[bx + 8]                 
  15A9  push word ptr es:[bx + 0x14]            
  15AD  push word ptr es:[bx + 0x12]            
  15B1  lcall 0, 0xffff                         ; cRect::Left
  15B6  add sp, 4                               
  15B9  push ax                                 
  15BA  les bx, ptr [bp + 6]                    
  15BD  push word ptr es:[bx + 0x30]            
  15C1  push word ptr es:[bx + 0x2e]            
  15C5  lcall 0, 0xffff                         ; cRect::Offset
  15CA  add sp, 8                               
  15CD  les bx, ptr [bp + 6]                    
  15D0  les bx, ptr es:[bx + 8]                 
  15D4  push word ptr es:[bx + 0x18]            
  15D8  push word ptr es:[bx + 0x16]            
  15DC  les bx, ptr [bp + 6]                    
  15DF  push word ptr es:[bx + 0x18]            
  15E3  push word ptr es:[bx + 0x16]            
  15E7  push word ptr es:[bx + 0x1c]            
  15EB  push word ptr es:[bx + 0x1a]            
  15EF  lcall 0, 0xffff                         ; cDissolve::Attach
  15F4  add sp, 0xc                             
L_15F7:
  15F7  mov ax, word ptr [bp - 0x28]            
  15FA  or ax, word ptr [bp - 0x26]             
  15FD  je 0x160d                               
  15FF  push word ptr [bp - 0x26]               
  1602  push word ptr [bp - 0x28]               
  1605  lcall 0, 0xffff                         ; operator_delete_far
  160A  add sp, 4                               
L_160D:
  160D  les bx, ptr [bp + 6]                    
  1610  mov word ptr es:[bx + 0x1e], 0          
  1616  lcall 0, 0xffff                         ; PopErrorFrame
  161B  jmp 0x1652                              
L_161D:
  161D  mov ax, word ptr [bp - 0x28]            
  1620  or ax, word ptr [bp - 0x26]             
  1623  je 0x1633                               
  1625  push word ptr [bp - 0x26]               
  1628  push word ptr [bp - 0x28]               
  162B  lcall 0, 0xffff                         ; operator_delete_far
  1630  add sp, 4                               
L_1633:
  1633  cmp byte ptr [bp - 0x4d], 0             ; "rland C++ - Copyright 1994 Borland Intl."
  1637  je 0x1652                               
  1639  lcall 0, 0xffff                         ; PopErrorFrame
  163E  push word ptr [0x9860]                  
  1642  push word ptr [0x985e]                  
  1646  push word ptr [0x985c]                  
  164A  lcall 0, 0xffff                         ; rtl_throw_helper
  164F  add sp, 6                               
L_1652:
  1652  mov ax, word ptr [bp - 0x24]            
  1655  mov word ptr ss:[0x14], ax              
  1659  pop di                                  
  165A  pop si                                  
  165B  lea sp, [bp - 2]                        
  165E  pop ds                                  
  165F  pop bp                                  
  1660  dec bp                                  
  1661  retf                                    

;--- cTDiss::Draw (seg21:1662) ------------------------------
  1662  mov ax, ss                              
  1664  nop                                     
  1665  inc bp                                  
  1666  push bp                                 
  1667  mov bp, sp                              
  1669  push ds                                 
  166A  mov ds, ax                              
  166C  push si                                 
  166D  push di                                 
  166E  les bx, ptr [bp + 6]                    
  1671  cmp word ptr es:[bx + 0x28], 3          
  1676  jne 0x16b4                              
  1678  push word ptr es:[bx + 0x30]            
  167C  push word ptr es:[bx + 0x2e]            
  1680  push word ptr es:[bx + 0x18]            
  1684  push word ptr es:[bx + 0x16]            
  1688  lcall 0, 0xffff                         ; cImage::Rect
  168D  add sp, 4                               
  1690  push dx                                 
  1691  push ax                                 
  1692  les bx, ptr [bp + 6]                    
  1695  les bx, ptr es:[bx + 8]                 
  1699  push word ptr es:[bx + 0x18]            
  169D  push word ptr es:[bx + 0x16]            
  16A1  les bx, ptr [bp + 6]                    
  16A4  push word ptr es:[bx + 0x18]            
  16A8  push word ptr es:[bx + 0x16]            
  16AC  lcall 0, 0xffff                         ; DrawMasked
  16B1  add sp, 0x10                            
L_16B4:
  16B4  pop di                                  
  16B5  pop si                                  
  16B6  pop ds                                  
  16B7  pop bp                                  
  16B8  dec bp                                  
  16B9  retf                                    

;--- cTDiss::Step (seg21:16BA) ------------------------------
  16BA  mov ax, ss                              
  16BC  nop                                     
  16BD  inc bp                                  
  16BE  push bp                                 
  16BF  mov bp, sp                              
  16C1  push ds                                 
  16C2  mov ds, ax                              
  16C4  sub sp, 2                               
  16C7  push si                                 
  16C8  push di                                 
  16C9  les bx, ptr [bp + 6]                    
  16CC  cmp word ptr es:[bx + 0x28], 3          
  16D1  jne 0x16d6                              
  16D3  jmp 0x17d1                              
L_16D6:
  16D6  les bx, ptr [bp + 6]                    
  16D9  cmp word ptr es:[bx + 0x28], 1          
  16DE  jne 0x16fc                              
  16E0  push word ptr es:[bx + 0x22]            
  16E4  push word ptr es:[bx + 0x20]            
  16E8  push word ptr [bp + 0xc]                
  16EB  push word ptr [bp + 0xa]                
  16EE  les bx, ptr es:[bx + 0xc]               
  16F2  push word ptr es:[bx + 6]               
  16F6  push word ptr es:[bx + 4]               
  16FA  jmp 0x171c                              
L_16FC:
  16FC  les bx, ptr [bp + 6]                    
  16FF  cmp word ptr es:[bx + 0x28], 2          
  1704  jne 0x1726                              
  1706  push word ptr es:[bx + 0x12]            
  170A  push word ptr es:[bx + 0x10]            
  170E  push word ptr [bp + 0xc]                
  1711  push word ptr [bp + 0xa]                
  1714  push word ptr es:[bx + 0x26]            
  1718  push word ptr es:[bx + 0x24]            
L_171C:
  171C  lcall 0, 0xffff                         ; Progress
  1721  add sp, 0xc                             
  1724  mov dx, ax                              
L_1726:
  1726  mov ax, dx                              
  1728  cdq                                     
  1729  push ax                                 
  172A  push dx                                 
  172B  xor dx, dx                              
  172D  mov ax, 0xff                            
  1730  pop cx                                  
  1731  pop bx                                  
  1732  lcall 0, 0xffff                         ; rtl_lmul
  1737  mov bx, 0x3e8                           
  173A  cdq                                     
  173B  idiv bx                                 
  173D  mov word ptr [bp - 4], ax               
  1740  les bx, ptr [bp + 6]                    
  1743  cmp word ptr es:[bx + 0x1e], 0          
  1748  jne 0x1767                              
  174A  push ax                                 
  174B  push word ptr es:[bx + 0x1c]            
  174F  push word ptr es:[bx + 0x1a]            
  1753  lcall 0, 0xffff                         ; cDissolve::Begin
  1758  add sp, 6                               
  175B  les bx, ptr [bp + 6]                    
  175E  mov ax, word ptr [bp - 4]               
  1761  mov word ptr es:[bx + 0x1e], ax         
  1765  jmp 0x17c2                              
L_1767:
  1767  les bx, ptr [bp + 6]                    
  176A  les bx, ptr es:[bx + 0x1a]              
  176E  mov ax, word ptr es:[bx + 0x1e]         
  1772  or ax, word ptr es:[bx + 0x20]          
  1776  jne 0x179a                              
  1778  les bx, ptr [bp + 6]                    
  177B  mov ax, word ptr es:[bx + 0x1e]         
  177F  cmp ax, word ptr [bp - 4]               
  1782  je 0x17d1                               
  1784  push word ptr [bp - 4]                  
  1787  les bx, ptr [bp + 6]                    
  178A  push word ptr es:[bx + 0x1c]            
  178E  push word ptr es:[bx + 0x1a]            
  1792  lcall 0, 0xffff                         ; cDissolve::Retarget
  1797  add sp, 6                               
L_179A:
  179A  les bx, ptr [bp + 6]                    
  179D  les bx, ptr es:[bx + 0x1a]              
  17A1  mov ax, word ptr es:[bx + 0x1e]         
  17A5  or ax, word ptr es:[bx + 0x20]          
  17A9  je 0x17c7                               
  17AB  les bx, ptr [bp + 6]                    
  17AE  push word ptr es:[bx + 0x1c]            
  17B2  push word ptr es:[bx + 0x1a]            
  17B6  lcall 0, 0xffff                         ; cDissolve::Step
  17BB  add sp, 4                               
  17BE  or ax, ax                               
  17C0  je 0x17c7                               
L_17C2:
  17C2  mov ax, 1                               
  17C5  jmp 0x17d3                              
L_17C7:
  17C7  les bx, ptr [bp + 6]                    
  17CA  mov ax, word ptr [bp - 4]               
  17CD  mov word ptr es:[bx + 0x1e], ax         
L_17D1:
  17D1  xor ax, ax                              
L_17D3:
  17D3  pop di                                  
  17D4  pop si                                  
  17D5  pop cx                                  
  17D6  pop ds                                  
  17D7  pop bp                                  
  17D8  dec bp                                  
  17D9  retf                                    

;--- cTDiss::Update (seg21:17DA) ------------------------------
  17DA  mov ax, ss                              
  17DC  nop                                     
  17DD  inc bp                                  
  17DE  push bp                                 
  17DF  mov bp, sp                              
  17E1  push ds                                 
  17E2  mov ds, ax                              
  17E4  push si                                 
  17E5  push di                                 
  17E6  les bx, ptr [bp + 6]                    
  17E9  mov dx, word ptr es:[bx + 0x12]         
  17ED  mov ax, word ptr es:[bx + 0x10]         
  17F1  cmp dx, word ptr [bp + 0xc]             
  17F4  jg 0x1802                               
  17F6  jl 0x17fd                               
  17F8  cmp ax, word ptr [bp + 0xa]             
  17FB  jae 0x1802                              
L_17FD:
  17FD  xor ax, ax                              
  17FF  jmp 0x188e                              
L_1802:
  1802  push word ptr [bp + 0xc]                
  1805  push word ptr [bp + 0xa]                
  1808  push word ptr [bp + 8]                  
  180B  push word ptr [bp + 6]                  
  180E  push cs                                 
  180F  call 0x1145                             
  1812  add sp, 8                               
  1815  mov dx, ax                              
  1817  les bx, ptr [bp + 6]                    
  181A  cmp word ptr es:[bx + 0x28], dx         
  181E  je 0x1832                               
  1820  mov word ptr es:[bx + 0x28], dx         
  1824  push word ptr [bp + 8]                  
  1827  push bx                                 
  1828  mov bx, word ptr es:[bx + 2]            
  182C  lcall [bx + 0xc]                        
  182F  add sp, 4                               
L_1832:
  1832  push word ptr [bp + 0xc]                
  1835  push word ptr [bp + 0xa]                
  1838  push word ptr [bp + 8]                  
  183B  push word ptr [bp + 6]                  
  183E  push cs                                 
  183F  call 0x16ba                             
  1842  add sp, 8                               
  1845  or ax, ax                               
  1847  je 0x188b                               
  1849  les bx, ptr [bp + 6]                    
  184C  cmp word ptr es:[bx + 0x28], 1          
  1851  je 0x185a                               
  1853  cmp word ptr es:[bx + 0x28], 2          
  1858  jne 0x188b                              
L_185A:
  185A  push 0                                  
  185C  les bx, ptr [bp + 6]                    
  185F  push word ptr es:[bx + 0x30]            
  1863  push word ptr es:[bx + 0x2e]            
  1867  push word ptr es:[bx + 0x34]            
  186B  push word ptr es:[bx + 0x32]            
  186F  les bx, ptr es:[bx + 8]                 
  1873  push word ptr es:[bx + 0x2a]            
  1877  push word ptr es:[bx + 0x28]            
  187B  push word ptr es:[bx + 0x18]            
  187F  push word ptr es:[bx + 0x16]            
  1883  lcall 0, 0xffff                         ; MarkBlitDirty
  1888  add sp, 0x12                            
L_188B:
  188B  mov ax, 1                               
L_188E:
  188E  pop di                                  
  188F  pop si                                  
  1890  pop ds                                  
  1891  pop bp                                  
  1892  dec bp                                  
  1893  retf                                    

;--- sub_21_1894 (seg21:1894) ------------------------------
  1894  db 0xff                                 
  1895  inc word ptr [bx + si]                  
  1897  add byte ptr [bx - 0x5e0], al           
  189B  inc word ptr [bx + si]                  
  189D  add byte ptr [bx + si], al              
  189F  add byte ptr [bx + si], al              
  18A1  add byte ptr [bx + si], al              
  18A3  add byte ptr [bx + si], al              
  18A5  add ah, bl                              
  18A7  inc word ptr [bx + si]                  
  18A9  add byte ptr [di], al                   
  18AB  add byte ptr [bx + si], al              
  18AD  add bh, bh                              
  18AF  inc word ptr [0x500]                    
  18B3  add byte ptr [bx + si], al              
  18B5  add bh, bh                              ; seg21:1894
  18B7  dec word ptr [si - 0x6f30]              
  18BB  inc bp                                  
  18BC  push bp                                 
  18BD  mov bp, sp                              
  18BF  push ds                                 
  18C0  mov ds, ax                              
  18C2  sub sp, 0x44                            
  18C5  push si                                 
  18C6  push di                                 
  18C7  mov ax, 0xffff                          ; SEG cTDiss::vf0
  18CA  mov bx, 0xffff                          ; seg21:18A2
  18CD  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  18D2  mov word ptr [bp - 0x26], 0             
  18D7  mov word ptr [bp - 0x28], 0             
  18DC  les bx, ptr [bp + 6]                    
  18DF  cmp word ptr es:[bx + 0x36], 0          
  18E4  je 0x18f0                               
  18E6  mov ax, word ptr [bp - 0x24]            
  18E9  mov word ptr ss:[0x14], ax              
  18ED  jmp 0x1ad8                              
L_18F0:
  18F0  push ss                                 
  18F1  lea ax, [bp - 0x46]                     
  18F4  push ax                                 
  18F5  lcall 0, 0xffff                         ; PushErrorFrame
  18FA  add sp, 4                               
  18FD  push ss                                 
  18FE  lea ax, [bp - 0x44]                     
  1901  push ax                                 
  1902  lcall 0, 0xffff                         ; rtl_setjmp
  1907  or ax, ax                               
  1909  je 0x190e                               
  190B  jmp 0x1a9c                              
L_190E:
  190E  les bx, ptr [bp + 6]                    
  1911  cmp word ptr es:[bx + 0x28], 1          
  1916  je 0x1922                               
  1918  cmp word ptr es:[bx + 0x28], 2          
  191D  je 0x1922                               
  191F  jmp 0x1a95                              
L_1922:
  1922  push 0x15                               
  1924  lcall 0, 0xffff                         ; operator_new
  1929  pop cx                                  
  192A  mov word ptr [bp - 4], dx               
  192D  mov word ptr [bp - 6], ax               
  1930  or ax, dx                               
  1932  je 0x1971                               
  1934  mov word ptr [bp - 0x18], 0xe           
  1939  les bx, ptr [bp - 6]                    
  193C  mov word ptr es:[bx + 2], 0x82c9        
  1942  add word ptr ss:[0x10], 1               
  1948  adc word ptr ss:[0x12], 0               
  194E  mov word ptr es:[bx + 2], 0x82f4        
  1954  add word ptr ss:[0x10], 1               
  195A  adc word ptr ss:[0x12], 0               
  1960  sub word ptr ss:[0x10], 2               
  1966  sbb word ptr ss:[0x12], 0               
  196C  mov word ptr [bp - 0x18], 6             
L_1971:
  1971  mov dx, word ptr [bp - 4]               
  1974  mov ax, word ptr [bp - 6]               
  1977  push dx                                 
  1978  push ax                                 
  1979  lcall 0, 0xffff                         ; ConstructObject
  197E  add sp, 4                               
  1981  mov word ptr [bp - 0x26], dx            
  1984  mov word ptr [bp - 0x28], ax            
  1987  push dx                                 
  1988  push ax                                 
  1989  les bx, ptr [bp + 6]                    
  198C  push word ptr es:[bx + 0x14]            
  1990  push word ptr es:[bx + 6]               
  1994  push word ptr es:[bx + 4]               
  1998  lcall 0, 0xffff                         ; cArtFile::LoadImage
  199D  add sp, 0xa                             
  19A0  push 0                                  
  19A2  les bx, ptr [bp + 6]                    
  19A5  push word ptr es:[bx + 0x18]            
  19A9  push word ptr es:[bx + 0x16]            
  19AD  lcall 0, 0xffff                         ; cImage::Rect
  19B2  add sp, 4                               
  19B5  push dx                                 
  19B6  push ax                                 
  19B7  les bx, ptr [bp + 6]                    
  19BA  les bx, ptr es:[bx + 8]                 
  19BE  push word ptr es:[bx + 0x18]            
  19C2  push word ptr es:[bx + 0x16]            
  19C6  lcall 0, 0xffff                         ; cImage::Rect
  19CB  add sp, 4                               
  19CE  push dx                                 
  19CF  push ax                                 
  19D0  les bx, ptr [bp + 6]                    
  19D3  push word ptr es:[bx + 0x18]            
  19D7  push word ptr es:[bx + 0x16]            
  19DB  les bx, ptr es:[bx + 8]                 
  19DF  push word ptr es:[bx + 0x18]            
  19E3  push word ptr es:[bx + 0x16]            
  19E7  lcall 0, 0xffff                         ; BlitClipped
  19EC  add sp, 0x12                            
  19EF  les bx, ptr [bp + 6]                    
  19F2  cmp word ptr es:[bx + 0x28], 1          
  19F7  jne 0x1a16                              
  19F9  push word ptr es:[bx + 0x30]            
  19FD  push word ptr es:[bx + 0x2e]            
  1A01  push word ptr [bp - 0x26]               
  1A04  push word ptr [bp - 0x28]               
  1A07  lcall 0, 0xffff                         ; cImage::Rect
  1A0C  add sp, 4                               
  1A0F  push dx                                 
  1A10  push ax                                 
  1A11  les bx, ptr [bp + 6]                    
  1A14  jmp 0x1a3f                              
L_1A16:
  1A16  les bx, ptr [bp + 6]                    
  1A19  cmp word ptr es:[bx + 0x28], 2          
  1A1E  jne 0x1a55                              
  1A20  push word ptr es:[bx + 0x30]            
  1A24  push word ptr es:[bx + 0x2e]            
  1A28  push word ptr [bp - 0x26]               
  1A2B  push word ptr [bp - 0x28]               
  1A2E  lcall 0, 0xffff                         ; cImage::Rect
  1A33  add sp, 4                               
  1A36  push dx                                 
  1A37  push ax                                 
  1A38  les bx, ptr [bp + 6]                    
  1A3B  les bx, ptr es:[bx + 8]                 
L_1A3F:
  1A3F  push word ptr es:[bx + 0x18]            
  1A43  push word ptr es:[bx + 0x16]            
  1A47  push word ptr [bp - 0x26]               
  1A4A  push word ptr [bp - 0x28]               
  1A4D  lcall 0, 0xffff                         ; DrawMasked
  1A52  add sp, 0x10                            
L_1A55:
  1A55  les bx, ptr [bp + 6]                    
  1A58  les bx, ptr es:[bx + 8]                 
  1A5C  push word ptr es:[bx + 0x18]            
  1A60  push word ptr es:[bx + 0x16]            
  1A64  les bx, ptr [bp + 6]                    
  1A67  push word ptr es:[bx + 0x18]            
  1A6B  push word ptr es:[bx + 0x16]            
  1A6F  push word ptr es:[bx + 0x1c]            
  1A73  push word ptr es:[bx + 0x1a]            
  1A77  lcall 0, 0xffff                         ; cDissolve::Attach
  1A7C  add sp, 0xc                             
  1A7F  mov ax, word ptr [bp - 0x28]            
  1A82  or ax, word ptr [bp - 0x26]             
  1A85  je 0x1a95                               
  1A87  push word ptr [bp - 0x26]               
  1A8A  push word ptr [bp - 0x28]               
  1A8D  lcall 0, 0xffff                         ; operator_delete_far
  1A92  add sp, 4                               
L_1A95:
  1A95  lcall 0, 0xffff                         ; PopErrorFrame
  1A9A  jmp 0x1ad1                              
L_1A9C:
  1A9C  mov ax, word ptr [bp - 0x28]            
  1A9F  or ax, word ptr [bp - 0x26]             
  1AA2  je 0x1ab2                               
  1AA4  push word ptr [bp - 0x26]               
  1AA7  push word ptr [bp - 0x28]               
  1AAA  lcall 0, 0xffff                         ; operator_delete_far
  1AAF  add sp, 4                               
L_1AB2:
  1AB2  cmp byte ptr [bp - 0x45], 0             
  1AB6  je 0x1ad1                               
  1AB8  lcall 0, 0xffff                         ; PopErrorFrame
  1ABD  push word ptr [0x9860]                  
  1AC1  push word ptr [0x985e]                  
  1AC5  push word ptr [0x985c]                  
  1AC9  lcall 0, 0xffff                         ; rtl_throw_helper
  1ACE  add sp, 6                               
L_1AD1:
  1AD1  mov ax, word ptr [bp - 0x24]            
  1AD4  mov word ptr ss:[0x14], ax              
L_1AD8:
  1AD8  pop di                                  
  1AD9  pop si                                  
  1ADA  lea sp, [bp - 2]                        
  1ADD  pop ds                                  
  1ADE  pop bp                                  
  1ADF  dec bp                                  
  1AE0  retf                                    

;--- sub_21_1AE1 (seg21:1AE1) ------------------------------
  1AE1  add al, 0                               
  1AE3  nop                                     
  1AE4  and byte ptr [bp + si], cl              
  1AE6  add bh, bh                              ; seg21:1AF7
  1AE8  inc word ptr [bx + si]                  
  1AEA  add byte ptr [bp + di + 0x44], ah       
  1AED  imul si, word ptr [bp + di + 0x73], 0x6c6f
  1AF2  jbe 0x1b59                              
  1AF4  and byte ptr [bp + si], ch              
  1AF6  add byte ptr [0x300], ch                
  1AFA  add byte ptr [0x200], ah                
  1AFE  add byte ptr [bx], dh                   
  1B01  xor byte ptr [bx + si], al              
  1B03  cmp al, 0                               
  1B05  add byte ptr [bx + si], al              
  1B07  add byte ptr [bx + si], al              
  1B09  add byte ptr [bx + si], al              
  1B0B  add byte ptr [bx + si], al              
  1B0D  add byte ptr [bx + si], al              
  1B0F  add byte ptr [bx + si], al              
  1B11  add al, byte ptr [bx + si]              
  1B13  add al, byte ptr [bx + si]              
  1B15  db 0xff                                 
  1B16  inc word ptr [bx + si]                  
  1B18  add byte ptr [di], al                   
  1B1A  add byte ptr [bx + si], al              
  1B1D  arpl word ptr [si + 0x69], ax           ; "orland Intl."
  1B20  jae 0x1b95                              
  1B22  outsw dx, word ptr [si]                 
  1B23  insb byte ptr es:[di], dx               
  1B24  jbe 0x1b8b                              
  1B26  add bh, bh                              ; seg2:22DD
  1B28  inc word ptr [bx + si]                  
  1B2A  add byte ptr [bx + si], al              
  1B2C  add byte ptr [bp + di], al              
  1B2E  add byte ptr [bx + si], al              
  1B30  add byte ptr [bx + si], al              
  1B32  add byte ptr [bx + si], al              
  1B34  add byte ptr [bx + si], al              
  1B36  add byte ptr [bx + si], al              
  1B38  add byte ptr [bx + si], al              
  1B3A  add byte ptr [bx + si], al              

;--- cTMOver::Init (seg21:1B3C) ------------------------------
  1B3C  mov ax, ss                              
  1B3E  nop                                     
  1B3F  inc bp                                  
  1B40  push bp                                 
  1B41  mov bp, sp                              
  1B43  push ds                                 
  1B44  mov ds, ax                              
  1B46  push si                                 
  1B47  push di                                 
  1B48  push word ptr [bp + 8]                  
  1B4B  push word ptr [bp + 6]                  
  1B4E  lcall 0, 0xffff                         ; cTOver::Init
  1B53  add sp, 4                               
  1B56  les bx, ptr [bp + 6]                    
L_1B59:
  1B59  mov word ptr es:[bx + 0x1e], 0          
  1B5F  mov word ptr es:[bx + 0x1c], 0          
  1B65  pop di                                  
  1B66  pop si                                  
  1B67  pop ds                                  
  1B68  pop bp                                  
  1B69  dec bp                                  
  1B6A  retf                                    

;--- cTMOver::~cTMOver (seg21:1B6B) ------------------------------
  1B6B  mov ax, ss                              
  1B6D  nop                                     
  1B6E  inc bp                                  
  1B6F  push bp                                 
  1B70  mov bp, sp                              
  1B72  push ds                                 
  1B73  mov ds, ax                              
  1B75  push si                                 
  1B76  push di                                 
  1B77  sub word ptr ss:[0x10], 1               
  1B7D  sbb word ptr ss:[0x12], 0               
  1B83  mov ax, word ptr [bp + 6]               
  1B86  or ax, word ptr [bp + 8]                
  1B89  je 0x1be1                               
L_1B8B:
  1B8B  les bx, ptr [bp + 6]                    
  1B8E  mov word ptr es:[bx + 2], 0x891e        
  1B94  mov ax, word ptr es:[bx + 0x1c]         
  1B98  or ax, word ptr es:[bx + 0x1e]          
  1B9C  je 0x1bbd                               
  1B9E  push word ptr es:[bx + 0x1e]            
  1BA2  push word ptr es:[bx + 0x1c]            
  1BA6  lcall 0, 0xffff                         ; operator_delete_far
  1BAB  add sp, 4                               
  1BAE  les bx, ptr [bp + 6]                    
  1BB1  mov word ptr es:[bx + 0x1e], 0          
  1BB7  mov word ptr es:[bx + 0x1c], 0          
L_1BBD:
  1BBD  push 0                                  
  1BBF  push word ptr [bp + 8]                  
  1BC2  push word ptr [bp + 6]                  
  1BC5  lcall 0, 0xffff                         ; cTOver::vf2
  1BCA  add sp, 6                               
  1BCD  test byte ptr [bp + 0xa], 1             
  1BD1  je 0x1be1                               
  1BD3  push word ptr [bp + 8]                  
  1BD6  push word ptr [bp + 6]                  
  1BD9  lcall 0, 0xffff                         ; operator_delete
  1BDE  add sp, 4                               
L_1BE1:
  1BE1  pop di                                  
  1BE2  pop si                                  
  1BE3  pop ds                                  
  1BE4  pop bp                                  
  1BE5  dec bp                                  
  1BE6  retf                                    

;--- cTMOver::Load (seg21:1BE7) ------------------------------
  1BE7  mov ax, ss                              
  1BE9  nop                                     
  1BEA  inc bp                                  
  1BEB  push bp                                 
  1BEC  mov bp, sp                              
  1BEE  push ds                                 
  1BEF  mov ds, ax                              
  1BF1  push si                                 
  1BF2  push di                                 
  1BF3  push word ptr [bp + 0xc]                
  1BF6  push word ptr [bp + 0xa]                
  1BF9  push word ptr [bp + 8]                  
  1BFC  push word ptr [bp + 6]                  
  1BFF  lcall 0, 0xffff                         ; cTOver::Load
  1C04  add sp, 8                               
  1C07  les bx, ptr [bp + 6]                    
  1C0A  push word ptr es:[bx + 0x16]            
  1C0E  push word ptr es:[bx + 0x14]            
  1C12  lcall 0, 0xffff                         ; BuildMask
  1C17  add sp, 4                               
  1C1A  les bx, ptr [bp + 6]                    
  1C1D  mov word ptr es:[bx + 0x1e], dx         
  1C21  mov word ptr es:[bx + 0x1c], ax         
  1C25  pop di                                  
  1C26  pop si                                  
  1C27  pop ds                                  
  1C28  pop bp                                  
  1C29  dec bp                                  
  1C2A  retf                                    

;--- cTMOver::Draw (seg21:1C2B) ------------------------------
  1C2B  mov ax, ss                              
  1C2D  nop                                     
  1C2E  inc bp                                  
  1C2F  push bp                                 
  1C30  mov bp, sp                              
  1C32  push ds                                 
  1C33  mov ds, ax                              
  1C35  push si                                 
  1C36  push di                                 
  1C37  push 0                                  
  1C39  les bx, ptr [bp + 6]                    
  1C3C  push word ptr es:[bx + 0x1a]            
  1C40  push word ptr es:[bx + 0x18]            
  1C44  push word ptr es:[bx + 0x1e]            
  1C48  push word ptr es:[bx + 0x1c]            
  1C4C  lcall 0, 0xffff                         ; cImage::Rect
  1C51  add sp, 4                               
  1C54  push dx                                 
  1C55  push ax                                 
  1C56  les bx, ptr [bp + 6]                    
  1C59  les bx, ptr es:[bx + 8]                 
  1C5D  push word ptr es:[bx + 0x4a]            
  1C61  push word ptr es:[bx + 0x48]            
  1C65  les bx, ptr [bp + 6]                    
  1C68  push word ptr es:[bx + 0x1e]            
  1C6C  push word ptr es:[bx + 0x1c]            
  1C70  lcall 0, 0xffff                         ; BlitClipped
  1C75  add sp, 0x12                            
  1C78  les bx, ptr [bp + 6]                    
  1C7B  push word ptr es:[bx + 0x1a]            
  1C7F  push word ptr es:[bx + 0x18]            
  1C83  push word ptr es:[bx + 0x1a]            
  1C87  push word ptr es:[bx + 0x18]            
  1C8B  les bx, ptr es:[bx + 8]                 
  1C8F  push word ptr es:[bx + 0x4a]            
  1C93  push word ptr es:[bx + 0x48]            
  1C97  push word ptr es:[bx + 0x46]            
  1C9B  push word ptr es:[bx + 0x44]            
  1C9F  lcall 0, 0xffff                         ; BlitBackdrop
  1CA4  add sp, 0x10                            
  1CA7  les bx, ptr [bp + 6]                    
  1CAA  push word ptr es:[bx + 0x1a]            
  1CAE  push word ptr es:[bx + 0x18]            
  1CB2  push word ptr es:[bx + 0x1a]            
  1CB6  push word ptr es:[bx + 0x18]            
  1CBA  push word ptr es:[bx + 0x16]            
  1CBE  push word ptr es:[bx + 0x14]            
  1CC2  lcall 0, 0xffff                         ; cImage::Rect
  1CC7  add sp, 4                               
  1CCA  push dx                                 
  1CCB  push ax                                 
  1CCC  les bx, ptr [bp + 6]                    
  1CCF  les bx, ptr es:[bx + 8]                 
  1CD3  push word ptr es:[bx + 0x4a]            
  1CD7  push word ptr es:[bx + 0x48]            
  1CDB  push word ptr es:[bx + 0x18]            
  1CDF  push word ptr es:[bx + 0x16]            
  1CE3  les bx, ptr [bp + 6]                    
  1CE6  push word ptr es:[bx + 0x16]            
  1CEA  push word ptr es:[bx + 0x14]            
  1CEE  lcall 0, 0xffff                         ; BlitMasked
  1CF3  add sp, 0x18                            
  1CF6  pop di                                  
  1CF7  pop si                                  
  1CF8  pop ds                                  
  1CF9  pop bp                                  
  1CFA  dec bp                                  
  1CFB  retf                                    
