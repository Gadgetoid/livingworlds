; ================ SEGMENT 8 (CODE) len=0x1FA9 file=0x10400 ================

;--- cDec::vf0 (seg8:0000) ------------------------------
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
  00A3  mov word ptr es:[bx + 0x9e], 0          
  00AA  mov word ptr es:[bx + 0x9c], 0          
  00B1  pop di                                  
  00B2  pop si                                  
  00B3  pop ds                                  
  00B4  pop bp                                  
  00B5  dec bp                                  
  00B6  retf                                    

;--- sub_8_00B7 (seg8:00B7) ------------------------------
  00B7  db 0xff                                 
  00B8  inc word ptr [bx + si]                  
  00BA  add byte ptr [bx - 0x5e0], al           
  00BE  inc word ptr [bx + si]                  
  00C0  add byte ptr [bx + si], al              
  00C2  add byte ptr [bx + si], al              
  00C4  add bh, bh                              ; seg6:12AA
  00C6  inc word ptr [bx + si]                  
  00C8  add byte ptr [bx - 0x9e0], al           
  00CC  inc word ptr [bx + si]                  
  00CE  add byte ptr [bx + si], al              
  00D0  add byte ptr [bx + si], al              
  00D2  add bh, bh                              ; seg6:12AA
  00D4  inc word ptr [bx + si]                  
  00D6  add byte ptr [bx - 0xde0], al           
  00DA  inc word ptr [bx + si]                  
  00DC  add byte ptr [bx + si], al              
  00DE  add byte ptr [bx + si], al              
  00E0  add byte ptr [bx + si], al              
  00E2  add byte ptr [bx + si], al              
  00E4  add ah, dl                              
  00E6  inc word ptr [bx + si]                  
  00E8  add byte ptr [di], al                   
  00EA  add byte ptr [bx + si], al              
  00EC  add bh, bh                              
  00EE  inc word ptr [0x500]                    
  00F2  add byte ptr [bx + si], al              
  00F4  add bh, bh                              ; seg8:00B7
  00F6  inc word ptr [bx + si]                  
  00F8  add byte ptr [di], al                   
  00FA  add byte ptr [bx + si], al              
  00FC  add bh, bh                              
  00FE  call word ptr [0x500]                   
  0102  add byte ptr [bx + si], al              
  0104  add bh, bh                              ; seg8:00C5
  0106  inc word ptr [bx + si]                  
  0108  add byte ptr [di], al                   
  010A  add byte ptr [bx + si], al              
  010C  add bh, bh                              
  010E  jmp word ptr [0x500]                    
  0112  add byte ptr [bx + si], al              
  0114  add bh, bh                              ; seg8:00D3
  0116  dec word ptr [si - 0x6f30]              
  011A  inc bp                                  
  011B  push bp                                 
  011C  mov bp, sp                              
  011E  push ds                                 
  011F  mov ds, ax                              
  0121  sub sp, 0x2a                            
  0124  push si                                 
  0125  push di                                 
  0126  mov ax, 0xffff                          ; SEG cDec::vf0
  0129  mov bx, 0xffff                          ; seg8:00E1
  012C  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0131  push word ptr [bp + 8]                  
  0134  push word ptr [bp + 6]                  
  0137  lcall 0, 0xffff                         ; cMonth::CreateMembers
  013C  add sp, 4                               
  013F  les bx, ptr [bp + 6]                    
  0142  mov word ptr es:[bx + 0xe], 0x2ee0      
  0148  push 0xc                                
  014A  lcall 0, 0xffff                         ; operator_new
  014F  pop cx                                  
  0150  mov word ptr [bp - 4], dx               
  0153  mov word ptr [bp - 6], ax               
  0156  or ax, dx                               
  0158  je 0x197                                
  015A  mov word ptr [bp - 0x20], 0xe           
  015F  les bx, ptr [bp - 6]                    
  0162  mov word ptr es:[bx + 2], 0x82c9        
  0168  add word ptr ss:[0x10], 1               
  016E  adc word ptr ss:[0x12], 0               
  0174  mov word ptr es:[bx + 2], 0x85a2        
  017A  add word ptr ss:[0x10], 1               
  0180  adc word ptr ss:[0x12], 0               
  0186  sub word ptr ss:[0x10], 2               
  018C  sbb word ptr ss:[0x12], 0               
  0192  mov word ptr [bp - 0x20], 6             
L_0197:
  0197  mov dx, word ptr [bp - 4]               
  019A  mov ax, word ptr [bp - 6]               
  019D  push dx                                 
  019E  push ax                                 
  019F  lcall 0, 0xffff                         ; ConstructObject
  01A4  add sp, 4                               
  01A7  les bx, ptr [bp + 6]                    
  01AA  mov word ptr es:[bx + 0x82], dx         
  01AF  mov word ptr es:[bx + 0x80], ax         
  01B4  push 0xc                                
  01B6  lcall 0, 0xffff                         ; operator_new
  01BB  pop cx                                  
  01BC  mov word ptr [bp - 8], dx               
  01BF  mov word ptr [bp - 0xa], ax             
  01C2  or ax, dx                               
  01C4  je 0x203                                
  01C6  mov word ptr [bp - 0x20], 0x1e          
  01CB  les bx, ptr [bp - 0xa]                  
  01CE  mov word ptr es:[bx + 2], 0x82c9        
  01D4  add word ptr ss:[0x10], 1               
  01DA  adc word ptr ss:[0x12], 0               
  01E0  mov word ptr es:[bx + 2], 0x85a2        
  01E6  add word ptr ss:[0x10], 1               
  01EC  adc word ptr ss:[0x12], 0               
  01F2  sub word ptr ss:[0x10], 2               
  01F8  sbb word ptr ss:[0x12], 0               
  01FE  mov word ptr [bp - 0x20], 0x16          
L_0203:
  0203  mov dx, word ptr [bp - 8]               
  0206  mov ax, word ptr [bp - 0xa]             
  0209  push dx                                 
  020A  push ax                                 
  020B  lcall 0, 0xffff                         ; ConstructObject
  0210  add sp, 4                               
  0213  les bx, ptr [bp + 6]                    
  0216  mov word ptr es:[bx + 0x8e], dx         
  021B  mov word ptr es:[bx + 0x8c], ax         
  0220  push 0xc                                
  0222  lcall 0, 0xffff                         ; operator_new
  0227  pop cx                                  
  0228  mov word ptr [bp - 0xc], dx             
  022B  mov word ptr [bp - 0xe], ax             
  022E  or ax, dx                               
  0230  je 0x26f                                
  0232  mov word ptr [bp - 0x20], 0x2e          
  0237  les bx, ptr [bp - 0xe]                  
  023A  mov word ptr es:[bx + 2], 0x82c9        
  0240  add word ptr ss:[0x10], 1               
  0246  adc word ptr ss:[0x12], 0               
  024C  mov word ptr es:[bx + 2], 0x85a2        
  0252  add word ptr ss:[0x10], 1               
  0258  adc word ptr ss:[0x12], 0               
  025E  sub word ptr ss:[0x10], 2               
  0264  sbb word ptr ss:[0x12], 0               
  026A  mov word ptr [bp - 0x20], 0x26          
L_026F:
  026F  mov dx, word ptr [bp - 0xc]             
  0272  mov ax, word ptr [bp - 0xe]             
  0275  push dx                                 
  0276  push ax                                 
  0277  lcall 0, 0xffff                         ; ConstructObject
  027C  add sp, 4                               
  027F  les bx, ptr [bp + 6]                    
  0282  mov word ptr es:[bx + 0x92], dx         
  0287  mov word ptr es:[bx + 0x90], ax         
  028C  mov ax, word ptr [bp - 0x2c]            
  028F  mov word ptr ss:[0x14], ax              
  0293  pop di                                  
  0294  pop si                                  
  0295  lea sp, [bp - 2]                        
  0298  pop ds                                  
  0299  pop bp                                  
  029A  dec bp                                  
  029B  retf                                    

;--- cDec::vf2 (seg8:029C) ------------------------------
  029C  mov ax, ss                              
  029E  nop                                     
  029F  inc bp                                  
  02A0  push bp                                 
  02A1  mov bp, sp                              
  02A3  push ds                                 
  02A4  mov ds, ax                              
  02A6  push si                                 
  02A7  push di                                 
  02A8  sub word ptr ss:[0x10], 1               
  02AE  sbb word ptr ss:[0x12], 0               
  02B4  mov ax, word ptr [bp + 6]               
  02B7  or ax, word ptr [bp + 8]                
  02BA  jne 0x2bf                               
  02BC  jmp 0x4fd                               
L_02BF:
  02BF  les bx, ptr [bp + 6]                    
  02C2  mov word ptr es:[bx + 2], 0x8676        
  02C8  mov ax, word ptr es:[bx + 0x78]         
  02CC  or ax, word ptr es:[bx + 0x7a]          
  02D0  je 0x2f1                                
  02D2  push word ptr es:[bx + 0x7a]            
  02D6  push word ptr es:[bx + 0x78]            
  02DA  lcall 0, 0xffff                         ; operator_delete_far
  02DF  add sp, 4                               
  02E2  les bx, ptr [bp + 6]                    
  02E5  mov word ptr es:[bx + 0x7a], 0          
  02EB  mov word ptr es:[bx + 0x78], 0          
L_02F1:
  02F1  les bx, ptr [bp + 6]                    
  02F4  mov ax, word ptr es:[bx + 0x74]         
  02F8  or ax, word ptr es:[bx + 0x76]          
  02FC  je 0x31d                                
  02FE  push word ptr es:[bx + 0x76]            
  0302  push word ptr es:[bx + 0x74]            
  0306  lcall 0, 0xffff                         ; operator_delete_far
  030B  add sp, 4                               
  030E  les bx, ptr [bp + 6]                    
  0311  mov word ptr es:[bx + 0x76], 0          
  0317  mov word ptr es:[bx + 0x74], 0          
L_031D:
  031D  les bx, ptr [bp + 6]                    
  0320  mov ax, word ptr es:[bx + 0x7c]         
  0324  or ax, word ptr es:[bx + 0x7e]          
  0328  je 0x349                                
  032A  push word ptr es:[bx + 0x7e]            
  032E  push word ptr es:[bx + 0x7c]            
  0332  lcall 0, 0xffff                         ; operator_delete_far
  0337  add sp, 4                               
  033A  les bx, ptr [bp + 6]                    
  033D  mov word ptr es:[bx + 0x7e], 0          
  0343  mov word ptr es:[bx + 0x7c], 0          
L_0349:
  0349  les bx, ptr [bp + 6]                    
  034C  mov ax, word ptr es:[bx + 0x80]         
  0351  or ax, word ptr es:[bx + 0x82]          
  0356  je 0x37b                                
  0358  push word ptr es:[bx + 0x82]            
  035D  push word ptr es:[bx + 0x80]            
  0362  lcall 0, 0xffff                         ; operator_delete_far
  0367  add sp, 4                               
  036A  les bx, ptr [bp + 6]                    
  036D  mov word ptr es:[bx + 0x82], 0          
  0374  mov word ptr es:[bx + 0x80], 0          
L_037B:
  037B  les bx, ptr [bp + 6]                    
  037E  mov ax, word ptr es:[bx + 0x84]         
  0383  or ax, word ptr es:[bx + 0x86]          
  0388  je 0x3ad                                
  038A  push word ptr es:[bx + 0x86]            
  038F  push word ptr es:[bx + 0x84]            
  0394  lcall 0, 0xffff                         ; operator_delete_far
  0399  add sp, 4                               
  039C  les bx, ptr [bp + 6]                    
  039F  mov word ptr es:[bx + 0x86], 0          
  03A6  mov word ptr es:[bx + 0x84], 0          
L_03AD:
  03AD  les bx, ptr [bp + 6]                    
  03B0  mov ax, word ptr es:[bx + 0x88]         
  03B5  or ax, word ptr es:[bx + 0x8a]          
  03BA  je 0x3df                                
  03BC  push word ptr es:[bx + 0x8a]            
  03C1  push word ptr es:[bx + 0x88]            
  03C6  lcall 0, 0xffff                         ; operator_delete_far
  03CB  add sp, 4                               
  03CE  les bx, ptr [bp + 6]                    
  03D1  mov word ptr es:[bx + 0x8a], 0          
  03D8  mov word ptr es:[bx + 0x88], 0          
L_03DF:
  03DF  les bx, ptr [bp + 6]                    
  03E2  mov ax, word ptr es:[bx + 0x8c]         
  03E7  or ax, word ptr es:[bx + 0x8e]          
  03EC  je 0x411                                
  03EE  push word ptr es:[bx + 0x8e]            
  03F3  push word ptr es:[bx + 0x8c]            
  03F8  lcall 0, 0xffff                         ; operator_delete_far
  03FD  add sp, 4                               
  0400  les bx, ptr [bp + 6]                    
  0403  mov word ptr es:[bx + 0x8e], 0          
  040A  mov word ptr es:[bx + 0x8c], 0          
L_0411:
  0411  les bx, ptr [bp + 6]                    
  0414  mov ax, word ptr es:[bx + 0x90]         
  0419  or ax, word ptr es:[bx + 0x92]          
  041E  je 0x443                                
  0420  push word ptr es:[bx + 0x92]            
  0425  push word ptr es:[bx + 0x90]            
  042A  lcall 0, 0xffff                         ; operator_delete_far
  042F  add sp, 4                               
  0432  les bx, ptr [bp + 6]                    
  0435  mov word ptr es:[bx + 0x92], 0          
  043C  mov word ptr es:[bx + 0x90], 0          
L_0443:
  0443  les bx, ptr [bp + 6]                    
  0446  mov ax, word ptr es:[bx + 0x94]         
  044B  or ax, word ptr es:[bx + 0x96]          
  0450  je 0x475                                
  0452  push word ptr es:[bx + 0x96]            
  0457  push word ptr es:[bx + 0x94]            
  045C  lcall 0, 0xffff                         ; operator_delete_far
  0461  add sp, 4                               
  0464  les bx, ptr [bp + 6]                    
  0467  mov word ptr es:[bx + 0x96], 0          
  046E  mov word ptr es:[bx + 0x94], 0          
L_0475:
  0475  les bx, ptr [bp + 6]                    
  0478  mov ax, word ptr es:[bx + 0x98]         
  047D  or ax, word ptr es:[bx + 0x9a]          
  0482  je 0x4a7                                
  0484  push word ptr es:[bx + 0x9a]            
  0489  push word ptr es:[bx + 0x98]            
  048E  lcall 0, 0xffff                         ; operator_delete_far
  0493  add sp, 4                               
  0496  les bx, ptr [bp + 6]                    
  0499  mov word ptr es:[bx + 0x9a], 0          
  04A0  mov word ptr es:[bx + 0x98], 0          
L_04A7:
  04A7  les bx, ptr [bp + 6]                    
  04AA  mov ax, word ptr es:[bx + 0x9c]         
  04AF  or ax, word ptr es:[bx + 0x9e]          
  04B4  je 0x4d9                                
  04B6  push word ptr es:[bx + 0x9e]            
  04BB  push word ptr es:[bx + 0x9c]            
  04C0  lcall 0, 0xffff                         ; operator_delete_far
  04C5  add sp, 4                               
  04C8  les bx, ptr [bp + 6]                    
  04CB  mov word ptr es:[bx + 0x9e], 0          
  04D2  mov word ptr es:[bx + 0x9c], 0          
L_04D9:
  04D9  push 0                                  
  04DB  push word ptr [bp + 8]                  
  04DE  push word ptr [bp + 6]                  
  04E1  lcall 0, 0xffff                         ; cMonth::Destroy
  04E6  add sp, 6                               
  04E9  test byte ptr [bp + 0xa], 1             
  04ED  je 0x4fd                                
  04EF  push word ptr [bp + 8]                  
  04F2  push word ptr [bp + 6]                  
  04F5  lcall 0, 0xffff                         ; operator_delete
  04FA  add sp, 4                               
L_04FD:
  04FD  pop di                                  
  04FE  pop si                                  
  04FF  pop ds                                  
  0500  pop bp                                  
  0501  dec bp                                  
  0502  retf                                    

;--- cDec::vf7 (seg8:0503) ------------------------------
  0503  mov ax, ss                              
  0505  nop                                     
  0506  inc bp                                  
  0507  push bp                                 
  0508  mov bp, sp                              
  050A  push ds                                 
  050B  mov ds, ax                              
  050D  push si                                 
  050E  push di                                 
  050F  push word ptr [bp + 0xc]                
  0512  push word ptr [bp + 0xa]                
  0515  push word ptr [bp + 8]                  
  0518  push word ptr [bp + 6]                  
  051B  lcall 0, 0xffff                         ; cMonth::AttachArt
  0520  add sp, 8                               
  0523  les bx, ptr [bp + 6]                    
  0526  push word ptr es:[bx + 0x2e]            
  052A  push word ptr es:[bx + 0x2c]            
  052E  push 0x2ee0                             
  0531  push word ptr es:[bx + 0x32]            
  0535  push word ptr es:[bx + 0x30]            
  0539  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  053E  add sp, 0xa                             
  0541  les bx, ptr [bp + 6]                    
  0544  push word ptr es:[bx + 0x3e]            
  0548  push word ptr es:[bx + 0x3c]            
  054C  push 0x2ee0                             
  054F  push word ptr es:[bx + 0x32]            
  0553  push word ptr es:[bx + 0x30]            
  0557  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  055C  add sp, 0xa                             
  055F  les bx, ptr [bp + 6]                    
  0562  push word ptr es:[bx + 0x3a]            
  0566  push word ptr es:[bx + 0x38]            
  056A  push 0x2ee0                             
  056D  push word ptr es:[bx + 0x32]            
  0571  push word ptr es:[bx + 0x30]            
  0575  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  057A  add sp, 0xa                             
  057D  les bx, ptr [bp + 6]                    
  0580  push word ptr es:[bx + 0x46]            
  0584  push word ptr es:[bx + 0x44]            
  0588  push 0x2ee2                             
  058B  push word ptr es:[bx + 0x32]            
  058F  push word ptr es:[bx + 0x30]            
  0593  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0598  add sp, 0xa                             
  059B  pop di                                  
  059C  pop si                                  
  059D  pop ds                                  
  059E  pop bp                                  
  059F  dec bp                                  
  05A0  retf                                    

;--- sub_8_05A1 (seg8:05A1) ------------------------------
  05A1  db 0xff                                 
  05A2  inc word ptr [bx + si]                  
  05A4  add byte ptr [bx - 0x5e0], al           
  05A8  inc word ptr [bx + si]                  
  05AA  add byte ptr [bx + si], al              
  05AC  add byte ptr [bx + si], al              
  05AE  add bh, bh                              ; seg6:12BC
  05B0  inc word ptr [bx + si]                  
  05B2  add byte ptr [bx - 0x9e0], al           
  05B6  inc word ptr [bx + si]                  
  05B8  add byte ptr [bx + si], al              
  05BA  add byte ptr [bx + si], al              
  05BC  add bh, bh                              ; seg8:1B48
  05BE  inc word ptr [bx + si]                  
  05C0  add byte ptr [bx - 0xde0], al           
  05C4  inc word ptr [bx + si]                  
  05C6  add byte ptr [bx + si], al              
  05C8  add byte ptr [bx + si], al              
  05CA  add bh, bh                              ; seg6:12BC
  05CC  inc word ptr [bx + si]                  
  05CE  add byte ptr [bx - 0x11e0], al          
  05D2  inc word ptr [bx + si]                  
  05D4  add byte ptr [bx + si], al              
  05D6  add byte ptr [bx + si], al              
  05D8  add bh, bh                              ; seg8:1B5B
  05DA  inc word ptr [bx + si]                  
  05DC  add byte ptr [bx - 0x15e0], al          
  05E0  inc word ptr [bx + si]                  
  05E2  add byte ptr [bx + si], al              
  05E4  add byte ptr [bx + si], al              
  05E6  add bh, bh                              ; seg8:1B6E
  05E8  inc word ptr [bx + si]                  
  05EA  add byte ptr [bx - 0x19e0], al          
  05EE  inc word ptr [bx + si]                  
  05F0  add byte ptr [bx + si], al              
  05F2  add byte ptr [bx + si], al              
  05F4  add bh, bh                              ; seg6:12E4
  05F6  inc word ptr [bx + si]                  
  05F8  add byte ptr [bx - 0x1de0], al          
  05FC  inc word ptr [bx + si]                  
  05FE  add byte ptr [bx + si], al              
  0600  add byte ptr [bx + si], al              
  0602  add bh, bh                              ; seg6:12E4
  0604  inc word ptr [bx + si]                  
  0606  add byte ptr [bx - 0x21e0], al          
  060A  inc word ptr [bx + si]                  
  060C  add byte ptr [bx + si], al              
  060E  add byte ptr [bx + si], al              
  0610  add bh, bh                              ; seg6:12E4
  0612  inc word ptr [bx + si]                  
  0614  add byte ptr [bx - 0x25e0], al          
  0618  inc word ptr [bx + si]                  
  061A  add byte ptr [bx + si], al              
  061C  add byte ptr [bx + si], al              
  061E  add bh, bh                              ; seg6:12E4
  0620  inc word ptr [bx + si]                  
  0622  add byte ptr [bx - 0x29e0], al          
  0626  inc word ptr [bx + si]                  
  0628  add byte ptr [bx + si], al              
  062A  add byte ptr [bx + si], al              
  062C  add bh, bh                              ; seg6:12E4
  062E  inc word ptr [bx + si]                  
  0630  add byte ptr [bx - 0x2de0], al          
  0634  inc word ptr [bx + si]                  
  0636  add byte ptr [bx + si], al              
  0638  add byte ptr [bx + si], al              
  063A  add byte ptr [bx + si], al              
  063C  add byte ptr [bx + si], al              
  063E  add byte ptr [si + 0xff], dh            
  0642  add byte ptr [di], al                   
  0644  add byte ptr [bx + si], al              
  0646  add bh, bh                              
  0648  inc word ptr [0x500]                    
  064C  add byte ptr [bx + si], al              
  064E  add bh, bh                              ; seg8:05A1
  0650  inc word ptr [bx + si]                  
  0652  add byte ptr [di], al                   
  0654  add byte ptr [bx + si], al              
  0656  add bh, bh                              
  0658  call word ptr [0x500]                   
  065C  add byte ptr [bx + si], al              
  065E  add bh, bh                              ; seg8:05AF
  0660  inc word ptr [bx + si]                  
  0662  add byte ptr [di], al                   
  0664  add byte ptr [bx + si], al              
  0666  add bh, bh                              
  0668  jmp word ptr [0x500]                    
  066C  add byte ptr [bx + si], al              
  066E  add bh, bh                              ; seg8:05BD
  0670  inc word ptr [bx + si]                  
  0672  add byte ptr [di], al                   
  0674  add byte ptr [bx + si], al              
  0676  add bh, bh                              
  0678  push word ptr [0x500]                   
  067C  add byte ptr [bx + si], al              
  067E  add bh, bh                              ; seg8:05CB
  0680  inc word ptr [bx + si]                  
  0682  add byte ptr [di], al                   
  0684  add byte ptr [bx + si], al              
  0686  add bh, bh                              
  0688  inc word ptr [bp]                       
  068B  add ax, 0                               
  068E  add bh, bh                              ; seg8:05D9
  0690  inc word ptr [bx + si]                  
  0692  add byte ptr [di], al                   
  0694  add byte ptr [bx + si], al              
  0696  add bh, bh                              
  0698  call word ptr [bp]                      
  069B  add ax, 0                               
  069E  add bh, bh                              ; seg8:05E7
  06A0  inc word ptr [bx + si]                  
  06A2  add byte ptr [di], al                   
  06A4  add byte ptr [bx + si], al              
  06A6  add bh, bh                              
  06A8  jmp word ptr [bp]                       
  06AB  add ax, 0                               
  06AE  add bh, bh                              ; seg8:05F5
  06B0  inc word ptr [bx + si]                  
  06B2  add byte ptr [di], al                   
  06B4  add byte ptr [bx + si], al              
  06B6  add bh, bh                              
  06B8  push word ptr [bp]                      
  06BB  add ax, 0                               
  06BE  add bh, bh                              ; seg8:0603
  06C0  inc word ptr [bx + si]                  
  06C2  add byte ptr [di], al                   
  06C4  add byte ptr [bx + si], al              
  06C6  add bh, bh                              
  06C8  inc word ptr [bp + 0x500]               
  06CC  add byte ptr [bx + si], al              
  06CE  add bh, bh                              ; seg8:0611
  06D0  inc word ptr [bx + si]                  
  06D2  add byte ptr [di], al                   
  06D4  add byte ptr [bx + si], al              
  06D6  add bh, bh                              
  06D8  call word ptr [bp + 0x500]              
  06DC  add byte ptr [bx + si], al              
  06DE  add bh, bh                              ; seg8:061F
  06E0  inc word ptr [bx + si]                  
  06E2  add byte ptr [di], al                   
  06E4  add byte ptr [bx + si], al              
  06E6  add bh, bh                              
  06E8  jmp word ptr [bp + 0x500]               
  06EC  add byte ptr [bx + si], al              
  06EE  add bh, bh                              ; seg8:062D
  06F0  dec word ptr [si - 0x6f30]              
  06F4  inc bp                                  
  06F5  push bp                                 
  06F6  mov bp, sp                              
  06F8  push ds                                 
  06F9  mov ds, ax                              
  06FB  sub sp, 0x76                            
  06FE  push si                                 
  06FF  push di                                 
  0700  mov ax, 0xffff                          ; SEG cDec::vf0
  0703  mov bx, 0xffff                          ; seg8:063B
  0706  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  070B  mov word ptr [bp - 0x4e], 0             ; "land C++ - Copyright 1994 Borland Intl."
  0710  mov word ptr [bp - 0x50], 0             ; "nd C++ - Copyright 1994 Borland Intl."
  0715  mov word ptr [bp - 0x52], 0             ; " C++ - Copyright 1994 Borland Intl."
  071A  mov word ptr [bp - 0x54], 0             ; "++ - Copyright 1994 Borland Intl."
  071F  mov word ptr [bp - 0x56], 0             ; " - Copyright 1994 Borland Intl."
  0724  mov word ptr [bp - 0x58], 0             ; " Copyright 1994 Borland Intl."
  0729  push ss                                 
  072A  lea ax, [bp - 0x78]                     
  072D  push ax                                 
  072E  lcall 0, 0xffff                         ; PushErrorFrame
  0733  add sp, 4                               
  0736  push ss                                 
  0737  lea ax, [bp - 0x76]                     
  073A  push ax                                 
  073B  lcall 0, 0xffff                         ; rtl_setjmp
  0740  or ax, ax                               
  0742  je 0x747                                
  0744  jmp 0x1012                              
L_0747:
  0747  push word ptr [bp + 0xc]                
  074A  push word ptr [bp + 0xa]                
  074D  lcall 0, 0xffff                         ; cArtEvent::Kind
  0752  add sp, 4                               
  0755  mov word ptr [bp - 0x5a], ax            ; "opyright 1994 Borland Intl."
  0758  mov cx, 0xb                             
  075B  mov bx, 0x1201                          
L_075E:
  075E  mov ax, word ptr cs:[bx]                
  0761  cmp ax, word ptr [bp - 0x5a]            ; "opyright 1994 Borland Intl."
  0764  je 0x76e                                
  0766  add bx, 2                               
  0769  loop 0x75e                              
  076B  jmp 0xff4                               
L_076E:
  076E  jmp word ptr cs:[bx + 0x16]             
  0772  push 0x38                               
  0774  lcall 0, 0xffff                         ; operator_new
  0779  pop cx                                  
  077A  mov word ptr [bp - 4], dx               
  077D  mov word ptr [bp - 6], ax               
  0780  or ax, dx                               
  0782  je 0x7d3                                
  0784  mov word ptr [bp - 0x40], 0xe           
  0789  les bx, ptr [bp - 6]                    
  078C  mov word ptr es:[bx + 2], 0x82c9        
  0792  add word ptr ss:[0x10], 1               
  0798  adc word ptr ss:[0x12], 0               
  079E  mov word ptr es:[bx + 2], 0x853a        
  07A4  add word ptr ss:[0x10], 1               
  07AA  adc word ptr ss:[0x12], 0               
  07B0  mov word ptr es:[bx + 2], 0x854e        
  07B6  add word ptr ss:[0x10], 1               
  07BC  adc word ptr ss:[0x12], 0               
  07C2  sub word ptr ss:[0x10], 3               
  07C8  sbb word ptr ss:[0x12], 0               
  07CE  mov word ptr [bp - 0x40], 6             
L_07D3:
  07D3  mov dx, word ptr [bp - 4]               
  07D6  mov ax, word ptr [bp - 6]               
  07D9  push dx                                 
  07DA  push ax                                 
  07DB  lcall 0, 0xffff                         ; ConstructObject
  07E0  add sp, 4                               
  07E3  les bx, ptr [bp + 6]                    
  07E6  mov word ptr es:[bx + 0x8a], dx         
  07EB  mov word ptr es:[bx + 0x88], ax         
  07F0  push word ptr [bp + 0xc]                
  07F3  push word ptr [bp + 0xa]                
  07F6  push word ptr es:[bx + 0x32]            
  07FA  push word ptr es:[bx + 0x30]            
  07FE  push word ptr [bp + 8]                  
  0801  push bx                                 
  0802  push word ptr es:[bx + 0x8a]            
  0807  push word ptr es:[bx + 0x88]            
  080C  lcall 0, 0xffff                         ; cGraphic::Attach
  0811  add sp, 0x10                            
  0814  push 3                                  
  0816  push 7                                  
  0818  push word ptr [bp + 0x10]               
  081B  push word ptr [bp + 0xe]                
  081E  les bx, ptr [bp + 0xa]                  
  0821  push word ptr es:[bx + 0xe]             
  0825  les bx, ptr [bp + 6]                    
  0828  push word ptr es:[bx + 0x8a]            
  082D  push word ptr es:[bx + 0x88]            
L_0832:
  0832  lcall 0, 0xffff                         ; cTDiss::Spawn
  0837  add sp, 0xe                             
  083A  push word ptr [bp + 8]                  
  083D  push word ptr [bp + 6]                  
  0840  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0845  add sp, 4                               
  0848  jmp 0x100a                              
  084B  push 0x38                               
  084D  lcall 0, 0xffff                         ; operator_new
  0852  pop cx                                  
  0853  mov word ptr [bp - 8], dx               
  0856  mov word ptr [bp - 0xa], ax             
  0859  or ax, dx                               
  085B  je 0x8ac                                
  085D  mov word ptr [bp - 0x40], 0x1e          
  0862  les bx, ptr [bp - 0xa]                  
  0865  mov word ptr es:[bx + 2], 0x82c9        
  086B  add word ptr ss:[0x10], 1               
  0871  adc word ptr ss:[0x12], 0               
  0877  mov word ptr es:[bx + 2], 0x853a        
  087D  add word ptr ss:[0x10], 1               
  0883  adc word ptr ss:[0x12], 0               
  0889  mov word ptr es:[bx + 2], 0x854e        
  088F  add word ptr ss:[0x10], 1               
  0895  adc word ptr ss:[0x12], 0               
  089B  sub word ptr ss:[0x10], 3               
  08A1  sbb word ptr ss:[0x12], 0               
  08A7  mov word ptr [bp - 0x40], 0x16          
L_08AC:
  08AC  mov dx, word ptr [bp - 8]               
  08AF  mov ax, word ptr [bp - 0xa]             
  08B2  push dx                                 
  08B3  push ax                                 
  08B4  lcall 0, 0xffff                         ; ConstructObject
  08B9  add sp, 4                               
  08BC  les bx, ptr [bp + 6]                    
  08BF  mov word ptr es:[bx + 0x7a], dx         
  08C3  mov word ptr es:[bx + 0x78], ax         
  08C7  push word ptr [bp + 0xc]                
  08CA  push word ptr [bp + 0xa]                
  08CD  push word ptr es:[bx + 0x32]            
  08D1  push word ptr es:[bx + 0x30]            
  08D5  push word ptr [bp + 8]                  
  08D8  push bx                                 
  08D9  push word ptr es:[bx + 0x7a]            
  08DD  push word ptr es:[bx + 0x78]            
  08E1  lcall 0, 0xffff                         ; cGraphic::Attach
  08E6  add sp, 0x10                            
  08E9  push 3                                  
  08EB  push 5                                  
  08ED  push word ptr [bp + 0x10]               
  08F0  push word ptr [bp + 0xe]                
  08F3  push 0x2ee1                             
  08F6  les bx, ptr [bp + 6]                    
  08F9  push word ptr es:[bx + 0x7a]            
  08FD  push word ptr es:[bx + 0x78]            
  0901  jmp 0x832                               
  0904  push 0x38                               
  0906  lcall 0, 0xffff                         ; operator_new
  090B  pop cx                                  
  090C  mov word ptr [bp - 0xc], dx             
  090F  mov word ptr [bp - 0xe], ax             
  0912  or ax, dx                               
  0914  je 0x977                                
  0916  mov word ptr [bp - 0x40], 0x2e          
  091B  les bx, ptr [bp - 0xe]                  
  091E  mov word ptr es:[bx + 2], 0x82c9        
  0924  add word ptr ss:[0x10], 1               
  092A  adc word ptr ss:[0x12], 0               
  0930  mov word ptr es:[bx + 2], 0x853a        
  0936  add word ptr ss:[0x10], 1               
  093C  adc word ptr ss:[0x12], 0               
  0942  mov word ptr es:[bx + 2], 0x854e        
  0948  add word ptr ss:[0x10], 1               
  094E  adc word ptr ss:[0x12], 0               
  0954  mov word ptr es:[bx + 2], 0x8656        
  095A  add word ptr ss:[0x10], 1               
  0960  adc word ptr ss:[0x12], 0               
  0966  sub word ptr ss:[0x10], 4               
  096C  sbb word ptr ss:[0x12], 0               
  0972  mov word ptr [bp - 0x40], 0x26          
L_0977:
  0977  mov dx, word ptr [bp - 0xc]             
  097A  mov ax, word ptr [bp - 0xe]             
  097D  push dx                                 
  097E  push ax                                 
  097F  lcall 0, 0xffff                         ; ConstructObject
  0984  add sp, 4                               
  0987  les bx, ptr [bp + 6]                    
  098A  mov word ptr es:[bx + 0x76], dx         
  098E  mov word ptr es:[bx + 0x74], ax         
  0992  push word ptr [bp + 0xc]                
  0995  push word ptr [bp + 0xa]                
  0998  push word ptr es:[bx + 0x32]            
  099C  push word ptr es:[bx + 0x30]            
  09A0  push word ptr [bp + 8]                  
  09A3  push bx                                 
  09A4  push word ptr es:[bx + 0x76]            
  09A8  push word ptr es:[bx + 0x74]            
  09AC  lcall 0, 0xffff                         ; cGraphic::Attach
  09B1  add sp, 0x10                            
  09B4  push 3                                  
  09B6  push 3                                  
  09B8  push word ptr [bp + 0x10]               
  09BB  push word ptr [bp + 0xe]                
  09BE  push 0x9a                               
  09C1  les bx, ptr [bp + 6]                    
  09C4  push word ptr es:[bx + 0x76]            
  09C8  push word ptr es:[bx + 0x74]            
  09CC  jmp 0x832                               
  09CF  push 0x38                               
  09D1  lcall 0, 0xffff                         ; operator_new
  09D6  pop cx                                  
  09D7  mov word ptr [bp - 0x10], dx            
  09DA  mov word ptr [bp - 0x12], ax            
  09DD  or ax, dx                               
  09DF  je 0xa30                                
  09E1  mov word ptr [bp - 0x40], 0x3e          
  09E6  les bx, ptr [bp - 0x12]                 
  09E9  mov word ptr es:[bx + 2], 0x82c9        
  09EF  add word ptr ss:[0x10], 1               
  09F5  adc word ptr ss:[0x12], 0               
  09FB  mov word ptr es:[bx + 2], 0x853a        
  0A01  add word ptr ss:[0x10], 1               
  0A07  adc word ptr ss:[0x12], 0               
  0A0D  mov word ptr es:[bx + 2], 0x854e        
  0A13  add word ptr ss:[0x10], 1               
  0A19  adc word ptr ss:[0x12], 0               
  0A1F  sub word ptr ss:[0x10], 3               
  0A25  sbb word ptr ss:[0x12], 0               
  0A2B  mov word ptr [bp - 0x40], 0x36          
L_0A30:
  0A30  mov dx, word ptr [bp - 0x10]            
  0A33  mov ax, word ptr [bp - 0x12]            
  0A36  push dx                                 
  0A37  push ax                                 
  0A38  lcall 0, 0xffff                         ; ConstructObject
  0A3D  add sp, 4                               
  0A40  les bx, ptr [bp + 6]                    
  0A43  mov word ptr es:[bx + 0x7e], dx         
  0A47  mov word ptr es:[bx + 0x7c], ax         
  0A4B  push word ptr [bp + 0xc]                
  0A4E  push word ptr [bp + 0xa]                
  0A51  push word ptr es:[bx + 0x32]            
  0A55  push word ptr es:[bx + 0x30]            
  0A59  push word ptr [bp + 8]                  
  0A5C  push bx                                 
  0A5D  push word ptr es:[bx + 0x7e]            
  0A61  push word ptr es:[bx + 0x7c]            
  0A65  lcall 0, 0xffff                         ; cGraphic::Attach
  0A6A  add sp, 0x10                            
  0A6D  push 1                                  
  0A6F  push 5                                  
  0A71  push word ptr [bp + 0x10]               
  0A74  push word ptr [bp + 0xe]                
  0A77  push 0x2eea                             
  0A7A  les bx, ptr [bp + 6]                    
  0A7D  push word ptr es:[bx + 0x7e]            
  0A81  push word ptr es:[bx + 0x7c]            
  0A85  jmp 0x832                               
  0A88  push 0x32                               
  0A8A  lcall 0, 0xffff                         ; operator_new
  0A8F  pop cx                                  
  0A90  mov word ptr [bp - 0x14], dx            
  0A93  mov word ptr [bp - 0x16], ax            
  0A96  or ax, dx                               
  0A98  je 0xae9                                
  0A9A  mov word ptr [bp - 0x40], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  0A9F  les bx, ptr [bp - 0x16]                 
  0AA2  mov word ptr es:[bx + 2], 0x82c9        
  0AA8  add word ptr ss:[0x10], 1               
  0AAE  adc word ptr ss:[0x12], 0               
  0AB4  mov word ptr es:[bx + 2], 0x853a        
  0ABA  add word ptr ss:[0x10], 1               
  0AC0  adc word ptr ss:[0x12], 0               
  0AC6  mov word ptr es:[bx + 2], 0x8602        
  0ACC  add word ptr ss:[0x10], 1               
  0AD2  adc word ptr ss:[0x12], 0               
  0AD8  sub word ptr ss:[0x10], 3               
  0ADE  sbb word ptr ss:[0x12], 0               
  0AE4  mov word ptr [bp - 0x40], 0x46          
L_0AE9:
  0AE9  mov dx, word ptr [bp - 0x14]            
  0AEC  mov ax, word ptr [bp - 0x16]            
  0AEF  push dx                                 
  0AF0  push ax                                 
  0AF1  lcall 0, 0xffff                         ; ConstructObject
  0AF6  add sp, 4                               
  0AF9  mov word ptr [bp - 0x4e], dx            ; "land C++ - Copyright 1994 Borland Intl."
  0AFC  mov word ptr [bp - 0x50], ax            ; "nd C++ - Copyright 1994 Borland Intl."
  0AFF  push word ptr [bp + 0xc]                
  0B02  push word ptr [bp + 0xa]                
  0B05  les bx, ptr [bp + 6]                    
  0B08  push word ptr es:[bx + 0x32]            
  0B0C  push word ptr es:[bx + 0x30]            
  0B10  push word ptr [bp + 8]                  
  0B13  push bx                                 
  0B14  push dx                                 
  0B15  push ax                                 
  0B16  lcall 0, 0xffff                         ; cGraphic::Attach
  0B1B  add sp, 0x10                            
  0B1E  push word ptr [bp + 0x10]               
  0B21  push word ptr [bp + 0xe]                
  0B24  push word ptr [bp - 0x4e]               ; "land C++ - Copyright 1994 Borland Intl."
  0B27  push word ptr [bp - 0x50]               ; "nd C++ - Copyright 1994 Borland Intl."
  0B2A  lcall 0, 0xffff                         ; cCloud::Load
  0B2F  add sp, 8                               
  0B32  push word ptr [bp - 0x4e]               ; "land C++ - Copyright 1994 Borland Intl."
  0B35  push word ptr [bp - 0x50]               ; "nd C++ - Copyright 1994 Borland Intl."
  0B38  les bx, ptr [bp + 6]                    
  0B3B  push word ptr es:[bx + 0x82]            
  0B40  push word ptr es:[bx + 0x80]            
  0B45  lcall 0, 0xffff                         ; cList::Append
  0B4A  add sp, 8                               
  0B4D  jmp 0x100a                              
  0B50  push 0x3e                               
  0B52  lcall 0, 0xffff                         ; operator_new
  0B57  pop cx                                  
  0B58  mov word ptr [bp - 0x18], dx            
  0B5B  mov word ptr [bp - 0x1a], ax            
  0B5E  or ax, dx                               
  0B60  je 0xbb1                                
  0B62  mov word ptr [bp - 0x40], 0x5e          ; "ight 1994 Borland Intl."
  0B67  les bx, ptr [bp - 0x1a]                 
  0B6A  mov word ptr es:[bx + 2], 0x82c9        
  0B70  add word ptr ss:[0x10], 1               
  0B76  adc word ptr ss:[0x12], 0               
  0B7C  mov word ptr es:[bx + 2], 0x853a        
  0B82  add word ptr ss:[0x10], 1               
  0B88  adc word ptr ss:[0x12], 0               
  0B8E  mov word ptr es:[bx + 2], 0x8642        
  0B94  add word ptr ss:[0x10], 1               
  0B9A  adc word ptr ss:[0x12], 0               
  0BA0  sub word ptr ss:[0x10], 3               
  0BA6  sbb word ptr ss:[0x12], 0               
  0BAC  mov word ptr [bp - 0x40], 0x56          ; " - Copyright 1994 Borland Intl."
L_0BB1:
  0BB1  mov dx, word ptr [bp - 0x18]            
  0BB4  mov ax, word ptr [bp - 0x1a]            
  0BB7  push dx                                 
  0BB8  push ax                                 
  0BB9  lcall 0, 0xffff                         ; ConstructObject
  0BBE  add sp, 4                               
  0BC1  les bx, ptr [bp + 6]                    
  0BC4  mov word ptr es:[bx + 0x86], dx         
  0BC9  mov word ptr es:[bx + 0x84], ax         
  0BCE  push word ptr [bp + 0xc]                
  0BD1  push word ptr [bp + 0xa]                
  0BD4  push word ptr es:[bx + 0x32]            
  0BD8  push word ptr es:[bx + 0x30]            
  0BDC  push word ptr [bp + 8]                  
  0BDF  push bx                                 
  0BE0  push word ptr es:[bx + 0x86]            
  0BE5  push word ptr es:[bx + 0x84]            
  0BEA  lcall 0, 0xffff                         ; cGraphic::Attach
  0BEF  add sp, 0x10                            
  0BF2  push 0x2fa8                             
  0BF5  push word ptr [bp + 0x10]               
  0BF8  push word ptr [bp + 0xe]                
  0BFB  les bx, ptr [bp + 6]                    
  0BFE  push word ptr es:[bx + 0x86]            
  0C03  push word ptr es:[bx + 0x84]            
  0C08  lcall 0, 0xffff                         ; cMoon::Load
  0C0D  add sp, 0xa                             
  0C10  jmp 0x100a                              
  0C13  push 0x1c                               
  0C15  lcall 0, 0xffff                         ; operator_new
  0C1A  pop cx                                  
  0C1B  mov word ptr [bp - 0x1c], dx            
  0C1E  mov word ptr [bp - 0x1e], ax            
  0C21  or ax, dx                               
  0C23  je 0xc74                                
  0C25  mov word ptr [bp - 0x40], 0x6e          ; "d Intl."
  0C2A  les bx, ptr [bp - 0x1e]                 
  0C2D  mov word ptr es:[bx + 2], 0x82c9        
  0C33  add word ptr ss:[0x10], 1               
  0C39  adc word ptr ss:[0x12], 0               
  0C3F  mov word ptr es:[bx + 2], 0x853a        
  0C45  add word ptr ss:[0x10], 1               
  0C4B  adc word ptr ss:[0x12], 0               
  0C51  mov word ptr es:[bx + 2], 0x84f6        
  0C57  add word ptr ss:[0x10], 1               
  0C5D  adc word ptr ss:[0x12], 0               
  0C63  sub word ptr ss:[0x10], 3               
  0C69  sbb word ptr ss:[0x12], 0               
  0C6F  mov word ptr [bp - 0x40], 0x66          ; "4 Borland Intl."
L_0C74:
  0C74  mov dx, word ptr [bp - 0x1c]            
  0C77  mov ax, word ptr [bp - 0x1e]            
  0C7A  push dx                                 
  0C7B  push ax                                 
  0C7C  lcall 0, 0xffff                         ; ConstructObject
  0C81  add sp, 4                               
  0C84  mov word ptr [bp - 0x52], dx            ; " C++ - Copyright 1994 Borland Intl."
  0C87  mov word ptr [bp - 0x54], ax            ; "++ - Copyright 1994 Borland Intl."
  0C8A  push word ptr [bp + 0xc]                
  0C8D  push word ptr [bp + 0xa]                
  0C90  les bx, ptr [bp + 6]                    
  0C93  push word ptr es:[bx + 0x32]            
  0C97  push word ptr es:[bx + 0x30]            
  0C9B  push word ptr [bp + 8]                  
  0C9E  push bx                                 
  0C9F  push dx                                 
  0CA0  push ax                                 
  0CA1  lcall 0, 0xffff                         ; cGraphic::Attach
  0CA6  add sp, 0x10                            
  0CA9  push 1                                  
  0CAB  les bx, ptr [bp + 0xa]                  
  0CAE  push word ptr es:[bx + 0xe]             
  0CB2  push word ptr [bp - 0x52]               ; " C++ - Copyright 1994 Borland Intl."
  0CB5  push word ptr [bp - 0x54]               ; "++ - Copyright 1994 Borland Intl."
  0CB8  les bx, ptr [bp - 0x54]                 ; "++ - Copyright 1994 Borland Intl."
  0CBB  mov bx, word ptr es:[bx + 2]            
  0CBF  lcall [bx + 0xc]                        
  0CC2  add sp, 8                               
  0CC5  push word ptr [bp - 0x52]               ; " C++ - Copyright 1994 Borland Intl."
  0CC8  push word ptr [bp - 0x54]               ; "++ - Copyright 1994 Borland Intl."
  0CCB  les bx, ptr [bp + 6]                    
  0CCE  push word ptr es:[bx + 0x8e]            
  0CD3  push word ptr es:[bx + 0x8c]            
  0CD8  lcall 0, 0xffff                         ; cList::Append
  0CDD  add sp, 8                               
  0CE0  jmp 0x100a                              
  0CE3  push 0x1c                               
  0CE5  lcall 0, 0xffff                         ; operator_new
  0CEA  pop cx                                  
  0CEB  mov word ptr [bp - 0x20], dx            
  0CEE  mov word ptr [bp - 0x22], ax            
  0CF1  or ax, dx                               
  0CF3  je 0xd44                                
  0CF5  mov word ptr [bp - 0x40], 0x7e          
  0CFA  les bx, ptr [bp - 0x22]                 
  0CFD  mov word ptr es:[bx + 2], 0x82c9        
  0D03  add word ptr ss:[0x10], 1               
  0D09  adc word ptr ss:[0x12], 0               
  0D0F  mov word ptr es:[bx + 2], 0x853a        
  0D15  add word ptr ss:[0x10], 1               
  0D1B  adc word ptr ss:[0x12], 0               
  0D21  mov word ptr es:[bx + 2], 0x84f6        
  0D27  add word ptr ss:[0x10], 1               
  0D2D  adc word ptr ss:[0x12], 0               
  0D33  sub word ptr ss:[0x10], 3               
  0D39  sbb word ptr ss:[0x12], 0               
  0D3F  mov word ptr [bp - 0x40], 0x76          
L_0D44:
  0D44  mov dx, word ptr [bp - 0x20]            
  0D47  mov ax, word ptr [bp - 0x22]            
  0D4A  push dx                                 
  0D4B  push ax                                 
  0D4C  lcall 0, 0xffff                         ; ConstructObject
  0D51  add sp, 4                               
  0D54  mov word ptr [bp - 0x56], dx            ; " - Copyright 1994 Borland Intl."
  0D57  mov word ptr [bp - 0x58], ax            ; " Copyright 1994 Borland Intl."
  0D5A  push word ptr [bp + 0xc]                
  0D5D  push word ptr [bp + 0xa]                
  0D60  les bx, ptr [bp + 6]                    
  0D63  push word ptr es:[bx + 0x32]            
  0D67  push word ptr es:[bx + 0x30]            
  0D6B  push word ptr [bp + 8]                  
  0D6E  push bx                                 
  0D6F  push dx                                 
  0D70  push ax                                 
  0D71  lcall 0, 0xffff                         ; cGraphic::Attach
  0D76  add sp, 0x10                            
  0D79  push 1                                  
  0D7B  les bx, ptr [bp + 0xa]                  
  0D7E  push word ptr es:[bx + 0xe]             
  0D82  push word ptr [bp - 0x56]               ; " - Copyright 1994 Borland Intl."
  0D85  push word ptr [bp - 0x58]               ; " Copyright 1994 Borland Intl."
  0D88  les bx, ptr [bp - 0x58]                 ; " Copyright 1994 Borland Intl."
  0D8B  mov bx, word ptr es:[bx + 2]            
  0D8F  lcall [bx + 0xc]                        
  0D92  add sp, 8                               
  0D95  push word ptr [bp - 0x56]               ; " - Copyright 1994 Borland Intl."
  0D98  push word ptr [bp - 0x58]               ; " Copyright 1994 Borland Intl."
  0D9B  les bx, ptr [bp + 6]                    
  0D9E  push word ptr es:[bx + 0x92]            
  0DA3  push word ptr es:[bx + 0x90]            
  0DA8  lcall 0, 0xffff                         ; cList::Append
  0DAD  add sp, 8                               
  0DB0  jmp 0x100a                              
  0DB3  push 0x1c                               
  0DB5  lcall 0, 0xffff                         ; operator_new
  0DBA  pop cx                                  
  0DBB  mov word ptr [bp - 0x24], dx            
  0DBE  mov word ptr [bp - 0x26], ax            
  0DC1  or ax, dx                               
  0DC3  je 0xe14                                
  0DC5  mov word ptr [bp - 0x40], 0x8e          
  0DCA  les bx, ptr [bp - 0x26]                 
  0DCD  mov word ptr es:[bx + 2], 0x82c9        
  0DD3  add word ptr ss:[0x10], 1               
  0DD9  adc word ptr ss:[0x12], 0               
  0DDF  mov word ptr es:[bx + 2], 0x853a        
  0DE5  add word ptr ss:[0x10], 1               
  0DEB  adc word ptr ss:[0x12], 0               
  0DF1  mov word ptr es:[bx + 2], 0x84f6        
  0DF7  add word ptr ss:[0x10], 1               
  0DFD  adc word ptr ss:[0x12], 0               
  0E03  sub word ptr ss:[0x10], 3               
  0E09  sbb word ptr ss:[0x12], 0               
  0E0F  mov word ptr [bp - 0x40], 0x86          
L_0E14:
  0E14  mov dx, word ptr [bp - 0x24]            
  0E17  mov ax, word ptr [bp - 0x26]            
  0E1A  push dx                                 
  0E1B  push ax                                 
  0E1C  lcall 0, 0xffff                         ; ConstructObject
  0E21  add sp, 4                               
  0E24  les bx, ptr [bp + 6]                    
  0E27  mov word ptr es:[bx + 0x96], dx         
  0E2C  mov word ptr es:[bx + 0x94], ax         
  0E31  push word ptr [bp + 0xc]                
  0E34  push word ptr [bp + 0xa]                
  0E37  push word ptr es:[bx + 0x32]            
  0E3B  push word ptr es:[bx + 0x30]            
  0E3F  push word ptr [bp + 8]                  
  0E42  push bx                                 
  0E43  push word ptr es:[bx + 0x96]            
  0E48  push word ptr es:[bx + 0x94]            
  0E4D  lcall 0, 0xffff                         ; cGraphic::Attach
  0E52  add sp, 0x10                            
  0E55  push 1                                  
  0E57  push 0x2f3a                             
  0E5A  les bx, ptr [bp + 6]                    
  0E5D  push word ptr es:[bx + 0x96]            
  0E62  push word ptr es:[bx + 0x94]            
  0E67  les bx, ptr es:[bx + 0x94]              
  0E6C  jmp 0xfe8                               
  0E6F  push 0x1c                               
  0E71  lcall 0, 0xffff                         ; operator_new
  0E76  pop cx                                  
  0E77  mov word ptr [bp - 0x28], dx            
  0E7A  mov word ptr [bp - 0x2a], ax            
  0E7D  or ax, dx                               
  0E7F  je 0xed0                                
  0E81  mov word ptr [bp - 0x40], 0x9e          
  0E86  les bx, ptr [bp - 0x2a]                 
  0E89  mov word ptr es:[bx + 2], 0x82c9        
  0E8F  add word ptr ss:[0x10], 1               
  0E95  adc word ptr ss:[0x12], 0               
  0E9B  mov word ptr es:[bx + 2], 0x853a        
  0EA1  add word ptr ss:[0x10], 1               
  0EA7  adc word ptr ss:[0x12], 0               
  0EAD  mov word ptr es:[bx + 2], 0x84f6        
  0EB3  add word ptr ss:[0x10], 1               
  0EB9  adc word ptr ss:[0x12], 0               
  0EBF  sub word ptr ss:[0x10], 3               
  0EC5  sbb word ptr ss:[0x12], 0               
  0ECB  mov word ptr [bp - 0x40], 0x96          
L_0ED0:
  0ED0  mov dx, word ptr [bp - 0x28]            
  0ED3  mov ax, word ptr [bp - 0x2a]            
  0ED6  push dx                                 
  0ED7  push ax                                 
  0ED8  lcall 0, 0xffff                         ; ConstructObject
  0EDD  add sp, 4                               
  0EE0  les bx, ptr [bp + 6]                    
  0EE3  mov word ptr es:[bx + 0x9a], dx         
  0EE8  mov word ptr es:[bx + 0x98], ax         
  0EED  push word ptr [bp + 0xc]                
  0EF0  push word ptr [bp + 0xa]                
  0EF3  push word ptr es:[bx + 0x32]            
  0EF7  push word ptr es:[bx + 0x30]            
  0EFB  push word ptr [bp + 8]                  
  0EFE  push bx                                 
  0EFF  push word ptr es:[bx + 0x9a]            
  0F04  push word ptr es:[bx + 0x98]            
  0F09  lcall 0, 0xffff                         ; cGraphic::Attach
  0F0E  add sp, 0x10                            
  0F11  push 1                                  
  0F13  push 0x2f3b                             
  0F16  les bx, ptr [bp + 6]                    
  0F19  push word ptr es:[bx + 0x9a]            
  0F1E  push word ptr es:[bx + 0x98]            
  0F23  les bx, ptr es:[bx + 0x98]              
  0F28  jmp 0xfe8                               
  0F2B  push 0x1c                               
  0F2D  lcall 0, 0xffff                         ; operator_new
  0F32  pop cx                                  
  0F33  mov word ptr [bp - 0x2c], dx            
  0F36  mov word ptr [bp - 0x2e], ax            
  0F39  or ax, dx                               
  0F3B  je 0xf8c                                
  0F3D  mov word ptr [bp - 0x40], 0xae          
  0F42  les bx, ptr [bp - 0x2e]                 
  0F45  mov word ptr es:[bx + 2], 0x82c9        
  0F4B  add word ptr ss:[0x10], 1               
  0F51  adc word ptr ss:[0x12], 0               
  0F57  mov word ptr es:[bx + 2], 0x853a        
  0F5D  add word ptr ss:[0x10], 1               
  0F63  adc word ptr ss:[0x12], 0               
  0F69  mov word ptr es:[bx + 2], 0x84f6        
  0F6F  add word ptr ss:[0x10], 1               
  0F75  adc word ptr ss:[0x12], 0               
  0F7B  sub word ptr ss:[0x10], 3               
  0F81  sbb word ptr ss:[0x12], 0               
  0F87  mov word ptr [bp - 0x40], 0xa6          
L_0F8C:
  0F8C  mov dx, word ptr [bp - 0x2c]            
  0F8F  mov ax, word ptr [bp - 0x2e]            
  0F92  push dx                                 
  0F93  push ax                                 
  0F94  lcall 0, 0xffff                         ; ConstructObject
  0F99  add sp, 4                               
  0F9C  les bx, ptr [bp + 6]                    
  0F9F  mov word ptr es:[bx + 0x9e], dx         
  0FA4  mov word ptr es:[bx + 0x9c], ax         
  0FA9  push word ptr [bp + 0xc]                
  0FAC  push word ptr [bp + 0xa]                
  0FAF  push word ptr es:[bx + 0x32]            
  0FB3  push word ptr es:[bx + 0x30]            
  0FB7  push word ptr [bp + 8]                  
  0FBA  push bx                                 
  0FBB  push word ptr es:[bx + 0x9e]            
  0FC0  push word ptr es:[bx + 0x9c]            
  0FC5  lcall 0, 0xffff                         ; cGraphic::Attach
  0FCA  add sp, 0x10                            
  0FCD  push 1                                  
  0FCF  les bx, ptr [bp + 0xa]                  
  0FD2  push word ptr es:[bx + 0xe]             
  0FD6  les bx, ptr [bp + 6]                    
  0FD9  push word ptr es:[bx + 0x9e]            
  0FDE  push word ptr es:[bx + 0x9c]            
  0FE3  les bx, ptr es:[bx + 0x9c]              
L_0FE8:
  0FE8  mov bx, word ptr es:[bx + 2]            
  0FEC  lcall [bx + 0xc]                        
  0FEF  add sp, 8                               
  0FF2  jmp 0x100a                              
L_0FF4:
  0FF4  mov ax, word ptr [bp + 0xa]             
  0FF7  or ax, word ptr [bp + 0xc]              
  0FFA  je 0x100a                               
  0FFC  push word ptr [bp + 0xc]                
  0FFF  push word ptr [bp + 0xa]                
  1002  lcall 0, 0xffff                         ; operator_delete_far
  1007  add sp, 4                               
L_100A:
  100A  lcall 0, 0xffff                         ; PopErrorFrame
  100F  jmp 0x11f1                              
L_1012:
  1012  mov ax, word ptr [bp - 0x50]            ; "nd C++ - Copyright 1994 Borland Intl."
  1015  or ax, word ptr [bp - 0x4e]             ; "land C++ - Copyright 1994 Borland Intl."
  1018  je 0x1028                               
  101A  push word ptr [bp - 0x4e]               ; "land C++ - Copyright 1994 Borland Intl."
  101D  push word ptr [bp - 0x50]               ; "nd C++ - Copyright 1994 Borland Intl."
  1020  lcall 0, 0xffff                         ; operator_delete_far
  1025  add sp, 4                               
L_1028:
  1028  mov ax, word ptr [bp - 0x54]            ; "++ - Copyright 1994 Borland Intl."
  102B  or ax, word ptr [bp - 0x52]             ; " C++ - Copyright 1994 Borland Intl."
  102E  je 0x103e                               
  1030  push word ptr [bp - 0x52]               ; " C++ - Copyright 1994 Borland Intl."
  1033  push word ptr [bp - 0x54]               ; "++ - Copyright 1994 Borland Intl."
  1036  lcall 0, 0xffff                         ; operator_delete_far
  103B  add sp, 4                               
L_103E:
  103E  mov ax, word ptr [bp - 0x58]            ; " Copyright 1994 Borland Intl."
  1041  or ax, word ptr [bp - 0x56]             ; " - Copyright 1994 Borland Intl."
  1044  je 0x1054                               
  1046  push word ptr [bp - 0x56]               ; " - Copyright 1994 Borland Intl."
  1049  push word ptr [bp - 0x58]               ; " Copyright 1994 Borland Intl."
  104C  lcall 0, 0xffff                         ; operator_delete_far
  1051  add sp, 4                               
L_1054:
  1054  les bx, ptr [bp + 6]                    
  1057  mov ax, word ptr es:[bx + 0x78]         
  105B  or ax, word ptr es:[bx + 0x7a]          
  105F  je 0x1080                               
  1061  push word ptr es:[bx + 0x7a]            
  1065  push word ptr es:[bx + 0x78]            
  1069  lcall 0, 0xffff                         ; operator_delete_far
  106E  add sp, 4                               
  1071  les bx, ptr [bp + 6]                    
  1074  mov word ptr es:[bx + 0x7a], 0          
  107A  mov word ptr es:[bx + 0x78], 0          
L_1080:
  1080  les bx, ptr [bp + 6]                    
  1083  mov ax, word ptr es:[bx + 0x74]         
  1087  or ax, word ptr es:[bx + 0x76]          
  108B  je 0x10ac                               
  108D  push word ptr es:[bx + 0x76]            
  1091  push word ptr es:[bx + 0x74]            
  1095  lcall 0, 0xffff                         ; operator_delete_far
  109A  add sp, 4                               
  109D  les bx, ptr [bp + 6]                    
  10A0  mov word ptr es:[bx + 0x76], 0          
  10A6  mov word ptr es:[bx + 0x74], 0          
L_10AC:
  10AC  les bx, ptr [bp + 6]                    
  10AF  mov ax, word ptr es:[bx + 0x7c]         
  10B3  or ax, word ptr es:[bx + 0x7e]          
  10B7  je 0x10d8                               
  10B9  push word ptr es:[bx + 0x7e]            
  10BD  push word ptr es:[bx + 0x7c]            
  10C1  lcall 0, 0xffff                         ; operator_delete_far
  10C6  add sp, 4                               
  10C9  les bx, ptr [bp + 6]                    
  10CC  mov word ptr es:[bx + 0x7e], 0          
  10D2  mov word ptr es:[bx + 0x7c], 0          
L_10D8:
  10D8  les bx, ptr [bp + 6]                    
  10DB  mov ax, word ptr es:[bx + 0x84]         
  10E0  or ax, word ptr es:[bx + 0x86]          
  10E5  je 0x110a                               
  10E7  push word ptr es:[bx + 0x86]            
  10EC  push word ptr es:[bx + 0x84]            
  10F1  lcall 0, 0xffff                         ; operator_delete_far
  10F6  add sp, 4                               
  10F9  les bx, ptr [bp + 6]                    
  10FC  mov word ptr es:[bx + 0x86], 0          
  1103  mov word ptr es:[bx + 0x84], 0          
L_110A:
  110A  les bx, ptr [bp + 6]                    
  110D  mov ax, word ptr es:[bx + 0x88]         
  1112  or ax, word ptr es:[bx + 0x8a]          
  1117  je 0x113c                               
  1119  push word ptr es:[bx + 0x8a]            
  111E  push word ptr es:[bx + 0x88]            
  1123  lcall 0, 0xffff                         ; operator_delete_far
  1128  add sp, 4                               
  112B  les bx, ptr [bp + 6]                    
  112E  mov word ptr es:[bx + 0x8a], 0          
  1135  mov word ptr es:[bx + 0x88], 0          
L_113C:
  113C  les bx, ptr [bp + 6]                    
  113F  mov ax, word ptr es:[bx + 0x94]         
  1144  or ax, word ptr es:[bx + 0x96]          
  1149  je 0x116e                               
  114B  push word ptr es:[bx + 0x96]            
  1150  push word ptr es:[bx + 0x94]            
  1155  lcall 0, 0xffff                         ; operator_delete_far
  115A  add sp, 4                               
  115D  les bx, ptr [bp + 6]                    
  1160  mov word ptr es:[bx + 0x96], 0          
  1167  mov word ptr es:[bx + 0x94], 0          
L_116E:
  116E  les bx, ptr [bp + 6]                    
  1171  mov ax, word ptr es:[bx + 0x98]         
  1176  or ax, word ptr es:[bx + 0x9a]          
  117B  je 0x11a0                               
  117D  push word ptr es:[bx + 0x9a]            
  1182  push word ptr es:[bx + 0x98]            
  1187  lcall 0, 0xffff                         ; operator_delete_far
  118C  add sp, 4                               
  118F  les bx, ptr [bp + 6]                    
  1192  mov word ptr es:[bx + 0x9a], 0          
  1199  mov word ptr es:[bx + 0x98], 0          
L_11A0:
  11A0  les bx, ptr [bp + 6]                    
  11A3  mov ax, word ptr es:[bx + 0x9c]         
  11A8  or ax, word ptr es:[bx + 0x9e]          
  11AD  je 0x11d2                               
  11AF  push word ptr es:[bx + 0x9e]            
  11B4  push word ptr es:[bx + 0x9c]            
  11B9  lcall 0, 0xffff                         ; operator_delete_far
  11BE  add sp, 4                               
  11C1  les bx, ptr [bp + 6]                    
  11C4  mov word ptr es:[bx + 0x9e], 0          
  11CB  mov word ptr es:[bx + 0x9c], 0          
L_11D2:
  11D2  cmp byte ptr [bp - 0x77], 0             
  11D6  je 0x11f1                               
  11D8  lcall 0, 0xffff                         ; PopErrorFrame
  11DD  push word ptr [0x9860]                  
  11E1  push word ptr [0x985e]                  
  11E5  push word ptr [0x985c]                  
  11E9  lcall 0, 0xffff                         ; rtl_throw_helper
  11EE  add sp, 6                               
L_11F1:
  11F1  mov ax, word ptr [bp - 0x4c]            ; "orland C++ - Copyright 1994 Borland Intl."
  11F4  mov word ptr ss:[0x14], ax              
  11F8  pop di                                  
  11F9  pop si                                  
  11FA  lea sp, [bp - 2]                        
  11FD  pop ds                                  
  11FE  pop bp                                  
  11FF  dec bp                                  
  1200  retf                                    
  1201  add al, 0                               
  1203  add ax, 0x900                           
  1206  add byte ptr [bp + di], cl              
  1208  add byte ptr [0x1700], dl               
  120C  add byte ptr [bx + di], ah              
  120E  add byte ptr [di], ah                   
  1210  add byte ptr [bx + si], ch              
  1212  add byte ptr [di], ch                   
  1214  add byte ptr [0x4b00], ch               
  1218  or byte ptr [si], al                    
  121A  or word ptr [bp + si + 7], si           
  121D  mov byte ptr [bp + si], cl              
  121F  sub cx, word ptr [bx]                   
  1221  jcxz 0x122f                             
  1223  iret                                    
  1224  or word ptr [bx + si + 0xb], dx         
  1227  adc cx, word ptr [si]                   
  1229  mov bl, 0xd                             
  122B  outsw dx, word ptr [si]                 
  122C  push cs                                 

;--- cDec::vf6 (seg8:122D) ------------------------------
  122D  mov ax, ss                              
L_122F:
  122F  nop                                     
  1230  inc bp                                  
  1231  push bp                                 
  1232  mov bp, sp                              
  1234  push ds                                 
  1235  mov ds, ax                              
  1237  sub sp, 0xc                             
  123A  push si                                 
  123B  push di                                 
  123C  les bx, ptr [bp + 6]                    
  123F  mov ax, word ptr es:[bx + 0x94]         
  1244  or ax, word ptr es:[bx + 0x96]          
  1249  je 0x1264                               
  124B  push word ptr es:[bx + 0x96]            
  1250  push word ptr es:[bx + 0x94]            
  1255  les bx, ptr es:[bx + 0x94]              
  125A  mov bx, word ptr es:[bx + 2]            
  125E  lcall [bx + 0x10]                       
  1261  add sp, 4                               
L_1264:
  1264  les bx, ptr [bp + 6]                    
  1267  push word ptr es:[bx + 0x8e]            
  126C  push word ptr es:[bx + 0x8c]            
  1271  lcall 0, 0xffff                         ; cList::Count
  1276  add sp, 4                               
  1279  mov word ptr [bp - 4], ax               
  127C  mov word ptr [bp - 6], 0                
  1281  jmp 0x12ba                              
L_1283:
  1283  push word ptr [bp - 6]                  
  1286  les bx, ptr [bp + 6]                    
  1289  push word ptr es:[bx + 0x8e]            
  128E  push word ptr es:[bx + 0x8c]            
  1293  les bx, ptr es:[bx + 0x8c]              
  1298  mov bx, word ptr es:[bx + 2]            
  129C  lcall [bx + 0xc]                        
  129F  add sp, 6                               
  12A2  mov word ptr [bp - 8], dx               
  12A5  mov word ptr [bp - 0xa], ax             
  12A8  push dx                                 
  12A9  push ax                                 
  12AA  les bx, ptr [bp - 0xa]                  
  12AD  mov bx, word ptr es:[bx + 2]            
  12B1  lcall [bx + 0x10]                       
  12B4  add sp, 4                               
  12B7  inc word ptr [bp - 6]                   
L_12BA:
  12BA  mov ax, word ptr [bp - 6]               
  12BD  cmp ax, word ptr [bp - 4]               
  12C0  jl 0x1283                               
  12C2  les bx, ptr [bp + 6]                    
  12C5  push word ptr es:[bx + 0x92]            
  12CA  push word ptr es:[bx + 0x90]            
  12CF  lcall 0, 0xffff                         ; cList::Count
  12D4  add sp, 4                               
  12D7  mov word ptr [bp - 4], ax               
  12DA  mov word ptr [bp - 6], 0                
  12DF  jmp 0x1318                              
L_12E1:
  12E1  push word ptr [bp - 6]                  
  12E4  les bx, ptr [bp + 6]                    
  12E7  push word ptr es:[bx + 0x92]            
  12EC  push word ptr es:[bx + 0x90]            
  12F1  les bx, ptr es:[bx + 0x90]              
  12F6  mov bx, word ptr es:[bx + 2]            
  12FA  lcall [bx + 0xc]                        
  12FD  add sp, 6                               
  1300  mov word ptr [bp - 0xc], dx             
  1303  mov word ptr [bp - 0xe], ax             
  1306  push dx                                 
  1307  push ax                                 
  1308  les bx, ptr [bp - 0xe]                  
  130B  mov bx, word ptr es:[bx + 2]            
  130F  lcall [bx + 0x10]                       
  1312  add sp, 4                               
  1315  inc word ptr [bp - 6]                   
L_1318:
  1318  mov ax, word ptr [bp - 6]               
  131B  cmp ax, word ptr [bp - 4]               
  131E  jl 0x12e1                               
  1320  les bx, ptr [bp + 6]                    
  1323  mov ax, word ptr es:[bx + 0x84]         
  1328  or ax, word ptr es:[bx + 0x86]          
  132D  je 0x1341                               
  132F  push word ptr es:[bx + 0x86]            
  1334  push word ptr es:[bx + 0x84]            
  1339  lcall 0, 0xffff                         ; cMoon::Draw
  133E  add sp, 4                               
L_1341:
  1341  les bx, ptr [bp + 6]                    
  1344  push word ptr es:[bx + 0x82]            
  1349  push word ptr es:[bx + 0x80]            
  134E  lcall 0, 0xffff                         ; cList::Count
  1353  add sp, 4                               
  1356  mov word ptr [bp - 4], ax               
  1359  mov word ptr [bp - 6], 0                
  135E  jmp 0x138c                              
L_1360:
  1360  push word ptr [bp - 6]                  
  1363  les bx, ptr [bp + 6]                    
  1366  push word ptr es:[bx + 0x82]            
  136B  push word ptr es:[bx + 0x80]            
  1370  les bx, ptr es:[bx + 0x80]              
  1375  mov bx, word ptr es:[bx + 2]            
  1379  lcall [bx + 0xc]                        
  137C  add sp, 6                               
  137F  push dx                                 
  1380  push ax                                 
  1381  lcall 0, 0xffff                         ; cCloud::Draw
  1386  add sp, 4                               
  1389  inc word ptr [bp - 6]                   
L_138C:
  138C  mov ax, word ptr [bp - 6]               
  138F  cmp ax, word ptr [bp - 4]               
  1392  jl 0x1360                               
  1394  les bx, ptr [bp + 6]                    
  1397  mov ax, word ptr es:[bx + 0x7c]         
  139B  or ax, word ptr es:[bx + 0x7e]          
  139F  je 0x13b7                               
  13A1  push word ptr es:[bx + 0x7e]            
  13A5  push word ptr es:[bx + 0x7c]            
  13A9  les bx, ptr es:[bx + 0x7c]              
  13AD  mov bx, word ptr es:[bx + 2]            
  13B1  lcall [bx + 0x10]                       
  13B4  add sp, 4                               
L_13B7:
  13B7  les bx, ptr [bp + 6]                    
  13BA  mov ax, word ptr es:[bx + 0x78]         
  13BE  or ax, word ptr es:[bx + 0x7a]          
  13C2  je 0x13d2                               
  13C4  push word ptr es:[bx + 0x7a]            
  13C8  push word ptr es:[bx + 0x78]            
  13CC  les bx, ptr es:[bx + 0x78]              
  13D0  jmp 0x140b                              
L_13D2:
  13D2  les bx, ptr [bp + 6]                    
  13D5  mov ax, word ptr es:[bx + 0x74]         
  13D9  or ax, word ptr es:[bx + 0x76]          
  13DD  je 0x13ed                               
  13DF  push word ptr es:[bx + 0x76]            
  13E3  push word ptr es:[bx + 0x74]            
  13E7  les bx, ptr es:[bx + 0x74]              
  13EB  jmp 0x140b                              
L_13ED:
  13ED  les bx, ptr [bp + 6]                    
  13F0  mov ax, word ptr es:[bx + 0x88]         
  13F5  or ax, word ptr es:[bx + 0x8a]          
  13FA  je 0x1415                               
  13FC  push word ptr es:[bx + 0x8a]            
  1401  push word ptr es:[bx + 0x88]            
  1406  les bx, ptr es:[bx + 0x88]              
L_140B:
  140B  mov bx, word ptr es:[bx + 2]            
  140F  lcall [bx + 0x10]                       
  1412  add sp, 4                               
L_1415:
  1415  les bx, ptr [bp + 6]                    
  1418  mov ax, word ptr es:[bx + 0x98]         
  141D  or ax, word ptr es:[bx + 0x9a]          
  1422  je 0x143d                               
  1424  push word ptr es:[bx + 0x9a]            
  1429  push word ptr es:[bx + 0x98]            
  142E  les bx, ptr es:[bx + 0x98]              
  1433  mov bx, word ptr es:[bx + 2]            
  1437  lcall [bx + 0x10]                       
  143A  add sp, 4                               
L_143D:
  143D  les bx, ptr [bp + 6]                    
  1440  mov ax, word ptr es:[bx + 0x9c]         
  1445  or ax, word ptr es:[bx + 0x9e]          
  144A  je 0x1465                               
  144C  push word ptr es:[bx + 0x9e]            
  1451  push word ptr es:[bx + 0x9c]            
  1456  les bx, ptr es:[bx + 0x9c]              
  145B  mov bx, word ptr es:[bx + 2]            
  145F  lcall [bx + 0x10]                       
  1462  add sp, 4                               
L_1465:
  1465  les bx, ptr [bp + 6]                    
  1468  mov ax, word ptr es:[bx + 0x78]         
  146C  or ax, word ptr es:[bx + 0x7a]          
  1470  je 0x1480                               
  1472  push word ptr es:[bx + 0x7a]            
  1476  push word ptr es:[bx + 0x78]            
  147A  les bx, ptr es:[bx + 0x78]              
  147E  jmp 0x14b9                              
L_1480:
  1480  les bx, ptr [bp + 6]                    
  1483  mov ax, word ptr es:[bx + 0x74]         
  1487  or ax, word ptr es:[bx + 0x76]          
  148B  je 0x149b                               
  148D  push word ptr es:[bx + 0x76]            
  1491  push word ptr es:[bx + 0x74]            
  1495  les bx, ptr es:[bx + 0x74]              
  1499  jmp 0x14b9                              
L_149B:
  149B  les bx, ptr [bp + 6]                    
  149E  mov ax, word ptr es:[bx + 0x88]         
  14A3  or ax, word ptr es:[bx + 0x8a]          
  14A8  je 0x14c3                               
  14AA  push word ptr es:[bx + 0x8a]            
  14AF  push word ptr es:[bx + 0x88]            
  14B4  les bx, ptr es:[bx + 0x88]              
L_14B9:
  14B9  mov bx, word ptr es:[bx + 2]            
  14BD  lcall [bx + 0x14]                       
  14C0  add sp, 4                               
L_14C3:
  14C3  les bx, ptr [bp + 6]                    
  14C6  mov ax, word ptr es:[bx + 0x7c]         
  14CA  or ax, word ptr es:[bx + 0x7e]          
  14CE  je 0x14e6                               
  14D0  push word ptr es:[bx + 0x7e]            
  14D4  push word ptr es:[bx + 0x7c]            
  14D8  les bx, ptr es:[bx + 0x7c]              
  14DC  mov bx, word ptr es:[bx + 2]            
  14E0  lcall [bx + 0x14]                       
  14E3  add sp, 4                               
L_14E6:
  14E6  pop di                                  
  14E7  pop si                                  
  14E8  lea sp, [bp - 2]                        
  14EB  pop ds                                  
  14EC  pop bp                                  
  14ED  dec bp                                  
  14EE  retf                                    

;--- cDec::vf9 (seg8:14EF) ------------------------------
  14EF  mov ax, ss                              
  14F1  nop                                     
  14F2  inc bp                                  
  14F3  push bp                                 
  14F4  mov bp, sp                              
  14F6  push ds                                 
  14F7  mov ds, ax                              
  14F9  push si                                 
  14FA  push di                                 
  14FB  les bx, ptr [bp + 6]                    
  14FE  mov ax, word ptr es:[bx + 0x78]         
  1502  or ax, word ptr es:[bx + 0x7a]          
  1506  je 0x1527                               
  1508  push word ptr es:[bx + 0x7a]            
  150C  push word ptr es:[bx + 0x78]            
  1510  lcall 0, 0xffff                         ; operator_delete_far
  1515  add sp, 4                               
  1518  les bx, ptr [bp + 6]                    
  151B  mov word ptr es:[bx + 0x7a], 0          
  1521  mov word ptr es:[bx + 0x78], 0          
L_1527:
  1527  les bx, ptr [bp + 6]                    
  152A  mov ax, word ptr es:[bx + 0x74]         
  152E  or ax, word ptr es:[bx + 0x76]          
  1532  je 0x1553                               
  1534  push word ptr es:[bx + 0x76]            
  1538  push word ptr es:[bx + 0x74]            
  153C  lcall 0, 0xffff                         ; operator_delete_far
  1541  add sp, 4                               
  1544  les bx, ptr [bp + 6]                    
  1547  mov word ptr es:[bx + 0x76], 0          
  154D  mov word ptr es:[bx + 0x74], 0          
L_1553:
  1553  les bx, ptr [bp + 6]                    
  1556  mov ax, word ptr es:[bx + 0x7c]         
  155A  or ax, word ptr es:[bx + 0x7e]          
  155E  je 0x157f                               
  1560  push word ptr es:[bx + 0x7e]            
  1564  push word ptr es:[bx + 0x7c]            
  1568  lcall 0, 0xffff                         ; operator_delete_far
  156D  add sp, 4                               
  1570  les bx, ptr [bp + 6]                    
  1573  mov word ptr es:[bx + 0x7e], 0          
  1579  mov word ptr es:[bx + 0x7c], 0          
L_157F:
  157F  les bx, ptr [bp + 6]                    
  1582  push word ptr es:[bx + 0x82]            
  1587  push word ptr es:[bx + 0x80]            
  158C  lcall 0, 0xffff                         ; cList::Clear
  1591  add sp, 4                               
  1594  les bx, ptr [bp + 6]                    
  1597  mov ax, word ptr es:[bx + 0x84]         
  159C  or ax, word ptr es:[bx + 0x86]          
  15A1  je 0x15c6                               
  15A3  push word ptr es:[bx + 0x86]            
  15A8  push word ptr es:[bx + 0x84]            
  15AD  lcall 0, 0xffff                         ; operator_delete_far
  15B2  add sp, 4                               
  15B5  les bx, ptr [bp + 6]                    
  15B8  mov word ptr es:[bx + 0x86], 0          
  15BF  mov word ptr es:[bx + 0x84], 0          
L_15C6:
  15C6  les bx, ptr [bp + 6]                    
  15C9  mov ax, word ptr es:[bx + 0x88]         
  15CE  or ax, word ptr es:[bx + 0x8a]          
  15D3  je 0x15f8                               
  15D5  push word ptr es:[bx + 0x8a]            
  15DA  push word ptr es:[bx + 0x88]            
  15DF  lcall 0, 0xffff                         ; operator_delete_far
  15E4  add sp, 4                               
  15E7  les bx, ptr [bp + 6]                    
  15EA  mov word ptr es:[bx + 0x8a], 0          
  15F1  mov word ptr es:[bx + 0x88], 0          
L_15F8:
  15F8  les bx, ptr [bp + 6]                    
  15FB  push word ptr es:[bx + 0x8e]            
  1600  push word ptr es:[bx + 0x8c]            
  1605  lcall 0, 0xffff                         ; cList::Clear
  160A  add sp, 4                               
  160D  les bx, ptr [bp + 6]                    
  1610  push word ptr es:[bx + 0x92]            
  1615  push word ptr es:[bx + 0x90]            
  161A  lcall 0, 0xffff                         ; cList::Clear
  161F  add sp, 4                               
  1622  les bx, ptr [bp + 6]                    
  1625  mov ax, word ptr es:[bx + 0x94]         
  162A  or ax, word ptr es:[bx + 0x96]          
  162F  je 0x1654                               
  1631  push word ptr es:[bx + 0x96]            
  1636  push word ptr es:[bx + 0x94]            
  163B  lcall 0, 0xffff                         ; operator_delete_far
  1640  add sp, 4                               
  1643  les bx, ptr [bp + 6]                    
  1646  mov word ptr es:[bx + 0x96], 0          
  164D  mov word ptr es:[bx + 0x94], 0          
L_1654:
  1654  les bx, ptr [bp + 6]                    
  1657  mov ax, word ptr es:[bx + 0x98]         
  165C  or ax, word ptr es:[bx + 0x9a]          
  1661  je 0x1686                               
  1663  push word ptr es:[bx + 0x9a]            
  1668  push word ptr es:[bx + 0x98]            
  166D  lcall 0, 0xffff                         ; operator_delete_far
  1672  add sp, 4                               
  1675  les bx, ptr [bp + 6]                    
  1678  mov word ptr es:[bx + 0x9a], 0          
  167F  mov word ptr es:[bx + 0x98], 0          
L_1686:
  1686  les bx, ptr [bp + 6]                    
  1689  mov ax, word ptr es:[bx + 0x9c]         
  168E  or ax, word ptr es:[bx + 0x9e]          
  1693  je 0x16b8                               
  1695  push word ptr es:[bx + 0x9e]            
  169A  push word ptr es:[bx + 0x9c]            
  169F  lcall 0, 0xffff                         ; operator_delete_far
  16A4  add sp, 4                               
  16A7  les bx, ptr [bp + 6]                    
  16AA  mov word ptr es:[bx + 0x9e], 0          
  16B1  mov word ptr es:[bx + 0x9c], 0          
L_16B8:
  16B8  push word ptr [bp + 8]                  
  16BB  push word ptr [bp + 6]                  
  16BE  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  16C3  add sp, 4                               
  16C6  pop di                                  
  16C7  pop si                                  
  16C8  pop ds                                  
  16C9  pop bp                                  
  16CA  dec bp                                  
  16CB  retf                                    

;--- cDec::vf10 (seg8:16CC) ------------------------------
  16CC  mov ax, ss                              
  16CE  nop                                     
  16CF  inc bp                                  
  16D0  push bp                                 
  16D1  mov bp, sp                              
  16D3  push ds                                 
  16D4  mov ds, ax                              
  16D6  sub sp, 4                               
  16D9  push si                                 
  16DA  push di                                 
  16DB  les bx, ptr [bp + 6]                    
  16DE  mov ax, word ptr es:[bx + 0x78]         
  16E2  or ax, word ptr es:[bx + 0x7a]          
  16E6  je 0x1737                               
  16E8  push word ptr [bp + 0xc]                
  16EB  push word ptr [bp + 0xa]                
  16EE  push word ptr es:[bx + 0x7a]            
  16F2  push word ptr es:[bx + 0x78]            
  16F6  lcall 0, 0xffff                         ; cTDiss::Update
  16FB  add sp, 8                               
  16FE  or ax, ax                               
  1700  je 0x1705                               
  1702  jmp 0x17fa                              
L_1705:
  1705  les bx, ptr [bp + 6]                    
  1708  mov ax, word ptr es:[bx + 0x78]         
  170C  or ax, word ptr es:[bx + 0x7a]          
  1710  jne 0x1715                              
  1712  jmp 0x17ec                              
L_1715:
  1715  push word ptr es:[bx + 0x7a]            
  1719  push word ptr es:[bx + 0x78]            
  171D  lcall 0, 0xffff                         ; operator_delete_far
  1722  add sp, 4                               
  1725  les bx, ptr [bp + 6]                    
  1728  mov word ptr es:[bx + 0x7a], 0          
  172E  mov word ptr es:[bx + 0x78], 0          
  1734  jmp 0x17ec                              
L_1737:
  1737  les bx, ptr [bp + 6]                    
  173A  mov ax, word ptr es:[bx + 0x74]         
  173E  or ax, word ptr es:[bx + 0x76]          
  1742  je 0x178f                               
  1744  push word ptr [bp + 0xc]                
  1747  push word ptr [bp + 0xa]                
  174A  push word ptr es:[bx + 0x76]            
  174E  push word ptr es:[bx + 0x74]            
  1752  lcall 0, 0xffff                         ; cTDiss::Update
  1757  add sp, 8                               
  175A  or ax, ax                               
  175C  je 0x1761                               
  175E  jmp 0x17fa                              
L_1761:
  1761  les bx, ptr [bp + 6]                    
  1764  mov ax, word ptr es:[bx + 0x74]         
  1768  or ax, word ptr es:[bx + 0x76]          
  176C  je 0x17ec                               
  176E  push word ptr es:[bx + 0x76]            
  1772  push word ptr es:[bx + 0x74]            
  1776  lcall 0, 0xffff                         ; operator_delete_far
  177B  add sp, 4                               
  177E  les bx, ptr [bp + 6]                    
  1781  mov word ptr es:[bx + 0x76], 0          
  1787  mov word ptr es:[bx + 0x74], 0          
  178D  jmp 0x17ec                              
L_178F:
  178F  les bx, ptr [bp + 6]                    
  1792  mov ax, word ptr es:[bx + 0x88]         
  1797  or ax, word ptr es:[bx + 0x8a]          
  179C  je 0x17fa                               
  179E  push word ptr [bp + 0xc]                
  17A1  push word ptr [bp + 0xa]                
  17A4  push word ptr es:[bx + 0x8a]            
  17A9  push word ptr es:[bx + 0x88]            
  17AE  lcall 0, 0xffff                         ; cTDiss::Update
  17B3  add sp, 8                               
  17B6  or ax, ax                               
  17B8  jne 0x17fa                              
  17BA  les bx, ptr [bp + 6]                    
  17BD  mov ax, word ptr es:[bx + 0x88]         
  17C2  or ax, word ptr es:[bx + 0x8a]          
  17C7  je 0x17ec                               
  17C9  push word ptr es:[bx + 0x8a]            
  17CE  push word ptr es:[bx + 0x88]            
  17D3  lcall 0, 0xffff                         ; operator_delete_far
  17D8  add sp, 4                               
  17DB  les bx, ptr [bp + 6]                    
  17DE  mov word ptr es:[bx + 0x8a], 0          
  17E5  mov word ptr es:[bx + 0x88], 0          
L_17EC:
  17EC  push word ptr [bp + 8]                  
  17EF  push word ptr [bp + 6]                  
  17F2  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  17F7  add sp, 4                               
L_17FA:
  17FA  les bx, ptr [bp + 6]                    
  17FD  mov ax, word ptr es:[bx + 0x7c]         
  1801  or ax, word ptr es:[bx + 0x7e]          
  1805  je 0x185b                               
  1807  push word ptr [bp + 0xc]                
  180A  push word ptr [bp + 0xa]                
  180D  push word ptr es:[bx + 0x7e]            
  1811  push word ptr es:[bx + 0x7c]            
  1815  lcall 0, 0xffff                         ; cTDiss::Update
  181A  add sp, 8                               
  181D  or ax, ax                               
  181F  jne 0x185b                              
  1821  les bx, ptr [bp + 6]                    
  1824  mov ax, word ptr es:[bx + 0x7c]         
  1828  or ax, word ptr es:[bx + 0x7e]          
  182C  je 0x184d                               
  182E  push word ptr es:[bx + 0x7e]            
  1832  push word ptr es:[bx + 0x7c]            
  1836  lcall 0, 0xffff                         ; operator_delete_far
  183B  add sp, 4                               
  183E  les bx, ptr [bp + 6]                    
  1841  mov word ptr es:[bx + 0x7e], 0          
  1847  mov word ptr es:[bx + 0x7c], 0          
L_184D:
  184D  push word ptr [bp + 8]                  
  1850  push word ptr [bp + 6]                  
  1853  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1858  add sp, 4                               
L_185B:
  185B  les bx, ptr [bp + 6]                    
  185E  push word ptr es:[bx + 0x82]            
  1863  push word ptr es:[bx + 0x80]            
  1868  lcall 0, 0xffff                         ; cList::Count
  186D  add sp, 4                               
  1870  mov word ptr [bp - 6], ax               
  1873  mov word ptr [bp - 4], 0                
  1878  jmp 0x18ce                              
L_187A:
  187A  push word ptr [bp + 0xc]                
  187D  push word ptr [bp + 0xa]                
  1880  push word ptr [bp - 4]                  
  1883  les bx, ptr [bp + 6]                    
  1886  push word ptr es:[bx + 0x82]            
  188B  push word ptr es:[bx + 0x80]            
  1890  les bx, ptr es:[bx + 0x80]              
  1895  mov bx, word ptr es:[bx + 2]            
  1899  lcall [bx + 0xc]                        
  189C  add sp, 6                               
  189F  push dx                                 
  18A0  push ax                                 
  18A1  lcall 0, 0xffff                         ; cCloud::Tick
  18A6  add sp, 8                               
  18A9  or ax, ax                               
  18AB  jne 0x18cb                              
  18AD  push word ptr [bp - 4]                  
  18B0  les bx, ptr [bp + 6]                    
  18B3  push word ptr es:[bx + 0x82]            
  18B8  push word ptr es:[bx + 0x80]            
  18BD  lcall 0, 0xffff                         ; cList::RemoveAt
  18C2  add sp, 6                               
  18C5  dec word ptr [bp - 4]                   
  18C8  dec word ptr [bp - 6]                   
L_18CB:
  18CB  inc word ptr [bp - 4]                   
L_18CE:
  18CE  mov ax, word ptr [bp - 4]               
  18D1  cmp ax, word ptr [bp - 6]               
  18D4  jl 0x187a                               
  18D6  les bx, ptr [bp + 6]                    
  18D9  push word ptr es:[bx + 0x8e]            
  18DE  push word ptr es:[bx + 0x8c]            
  18E3  lcall 0, 0xffff                         ; cList::Count
  18E8  add sp, 4                               
  18EB  mov word ptr [bp - 6], ax               
  18EE  mov word ptr [bp - 4], 0                
  18F3  jmp 0x1949                              
L_18F5:
  18F5  push word ptr [bp + 0xc]                
  18F8  push word ptr [bp + 0xa]                
  18FB  push word ptr [bp - 4]                  
  18FE  les bx, ptr [bp + 6]                    
  1901  push word ptr es:[bx + 0x8e]            
  1906  push word ptr es:[bx + 0x8c]            
  190B  les bx, ptr es:[bx + 0x8c]              
  1910  mov bx, word ptr es:[bx + 2]            
  1914  lcall [bx + 0xc]                        
  1917  add sp, 6                               
  191A  push dx                                 
  191B  push ax                                 
  191C  lcall 0, 0xffff                         ; cTOver::Update
  1921  add sp, 8                               
  1924  or ax, ax                               
  1926  jne 0x1946                              
  1928  push word ptr [bp - 4]                  
  192B  les bx, ptr [bp + 6]                    
  192E  push word ptr es:[bx + 0x8e]            
  1933  push word ptr es:[bx + 0x8c]            
  1938  lcall 0, 0xffff                         ; cList::RemoveAt
  193D  add sp, 6                               
  1940  dec word ptr [bp - 4]                   
  1943  dec word ptr [bp - 6]                   
L_1946:
  1946  inc word ptr [bp - 4]                   
L_1949:
  1949  mov ax, word ptr [bp - 4]               
  194C  cmp ax, word ptr [bp - 6]               
  194F  jl 0x18f5                               
  1951  les bx, ptr [bp + 6]                    
  1954  push word ptr es:[bx + 0x92]            
  1959  push word ptr es:[bx + 0x90]            
  195E  lcall 0, 0xffff                         ; cList::Count
  1963  add sp, 4                               
  1966  mov word ptr [bp - 6], ax               
  1969  mov word ptr [bp - 4], 0                
  196E  jmp 0x19c4                              
L_1970:
  1970  push word ptr [bp + 0xc]                
  1973  push word ptr [bp + 0xa]                
  1976  push word ptr [bp - 4]                  
  1979  les bx, ptr [bp + 6]                    
  197C  push word ptr es:[bx + 0x92]            
  1981  push word ptr es:[bx + 0x90]            
  1986  les bx, ptr es:[bx + 0x90]              
  198B  mov bx, word ptr es:[bx + 2]            
  198F  lcall [bx + 0xc]                        
  1992  add sp, 6                               
  1995  push dx                                 
  1996  push ax                                 
  1997  lcall 0, 0xffff                         ; cTOver::Update
  199C  add sp, 8                               
  199F  or ax, ax                               
  19A1  jne 0x19c1                              
  19A3  push word ptr [bp - 4]                  
  19A6  les bx, ptr [bp + 6]                    
  19A9  push word ptr es:[bx + 0x92]            
  19AE  push word ptr es:[bx + 0x90]            
  19B3  lcall 0, 0xffff                         ; cList::RemoveAt
  19B8  add sp, 6                               
  19BB  dec word ptr [bp - 4]                   
  19BE  dec word ptr [bp - 6]                   
L_19C1:
  19C1  inc word ptr [bp - 4]                   
L_19C4:
  19C4  mov ax, word ptr [bp - 4]               
  19C7  cmp ax, word ptr [bp - 6]               
  19CA  jl 0x1970                               
  19CC  les bx, ptr [bp + 6]                    
  19CF  mov ax, word ptr es:[bx + 0x84]         
  19D4  or ax, word ptr es:[bx + 0x86]          
  19D9  je 0x1a29                               
  19DB  push word ptr [bp + 0xc]                
  19DE  push word ptr [bp + 0xa]                
  19E1  push word ptr es:[bx + 0x86]            
  19E6  push word ptr es:[bx + 0x84]            
  19EB  lcall 0, 0xffff                         ; cMoon::Tick
  19F0  add sp, 8                               
  19F3  or ax, ax                               
  19F5  jne 0x1a29                              
  19F7  les bx, ptr [bp + 6]                    
  19FA  mov ax, word ptr es:[bx + 0x84]         
  19FF  or ax, word ptr es:[bx + 0x86]          
  1A04  je 0x1a29                               
  1A06  push word ptr es:[bx + 0x86]            
  1A0B  push word ptr es:[bx + 0x84]            
  1A10  lcall 0, 0xffff                         ; operator_delete_far
  1A15  add sp, 4                               
  1A18  les bx, ptr [bp + 6]                    
  1A1B  mov word ptr es:[bx + 0x86], 0          
  1A22  mov word ptr es:[bx + 0x84], 0          
L_1A29:
  1A29  les bx, ptr [bp + 6]                    
  1A2C  mov ax, word ptr es:[bx + 0x94]         
  1A31  or ax, word ptr es:[bx + 0x96]          
  1A36  je 0x1a86                               
  1A38  push word ptr [bp + 0xc]                
  1A3B  push word ptr [bp + 0xa]                
  1A3E  push word ptr es:[bx + 0x96]            
  1A43  push word ptr es:[bx + 0x94]            
  1A48  lcall 0, 0xffff                         ; cTOver::Update
  1A4D  add sp, 8                               
  1A50  or ax, ax                               
  1A52  jne 0x1a86                              
  1A54  les bx, ptr [bp + 6]                    
  1A57  mov ax, word ptr es:[bx + 0x94]         
  1A5C  or ax, word ptr es:[bx + 0x96]          
  1A61  je 0x1a86                               
  1A63  push word ptr es:[bx + 0x96]            
  1A68  push word ptr es:[bx + 0x94]            
  1A6D  lcall 0, 0xffff                         ; operator_delete_far
  1A72  add sp, 4                               
  1A75  les bx, ptr [bp + 6]                    
  1A78  mov word ptr es:[bx + 0x96], 0          
  1A7F  mov word ptr es:[bx + 0x94], 0          
L_1A86:
  1A86  les bx, ptr [bp + 6]                    
  1A89  mov ax, word ptr es:[bx + 0x98]         
  1A8E  or ax, word ptr es:[bx + 0x9a]          
  1A93  je 0x1ae3                               
  1A95  push word ptr [bp + 0xc]                
  1A98  push word ptr [bp + 0xa]                
  1A9B  push word ptr es:[bx + 0x9a]            
  1AA0  push word ptr es:[bx + 0x98]            
  1AA5  lcall 0, 0xffff                         ; cTOver::Update
  1AAA  add sp, 8                               
  1AAD  or ax, ax                               
  1AAF  jne 0x1ae3                              
  1AB1  les bx, ptr [bp + 6]                    
  1AB4  mov ax, word ptr es:[bx + 0x98]         
  1AB9  or ax, word ptr es:[bx + 0x9a]          
  1ABE  je 0x1ae3                               
  1AC0  push word ptr es:[bx + 0x9a]            
  1AC5  push word ptr es:[bx + 0x98]            
  1ACA  lcall 0, 0xffff                         ; operator_delete_far
  1ACF  add sp, 4                               
  1AD2  les bx, ptr [bp + 6]                    
  1AD5  mov word ptr es:[bx + 0x9a], 0          
  1ADC  mov word ptr es:[bx + 0x98], 0          
L_1AE3:
  1AE3  les bx, ptr [bp + 6]                    
  1AE6  mov ax, word ptr es:[bx + 0x9c]         
  1AEB  or ax, word ptr es:[bx + 0x9e]          
  1AF0  je 0x1b40                               
  1AF2  push word ptr [bp + 0xc]                
  1AF5  push word ptr [bp + 0xa]                
  1AF8  push word ptr es:[bx + 0x9e]            
  1AFD  push word ptr es:[bx + 0x9c]            
  1B02  lcall 0, 0xffff                         ; cTOver::Update
  1B07  add sp, 8                               
  1B0A  or ax, ax                               
  1B0C  jne 0x1b40                              
  1B0E  les bx, ptr [bp + 6]                    
  1B11  mov ax, word ptr es:[bx + 0x9c]         
  1B16  or ax, word ptr es:[bx + 0x9e]          
  1B1B  je 0x1b40                               
  1B1D  push word ptr es:[bx + 0x9e]            
  1B22  push word ptr es:[bx + 0x9c]            
  1B27  lcall 0, 0xffff                         ; operator_delete_far
  1B2C  add sp, 4                               
  1B2F  les bx, ptr [bp + 6]                    
  1B32  mov word ptr es:[bx + 0x9e], 0          
  1B39  mov word ptr es:[bx + 0x9c], 0          
L_1B40:
  1B40  pop di                                  
  1B41  pop si                                  
  1B42  pop cx                                  
  1B43  pop cx                                  
  1B44  pop ds                                  
  1B45  pop bp                                  
  1B46  dec bp                                  
  1B47  retf                                    

;--- sub_8_1B48 (seg8:1B48) ------------------------------
  1B48  add al, 0                               
  1B4A  nop                                     
  1B4B  and byte ptr [bp + si], cl              
  1B4D  add bh, bh                              ; seg8:1BC0
  1B4F  inc word ptr [bx + si]                  
  1B51  add byte ptr [bp + di + 0x53], ah       ; "C++ - Copyright 1994 Borland Intl."
  1B54  je 0x1bb7                               
  1B56  jb 0x1bcb                               
  1B58  and byte ptr [bp + si], ch              
  1B5A  add byte ptr [si], al                   
  1B5C  add byte ptr [bx + si + 0xa20], dl      
  1B60  add bh, bh                              ; seg7:0A46
  1B62  inc word ptr [bx + si]                  
  1B64  add byte ptr [bp + di + 0x43], ah       
  1B67  insb byte ptr es:[di], dx               
  1B68  outsw dx, word ptr [si]                 
  1B69  jne 0x1bcf                              
  1B6B  and byte ptr [bp + si], ch              
  1B6D  add byte ptr [si], al                   
  1B6F  add byte ptr [bx + si + 0xa20], dl      
  1B73  add bh, bh                              ; seg8:1B80
  1B75  inc word ptr [bx + si]                  
  1B77  add byte ptr [bp + di + 0x4d], ah       ; "rland C++ - Copyright 1994 Borland Intl."
  1B7A  outsw dx, word ptr [si]                 
  1B7B  outsw dx, word ptr [si]                 
  1B7C  outsb dx, byte ptr [si]                 
  1B7D  and byte ptr [bp + si], ch              
  1B7F  add byte ptr [0x300], bh                
  1B83  add byte ptr [0x200], ah                
  1B87  add byte ptr [bx], dh                   
  1B8A  sub al, 0                               
  1B8C  cmp byte ptr [bx + si], al              
  1B8E  add byte ptr [bx + si], al              
  1B90  add byte ptr [bx + si], al              
  1B92  add byte ptr [bx + si], al              
  1B94  add byte ptr [bx + si], al              
  1B96  add byte ptr [bx + si], al              
  1B98  add byte ptr [bx + si], al              
  1B9A  add ax, word ptr [bx + si]              
  1B9C  add ax, word ptr [bx + si]              
  1B9E  db 0xff                                 
  1B9F  inc word ptr [bx + si]                  
  1BA1  add byte ptr [di], al                   
  1BA3  add byte ptr [si], bh                   
  1BA5  add byte ptr [bp + di + 0x4d], ah       ; "rland C++ - Copyright 1994 Borland Intl."
  1BA8  outsw dx, word ptr [si]                 
  1BA9  outsw dx, word ptr [si]                 
  1BAA  outsb dx, byte ptr [si]                 
  1BAB  add bh, bh                              ; seg6:152A
  1BAD  inc word ptr [bx + si]                  
  1BAF  add byte ptr [bx + si], al              
  1BB1  add byte ptr [bp + di], al              
  1BB3  add byte ptr [bx + si], al              
  1BB5  add byte ptr [bx + si], al              
L_1BB7:
  1BB7  add byte ptr [bx + si], al              
  1BB9  add byte ptr [bx + si], al              
  1BBB  add byte ptr [bx + si], al              
  1BBD  add byte ptr [bx + si], al              
  1BBF  add byte ptr [bx + si], bh              
  1BC1  add byte ptr [bp + di], al              
  1BC3  add byte ptr [0x200], ah                
  1BC7  add byte ptr [bx], dh                   
  1BCA  add byte ptr cs:[bp + si], bh           
  1BCD  add byte ptr [bx + si], al              
L_1BCF:
  1BCF  add byte ptr [bx + si], al              
  1BD1  add byte ptr [bx + si], al              
  1BD3  add byte ptr [bx + si], al              
  1BD5  add byte ptr [bx + si], al              
  1BD7  add byte ptr [bx + si], al              
  1BD9  add byte ptr [si], al                   
  1BDB  add byte ptr [si], al                   
  1BDD  add bh, bh                              ; cStars::vf2
  1BDF  inc word ptr [bx + si]                  
  1BE1  add byte ptr [di], al                   
  1BE3  add byte ptr [0x6300], bh               
  1BE7  push bx                                 
  1BE8  je 0x1c4b                               
  1BEA  jb 0x1c5f                               
  1BEC  add byte ptr [bx + si], al              
  1BEE  db 0xff                                 
  1BEF  inc word ptr [bx + si]                  
  1BF1  add byte ptr [bx + si], al              
  1BF3  add byte ptr [bp + di], al              
  1BF5  add byte ptr [bx + si], al              
  1BF7  add byte ptr [bx + si], al              
  1BF9  add byte ptr [bx + si], al              
  1BFB  add byte ptr [bx + si], al              
  1BFD  add byte ptr [bx + si], al              
  1BFF  add byte ptr [bx + si], al              
  1C01  add byte ptr [si - 0x6f30], cl          
  1C05  inc bp                                  
  1C06  push bp                                 
  1C07  mov bp, sp                              
  1C09  push ds                                 
  1C0A  mov ds, ax                              
  1C0C  push si                                 
  1C0D  push di                                 
  1C0E  mov ax, word ptr [bp + 6]               
  1C11  or ax, word ptr [bp + 8]                
  1C14  je 0x1c4a                               
  1C16  sub word ptr ss:[0x10], 1               
  1C1C  sbb word ptr ss:[0x12], 0               
  1C22  push 0                                  
  1C24  push word ptr [bp + 8]                  
  1C27  push word ptr [bp + 6]                  
  1C2A  lcall 0, 0xffff                         ; cTDiss::~cTDiss
  1C2F  add sp, 6                               
  1C32  test byte ptr [bp + 0xa], 1             
  1C36  je 0x1c48                               
  1C38  push word ptr [bp + 8]                  
  1C3B  push word ptr [bp + 6]                  
  1C3E  lcall 0, 0xffff                         ; operator_delete
  1C43  add sp, 4                               
  1C46  jmp 0x1c4c                              
L_1C48:
  1C48  jmp 0x1c4c                              
L_1C4A:
  1C4A  xor ax, ax                              
L_1C4C:
  1C4C  pop di                                  
  1C4D  pop si                                  
  1C4E  pop ds                                  
  1C4F  pop bp                                  
  1C50  dec bp                                  
  1C51  retf                                    

;--- sub_8_1C52 (seg8:1C52) ------------------------------
  1C52  mov al, byte ptr [0x300]                
  1C55  add byte ptr [0x200], ah                
  1C59  add byte ptr [bx], dh                   
  1C5C  sub al, 0                               
  1C5E  cmp byte ptr [bx + si], al              
  1C60  add byte ptr [bx + si], al              
  1C62  add byte ptr [bx + si], al              
  1C64  add byte ptr [bx + si], al              
  1C66  add byte ptr [bx + si], al              
  1C68  add byte ptr [bx + si], al              
  1C6A  add byte ptr [bx + si], al              
  1C6C  add ax, word ptr [bx + si]              
  1C6E  add ax, word ptr [bx + si]              
  1C70  db 0xff                                 
  1C71  inc word ptr [bx + si]                  
  1C73  add byte ptr [di], al                   
  1C75  add byte ptr [si], bh                   
  1C77  add byte ptr [bp + di + 0x44], ah       
  1C7A  arpl word ptr gs:[bx + si], ax          
  1C7D  add bh, bh                              ; seg6:15AE
  1C7F  inc word ptr [bx + si]                  
  1C81  add byte ptr [bx + si], al              
  1C83  add byte ptr [bp + di], al              
  1C85  add byte ptr [bx + si], al              
  1C87  add byte ptr [bx + si], al              
  1C89  add byte ptr [bx + si], al              
  1C8B  add byte ptr [bx + si], al              
  1C8D  add byte ptr [bx + si], al              
  1C8F  add byte ptr [bx + si], al              
  1C91  add bh, bh                              ; seg8:1DE0
  1C93  inc word ptr [bx + si]                  
  1C95  add byte ptr [bx - 0x5e0], al           
  1C99  inc word ptr [bx + si]                  
  1C9B  add byte ptr [bx + si], al              
  1C9D  add byte ptr [bx + si], al              
  1C9F  add byte ptr [bx + si], al              
  1CA1  add byte ptr [bx + si], al              
  1CA3  add ah, bl                              
  1CA5  inc word ptr [bx + si]                  
  1CA7  add byte ptr [di], al                   
  1CA9  add byte ptr [bx + si], al              
  1CAB  add bh, bh                              
  1CAD  inc word ptr [0x500]                    
  1CB1  add byte ptr [bx + si], al              
  1CB3  add bh, bh                              ; seg8:1C92
  1CB5  dec word ptr [si - 0x6f30]              
  1CB9  inc bp                                  
  1CBA  push bp                                 
  1CBB  mov bp, sp                              
  1CBD  push ds                                 
  1CBE  mov ds, ax                              
  1CC0  sub sp, 0x44                            
  1CC3  push si                                 
  1CC4  push di                                 
  1CC5  mov ax, 0xffff                          ; SEG seg8:1C92
  1CC8  mov bx, 0xffff                          ; seg8:1CA0
  1CCB  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1CD0  mov word ptr [bp - 0x26], 0             
  1CD5  mov word ptr [bp - 0x28], 0             
  1CDA  push ss                                 
  1CDB  lea ax, [bp - 0x46]                     
  1CDE  push ax                                 
  1CDF  lcall 0, 0xffff                         ; PushErrorFrame
  1CE4  add sp, 4                               
  1CE7  push ss                                 
  1CE8  lea ax, [bp - 0x44]                     
  1CEB  push ax                                 
  1CEC  lcall 0, 0xffff                         ; rtl_setjmp
  1CF1  or ax, ax                               
  1CF3  je 0x1cf8                               
  1CF5  jmp 0x1d79                              
L_1CF8:
  1CF8  push 0x12                               
  1CFA  lcall 0, 0xffff                         ; operator_new
  1CFF  pop cx                                  
  1D00  mov word ptr [bp - 4], dx               
  1D03  mov word ptr [bp - 6], ax               
  1D06  or ax, dx                               
  1D08  je 0x1d47                               
  1D0A  mov word ptr [bp - 0x18], 0xe           
  1D0F  les bx, ptr [bp - 6]                    
  1D12  mov word ptr es:[bx + 2], 0x82c9        
  1D18  add word ptr ss:[0x10], 1               
  1D1E  adc word ptr ss:[0x12], 0               
  1D24  mov word ptr es:[bx + 2], 0x86aa        
  1D2A  add word ptr ss:[0x10], 1               
  1D30  adc word ptr ss:[0x12], 0               
  1D36  sub word ptr ss:[0x10], 2               
  1D3C  sbb word ptr ss:[0x12], 0               
  1D42  mov word ptr [bp - 0x18], 6             
L_1D47:
  1D47  mov dx, word ptr [bp - 4]               
  1D4A  mov ax, word ptr [bp - 6]               
  1D4D  push dx                                 
  1D4E  push ax                                 
  1D4F  lcall 0, 0xffff                         ; ConstructObject
  1D54  add sp, 4                               
  1D57  mov word ptr [bp - 0x26], dx            
  1D5A  mov word ptr [bp - 0x28], ax            
  1D5D  les bx, ptr [bp + 6]                    
  1D60  push word ptr es:[bx + 6]               
  1D64  push word ptr es:[bx + 4]               
  1D68  push dx                                 
  1D69  push ax                                 
  1D6A  lcall 0, 0xffff                         ; cArtEvent::LoadFromStream
  1D6F  add sp, 8                               
  1D72  lcall 0, 0xffff                         ; PopErrorFrame
  1D77  jmp 0x1db8                              
L_1D79:
  1D79  mov ax, word ptr [bp - 0x28]            
  1D7C  or ax, word ptr [bp - 0x26]             
  1D7F  je 0x1d99                               
  1D81  push word ptr [bp - 0x26]               
  1D84  push word ptr [bp - 0x28]               
  1D87  lcall 0, 0xffff                         ; operator_delete_far
  1D8C  add sp, 4                               
  1D8F  mov word ptr [bp - 0x26], 0             
  1D94  mov word ptr [bp - 0x28], 0             
L_1D99:
  1D99  cmp byte ptr [bp - 0x45], 0             
  1D9D  je 0x1db8                               
  1D9F  lcall 0, 0xffff                         ; PopErrorFrame
  1DA4  push word ptr [0x9860]                  
  1DA8  push word ptr [0x985e]                  
  1DAC  push word ptr [0x985c]                  
  1DB0  lcall 0, 0xffff                         ; rtl_throw_helper
  1DB5  add sp, 6                               
L_1DB8:
  1DB8  mov dx, word ptr [bp - 0x26]            
  1DBB  mov ax, word ptr [bp - 0x28]            
  1DBE  mov bx, word ptr [bp - 0x24]            
  1DC1  mov word ptr ss:[0x14], bx              
  1DC6  pop di                                  
  1DC7  pop si                                  
  1DC8  lea sp, [bp - 2]                        
  1DCB  pop ds                                  
  1DCC  pop bp                                  
  1DCD  dec bp                                  
  1DCE  retf                                    

;--- cEventWorkList::RecordSize (seg8:1DCF) ------------------------------
  1DCF  mov ax, ss                              
  1DD1  nop                                     
  1DD2  push ds                                 
  1DD3  mov ds, ax                              
  1DD5  push si                                 
  1DD6  push di                                 
  1DD7  lcall 0, 0xffff                         ; EventRecordSize
  1DDC  pop di                                  
  1DDD  pop si                                  
  1DDE  pop ds                                  
  1DDF  retf                                    

;--- sub_8_1DE0 (seg8:1DE0) ------------------------------
  1DE0  add al, 0                               
  1DE2  nop                                     
  1DE3  and byte ptr [bp + si], cl              
  1DE5  add bh, bh                              ; seg8:1DF7
  1DE7  inc word ptr [bx + si]                  
  1DE9  add byte ptr [bp + di + 0x45], ah       
  1DEC  jbe 0x1e53                              
  1DEE  outsb dx, byte ptr [si]                 
  1DEF  je 0x1e45                               
  1DF1  imul bp, word ptr [di + 0x65], 0x2a20   ; "94 Borland Intl."
  1DF6  add byte ptr [bp + si], dl              
  1DF8  add byte ptr [bp + di], al              
  1DFA  add byte ptr [0x200], ah                
  1DFE  add byte ptr [bx], dh                   
  1E01  xor al, byte ptr [bx + si]              
  1E03  add byte ptr ds:[bx + si], al           
  1E06  add byte ptr [bx + si], al              
  1E08  add byte ptr [bx + si], al              
  1E0A  add byte ptr [bx + si], al              
  1E0C  add byte ptr [bx + si], al              
  1E0E  add byte ptr [bx + si], al              
  1E10  add byte ptr [bp + si], al              
  1E12  add byte ptr [bp + si], al              
  1E14  add bh, bh                              ; cEventTime::vf2
  1E16  inc word ptr [bx + si]                  
  1E18  add byte ptr [di], al                   
  1E1A  add byte ptr [bp + si], al              
  1E1D  arpl word ptr [di + 0x76], ax           
  1E20  outsb dx, byte ptr gs:[si]              
  1E22  je 0x1e78                               
  1E24  imul bp, word ptr [di + 0x65], 0        ; "94 Borland Intl."
  1E29  db 0xff                                 
  1E2A  inc word ptr [bx + si]                  
  1E2C  add byte ptr [bx + si], al              
  1E2E  add byte ptr [bp + di], al              
  1E30  add byte ptr [bx + si], al              
  1E32  add byte ptr [bx + si], al              
  1E34  add byte ptr [bx + si], al              
  1E36  add byte ptr [bx + si], al              
  1E38  add byte ptr [bx + si], al              
  1E3A  add byte ptr [bx + si], al              
  1E3C  add byte ptr [si - 0x6f30], cl          
  1E40  inc bp                                  
  1E41  push bp                                 
  1E42  mov bp, sp                              
  1E44  push ds                                 
L_1E45:
  1E45  mov ds, ax                              
  1E47  push si                                 
  1E48  push di                                 
  1E49  mov ax, word ptr [bp + 6]               
  1E4C  or ax, word ptr [bp + 8]                
  1E4F  je 0x1e85                               
  1E51  sub word ptr ss:[0x10], 1               
  1E57  sbb word ptr ss:[0x12], 0               
  1E5D  push 0                                  
  1E5F  push word ptr [bp + 8]                  
  1E62  push word ptr [bp + 6]                  
  1E65  lcall 0, 0xffff                         ; cObject::~cObject
  1E6A  add sp, 6                               
  1E6D  test byte ptr [bp + 0xa], 1             
  1E71  je 0x1e83                               
  1E73  push word ptr [bp + 8]                  
  1E76  push word ptr [bp + 6]                  
  1E79  lcall 0, 0xffff                         ; operator_delete
  1E7E  add sp, 4                               
  1E81  jmp 0x1e87                              
L_1E83:
  1E83  jmp 0x1e87                              
L_1E85:
  1E85  xor ax, ax                              
L_1E87:
  1E87  pop di                                  
  1E88  pop si                                  
  1E89  pop ds                                  
  1E8A  pop bp                                  
  1E8B  dec bp                                  
  1E8C  retf                                    
  1E8D  add byte ptr [si - 0x6f30], cl          
  1E91  inc bp                                  
  1E92  push bp                                 
  1E93  mov bp, sp                              
  1E95  push ds                                 
  1E96  mov ds, ax                              
  1E98  sub sp, 0x18                            
  1E9B  push si                                 
  1E9C  push di                                 
  1E9D  mov dx, word ptr [bp + 0x16]            
  1EA0  mov word ptr [bp - 8], dx               
  1EA3  mov ax, 0x3e8                           
  1EA6  sub ax, dx                              
  1EA8  mov word ptr [bp - 6], ax               
  1EAB  mov word ptr [bp - 4], 0                
L_1EB0:
  1EB0  push word ptr [bp - 4]                  
  1EB3  push word ptr [bp + 0xc]                
  1EB6  push word ptr [bp + 0xa]                
  1EB9  push ss                                 
  1EBA  lea ax, [bp - 0xe]                      
  1EBD  push ax                                 
  1EBE  lcall 0, 0xffff                         ; cColorTable::GetEntry
  1EC3  add sp, 0xa                             
  1EC6  push word ptr [bp - 4]                  
  1EC9  push word ptr [bp + 0x10]               
  1ECC  push word ptr [bp + 0xe]                
  1ECF  push ss                                 
  1ED0  lea ax, [bp - 0x14]                     
  1ED3  push ax                                 
  1ED4  lcall 0, 0xffff                         ; cColorTable::GetEntry
  1ED9  add sp, 0xa                             
  1EDC  push 0                                  
  1EDE  push 0x3e8                              
  1EE1  mov bx, word ptr [bp - 0xe]             
  1EE4  xor cx, cx                              
  1EE6  mov ax, word ptr [bp - 6]               
  1EE9  cdq                                     
  1EEA  lcall 0, 0xffff                         ; rtl_lmul
  1EEF  mov bx, word ptr [bp - 0x14]            
  1EF2  xor cx, cx                              
  1EF4  push ax                                 
  1EF5  mov ax, word ptr [bp - 8]               
  1EF8  push dx                                 
  1EF9  cdq                                     
  1EFA  lcall 0, 0xffff                         ; rtl_lmul
  1EFF  pop bx                                  
  1F00  pop cx                                  
  1F01  add cx, ax                              
  1F03  adc bx, dx                              
  1F05  push bx                                 
  1F06  push cx                                 
  1F07  lcall 0, 0xffff                         ; rtl_uldiv
  1F0C  mov word ptr [bp - 0x1a], ax            
  1F0F  push 0                                  
  1F11  push 0x3e8                              
  1F14  mov bx, word ptr [bp - 0xc]             
  1F17  xor cx, cx                              
  1F19  mov ax, word ptr [bp - 6]               
  1F1C  cdq                                     
  1F1D  lcall 0, 0xffff                         ; rtl_lmul
  1F22  mov bx, word ptr [bp - 0x12]            
  1F25  xor cx, cx                              
  1F27  push ax                                 
  1F28  mov ax, word ptr [bp - 8]               
  1F2B  push dx                                 
  1F2C  cdq                                     
  1F2D  lcall 0, 0xffff                         ; rtl_lmul
  1F32  pop bx                                  
  1F33  pop cx                                  
  1F34  add cx, ax                              
  1F36  adc bx, dx                              
  1F38  push bx                                 
  1F39  push cx                                 
  1F3A  lcall 0, 0xffff                         ; rtl_uldiv
  1F3F  mov word ptr [bp - 0x18], ax            
  1F42  push 0                                  
  1F44  push 0x3e8                              
  1F47  mov bx, word ptr [bp - 0xa]             
  1F4A  xor cx, cx                              
  1F4C  mov ax, word ptr [bp - 6]               
  1F4F  cdq                                     
  1F50  lcall 0, 0xffff                         ; rtl_lmul
  1F55  mov bx, word ptr [bp - 0x10]            
  1F58  xor cx, cx                              
  1F5A  push ax                                 
  1F5B  mov ax, word ptr [bp - 8]               
  1F5E  push dx                                 
  1F5F  cdq                                     
  1F60  lcall 0, 0xffff                         ; rtl_lmul
  1F65  pop bx                                  
  1F66  pop cx                                  
  1F67  add cx, ax                              
  1F69  adc bx, dx                              
  1F6B  push bx                                 
  1F6C  push cx                                 
  1F6D  lcall 0, 0xffff                         ; rtl_uldiv
  1F72  mov word ptr [bp - 0x16], ax            
  1F75  lea ax, [bp - 0x1a]                     
  1F78  mov dx, ss                              
  1F7A  mov cx, 6                               
  1F7D  lcall 0, 0xffff                         ; rtl_push_struct_arg
  1F82  push word ptr [bp - 4]                  
  1F85  push word ptr [bp + 0x14]               
  1F88  push word ptr [bp + 0x12]               
  1F8B  lcall 0, 0xffff                         ; cColorTable::SetEntry
  1F90  add sp, 0xc                             
  1F93  inc word ptr [bp - 4]                   
  1F96  cmp word ptr [bp - 4], 0x100            
  1F9B  jge 0x1fa0                              
  1F9D  jmp 0x1eb0                              
L_1FA0:
  1FA0  pop di                                  
  1FA1  pop si                                  
  1FA2  lea sp, [bp - 2]                        
  1FA5  pop ds                                  
  1FA6  pop bp                                  
  1FA7  dec bp                                  
  1FA8  retf                                    
