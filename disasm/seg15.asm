; ================ SEGMENT 15 (CODE) len=0x2554 file=0x1E200 ================

;--- cMonth::Init (seg15:0000) ------------------------------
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
  0035  mov word ptr es:[bx + 0xc], 0           
  003B  mov word ptr es:[bx + 0xe], 0           
  0041  mov word ptr es:[bx + 0x10], 0          
  0047  mov word ptr es:[bx + 0x18], 0          
  004D  mov word ptr es:[bx + 0x16], 0          
  0053  mov word ptr es:[bx + 0x1c], 0          
  0059  mov word ptr es:[bx + 0x1a], 0          
  005F  mov word ptr es:[bx + 0x20], 0          
  0065  mov word ptr es:[bx + 0x1e], 0          
  006B  mov word ptr es:[bx + 0x2a], 0          
  0071  mov word ptr es:[bx + 0x28], 0          
  0077  mov word ptr es:[bx + 0x2e], 0          
  007D  mov word ptr es:[bx + 0x2c], 0          
  0083  mov word ptr es:[bx + 0x32], 0          
  0089  mov word ptr es:[bx + 0x30], 0          
  008F  mov word ptr es:[bx + 0x5e], 0          ; "ight 1994 Borland Intl."
  0095  mov word ptr es:[bx + 0x5c], 0          ; "yright 1994 Borland Intl."
  009B  mov word ptr es:[bx + 0x66], 0          ; "4 Borland Intl."
  00A1  mov word ptr es:[bx + 0x64], 0          ; "994 Borland Intl."
  00A7  mov word ptr es:[bx + 0x5a], 0          ; "opyright 1994 Borland Intl."
  00AD  mov word ptr es:[bx + 0x58], 0          ; " Copyright 1994 Borland Intl."
  00B3  mov word ptr es:[bx + 0x62], 0          ; " 1994 Borland Intl."
  00B9  mov word ptr es:[bx + 0x60], 0          ; "ht 1994 Borland Intl."
  00BF  mov word ptr es:[bx + 0x68], 0xffff     ; "Borland Intl."
  00C5  mov word ptr es:[bx + 0x36], 0          
  00CB  mov word ptr es:[bx + 0x34], 0          
  00D1  mov word ptr es:[bx + 0x3a], 0          
  00D7  mov word ptr es:[bx + 0x38], 0          
  00DD  mov word ptr es:[bx + 0x6c], 0xffff     ; "and Intl."
  00E3  mov word ptr es:[bx + 0x6a], 0xffff     ; "rland Intl."
  00E9  mov word ptr es:[bx + 0x6e], 0xffff     ; "d Intl."
  00EF  mov word ptr es:[bx + 0x42], 0xffff     
  00F5  mov word ptr es:[bx + 0x40], 0xffff     
  00FB  mov word ptr es:[bx + 0x14], 0          
  0101  mov word ptr es:[bx + 0x12], 0          
  0107  mov word ptr es:[bx + 0x3e], 0          
  010D  mov word ptr es:[bx + 0x3c], 0          
  0113  mov word ptr es:[bx + 0x46], 0          
  0119  mov word ptr es:[bx + 0x44], 0          
  011F  mov word ptr es:[bx + 0x4a], 0          
  0125  mov word ptr es:[bx + 0x48], 0          
  012B  mov word ptr es:[bx + 0x72], 0          ; "tl."
  0131  mov word ptr es:[bx + 0x4c], 1          ; "orland C++ - Copyright 1994 Borland Intl."
  0137  mov word ptr es:[bx + 0x4e], 0          ; "land C++ - Copyright 1994 Borland Intl."
  013D  mov word ptr es:[bx + 0x54], 0          ; "++ - Copyright 1994 Borland Intl."
  0143  mov word ptr es:[bx + 0x52], 0          ; " C++ - Copyright 1994 Borland Intl."
  0149  mov word ptr es:[bx + 0x56], 1          ; " - Copyright 1994 Borland Intl."
  014F  pop di                                  
  0150  pop si                                  
  0151  pop ds                                  
  0152  pop bp                                  
  0153  dec bp                                  
  0154  retf                                    

;--- sub_15_0155 (seg15:0155) ------------------------------
  0155  db 0xff                                 
  0156  inc word ptr [bx + si]                  
  0158  add byte ptr [bx - 0x5e0], al           
  015C  inc word ptr [bx + si]                  
  015E  add byte ptr [bx + si], al              
  0160  add byte ptr [bx + si], al              
  0162  add bh, bh                              ; seg15:2133
  0164  inc word ptr [bx + si]                  
  0166  add byte ptr [bx - 0x9e0], al           
  016A  inc word ptr [bx + si]                  
  016C  add byte ptr [bx + si], al              
  016E  add byte ptr [bx + si], al              
  0170  add bh, bh                              ; seg15:214B
  0172  inc word ptr [bx + si]                  
  0174  add byte ptr [bx - 0xde0], al           
  0178  inc word ptr [bx + si]                  
  017A  add byte ptr [bx + si], al              
  017C  add byte ptr [bx + si], al              
  017E  add bh, bh                              ; seg15:2167
  0180  inc word ptr [bx + si]                  
  0182  add byte ptr [bx - 0x11e0], al          
  0186  inc word ptr [bx + si]                  
  0188  add byte ptr [bx + si], al              
  018A  add byte ptr [bx + si], al              
  018C  add bh, bh                              ; seg3:13C9
  018E  inc word ptr [bx + si]                  
  0190  add byte ptr [bx - 0x15e0], al          
  0194  inc word ptr [bx + si]                  
  0196  add byte ptr [bx + si], al              
  0198  add byte ptr [bx + si], al              
  019A  add bh, bh                              ; seg3:141B
  019C  inc word ptr [bx + si]                  
  019E  add byte ptr [bx - 0x19e0], al          
  01A2  inc word ptr [bx + si]                  
  01A4  add byte ptr [bx + si], al              
  01A6  add byte ptr [bx + si], al              
  01A8  add bh, bh                              ; seg3:141B
  01AA  inc word ptr [bx + si]                  
  01AC  add byte ptr [bx - 0x1de0], al          
  01B0  inc word ptr [bx + si]                  
  01B2  add byte ptr [bx + si], al              
  01B4  add byte ptr [bx + si], al              
  01B6  add bh, bh                              ; seg3:141B
  01B8  inc word ptr [bx + si]                  
  01BA  add byte ptr [bx - 0x21e0], al          
  01BE  inc word ptr [bx + si]                  
  01C0  add byte ptr [bx + si], al              
  01C2  add byte ptr [bx + si], al              
  01C4  add bh, bh                              ; seg3:141B
  01C6  inc word ptr [bx + si]                  
  01C8  add byte ptr [bx - 0x25e0], al          
  01CC  inc word ptr [bx + si]                  
  01CE  add byte ptr [bx + si], al              
  01D0  add byte ptr [bx + si], al              
  01D2  add bh, bh                              ; seg15:2133
  01D4  inc word ptr [bx + si]                  
  01D6  add byte ptr [bx - 0x29e0], al          
  01DA  inc word ptr [bx + si]                  
  01DC  add byte ptr [bx + si], al              
  01DE  add byte ptr [bx + si], al              
  01E0  add bh, bh                              ; seg15:217A
  01E2  inc word ptr [bx + si]                  
  01E4  add byte ptr [bx - 0x2de0], al          
  01E8  inc word ptr [bx + si]                  
  01EA  add byte ptr [bx + si], al              
  01EC  add byte ptr [bx + si], al              
  01EE  add bh, bh                              ; seg15:2195
  01F0  inc word ptr [bx + si]                  
  01F2  add byte ptr [bx - 0x31e0], al          
  01F6  inc word ptr [bx + si]                  
  01F8  add byte ptr [bx + si], al              
  01FA  add byte ptr [bx + si], al              
  01FC  add bh, bh                              ; seg15:21B1
  01FE  inc word ptr [bx + si]                  
  0200  add byte ptr [bx - 0x35e0], al          
  0204  inc word ptr [bx + si]                  
  0206  add byte ptr [bx + si], al              
  0208  add byte ptr [bx + si], al              
  020A  add byte ptr [bx + si], al              
  020C  add byte ptr [bx + si], al              
  020E  add byte ptr [si + 0xff], ch            
  0212  add byte ptr [di], al                   
  0214  add byte ptr [bx + si], al              
  0216  add bh, bh                              
  0218  inc word ptr [0x500]                    
  021C  add byte ptr [bx + si], al              
  021E  add bh, bh                              ; seg15:0155
  0220  inc word ptr [bx + si]                  
  0222  add byte ptr [di], al                   
  0224  add byte ptr [bx + si], al              
  0226  add bh, bh                              
  0228  call word ptr [0x500]                   
  022C  add byte ptr [bx + si], al              
  022E  add bh, bh                              ; seg15:0163
  0230  inc word ptr [bx + si]                  
  0232  add byte ptr [di], al                   
  0234  add byte ptr [bx + si], al              
  0236  add bh, bh                              
  0238  jmp word ptr [0x500]                    
  023C  add byte ptr [bx + si], al              
  023E  add bh, bh                              ; seg15:0171
  0240  inc word ptr [bx + si]                  
  0242  add byte ptr [di], al                   
  0244  add byte ptr [bx + si], al              
  0246  add bh, bh                              
  0248  push word ptr [0x500]                   
  024C  add byte ptr [bx + si], al              
  024E  add bh, bh                              ; seg15:017F
  0250  inc word ptr [bx + si]                  
  0252  add byte ptr [di], al                   
  0254  add byte ptr [bx + si], al              
  0256  add bh, bh                              
  0258  inc word ptr [bp]                       
  025B  add ax, 0                               
  025E  add bh, bh                              ; seg15:018D
  0260  inc word ptr [bx + si]                  
  0262  add byte ptr [di], al                   
  0264  add byte ptr [bx + si], al              
  0266  add bh, bh                              
  0268  call word ptr [bp]                      
  026B  add ax, 0                               
  026E  add bh, bh                              ; seg15:019B
  0270  inc word ptr [bx + si]                  
  0272  add byte ptr [di], al                   
  0274  add byte ptr [bx + si], al              
  0276  add bh, bh                              
  0278  jmp word ptr [bp]                       
  027B  add ax, 0                               
  027E  add bh, bh                              ; seg15:01A9
  0280  inc word ptr [bx + si]                  
  0282  add byte ptr [di], al                   
  0284  add byte ptr [bx + si], al              
  0286  add bh, bh                              
  0288  push word ptr [bp]                      
  028B  add ax, 0                               
  028E  add bh, bh                              ; seg15:01B7
  0290  inc word ptr [bx + si]                  
  0292  add byte ptr [di], al                   
  0294  add byte ptr [bx + si], al              
  0296  add bh, bh                              
  0298  inc word ptr [bp + 0x500]               
  029C  add byte ptr [bx + si], al              
  029E  add bh, bh                              ; seg15:01C5
  02A0  inc word ptr [bx + si]                  
  02A2  add byte ptr [di], al                   
  02A4  add byte ptr [bx + si], al              
  02A6  add bh, bh                              
  02A8  call word ptr [bp + 0x500]              
  02AC  add byte ptr [bx + si], al              
  02AE  add bh, bh                              ; seg15:01D3
  02B0  inc word ptr [bx + si]                  
  02B2  add byte ptr [di], al                   
  02B4  add byte ptr [bx + si], al              
  02B6  add bh, bh                              
  02B8  jmp word ptr [bp + 0x500]               
  02BC  add byte ptr [bx + si], al              
  02BE  add bh, bh                              ; seg15:01E1
  02C0  inc word ptr [bx + si]                  
  02C2  add byte ptr [di], al                   
  02C4  add byte ptr [bx + si], al              
  02C6  add bh, bh                              
  02C8  push word ptr [bp + 0x500]              
  02CC  add byte ptr [bx + si], al              
  02CE  add bh, bh                              ; seg15:01EF
  02D0  inc word ptr [bx + si]                  
  02D2  add byte ptr [di], al                   
  02D4  add byte ptr [bx + si], al              
  02D6  add bh, bh                              
  02D8  inc si                                  
  02DA  add byte ptr [di], al                   
  02DC  add byte ptr [bx + si], al              
  02DE  add bh, bh                              ; seg15:01FD
  02E0  dec word ptr [si - 0x6f30]              
  02E4  inc bp                                  
  02E5  push bp                                 
  02E6  mov bp, sp                              
  02E8  push ds                                 
  02E9  mov ds, ax                              
  02EB  sub sp, 0x70                            ; "Intl."
  02EE  push si                                 
  02EF  push di                                 
  02F0  mov ax, 0xffff                          ; SEG cMonth::Init
  02F3  mov bx, 0xffff                          ; seg15:020B
  02F6  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  02FB  push ss                                 
  02FC  lea ax, [bp - 0x72]                     ; "tl."
  02FF  push ax                                 
  0300  lcall 0, 0xffff                         ; PushErrorFrame
  0305  add sp, 4                               
  0308  push ss                                 
  0309  lea ax, [bp - 0x70]                     ; "Intl."
  030C  push ax                                 
  030D  lcall 0, 0xffff                         ; rtl_setjmp
  0312  or ax, ax                               
  0314  je 0x319                                
  0316  jmp 0x979                               
L_0319:
  0319  push word ptr [bp + 8]                  
  031C  push word ptr [bp + 6]                  
  031F  lcall 0, 0xffff                         ; cObject::vf1_nop
  0324  add sp, 4                               
  0327  push 0xc                                
  0329  lcall 0, 0xffff                         ; operator_new
  032E  pop cx                                  
  032F  mov word ptr [bp - 4], dx               
  0332  mov word ptr [bp - 6], ax               
  0335  or ax, dx                               
  0337  je 0x388                                
  0339  mov word ptr [bp - 0x48], 0xe           
  033E  les bx, ptr [bp - 6]                    
  0341  mov word ptr es:[bx + 2], 0x82c9        
  0347  add word ptr ss:[0x10], 1               
  034D  adc word ptr ss:[0x12], 0               
  0353  mov word ptr es:[bx + 2], 0x85a2        
  0359  add word ptr ss:[0x10], 1               
  035F  adc word ptr ss:[0x12], 0               
  0365  mov word ptr es:[bx + 2], 0x89da        
  036B  add word ptr ss:[0x10], 1               
  0371  adc word ptr ss:[0x12], 0               
  0377  sub word ptr ss:[0x10], 3               
  037D  sbb word ptr ss:[0x12], 0               
  0383  mov word ptr [bp - 0x48], 6             
L_0388:
  0388  mov dx, word ptr [bp - 4]               
  038B  mov ax, word ptr [bp - 6]               
  038E  push dx                                 
  038F  push ax                                 
  0390  lcall 0, 0xffff                         ; ConstructObject
  0395  add sp, 4                               
  0398  les bx, ptr [bp + 6]                    
  039B  mov word ptr es:[bx + 0x2e], dx         
  039F  mov word ptr es:[bx + 0x2c], ax         
  03A3  push dx                                 
  03A4  push ax                                 
  03A5  lcall 0, 0xffff                         ; CheckAlloc
  03AA  add sp, 4                               
  03AD  push 8                                  
  03AF  lcall 0, 0xffff                         ; operator_new
  03B4  pop cx                                  
  03B5  mov word ptr [bp - 8], dx               
  03B8  mov word ptr [bp - 0xa], ax             
  03BB  or ax, dx                               
  03BD  je 0x3fc                                
  03BF  mov word ptr [bp - 0x48], 0x1e          
  03C4  les bx, ptr [bp - 0xa]                  
  03C7  mov word ptr es:[bx + 2], 0x82c9        
  03CD  add word ptr ss:[0x10], 1               
  03D3  adc word ptr ss:[0x12], 0               
  03D9  mov word ptr es:[bx + 2], 0x89c6        
  03DF  add word ptr ss:[0x10], 1               
  03E5  adc word ptr ss:[0x12], 0               
  03EB  sub word ptr ss:[0x10], 2               
  03F1  sbb word ptr ss:[0x12], 0               
  03F7  mov word ptr [bp - 0x48], 0x16          
L_03FC:
  03FC  mov dx, word ptr [bp - 8]               
  03FF  mov ax, word ptr [bp - 0xa]             
  0402  push dx                                 
  0403  push ax                                 
  0404  lcall 0, 0xffff                         ; ConstructObject
  0409  add sp, 4                               
  040C  les bx, ptr [bp + 6]                    
  040F  mov word ptr es:[bx + 6], dx            
  0413  mov word ptr es:[bx + 4], ax            
  0417  push dx                                 
  0418  push ax                                 
  0419  lcall 0, 0xffff                         ; CheckAlloc
  041E  add sp, 4                               
  0421  les bx, ptr [bp + 6]                    
  0424  push word ptr es:[bx + 6]               
  0428  push word ptr es:[bx + 4]               
  042C  lcall 0, 0xffff                         ; cColorTable::Allocate
  0431  add sp, 4                               
  0434  push 0x100                              
  0437  les bx, ptr [bp + 6]                    
  043A  push word ptr es:[bx + 6]               
  043E  push word ptr es:[bx + 4]               
  0442  lcall 0, 0xffff                         ; cColorTable::Resize
  0447  add sp, 6                               
  044A  push 0x16                               
  044C  lcall 0, 0xffff                         ; operator_new
  0451  pop cx                                  
  0452  mov word ptr [bp - 0xc], dx             
  0455  mov word ptr [bp - 0xe], ax             
  0458  or ax, dx                               
  045A  je 0x499                                
  045C  mov word ptr [bp - 0x48], 0x2e          
  0461  les bx, ptr [bp - 0xe]                  
  0464  mov word ptr es:[bx + 2], 0x82c9        
  046A  add word ptr ss:[0x10], 1               
  0470  adc word ptr ss:[0x12], 0               
  0476  mov word ptr es:[bx + 2], 0x89b2        
  047C  add word ptr ss:[0x10], 1               
  0482  adc word ptr ss:[0x12], 0               
  0488  sub word ptr ss:[0x10], 2               
  048E  sbb word ptr ss:[0x12], 0               
  0494  mov word ptr [bp - 0x48], 0x26          
L_0499:
  0499  mov dx, word ptr [bp - 0xc]             
  049C  mov ax, word ptr [bp - 0xe]             
  049F  push dx                                 
  04A0  push ax                                 
  04A1  lcall 0, 0xffff                         ; ConstructObject
  04A6  add sp, 4                               
  04A9  les bx, ptr [bp + 6]                    
  04AC  mov word ptr es:[bx + 0xa], dx          
  04B0  mov word ptr es:[bx + 8], ax            
  04B4  push 0x24                               
  04B6  lcall 0, 0xffff                         ; operator_new
  04BB  pop cx                                  
  04BC  mov word ptr [bp - 0x10], dx            
  04BF  mov word ptr [bp - 0x12], ax            
  04C2  or ax, dx                               
  04C4  je 0x503                                
  04C6  mov word ptr [bp - 0x48], 0x3e          
  04CB  les bx, ptr [bp - 0x12]                 
  04CE  mov word ptr es:[bx + 2], 0x82c9        
  04D4  add word ptr ss:[0x10], 1               
  04DA  adc word ptr ss:[0x12], 0               
  04E0  mov word ptr es:[bx + 2], 0x899e        
  04E6  add word ptr ss:[0x10], 1               
  04EC  adc word ptr ss:[0x12], 0               
  04F2  sub word ptr ss:[0x10], 2               
  04F8  sbb word ptr ss:[0x12], 0               
  04FE  mov word ptr [bp - 0x48], 0x36          
L_0503:
  0503  mov dx, word ptr [bp - 0x10]            
  0506  mov ax, word ptr [bp - 0x12]            
  0509  push dx                                 
  050A  push ax                                 
  050B  lcall 0, 0xffff                         ; ConstructObject
  0510  add sp, 4                               
  0513  les bx, ptr [bp + 6]                    
  0516  mov word ptr es:[bx + 0x20], dx         
  051A  mov word ptr es:[bx + 0x1e], ax         
  051E  push dx                                 
  051F  push ax                                 
  0520  lcall 0, 0xffff                         ; CheckAlloc
  0525  add sp, 4                               
  0528  push 0xc                                
  052A  lcall 0, 0xffff                         ; operator_new
  052F  pop cx                                  
  0530  mov word ptr [bp - 0x14], dx            
  0533  mov word ptr [bp - 0x16], ax            
  0536  or ax, dx                               
  0538  je 0x577                                
  053A  mov word ptr [bp - 0x48], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  053F  les bx, ptr [bp - 0x16]                 
  0542  mov word ptr es:[bx + 2], 0x82c9        
  0548  add word ptr ss:[0x10], 1               
  054E  adc word ptr ss:[0x12], 0               
  0554  mov word ptr es:[bx + 2], 0x8308        
  055A  add word ptr ss:[0x10], 1               
  0560  adc word ptr ss:[0x12], 0               
  0566  sub word ptr ss:[0x10], 2               
  056C  sbb word ptr ss:[0x12], 0               
  0572  mov word ptr [bp - 0x48], 0x46          
L_0577:
  0577  mov dx, word ptr [bp - 0x14]            
  057A  mov ax, word ptr [bp - 0x16]            
  057D  push dx                                 
  057E  push ax                                 
  057F  lcall 0, 0xffff                         ; ConstructObject
  0584  add sp, 4                               
  0587  les bx, ptr [bp + 6]                    
  058A  mov word ptr es:[bx + 0x14], dx         
  058E  mov word ptr es:[bx + 0x12], ax         
  0592  push 0x15                               
  0594  lcall 0, 0xffff                         ; operator_new
  0599  pop cx                                  
  059A  mov word ptr [bp - 0x18], dx            
  059D  mov word ptr [bp - 0x1a], ax            
  05A0  or ax, dx                               
  05A2  je 0x5e1                                
  05A4  mov word ptr [bp - 0x48], 0x5e          ; "ight 1994 Borland Intl."
  05A9  les bx, ptr [bp - 0x1a]                 
  05AC  mov word ptr es:[bx + 2], 0x82c9        
  05B2  add word ptr ss:[0x10], 1               
  05B8  adc word ptr ss:[0x12], 0               
  05BE  mov word ptr es:[bx + 2], 0x82f4        
  05C4  add word ptr ss:[0x10], 1               
  05CA  adc word ptr ss:[0x12], 0               
  05D0  sub word ptr ss:[0x10], 2               
  05D6  sbb word ptr ss:[0x12], 0               
  05DC  mov word ptr [bp - 0x48], 0x56          ; " - Copyright 1994 Borland Intl."
L_05E1:
  05E1  mov dx, word ptr [bp - 0x18]            
  05E4  mov ax, word ptr [bp - 0x1a]            
  05E7  push dx                                 
  05E8  push ax                                 
  05E9  lcall 0, 0xffff                         ; ConstructObject
  05EE  add sp, 4                               
  05F1  les bx, ptr [bp + 6]                    
  05F4  mov word ptr es:[bx + 0x1c], dx         
  05F8  mov word ptr es:[bx + 0x1a], ax         
  05FC  push dx                                 
  05FD  push ax                                 
  05FE  lcall 0, 0xffff                         ; CheckAlloc
  0603  add sp, 4                               
  0606  push 0x15                               
  0608  lcall 0, 0xffff                         ; operator_new
  060D  pop cx                                  
  060E  mov word ptr [bp - 0x1c], dx            
  0611  mov word ptr [bp - 0x1e], ax            
  0614  or ax, dx                               
  0616  je 0x655                                
  0618  mov word ptr [bp - 0x48], 0x6e          ; "d Intl."
  061D  les bx, ptr [bp - 0x1e]                 
  0620  mov word ptr es:[bx + 2], 0x82c9        
  0626  add word ptr ss:[0x10], 1               
  062C  adc word ptr ss:[0x12], 0               
  0632  mov word ptr es:[bx + 2], 0x82f4        
  0638  add word ptr ss:[0x10], 1               
  063E  adc word ptr ss:[0x12], 0               
  0644  sub word ptr ss:[0x10], 2               
  064A  sbb word ptr ss:[0x12], 0               
  0650  mov word ptr [bp - 0x48], 0x66          ; "4 Borland Intl."
L_0655:
  0655  mov dx, word ptr [bp - 0x1c]            
  0658  mov ax, word ptr [bp - 0x1e]            
  065B  push dx                                 
  065C  push ax                                 
  065D  lcall 0, 0xffff                         ; ConstructObject
  0662  add sp, 4                               
  0665  les bx, ptr [bp + 6]                    
  0668  mov word ptr es:[bx + 0x18], dx         
  066C  mov word ptr es:[bx + 0x16], ax         
  0670  push dx                                 
  0671  push ax                                 
  0672  lcall 0, 0xffff                         ; CheckAlloc
  0677  add sp, 4                               
  067A  push 0                                  
  067C  les bx, ptr [bp + 6]                    
  067F  push word ptr es:[bx + 0x14]            
  0683  push word ptr es:[bx + 0x12]            
  0687  push word ptr es:[bx + 0x18]            
  068B  push word ptr es:[bx + 0x16]            
  068F  lcall 0, 0xffff                         ; cImage::CreateFromRect
  0694  add sp, 0xa                             
  0697  push 0x15                               
  0699  lcall 0, 0xffff                         ; operator_new
  069E  pop cx                                  
  069F  mov word ptr [bp - 0x20], dx            
  06A2  mov word ptr [bp - 0x22], ax            
  06A5  or ax, dx                               
  06A7  je 0x6e6                                
  06A9  mov word ptr [bp - 0x48], 0x7e          
  06AE  les bx, ptr [bp - 0x22]                 
  06B1  mov word ptr es:[bx + 2], 0x82c9        
  06B7  add word ptr ss:[0x10], 1               
  06BD  adc word ptr ss:[0x12], 0               
  06C3  mov word ptr es:[bx + 2], 0x82f4        
  06C9  add word ptr ss:[0x10], 1               
  06CF  adc word ptr ss:[0x12], 0               
  06D5  sub word ptr ss:[0x10], 2               
  06DB  sbb word ptr ss:[0x12], 0               
  06E1  mov word ptr [bp - 0x48], 0x76          
L_06E6:
  06E6  mov dx, word ptr [bp - 0x20]            
  06E9  mov ax, word ptr [bp - 0x22]            
  06EC  push dx                                 
  06ED  push ax                                 
  06EE  lcall 0, 0xffff                         ; ConstructObject
  06F3  add sp, 4                               
  06F6  les bx, ptr [bp + 6]                    
  06F9  mov word ptr es:[bx + 0x46], dx         
  06FD  mov word ptr es:[bx + 0x44], ax         
  0701  push dx                                 
  0702  push ax                                 
  0703  lcall 0, 0xffff                         ; CheckAlloc
  0708  add sp, 4                               
  070B  push 0x15                               
  070D  lcall 0, 0xffff                         ; operator_new
  0712  pop cx                                  
  0713  mov word ptr [bp - 0x24], dx            
  0716  mov word ptr [bp - 0x26], ax            
  0719  or ax, dx                               
  071B  je 0x75a                                
  071D  mov word ptr [bp - 0x48], 0x8e          
  0722  les bx, ptr [bp - 0x26]                 
  0725  mov word ptr es:[bx + 2], 0x82c9        
  072B  add word ptr ss:[0x10], 1               
  0731  adc word ptr ss:[0x12], 0               
  0737  mov word ptr es:[bx + 2], 0x82f4        
  073D  add word ptr ss:[0x10], 1               
  0743  adc word ptr ss:[0x12], 0               
  0749  sub word ptr ss:[0x10], 2               
  074F  sbb word ptr ss:[0x12], 0               
  0755  mov word ptr [bp - 0x48], 0x86          
L_075A:
  075A  mov dx, word ptr [bp - 0x24]            
  075D  mov ax, word ptr [bp - 0x26]            
  0760  push dx                                 
  0761  push ax                                 
  0762  lcall 0, 0xffff                         ; ConstructObject
  0767  add sp, 4                               
  076A  les bx, ptr [bp + 6]                    
  076D  mov word ptr es:[bx + 0x4a], dx         
  0771  mov word ptr es:[bx + 0x48], ax         
  0775  push dx                                 
  0776  push ax                                 
  0777  lcall 0, 0xffff                         ; CheckAlloc
  077C  add sp, 4                               
  077F  push 1                                  
  0781  les bx, ptr [bp + 6]                    
  0784  push word ptr es:[bx + 0x14]            
  0788  push word ptr es:[bx + 0x12]            
  078C  push word ptr es:[bx + 0x4a]            
  0790  push word ptr es:[bx + 0x48]            
  0794  lcall 0, 0xffff                         ; cImage::CreateFromRect
  0799  add sp, 0xa                             
  079C  push 8                                  
  079E  lcall 0, 0xffff                         ; operator_new
  07A3  pop cx                                  
  07A4  mov word ptr [bp - 0x28], dx            
  07A7  mov word ptr [bp - 0x2a], ax            
  07AA  or ax, dx                               
  07AC  je 0x7eb                                
  07AE  mov word ptr [bp - 0x48], 0x9e          
  07B3  les bx, ptr [bp - 0x2a]                 
  07B6  mov word ptr es:[bx + 2], 0x82c9        
  07BC  add word ptr ss:[0x10], 1               
  07C2  adc word ptr ss:[0x12], 0               
  07C8  mov word ptr es:[bx + 2], 0x89c6        
  07CE  add word ptr ss:[0x10], 1               
  07D4  adc word ptr ss:[0x12], 0               
  07DA  sub word ptr ss:[0x10], 2               
  07E0  sbb word ptr ss:[0x12], 0               
  07E6  mov word ptr [bp - 0x48], 0x96          
L_07EB:
  07EB  mov dx, word ptr [bp - 0x28]            
  07EE  mov ax, word ptr [bp - 0x2a]            
  07F1  push dx                                 
  07F2  push ax                                 
  07F3  lcall 0, 0xffff                         ; ConstructObject
  07F8  add sp, 4                               
  07FB  les bx, ptr [bp + 6]                    
  07FE  mov word ptr es:[bx + 0x36], dx         
  0802  mov word ptr es:[bx + 0x34], ax         
  0806  push dx                                 
  0807  push ax                                 
  0808  lcall 0, 0xffff                         ; CheckAlloc
  080D  add sp, 4                               
  0810  push 0xe                                
  0812  lcall 0, 0xffff                         ; operator_new
  0817  pop cx                                  
  0818  mov word ptr [bp - 0x2c], dx            
  081B  mov word ptr [bp - 0x2e], ax            
  081E  or ax, dx                               
  0820  je 0x871                                
  0822  mov word ptr [bp - 0x48], 0xae          
  0827  les bx, ptr [bp - 0x2e]                 
  082A  mov word ptr es:[bx + 2], 0x82c9        
  0830  add word ptr ss:[0x10], 1               
  0836  adc word ptr ss:[0x12], 0               
  083C  mov word ptr es:[bx + 2], 0x8966        
  0842  add word ptr ss:[0x10], 1               
  0848  adc word ptr ss:[0x12], 0               
  084E  mov word ptr es:[bx + 2], 0x8982        
  0854  add word ptr ss:[0x10], 1               
  085A  adc word ptr ss:[0x12], 0               
  0860  sub word ptr ss:[0x10], 3               
  0866  sbb word ptr ss:[0x12], 0               
  086C  mov word ptr [bp - 0x48], 0xa6          
L_0871:
  0871  mov dx, word ptr [bp - 0x2c]            
  0874  mov ax, word ptr [bp - 0x2e]            
  0877  push dx                                 
  0878  push ax                                 
  0879  lcall 0, 0xffff                         ; ConstructObject
  087E  add sp, 4                               
  0881  les bx, ptr [bp + 6]                    
  0884  mov word ptr es:[bx + 0x3a], dx         
  0888  mov word ptr es:[bx + 0x38], ax         
  088C  push 0xc                                
  088E  lcall 0, 0xffff                         ; operator_new
  0893  pop cx                                  
  0894  mov word ptr [bp - 0x30], dx            
  0897  mov word ptr [bp - 0x32], ax            
  089A  or ax, dx                               
  089C  je 0x8ed                                
  089E  mov word ptr [bp - 0x48], 0xbe          
  08A3  les bx, ptr [bp - 0x32]                 
  08A6  mov word ptr es:[bx + 2], 0x82c9        
  08AC  add word ptr ss:[0x10], 1               
  08B2  adc word ptr ss:[0x12], 0               
  08B8  mov word ptr es:[bx + 2], 0x85a2        
  08BE  add word ptr ss:[0x10], 1               
  08C4  adc word ptr ss:[0x12], 0               
  08CA  mov word ptr es:[bx + 2], 0x894e        
  08D0  add word ptr ss:[0x10], 1               
  08D6  adc word ptr ss:[0x12], 0               
  08DC  sub word ptr ss:[0x10], 3               
  08E2  sbb word ptr ss:[0x12], 0               
  08E8  mov word ptr [bp - 0x48], 0xb6          
L_08ED:
  08ED  mov dx, word ptr [bp - 0x30]            
  08F0  mov ax, word ptr [bp - 0x32]            
  08F3  push dx                                 
  08F4  push ax                                 
  08F5  lcall 0, 0xffff                         ; ConstructObject
  08FA  add sp, 4                               
  08FD  les bx, ptr [bp + 6]                    
  0900  mov word ptr es:[bx + 0x3e], dx         
  0904  mov word ptr es:[bx + 0x3c], ax         
  0908  push 6                                  
  090A  lcall 0, 0xffff                         ; operator_new
  090F  pop cx                                  
  0910  mov word ptr [bp - 0x34], dx            
  0913  mov word ptr [bp - 0x36], ax            
  0916  or ax, dx                               
  0918  je 0x957                                
  091A  mov word ptr [bp - 0x48], 0xce          
  091F  les bx, ptr [bp - 0x36]                 
  0922  mov word ptr es:[bx + 2], 0x82c9        
  0928  add word ptr ss:[0x10], 1               
  092E  adc word ptr ss:[0x12], 0               
  0934  mov word ptr es:[bx + 2], 0x893a        
  093A  add word ptr ss:[0x10], 1               
  0940  adc word ptr ss:[0x12], 0               
  0946  sub word ptr ss:[0x10], 2               
  094C  sbb word ptr ss:[0x12], 0               
  0952  mov word ptr [bp - 0x48], 0xc6          
L_0957:
  0957  mov dx, word ptr [bp - 0x34]            
  095A  mov ax, word ptr [bp - 0x36]            
  095D  push dx                                 
  095E  push ax                                 
  095F  lcall 0, 0xffff                         ; ConstructObject
  0964  add sp, 4                               
  0967  les bx, ptr [bp + 6]                    
  096A  mov word ptr es:[bx + 0x54], dx         ; "++ - Copyright 1994 Borland Intl."
  096E  mov word ptr es:[bx + 0x52], ax         ; " C++ - Copyright 1994 Borland Intl."
  0972  lcall 0, 0xffff                         ; PopErrorFrame
  0977  jmp 0x998                               
L_0979:
  0979  cmp byte ptr [bp - 0x71], 0             ; "ntl."
  097D  je 0x998                                
  097F  lcall 0, 0xffff                         ; PopErrorFrame
  0984  push word ptr [0x9860]                  
  0988  push word ptr [0x985e]                  
  098C  push word ptr [0x985c]                  
  0990  lcall 0, 0xffff                         ; rtl_throw_helper
  0995  add sp, 6                               
L_0998:
  0998  mov ax, word ptr [bp - 0x54]            ; "++ - Copyright 1994 Borland Intl."
  099B  mov word ptr ss:[0x14], ax              
  099F  pop di                                  
  09A0  pop si                                  
  09A1  lea sp, [bp - 2]                        
  09A4  pop ds                                  
  09A5  pop bp                                  
  09A6  dec bp                                  
  09A7  retf                                    

;--- cMonth::Destroy (seg15:09A8) ------------------------------
  09A8  mov ax, ss                              
  09AA  nop                                     
  09AB  inc bp                                  
  09AC  push bp                                 
  09AD  mov bp, sp                              
  09AF  push ds                                 
  09B0  mov ds, ax                              
  09B2  push si                                 
  09B3  push di                                 
  09B4  sub word ptr ss:[0x10], 1               
  09BA  sbb word ptr ss:[0x12], 0               
  09C0  mov ax, word ptr [bp + 6]               
  09C3  or ax, word ptr [bp + 8]                
  09C6  jne 0x9cb                               
  09C8  jmp 0xc11                               
L_09CB:
  09CB  les bx, ptr [bp + 6]                    
  09CE  mov word ptr es:[bx + 2], 0x888a        
  09D4  mov ax, word ptr es:[bx + 0x52]         ; " C++ - Copyright 1994 Borland Intl."
  09D8  or ax, word ptr es:[bx + 0x54]          ; "++ - Copyright 1994 Borland Intl."
  09DC  je 0x9fd                                
  09DE  push word ptr es:[bx + 0x54]            ; "++ - Copyright 1994 Borland Intl."
  09E2  push word ptr es:[bx + 0x52]            ; " C++ - Copyright 1994 Borland Intl."
  09E6  lcall 0, 0xffff                         ; operator_delete_far
  09EB  add sp, 4                               
  09EE  les bx, ptr [bp + 6]                    
  09F1  mov word ptr es:[bx + 0x54], 0          ; "++ - Copyright 1994 Borland Intl."
  09F7  mov word ptr es:[bx + 0x52], 0          ; " C++ - Copyright 1994 Borland Intl."
L_09FD:
  09FD  les bx, ptr [bp + 6]                    
  0A00  mov ax, word ptr es:[bx + 0x2c]         
  0A04  or ax, word ptr es:[bx + 0x2e]          
  0A08  je 0xa29                                
  0A0A  push word ptr es:[bx + 0x2e]            
  0A0E  push word ptr es:[bx + 0x2c]            
  0A12  lcall 0, 0xffff                         ; operator_delete_far
  0A17  add sp, 4                               
  0A1A  les bx, ptr [bp + 6]                    
  0A1D  mov word ptr es:[bx + 0x2e], 0          
  0A23  mov word ptr es:[bx + 0x2c], 0          
L_0A29:
  0A29  les bx, ptr [bp + 6]                    
  0A2C  mov ax, word ptr es:[bx + 8]            
  0A30  or ax, word ptr es:[bx + 0xa]           
  0A34  je 0xa46                                
  0A36  push word ptr es:[bx + 0xa]             
  0A3A  push word ptr es:[bx + 8]               
  0A3E  lcall 0, 0xffff                         ; operator_delete_far
  0A43  add sp, 4                               
L_0A46:
  0A46  les bx, ptr [bp + 6]                    
  0A49  mov ax, word ptr es:[bx + 4]            
  0A4D  or ax, word ptr es:[bx + 6]             
  0A51  je 0xa63                                
  0A53  push word ptr es:[bx + 6]               
  0A57  push word ptr es:[bx + 4]               
  0A5B  lcall 0, 0xffff                         ; operator_delete_far
  0A60  add sp, 4                               
L_0A63:
  0A63  les bx, ptr [bp + 6]                    
  0A66  mov ax, word ptr es:[bx + 0x16]         
  0A6A  or ax, word ptr es:[bx + 0x18]          
  0A6E  je 0xa80                                
  0A70  push word ptr es:[bx + 0x18]            
  0A74  push word ptr es:[bx + 0x16]            
  0A78  lcall 0, 0xffff                         ; operator_delete_far
  0A7D  add sp, 4                               
L_0A80:
  0A80  les bx, ptr [bp + 6]                    
  0A83  mov ax, word ptr es:[bx + 0x1a]         
  0A87  or ax, word ptr es:[bx + 0x1c]          
  0A8B  je 0xa9d                                
  0A8D  push word ptr es:[bx + 0x1c]            
  0A91  push word ptr es:[bx + 0x1a]            
  0A95  lcall 0, 0xffff                         ; operator_delete_far
  0A9A  add sp, 4                               
L_0A9D:
  0A9D  les bx, ptr [bp + 6]                    
  0AA0  mov ax, word ptr es:[bx + 0x1e]         
  0AA4  or ax, word ptr es:[bx + 0x20]          
  0AA8  je 0xaba                                
  0AAA  push word ptr es:[bx + 0x20]            
  0AAE  push word ptr es:[bx + 0x1e]            
  0AB2  lcall 0, 0xffff                         ; operator_delete_far
  0AB7  add sp, 4                               
L_0ABA:
  0ABA  les bx, ptr [bp + 6]                    
  0ABD  mov ax, word ptr es:[bx + 0x58]         ; " Copyright 1994 Borland Intl."
  0AC1  or ax, word ptr es:[bx + 0x5a]          ; "opyright 1994 Borland Intl."
  0AC5  je 0xad7                                
  0AC7  push word ptr es:[bx + 0x5a]            ; "opyright 1994 Borland Intl."
  0ACB  push word ptr es:[bx + 0x58]            ; " Copyright 1994 Borland Intl."
  0ACF  lcall 0, 0xffff                         ; operator_delete_far
  0AD4  add sp, 4                               
L_0AD7:
  0AD7  les bx, ptr [bp + 6]                    
  0ADA  mov ax, word ptr es:[bx + 0x60]         ; "ht 1994 Borland Intl."
  0ADE  or ax, word ptr es:[bx + 0x62]          ; " 1994 Borland Intl."
  0AE2  je 0xaf4                                
  0AE4  push word ptr es:[bx + 0x62]            ; " 1994 Borland Intl."
  0AE8  push word ptr es:[bx + 0x60]            ; "ht 1994 Borland Intl."
  0AEC  lcall 0, 0xffff                         ; operator_delete_far
  0AF1  add sp, 4                               
L_0AF4:
  0AF4  les bx, ptr [bp + 6]                    
  0AF7  mov ax, word ptr es:[bx + 0x34]         
  0AFB  or ax, word ptr es:[bx + 0x36]          
  0AFF  je 0xb11                                
  0B01  push word ptr es:[bx + 0x36]            
  0B05  push word ptr es:[bx + 0x34]            
  0B09  lcall 0, 0xffff                         ; operator_delete_far
  0B0E  add sp, 4                               
L_0B11:
  0B11  les bx, ptr [bp + 6]                    
  0B14  mov ax, word ptr es:[bx + 0x38]         
  0B18  or ax, word ptr es:[bx + 0x3a]          
  0B1C  je 0xb3d                                
  0B1E  push word ptr es:[bx + 0x3a]            
  0B22  push word ptr es:[bx + 0x38]            
  0B26  lcall 0, 0xffff                         ; operator_delete_far
  0B2B  add sp, 4                               
  0B2E  les bx, ptr [bp + 6]                    
  0B31  mov word ptr es:[bx + 0x3a], 0          
  0B37  mov word ptr es:[bx + 0x38], 0          
L_0B3D:
  0B3D  les bx, ptr [bp + 6]                    
  0B40  mov ax, word ptr es:[bx + 0x12]         
  0B44  or ax, word ptr es:[bx + 0x14]          
  0B48  je 0xb69                                
  0B4A  push word ptr es:[bx + 0x14]            
  0B4E  push word ptr es:[bx + 0x12]            
  0B52  lcall 0, 0xffff                         ; operator_delete_far
  0B57  add sp, 4                               
  0B5A  les bx, ptr [bp + 6]                    
  0B5D  mov word ptr es:[bx + 0x14], 0          
  0B63  mov word ptr es:[bx + 0x12], 0          
L_0B69:
  0B69  les bx, ptr [bp + 6]                    
  0B6C  mov ax, word ptr es:[bx + 0x3c]         
  0B70  or ax, word ptr es:[bx + 0x3e]          
  0B74  je 0xb95                                
  0B76  push word ptr es:[bx + 0x3e]            
  0B7A  push word ptr es:[bx + 0x3c]            
  0B7E  lcall 0, 0xffff                         ; operator_delete_far
  0B83  add sp, 4                               
  0B86  les bx, ptr [bp + 6]                    
  0B89  mov word ptr es:[bx + 0x3e], 0          
  0B8F  mov word ptr es:[bx + 0x3c], 0          
L_0B95:
  0B95  les bx, ptr [bp + 6]                    
  0B98  mov ax, word ptr es:[bx + 0x44]         
  0B9C  or ax, word ptr es:[bx + 0x46]          
  0BA0  je 0xbc1                                
  0BA2  push word ptr es:[bx + 0x46]            
  0BA6  push word ptr es:[bx + 0x44]            
  0BAA  lcall 0, 0xffff                         ; operator_delete_far
  0BAF  add sp, 4                               
  0BB2  les bx, ptr [bp + 6]                    
  0BB5  mov word ptr es:[bx + 0x46], 0          
  0BBB  mov word ptr es:[bx + 0x44], 0          
L_0BC1:
  0BC1  les bx, ptr [bp + 6]                    
  0BC4  mov ax, word ptr es:[bx + 0x48]         
  0BC8  or ax, word ptr es:[bx + 0x4a]          
  0BCC  je 0xbed                                
  0BCE  push word ptr es:[bx + 0x4a]            
  0BD2  push word ptr es:[bx + 0x48]            
  0BD6  lcall 0, 0xffff                         ; operator_delete_far
  0BDB  add sp, 4                               
  0BDE  les bx, ptr [bp + 6]                    
  0BE1  mov word ptr es:[bx + 0x4a], 0          
  0BE7  mov word ptr es:[bx + 0x48], 0          
L_0BED:
  0BED  push 0                                  
  0BEF  push word ptr [bp + 8]                  
  0BF2  push word ptr [bp + 6]                  
  0BF5  lcall 0, 0xffff                         ; cObject::~cObject
  0BFA  add sp, 6                               
  0BFD  test byte ptr [bp + 0xa], 1             
  0C01  je 0xc11                                
  0C03  push word ptr [bp + 8]                  
  0C06  push word ptr [bp + 6]                  
  0C09  lcall 0, 0xffff                         ; operator_delete
  0C0E  add sp, 4                               
L_0C11:
  0C11  pop di                                  
  0C12  pop si                                  
  0C13  pop ds                                  
  0C14  pop bp                                  
  0C15  dec bp                                  
  0C16  retf                                    

;--- cMonth::Start (seg15:0C17) ------------------------------
  0C17  mov ax, ss                              
  0C19  nop                                     
  0C1A  inc bp                                  
  0C1B  push bp                                 
  0C1C  mov bp, sp                              
  0C1E  push ds                                 
  0C1F  mov ds, ax                              
  0C21  push si                                 
  0C22  push di                                 
  0C23  les bx, ptr [bp + 6]                    
  0C26  mov word ptr es:[bx + 0x4c], 0          ; "orland C++ - Copyright 1994 Borland Intl."
  0C2C  push word ptr [bp + 8]                  
  0C2F  push bx                                 
  0C30  nop                                     
  0C31  push cs                                 
  0C32  call 0x1c30                             
  0C35  add sp, 4                               
  0C38  push word ptr [bp + 8]                  
  0C3B  push word ptr [bp + 6]                  
  0C3E  nop                                     
  0C3F  push cs                                 
  0C40  call 0x209e                             
  0C43  add sp, 4                               
  0C46  pop di                                  
  0C47  pop si                                  
  0C48  pop ds                                  
  0C49  pop bp                                  
  0C4A  dec bp                                  
  0C4B  retf                                    

;--- cMonth::Redraw (seg15:0C4C) ------------------------------
  0C4C  mov ax, ss                              
  0C4E  nop                                     
  0C4F  inc bp                                  
  0C50  push bp                                 
  0C51  mov bp, sp                              
  0C53  push ds                                 
  0C54  mov ds, ax                              
  0C56  push si                                 
  0C57  push di                                 
  0C58  les bx, ptr [bp + 6]                    
  0C5B  cmp word ptr es:[bx + 0x4c], 0          ; "orland C++ - Copyright 1994 Borland Intl."
  0C60  je 0xc79                                
  0C62  push word ptr es:[bx + 0x14]            
  0C66  push word ptr es:[bx + 0x12]            
  0C6A  push word ptr es:[bx + 0x2a]            
  0C6E  push word ptr es:[bx + 0x28]            
  0C72  lcall 0, 0xffff                         ; FillScreenBlack
  0C77  jmp 0xc88                               
L_0C79:
  0C79  push 0                                  
  0C7B  push 0                                  
  0C7D  push word ptr [bp + 8]                  
  0C80  push word ptr [bp + 6]                  
  0C83  nop                                     
  0C84  push cs                                 
  0C85  call 0xf22                              
L_0C88:
  0C88  add sp, 8                               
  0C8B  pop di                                  
  0C8C  pop si                                  
  0C8D  pop ds                                  
  0C8E  pop bp                                  
  0C8F  dec bp                                  
  0C90  retf                                    

;--- cMonth::Render (seg15:0C91) ------------------------------
  0C91  mov ax, ss                              
  0C93  nop                                     
  0C94  inc bp                                  
  0C95  push bp                                 
  0C96  mov bp, sp                              
  0C98  push ds                                 
  0C99  mov ds, ax                              
  0C9B  push si                                 
  0C9C  push di                                 
  0C9D  les bx, ptr [bp + 6]                    
  0CA0  push word ptr es:[bx + 0x54]            ; "++ - Copyright 1994 Borland Intl."
  0CA4  push word ptr es:[bx + 0x52]            ; " C++ - Copyright 1994 Borland Intl."
  0CA8  push word ptr [bp + 8]                  
  0CAB  push bx                                 
  0CAC  nop                                     
  0CAD  push cs                                 
  0CAE  call 0xea0                              
  0CB1  add sp, 8                               
  0CB4  push word ptr [bp + 8]                  
  0CB7  push word ptr [bp + 6]                  
  0CBA  les bx, ptr [bp + 6]                    
  0CBD  mov bx, word ptr es:[bx + 2]            
  0CC1  lcall [bx + 0x18]                       
  0CC4  add sp, 4                               
  0CC7  cmp word ptr [bp + 0xa], 0              
  0CCB  je 0xd1f                                
  0CCD  les bx, ptr [bp + 6]                    
  0CD0  push word ptr es:[bx + 0x14]            
  0CD4  push word ptr es:[bx + 0x12]            
  0CD8  lcall 0, 0xffff                         ; cRect::Top
  0CDD  add sp, 4                               
  0CE0  push ax                                 
  0CE1  les bx, ptr [bp + 6]                    
  0CE4  push word ptr es:[bx + 0x14]            
  0CE8  push word ptr es:[bx + 0x12]            
  0CEC  lcall 0, 0xffff                         ; cRect::Left
  0CF1  add sp, 4                               
  0CF4  push ax                                 
  0CF5  les bx, ptr [bp + 6]                    
  0CF8  push word ptr es:[bx + 0x54]            ; "++ - Copyright 1994 Borland Intl."
  0CFC  push word ptr es:[bx + 0x52]            ; " C++ - Copyright 1994 Borland Intl."
  0D00  lcall 0, 0xffff                         ; cRgn::Offset
  0D05  add sp, 8                               
  0D08  les bx, ptr [bp + 6]                    
  0D0B  push word ptr es:[bx + 0x54]            ; "++ - Copyright 1994 Borland Intl."
  0D0F  push word ptr es:[bx + 0x52]            ; " C++ - Copyright 1994 Borland Intl."
  0D13  push word ptr [bp + 8]                  
  0D16  push bx                                 
  0D17  nop                                     
  0D18  push cs                                 
  0D19  call 0xf22                              
  0D1C  add sp, 8                               
L_0D1F:
  0D1F  les bx, ptr [bp + 6]                    
  0D22  push word ptr es:[bx + 0x54]            ; "++ - Copyright 1994 Borland Intl."
  0D26  push word ptr es:[bx + 0x52]            ; " C++ - Copyright 1994 Borland Intl."
  0D2A  lcall 0, 0xffff                         ; cRgn::Clear
  0D2F  add sp, 4                               
  0D32  pop di                                  
  0D33  pop si                                  
  0D34  pop ds                                  
  0D35  pop bp                                  
  0D36  dec bp                                  
  0D37  retf                                    

;--- cMonth::vf4 (seg15:0D38) ------------------------------
  0D38  mov ax, ss                              
  0D3A  nop                                     
  0D3B  inc bp                                  
  0D3C  push bp                                 
  0D3D  mov bp, sp                              
  0D3F  push ds                                 
  0D40  mov ds, ax                              
  0D42  sub sp, 4                               
  0D45  push si                                 
  0D46  push di                                 
  0D47  les bx, ptr [bp + 6]                    
  0D4A  cmp word ptr es:[bx + 0x4c], 0          ; "orland C++ - Copyright 1994 Borland Intl."
  0D4F  je 0xd62                                
  0D51  push word ptr [bp + 8]                  
  0D54  push bx                                 
  0D55  mov bx, word ptr es:[bx + 2]            
  0D59  lcall [bx + 0xc]                        
  0D5C  add sp, 4                               
  0D5F  jmp 0xe06                               
L_0D62:
  0D62  les bx, ptr [bp + 6]                    
  0D65  push word ptr es:[bx + 0x26]            
  0D69  push word ptr es:[bx + 0x24]            
  0D6D  lcall 0, 0xffff                         ; SceneTimeOfMonth
  0D72  add sp, 4                               
  0D75  mov word ptr [bp - 4], dx               
  0D78  mov word ptr [bp - 6], ax               
  0D7B  les bx, ptr [bp + 6]                    
  0D7E  push word ptr es:[bx + 0x54]            ; "++ - Copyright 1994 Borland Intl."
  0D82  push word ptr es:[bx + 0x52]            ; " C++ - Copyright 1994 Borland Intl."
  0D86  lcall 0, 0xffff                         ; cRgn::IsEmpty
  0D8B  add sp, 4                               
  0D8E  or ax, ax                               
  0D90  je 0xde9                                
  0D92  push word ptr [bp - 4]                  
  0D95  push word ptr [bp - 6]                  
  0D98  push word ptr [bp + 8]                  
  0D9B  push word ptr [bp + 6]                  
  0D9E  nop                                     
  0D9F  push cs                                 
  0DA0  call 0x1f5c                             
  0DA3  add sp, 8                               
  0DA6  push word ptr [bp - 4]                  
  0DA9  push word ptr [bp - 6]                  
  0DAC  push word ptr [bp + 8]                  
  0DAF  push word ptr [bp + 6]                  
  0DB2  nop                                     
  0DB3  push cs                                 
  0DB4  call 0x198f                             
  0DB7  add sp, 8                               
  0DBA  push word ptr [bp - 4]                  
  0DBD  push word ptr [bp - 6]                  
  0DC0  push word ptr [bp + 8]                  
  0DC3  push word ptr [bp + 6]                  
  0DC6  nop                                     
  0DC7  push cs                                 
  0DC8  call 0x1e89                             
  0DCB  add sp, 8                               
  0DCE  push word ptr [bp - 4]                  
  0DD1  push word ptr [bp - 6]                  
  0DD4  push word ptr [bp + 8]                  
  0DD7  push word ptr [bp + 6]                  
  0DDA  les bx, ptr [bp + 6]                    
  0DDD  mov bx, word ptr es:[bx + 2]            
  0DE1  lcall [bx + 0x28]                       
  0DE4  add sp, 8                               
  0DE7  jmp 0xe06                               
L_0DE9:
  0DE9  push word ptr [bp + 8]                  
  0DEC  push word ptr [bp + 6]                  
  0DEF  nop                                     
  0DF0  push cs                                 
  0DF1  call 0x200f                             
  0DF4  add sp, 4                               
  0DF7  push 1                                  
  0DF9  push word ptr [bp + 8]                  
  0DFC  push word ptr [bp + 6]                  
  0DFF  push cs                                 
  0E00  call 0xc91                              
  0E03  add sp, 6                               
L_0E06:
  0E06  pop di                                  
  0E07  pop si                                  
  0E08  pop cx                                  
  0E09  pop cx                                  
  0E0A  pop ds                                  
  0E0B  pop bp                                  
  0E0C  dec bp                                  
  0E0D  retf                                    

;--- cMonth::Reapply (seg15:0E0E) ------------------------------
  0E0E  mov ax, ss                              
  0E10  nop                                     
  0E11  inc bp                                  
  0E12  push bp                                 
  0E13  mov bp, sp                              
  0E15  push ds                                 
  0E16  mov ds, ax                              
  0E18  push si                                 
  0E19  push di                                 
  0E1A  les bx, ptr [bp + 6]                    
  0E1D  push word ptr es:[bx + 0x14]            
  0E21  push word ptr es:[bx + 0x12]            
  0E25  push word ptr es:[bx + 0x2a]            
  0E29  push word ptr es:[bx + 0x28]            
  0E2D  lcall 0, 0xffff                         ; FillScreenBlack
  0E32  add sp, 8                               
  0E35  les bx, ptr [bp + 6]                    
  0E38  push word ptr es:[bx + 0x26]            
  0E3C  push word ptr es:[bx + 0x24]            
  0E40  lcall 0, 0xffff                         ; SceneTimeOfDay
  0E45  add sp, 4                               
  0E48  push dx                                 
  0E49  push ax                                 
  0E4A  push word ptr [bp + 8]                  
  0E4D  push word ptr [bp + 6]                  
  0E50  nop                                     
  0E51  push cs                                 
  0E52  call 0x1e89                             
  0E55  add sp, 8                               
  0E58  pop di                                  
  0E59  pop si                                  
  0E5A  pop ds                                  
  0E5B  pop bp                                  
  0E5C  dec bp                                  
  0E5D  retf                                    

;--- cMonth::SetCycleSetId (seg15:0E5E) ------------------------------
  0E5E  mov ax, ss                              
  0E60  nop                                     
  0E61  inc bp                                  
  0E62  push bp                                 
  0E63  mov bp, sp                              
  0E65  push ds                                 
  0E66  mov ds, ax                              
  0E68  push si                                 
  0E69  push di                                 
  0E6A  les bx, ptr [bp + 6]                    
  0E6D  mov ax, word ptr [bp + 0xa]             
  0E70  mov word ptr es:[bx + 0x10], ax         
  0E74  mov ax, word ptr es:[bx + 0x30]         
  0E78  or ax, word ptr es:[bx + 0x32]          
  0E7C  je 0xe9a                                
  0E7E  push word ptr es:[bx + 0xa]             
  0E82  push word ptr es:[bx + 8]               
  0E86  push word ptr es:[bx + 0x10]            
  0E8A  push word ptr es:[bx + 0x32]            
  0E8E  push word ptr es:[bx + 0x30]            
  0E92  lcall 0, 0xffff                         ; cArtFile::LoadCycleList
  0E97  add sp, 0xa                             
L_0E9A:
  0E9A  pop di                                  
  0E9B  pop si                                  
  0E9C  pop ds                                  
  0E9D  pop bp                                  
  0E9E  dec bp                                  
  0E9F  retf                                    

;--- cMonth::RestoreBackdrop (seg15:0EA0) ------------------------------
  0EA0  mov ax, ss                              
  0EA2  nop                                     
  0EA3  inc bp                                  
  0EA4  push bp                                 
  0EA5  mov bp, sp                              
  0EA7  push ds                                 
  0EA8  mov ds, ax                              
  0EAA  push si                                 
  0EAB  push di                                 
  0EAC  mov ax, word ptr [bp + 0xa]             
  0EAF  or ax, word ptr [bp + 0xc]              
  0EB2  je 0xf01                                
  0EB4  push word ptr [bp + 0xc]                
  0EB7  push word ptr [bp + 0xa]                
  0EBA  les bx, ptr [bp + 6]                    
  0EBD  push word ptr es:[bx + 0x18]            
  0EC1  push word ptr es:[bx + 0x16]            
  0EC5  lcall 0, 0xffff                         ; cImage::Rect
  0ECA  add sp, 4                               
  0ECD  push dx                                 
  0ECE  push ax                                 
  0ECF  les bx, ptr [bp + 6]                    
  0ED2  push word ptr es:[bx + 0x1c]            
  0ED6  push word ptr es:[bx + 0x1a]            
  0EDA  lcall 0, 0xffff                         ; cImage::Rect
  0EDF  add sp, 4                               
  0EE2  push dx                                 
  0EE3  push ax                                 
  0EE4  les bx, ptr [bp + 6]                    
  0EE7  push word ptr es:[bx + 0x18]            
  0EEB  push word ptr es:[bx + 0x16]            
  0EEF  push word ptr es:[bx + 0x1c]            
  0EF3  push word ptr es:[bx + 0x1a]            
  0EF7  lcall 0, 0xffff                         ; BlitClippedRgn
  0EFC  add sp, 0x14                            
  0EFF  jmp 0xf1c                               
L_0F01:
  0F01  les bx, ptr [bp + 6]                    
  0F04  push word ptr es:[bx + 0x18]            
  0F08  push word ptr es:[bx + 0x16]            
  0F0C  push word ptr es:[bx + 0x1c]            
  0F10  push word ptr es:[bx + 0x1a]            
  0F14  lcall 0, 0xffff                         ; CopyImage
  0F19  add sp, 8                               
L_0F1C:
  0F1C  pop di                                  
  0F1D  pop si                                  
  0F1E  pop ds                                  
  0F1F  pop bp                                  
  0F20  dec bp                                  
  0F21  retf                                    

;--- cMonth::Present (seg15:0F22) ------------------------------
  0F22  mov ax, ss                              
  0F24  nop                                     
  0F25  inc bp                                  
  0F26  push bp                                 
  0F27  mov bp, sp                              
  0F29  push ds                                 
  0F2A  mov ds, ax                              
  0F2C  push si                                 
  0F2D  push di                                 
  0F2E  mov ax, word ptr [bp + 0xa]             
  0F31  or ax, word ptr [bp + 0xc]              
  0F34  je 0xf76                                
  0F36  push word ptr [bp + 0xc]                
  0F39  push word ptr [bp + 0xa]                
  0F3C  les bx, ptr [bp + 6]                    
  0F3F  push word ptr es:[bx + 0x14]            
  0F43  push word ptr es:[bx + 0x12]            
  0F47  push word ptr es:[bx + 0x18]            
  0F4B  push word ptr es:[bx + 0x16]            
  0F4F  lcall 0, 0xffff                         ; cImage::Rect
  0F54  add sp, 4                               
  0F57  push dx                                 
  0F58  push ax                                 
  0F59  les bx, ptr [bp + 6]                    
  0F5C  push word ptr es:[bx + 0x2a]            
  0F60  push word ptr es:[bx + 0x28]            
  0F64  push word ptr es:[bx + 0x18]            
  0F68  push word ptr es:[bx + 0x16]            
  0F6C  lcall 0, 0xffff                         ; MarkBlitDirtyRgn
  0F71  add sp, 0x14                            
  0F74  jmp 0xfb0                               
L_0F76:
  0F76  push 0                                  
  0F78  les bx, ptr [bp + 6]                    
  0F7B  push word ptr es:[bx + 0x14]            
  0F7F  push word ptr es:[bx + 0x12]            
  0F83  push word ptr es:[bx + 0x18]            
  0F87  push word ptr es:[bx + 0x16]            
  0F8B  lcall 0, 0xffff                         ; cImage::Rect
  0F90  add sp, 4                               
  0F93  push dx                                 
  0F94  push ax                                 
  0F95  les bx, ptr [bp + 6]                    
  0F98  push word ptr es:[bx + 0x2a]            
  0F9C  push word ptr es:[bx + 0x28]            
  0FA0  push word ptr es:[bx + 0x18]            
  0FA4  push word ptr es:[bx + 0x16]            
  0FA8  lcall 0, 0xffff                         ; MarkBlitDirty
  0FAD  add sp, 0x12                            
L_0FB0:
  0FB0  pop di                                  
  0FB1  pop si                                  
  0FB2  pop ds                                  
  0FB3  pop bp                                  
  0FB4  dec bp                                  
  0FB5  retf                                    

;--- cMonth::SetWindow (seg15:0FB6) ------------------------------
  0FB6  mov ax, ss                              
  0FB8  nop                                     
  0FB9  inc bp                                  
  0FBA  push bp                                 
  0FBB  mov bp, sp                              
  0FBD  push ds                                 
  0FBE  mov ds, ax                              
  0FC0  push si                                 
  0FC1  push di                                 
  0FC2  les bx, ptr [bp + 6]                    
  0FC5  mov dx, word ptr [bp + 0xc]             
  0FC8  mov ax, word ptr [bp + 0xa]             
  0FCB  mov word ptr es:[bx + 0x2a], dx         
  0FCF  mov word ptr es:[bx + 0x28], ax         
  0FD3  pop di                                  
  0FD4  pop si                                  
  0FD5  pop ds                                  
  0FD6  pop bp                                  
  0FD7  dec bp                                  
  0FD8  retf                                    

;--- cMonth::SetTime (seg15:0FD9) ------------------------------
  0FD9  mov ax, ss                              
  0FDB  nop                                     
  0FDC  inc bp                                  
  0FDD  push bp                                 
  0FDE  mov bp, sp                              
  0FE0  push ds                                 
  0FE1  mov ds, ax                              
  0FE3  push si                                 
  0FE4  push di                                 
  0FE5  les bx, ptr [bp + 6]                    
  0FE8  mov dx, word ptr [bp + 0xc]             
  0FEB  mov ax, word ptr [bp + 0xa]             
  0FEE  mov word ptr es:[bx + 0x26], dx         
  0FF2  mov word ptr es:[bx + 0x24], ax         
  0FF6  mov ax, word ptr es:[bx + 0x2c]         
  0FFA  or ax, word ptr es:[bx + 0x2e]          
  0FFE  je 0x1020                               
  1000  push word ptr es:[bx + 0x26]            
  1004  push word ptr es:[bx + 0x24]            
  1008  lcall 0, 0xffff                         ; SceneTimeOfDay
  100D  add sp, 4                               
  1010  push dx                                 
  1011  push ax                                 
  1012  push word ptr [bp + 8]                  
  1015  push word ptr [bp + 6]                  
  1018  nop                                     
  1019  push cs                                 
  101A  call 0x1e89                             
  101D  add sp, 8                               
L_1020:
  1020  pop di                                  
  1021  pop si                                  
  1022  pop ds                                  
  1023  pop bp                                  
  1024  dec bp                                  
  1025  retf                                    

;--- cMonth::DrawEffects (seg15:1026) ------------------------------
  1026  mov ax, ss                              
  1028  nop                                     
  1029  push ds                                 
  102A  mov ds, ax                              
  102C  push si                                 
  102D  push di                                 
  102E  pop di                                  
  102F  pop si                                  
  1030  pop ds                                  
  1031  retf                                    

;--- FindColorEventAtOrAfter (seg15:1032) ------------------------------
  1032  mov ax, ss                              
  1034  nop                                     
  1035  inc bp                                  
  1036  push bp                                 
  1037  mov bp, sp                              
  1039  push ds                                 
  103A  mov ds, ax                              
  103C  sub sp, 8                               
  103F  push si                                 
  1040  push di                                 
  1041  push word ptr [bp + 0x10]               
  1044  push word ptr [bp + 0xe]                
  1047  lcall 0, 0xffff                         ; cList::Count
  104C  add sp, 4                               
  104F  mov word ptr [bp - 6], ax               
  1052  push 0                                  
  1054  push word ptr [bp + 0x10]               
  1057  push word ptr [bp + 0xe]                
  105A  les bx, ptr [bp + 0xe]                  
  105D  mov bx, word ptr es:[bx + 2]            
  1061  lcall [bx + 0xc]                        
  1064  add sp, 6                               
  1067  mov word ptr [bp - 8], dx               
  106A  mov word ptr [bp - 0xa], ax             
  106D  les bx, ptr [bp - 0xa]                  
  1070  mov dx, word ptr es:[bx + 6]            
  1074  mov ax, word ptr es:[bx + 4]            
  1078  cmp dx, word ptr [bp + 0xc]             
  107B  jl 0x1084                               
  107D  jne 0x10be                              
  107F  cmp ax, word ptr [bp + 0xa]             
  1082  jae 0x10be                              
L_1084:
  1084  mov word ptr [bp - 4], 1                
  1089  jmp 0x10e9                              
L_108B:
  108B  push word ptr [bp - 4]                  
  108E  push word ptr [bp + 0x10]               
  1091  push word ptr [bp + 0xe]                
  1094  les bx, ptr [bp + 0xe]                  
  1097  mov bx, word ptr es:[bx + 2]            
  109B  lcall [bx + 0xc]                        
  109E  add sp, 6                               
  10A1  mov word ptr [bp - 8], dx               
  10A4  mov word ptr [bp - 0xa], ax             
  10A7  les bx, ptr [bp - 0xa]                  
  10AA  mov dx, word ptr es:[bx + 6]            
  10AE  mov ax, word ptr es:[bx + 4]            
  10B2  cmp dx, word ptr [bp + 0xc]             
  10B5  jl 0x10c6                               
  10B7  jne 0x10be                              
  10B9  cmp ax, word ptr [bp + 0xa]             
  10BC  jb 0x10c6                               
L_10BE:
  10BE  mov dx, word ptr [bp - 8]               
  10C1  mov ax, word ptr [bp - 0xa]             
  10C4  jmp 0x10f5                              
L_10C6:
  10C6  mov ax, word ptr [bp - 6]               
  10C9  dec ax                                  
  10CA  cmp ax, word ptr [bp - 4]               
  10CD  jne 0x10e6                              
  10CF  push 0                                  
  10D1  push word ptr [bp + 0x10]               
  10D4  push word ptr [bp + 0xe]                
  10D7  les bx, ptr [bp + 0xe]                  
  10DA  mov bx, word ptr es:[bx + 2]            
  10DE  lcall [bx + 0xc]                        
  10E1  add sp, 6                               
  10E4  jmp 0x10f5                              
L_10E6:
  10E6  inc word ptr [bp - 4]                   
L_10E9:
  10E9  mov ax, word ptr [bp - 4]               
  10EC  cmp ax, word ptr [bp - 6]               
  10EF  jl 0x108b                               
  10F1  xor dx, dx                              
  10F3  xor ax, ax                              
L_10F5:
  10F5  pop di                                  
  10F6  pop si                                  
  10F7  lea sp, [bp - 2]                        
  10FA  pop ds                                  
  10FB  pop bp                                  
  10FC  dec bp                                  
  10FD  retf                                    

;--- sub_15_10FE (seg15:10FE) ------------------------------
  10FE  db 0xff                                 
  10FF  inc word ptr [bx + si]                  
  1101  add byte ptr [bx - 0x5e0], al           
  1105  inc word ptr [bx + si]                  
  1107  add byte ptr [bx + si], al              
  1109  add byte ptr [bx + si], al              
  110B  add bh, bh                              ; seg15:2133
  110D  inc word ptr [bx + si]                  
  110F  add byte ptr [bx - 0x9e0], al           
  1113  inc word ptr [bx + si]                  
  1115  add byte ptr [bx + si], al              
  1117  add byte ptr [bx + si], al              
  1119  add byte ptr [bx + si], al              
  111B  add byte ptr [bx + si], al              
  111D  add al, bl                              
  111F  inc word ptr [bx + si]                  
  1121  add byte ptr [di], al                   
  1123  add byte ptr [bx + si], al              
  1125  add bh, bh                              
  1127  inc word ptr [0x500]                    
  112B  add byte ptr [bx + si], al              
  112D  add bh, bh                              ; seg15:10FE
  112F  inc word ptr [bx + si]                  
  1131  add byte ptr [di], al                   
  1133  add byte ptr [bx + si], al              
  1135  add bh, bh                              
  1137  call word ptr [0x500]                   
  113B  add byte ptr [bx + si], al              
  113D  add bh, bh                              ; seg15:110C
  113F  dec word ptr [si - 0x6f30]              
  1143  inc bp                                  
  1144  push bp                                 
  1145  mov bp, sp                              
  1147  push ds                                 
  1148  mov ds, ax                              
  114A  sub sp, 0x7a                            
  114D  push si                                 
  114E  push di                                 
  114F  mov ax, 0xffff                          ; SEG cMonth::Init
  1152  mov bx, 0xffff                          ; seg15:111A
  1155  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  115A  mov word ptr [bp - 0x3a], 0             
  115F  mov word ptr [bp - 0x3c], 0             
  1164  mov word ptr [bp - 0x3e], 0             
  1169  mov word ptr [bp - 0x40], 0             
  116E  push ss                                 
  116F  lea ax, [bp - 0x5e]                     ; "ight 1994 Borland Intl."
  1172  push ax                                 
  1173  lcall 0, 0xffff                         ; PushErrorFrame
  1178  add sp, 4                               
  117B  push ss                                 
  117C  lea ax, [bp - 0x5c]                     ; "yright 1994 Borland Intl."
  117F  push ax                                 
  1180  lcall 0, 0xffff                         ; rtl_setjmp
  1185  or ax, ax                               
  1187  je 0x118c                               
  1189  jmp 0x182b                              
L_118C:
  118C  push word ptr [bp + 0x10]               
  118F  push word ptr [bp + 0xe]                
  1192  lcall 0, 0xffff                         ; cList::Count
  1197  add sp, 4                               
  119A  mov word ptr [bp - 0x2e], ax            
  119D  push 0                                  
  119F  push word ptr [bp + 0x10]               
  11A2  push word ptr [bp + 0xe]                
  11A5  les bx, ptr [bp + 0xe]                  
  11A8  mov bx, word ptr es:[bx + 2]            
  11AC  lcall [bx + 0xc]                        
  11AF  add sp, 6                               
  11B2  mov word ptr [bp - 0x32], dx            
  11B5  mov word ptr [bp - 0x34], ax            
  11B8  les bx, ptr [bp - 0x34]                 
  11BB  mov dx, word ptr es:[bx + 6]            
  11BF  mov ax, word ptr es:[bx + 4]            
  11C3  cmp dx, word ptr [bp + 0xc]             
  11C6  jl 0x11cf                               
  11C8  jne 0x1232                              
  11CA  cmp ax, word ptr [bp + 0xa]             
  11CD  jae 0x1232                              
L_11CF:
  11CF  mov word ptr [bp - 0x2c], 1             
  11D4  jmp 0x123d                              
L_11D6:
  11D6  push word ptr [bp - 0x2c]               
  11D9  push word ptr [bp + 0x10]               
  11DC  push word ptr [bp + 0xe]                
  11DF  les bx, ptr [bp + 0xe]                  
  11E2  mov bx, word ptr es:[bx + 2]            
  11E6  lcall [bx + 0xc]                        
  11E9  add sp, 6                               
  11EC  mov word ptr [bp - 0x32], dx            
  11EF  mov word ptr [bp - 0x34], ax            
  11F2  les bx, ptr [bp - 0x34]                 
  11F5  mov dx, word ptr es:[bx + 6]            
  11F9  mov ax, word ptr es:[bx + 4]            
  11FD  cmp dx, word ptr [bp + 0xc]             
  1200  jl 0x1229                               
  1202  jne 0x1209                              
  1204  cmp ax, word ptr [bp + 0xa]             
  1207  jb 0x1229                               
L_1209:
  1209  mov ax, word ptr [bp - 0x2c]            
  120C  dec ax                                  
  120D  push ax                                 
  120E  push word ptr [bp + 0x10]               
  1211  push word ptr [bp + 0xe]                
  1214  les bx, ptr [bp + 0xe]                  
  1217  mov bx, word ptr es:[bx + 2]            
  121B  lcall [bx + 0xc]                        
  121E  add sp, 6                               
L_1221:
  1221  mov word ptr [bp - 0x36], dx            
  1224  mov word ptr [bp - 0x38], ax            
  1227  jmp 0x1245                              
L_1229:
  1229  mov ax, word ptr [bp - 0x2e]            
  122C  dec ax                                  
  122D  cmp ax, word ptr [bp - 0x2c]            
  1230  jne 0x123a                              
L_1232:
  1232  mov dx, word ptr [bp - 0x32]            
  1235  mov ax, word ptr [bp - 0x34]            
  1238  jmp 0x1221                              
L_123A:
  123A  inc word ptr [bp - 0x2c]                
L_123D:
  123D  mov ax, word ptr [bp - 0x2c]            
  1240  cmp ax, word ptr [bp - 0x2e]            
  1243  jl 0x11d6                               
L_1245:
  1245  les bx, ptr [bp + 6]                    
  1248  mov dx, word ptr es:[bx + 0x5e]         ; "ight 1994 Borland Intl."
  124C  mov ax, word ptr es:[bx + 0x5c]         ; "yright 1994 Borland Intl."
  1250  cmp dx, word ptr [bp - 0x36]            
  1253  jne 0x125d                              
  1255  cmp ax, word ptr [bp - 0x38]            
  1258  jne 0x125d                              
  125A  jmp 0x1513                              
L_125D:
  125D  les bx, ptr [bp + 6]                    
  1260  mov ax, word ptr es:[bx + 0x58]         ; " Copyright 1994 Borland Intl."
  1264  or ax, word ptr es:[bx + 0x5a]          ; "opyright 1994 Borland Intl."
  1268  je 0x1289                               
  126A  push word ptr es:[bx + 0x5a]            ; "opyright 1994 Borland Intl."
  126E  push word ptr es:[bx + 0x58]            ; " Copyright 1994 Borland Intl."
  1272  lcall 0, 0xffff                         ; operator_delete_far
  1277  add sp, 4                               
  127A  les bx, ptr [bp + 6]                    
  127D  mov word ptr es:[bx + 0x5a], 0          ; "opyright 1994 Borland Intl."
  1283  mov word ptr es:[bx + 0x58], 0          ; " Copyright 1994 Borland Intl."
L_1289:
  1289  les bx, ptr [bp + 6]                    
  128C  mov word ptr es:[bx + 0x5e], 0          ; "ight 1994 Borland Intl."
  1292  mov word ptr es:[bx + 0x5c], 0          ; "yright 1994 Borland Intl."
  1298  mov dx, word ptr es:[bx + 0x66]         ; "4 Borland Intl."
  129C  mov ax, word ptr es:[bx + 0x64]         ; "994 Borland Intl."
  12A0  cmp dx, word ptr [bp - 0x36]            
  12A3  jne 0x12d2                              
  12A5  cmp ax, word ptr [bp - 0x38]            
  12A8  jne 0x12d2                              
  12AA  mov dx, word ptr es:[bx + 0x62]         ; " 1994 Borland Intl."
  12AE  mov ax, word ptr es:[bx + 0x60]         ; "ht 1994 Borland Intl."
  12B2  mov word ptr es:[bx + 0x5a], dx         ; "opyright 1994 Borland Intl."
  12B6  mov word ptr es:[bx + 0x58], ax         ; " Copyright 1994 Borland Intl."
  12BA  mov word ptr es:[bx + 0x62], 0          ; " 1994 Borland Intl."
  12C0  mov word ptr es:[bx + 0x60], 0          ; "ht 1994 Borland Intl."
  12C6  mov word ptr es:[bx + 0x66], 0          ; "4 Borland Intl."
  12CC  mov word ptr es:[bx + 0x64], 0          ; "994 Borland Intl."
L_12D2:
  12D2  les bx, ptr [bp + 6]                    
  12D5  mov ax, word ptr es:[bx + 0x58]         ; " Copyright 1994 Borland Intl."
  12D9  or ax, word ptr es:[bx + 0x5a]          ; "opyright 1994 Borland Intl."
  12DD  je 0x12e2                               
  12DF  jmp 0x14fc                              
L_12E2:
  12E2  push 8                                  
  12E4  lcall 0, 0xffff                         ; operator_new
  12E9  pop cx                                  
  12EA  mov word ptr [bp - 4], dx               
  12ED  mov word ptr [bp - 6], ax               
  12F0  or ax, dx                               
  12F2  je 0x1331                               
  12F4  mov word ptr [bp - 0x1c], 0xe           
  12F9  les bx, ptr [bp - 6]                    
  12FC  mov word ptr es:[bx + 2], 0x82c9        
  1302  add word ptr ss:[0x10], 1               
  1308  adc word ptr ss:[0x12], 0               
  130E  mov word ptr es:[bx + 2], 0x89c6        
  1314  add word ptr ss:[0x10], 1               
  131A  adc word ptr ss:[0x12], 0               
  1320  sub word ptr ss:[0x10], 2               
  1326  sbb word ptr ss:[0x12], 0               
  132C  mov word ptr [bp - 0x1c], 6             
L_1331:
  1331  mov dx, word ptr [bp - 4]               
  1334  mov ax, word ptr [bp - 6]               
  1337  push dx                                 
  1338  push ax                                 
  1339  lcall 0, 0xffff                         ; ConstructObject
  133E  add sp, 4                               
  1341  les bx, ptr [bp + 6]                    
  1344  mov word ptr es:[bx + 0x5a], dx         ; "opyright 1994 Borland Intl."
  1348  mov word ptr es:[bx + 0x58], ax         ; " Copyright 1994 Borland Intl."
  134C  push dx                                 
  134D  push ax                                 
  134E  lcall 0, 0xffff                         ; CheckAlloc
  1353  add sp, 4                               
  1356  push ss                                 
  1357  lea ax, [bp - 0x7c]                     
  135A  push ax                                 
  135B  lcall 0, 0xffff                         ; PushErrorFrame
  1360  add sp, 4                               
  1363  push ss                                 
  1364  lea ax, [bp - 0x7a]                     
  1367  push ax                                 
  1368  lcall 0, 0xffff                         ; rtl_setjmp
  136D  or ax, ax                               
  136F  je 0x1374                               
  1371  jmp 0x1471                              
L_1374:
  1374  les bx, ptr [bp - 0x38]                 
  1377  cmp word ptr es:[bx + 0xa], 0           
  137C  jne 0x1381                              
  137E  jmp 0x1444                              
L_1381:
  1381  push word ptr es:[bx + 8]               
  1385  les bx, ptr [bp + 6]                    
  1388  push word ptr es:[bx + 0x32]            
  138C  push word ptr es:[bx + 0x30]            
  1390  lcall 0, 0xffff                         ; cArtFile::LoadColorTable
  1395  add sp, 6                               
  1398  mov word ptr [bp - 0x3a], dx            
  139B  mov word ptr [bp - 0x3c], ax            
  139E  les bx, ptr [bp - 0x38]                 
  13A1  push word ptr es:[bx + 0xa]             
  13A5  les bx, ptr [bp + 6]                    
  13A8  push word ptr es:[bx + 0x32]            
  13AC  push word ptr es:[bx + 0x30]            
  13B0  lcall 0, 0xffff                         ; cArtFile::LoadColorTable
  13B5  add sp, 6                               
  13B8  mov word ptr [bp - 0x3e], dx            
  13BB  mov word ptr [bp - 0x40], ax            
  13BE  push 0x100                              
  13C1  les bx, ptr [bp + 6]                    
  13C4  push word ptr es:[bx + 0x5a]            ; "opyright 1994 Borland Intl."
  13C8  push word ptr es:[bx + 0x58]            ; " Copyright 1994 Borland Intl."
  13CC  lcall 0, 0xffff                         ; cColorTable::Resize
  13D1  add sp, 6                               
  13D4  les bx, ptr [bp - 0x38]                 
  13D7  push word ptr es:[bx + 0xc]             
  13DB  les bx, ptr [bp + 6]                    
  13DE  push word ptr es:[bx + 0x5a]            ; "opyright 1994 Borland Intl."
  13E2  push word ptr es:[bx + 0x58]            ; " Copyright 1994 Borland Intl."
  13E6  push word ptr [bp - 0x3e]               
  13E9  push word ptr [bp - 0x40]               
  13EC  push word ptr [bp - 0x3a]               
  13EF  push word ptr [bp - 0x3c]               
  13F2  push word ptr es:[bx + 0x20]            
  13F6  push word ptr es:[bx + 0x1e]            
  13FA  lcall 0, 0xffff                         ; cFader::Blend
  13FF  add sp, 0x12                            
  1402  mov ax, word ptr [bp - 0x3c]            
  1405  or ax, word ptr [bp - 0x3a]             
  1408  je 0x1422                               
  140A  push word ptr [bp - 0x3a]               
  140D  push word ptr [bp - 0x3c]               
  1410  lcall 0, 0xffff                         ; operator_delete_far
  1415  add sp, 4                               
  1418  mov word ptr [bp - 0x3a], 0             
  141D  mov word ptr [bp - 0x3c], 0             
L_1422:
  1422  mov ax, word ptr [bp - 0x40]            
  1425  or ax, word ptr [bp - 0x3e]             
  1428  je 0x1469                               
  142A  push word ptr [bp - 0x3e]               
  142D  push word ptr [bp - 0x40]               
  1430  lcall 0, 0xffff                         ; operator_delete_far
  1435  add sp, 4                               
  1438  mov word ptr [bp - 0x3e], 0             
  143D  mov word ptr [bp - 0x40], 0             
  1442  jmp 0x1469                              
L_1444:
  1444  les bx, ptr [bp + 6]                    
  1447  push word ptr es:[bx + 0x5a]            ; "opyright 1994 Borland Intl."
  144B  push word ptr es:[bx + 0x58]            ; " Copyright 1994 Borland Intl."
  144F  les bx, ptr [bp - 0x38]                 
  1452  push word ptr es:[bx + 8]               
  1456  les bx, ptr [bp + 6]                    
  1459  push word ptr es:[bx + 0x32]            
  145D  push word ptr es:[bx + 0x30]            
  1461  lcall 0, 0xffff                         ; cArtFile::LoadPalette
  1466  add sp, 0xa                             
L_1469:
  1469  lcall 0, 0xffff                         ; PopErrorFrame
  146E  jmp 0x14fc                              
L_1471:
  1471  les bx, ptr [bp + 6]                    
  1474  mov ax, word ptr es:[bx + 0x58]         ; " Copyright 1994 Borland Intl."
  1478  or ax, word ptr es:[bx + 0x5a]          ; "opyright 1994 Borland Intl."
  147C  je 0x149d                               
  147E  push word ptr es:[bx + 0x5a]            ; "opyright 1994 Borland Intl."
  1482  push word ptr es:[bx + 0x58]            ; " Copyright 1994 Borland Intl."
  1486  lcall 0, 0xffff                         ; operator_delete_far
  148B  add sp, 4                               
  148E  les bx, ptr [bp + 6]                    
  1491  mov word ptr es:[bx + 0x5a], 0          ; "opyright 1994 Borland Intl."
  1497  mov word ptr es:[bx + 0x58], 0          ; " Copyright 1994 Borland Intl."
L_149D:
  149D  mov ax, word ptr [bp - 0x3c]            
  14A0  or ax, word ptr [bp - 0x3a]             
  14A3  je 0x14bd                               
  14A5  push word ptr [bp - 0x3a]               
  14A8  push word ptr [bp - 0x3c]               
  14AB  lcall 0, 0xffff                         ; operator_delete_far
  14B0  add sp, 4                               
  14B3  mov word ptr [bp - 0x3a], 0             
  14B8  mov word ptr [bp - 0x3c], 0             
L_14BD:
  14BD  mov ax, word ptr [bp - 0x40]            
  14C0  or ax, word ptr [bp - 0x3e]             
  14C3  je 0x14dd                               
  14C5  push word ptr [bp - 0x3e]               
  14C8  push word ptr [bp - 0x40]               
  14CB  lcall 0, 0xffff                         ; operator_delete_far
  14D0  add sp, 4                               
  14D3  mov word ptr [bp - 0x3e], 0             
  14D8  mov word ptr [bp - 0x40], 0             
L_14DD:
  14DD  cmp byte ptr [bp - 0x7b], 0             
  14E1  je 0x14fc                               
  14E3  lcall 0, 0xffff                         ; PopErrorFrame
  14E8  push word ptr [0x9860]                  
  14EC  push word ptr [0x985e]                  
  14F0  push word ptr [0x985c]                  
  14F4  lcall 0, 0xffff                         ; rtl_throw_helper
  14F9  add sp, 6                               
L_14FC:
  14FC  les bx, ptr [bp + 6]                    
  14FF  mov word ptr es:[bx + 0x68], 0xffff     ; "Borland Intl."
  1505  mov dx, word ptr [bp - 0x36]            
  1508  mov ax, word ptr [bp - 0x38]            
  150B  mov word ptr es:[bx + 0x5e], dx         ; "ight 1994 Borland Intl."
  150F  mov word ptr es:[bx + 0x5c], ax         ; "yright 1994 Borland Intl."
L_1513:
  1513  les bx, ptr [bp + 6]                    
  1516  mov dx, word ptr es:[bx + 0x66]         ; "4 Borland Intl."
  151A  mov ax, word ptr es:[bx + 0x64]         ; "994 Borland Intl."
  151E  cmp dx, word ptr [bp - 0x32]            
  1521  jne 0x152b                              
  1523  cmp ax, word ptr [bp - 0x34]            
  1526  jne 0x152b                              
  1528  jmp 0x176e                              
L_152B:
  152B  les bx, ptr [bp + 6]                    
  152E  mov ax, word ptr es:[bx + 0x60]         ; "ht 1994 Borland Intl."
  1532  or ax, word ptr es:[bx + 0x62]          ; " 1994 Borland Intl."
  1536  je 0x1557                               
  1538  push word ptr es:[bx + 0x62]            ; " 1994 Borland Intl."
  153C  push word ptr es:[bx + 0x60]            ; "ht 1994 Borland Intl."
  1540  lcall 0, 0xffff                         ; operator_delete_far
  1545  add sp, 4                               
  1548  les bx, ptr [bp + 6]                    
  154B  mov word ptr es:[bx + 0x62], 0          ; " 1994 Borland Intl."
  1551  mov word ptr es:[bx + 0x60], 0          ; "ht 1994 Borland Intl."
L_1557:
  1557  les bx, ptr [bp + 6]                    
  155A  mov word ptr es:[bx + 0x66], 0          ; "4 Borland Intl."
  1560  mov word ptr es:[bx + 0x64], 0          ; "994 Borland Intl."
  1566  push 8                                  
  1568  lcall 0, 0xffff                         ; operator_new
  156D  pop cx                                  
  156E  mov word ptr [bp - 8], dx               
  1571  mov word ptr [bp - 0xa], ax             
  1574  or ax, dx                               
  1576  je 0x15b5                               
  1578  mov word ptr [bp - 0x1c], 0x1e          
  157D  les bx, ptr [bp - 0xa]                  
  1580  mov word ptr es:[bx + 2], 0x82c9        
  1586  add word ptr ss:[0x10], 1               
  158C  adc word ptr ss:[0x12], 0               
  1592  mov word ptr es:[bx + 2], 0x89c6        
  1598  add word ptr ss:[0x10], 1               
  159E  adc word ptr ss:[0x12], 0               
  15A4  sub word ptr ss:[0x10], 2               
  15AA  sbb word ptr ss:[0x12], 0               
  15B0  mov word ptr [bp - 0x1c], 0x16          
L_15B5:
  15B5  mov dx, word ptr [bp - 8]               
  15B8  mov ax, word ptr [bp - 0xa]             
  15BB  push dx                                 
  15BC  push ax                                 
  15BD  lcall 0, 0xffff                         ; ConstructObject
  15C2  add sp, 4                               
  15C5  les bx, ptr [bp + 6]                    
  15C8  mov word ptr es:[bx + 0x62], dx         ; " 1994 Borland Intl."
  15CC  mov word ptr es:[bx + 0x60], ax         ; "ht 1994 Borland Intl."
  15D0  push dx                                 
  15D1  push ax                                 
  15D2  lcall 0, 0xffff                         ; CheckAlloc
  15D7  add sp, 4                               
  15DA  push ss                                 
  15DB  lea ax, [bp - 0x7c]                     
  15DE  push ax                                 
  15DF  lcall 0, 0xffff                         ; PushErrorFrame
  15E4  add sp, 4                               
  15E7  push ss                                 
  15E8  lea ax, [bp - 0x7a]                     
  15EB  push ax                                 
  15EC  lcall 0, 0xffff                         ; rtl_setjmp
  15F1  or ax, ax                               
  15F3  je 0x15f8                               
  15F5  jmp 0x16e0                              
L_15F8:
  15F8  les bx, ptr [bp - 0x34]                 
  15FB  cmp word ptr es:[bx + 0xa], 0           
  1600  jne 0x1605                              
  1602  jmp 0x16b4                              
L_1605:
  1605  push word ptr es:[bx + 8]               
  1609  les bx, ptr [bp + 6]                    
  160C  push word ptr es:[bx + 0x32]            
  1610  push word ptr es:[bx + 0x30]            
  1614  lcall 0, 0xffff                         ; cArtFile::LoadColorTable
  1619  add sp, 6                               
  161C  mov word ptr [bp - 0x3a], dx            
  161F  mov word ptr [bp - 0x3c], ax            
  1622  les bx, ptr [bp - 0x34]                 
  1625  push word ptr es:[bx + 0xa]             
  1629  les bx, ptr [bp + 6]                    
  162C  push word ptr es:[bx + 0x32]            
  1630  push word ptr es:[bx + 0x30]            
  1634  lcall 0, 0xffff                         ; cArtFile::LoadColorTable
  1639  add sp, 6                               
  163C  mov word ptr [bp - 0x3e], dx            
  163F  mov word ptr [bp - 0x40], ax            
  1642  push 0x100                              
  1645  les bx, ptr [bp + 6]                    
  1648  push word ptr es:[bx + 0x62]            ; " 1994 Borland Intl."
  164C  push word ptr es:[bx + 0x60]            ; "ht 1994 Borland Intl."
  1650  lcall 0, 0xffff                         ; cColorTable::Resize
  1655  add sp, 6                               
  1658  les bx, ptr [bp - 0x34]                 
  165B  push word ptr es:[bx + 0xc]             
  165F  les bx, ptr [bp + 6]                    
  1662  push word ptr es:[bx + 0x62]            ; " 1994 Borland Intl."
  1666  push word ptr es:[bx + 0x60]            ; "ht 1994 Borland Intl."
  166A  push word ptr [bp - 0x3e]               
  166D  push word ptr [bp - 0x40]               
  1670  push word ptr [bp - 0x3a]               
  1673  push word ptr [bp - 0x3c]               
  1676  push word ptr es:[bx + 0x20]            
  167A  push word ptr es:[bx + 0x1e]            
  167E  lcall 0, 0xffff                         ; cFader::Blend
  1683  add sp, 0x12                            
  1686  mov ax, word ptr [bp - 0x3c]            
  1689  or ax, word ptr [bp - 0x3a]             
  168C  je 0x169c                               
  168E  push word ptr [bp - 0x3a]               
  1691  push word ptr [bp - 0x3c]               
  1694  lcall 0, 0xffff                         ; operator_delete_far
  1699  add sp, 4                               
L_169C:
  169C  mov ax, word ptr [bp - 0x40]            
  169F  or ax, word ptr [bp - 0x3e]             
  16A2  je 0x16d9                               
  16A4  push word ptr [bp - 0x3e]               
  16A7  push word ptr [bp - 0x40]               
  16AA  lcall 0, 0xffff                         ; operator_delete_far
  16AF  add sp, 4                               
  16B2  jmp 0x16d9                              
L_16B4:
  16B4  les bx, ptr [bp + 6]                    
  16B7  push word ptr es:[bx + 0x62]            ; " 1994 Borland Intl."
  16BB  push word ptr es:[bx + 0x60]            ; "ht 1994 Borland Intl."
  16BF  les bx, ptr [bp - 0x34]                 
  16C2  push word ptr es:[bx + 8]               
  16C6  les bx, ptr [bp + 6]                    
  16C9  push word ptr es:[bx + 0x32]            
  16CD  push word ptr es:[bx + 0x30]            
  16D1  lcall 0, 0xffff                         ; cArtFile::LoadPalette
  16D6  add sp, 0xa                             
L_16D9:
  16D9  lcall 0, 0xffff                         ; PopErrorFrame
  16DE  jmp 0x1757                              
L_16E0:
  16E0  les bx, ptr [bp + 6]                    
  16E3  mov ax, word ptr es:[bx + 0x60]         ; "ht 1994 Borland Intl."
  16E7  or ax, word ptr es:[bx + 0x62]          ; " 1994 Borland Intl."
  16EB  je 0x170c                               
  16ED  push word ptr es:[bx + 0x62]            ; " 1994 Borland Intl."
  16F1  push word ptr es:[bx + 0x60]            ; "ht 1994 Borland Intl."
  16F5  lcall 0, 0xffff                         ; operator_delete_far
  16FA  add sp, 4                               
  16FD  les bx, ptr [bp + 6]                    
  1700  mov word ptr es:[bx + 0x62], 0          ; " 1994 Borland Intl."
  1706  mov word ptr es:[bx + 0x60], 0          ; "ht 1994 Borland Intl."
L_170C:
  170C  mov ax, word ptr [bp - 0x3c]            
  170F  or ax, word ptr [bp - 0x3a]             
  1712  je 0x1722                               
  1714  push word ptr [bp - 0x3a]               
  1717  push word ptr [bp - 0x3c]               
  171A  lcall 0, 0xffff                         ; operator_delete_far
  171F  add sp, 4                               
L_1722:
  1722  mov ax, word ptr [bp - 0x40]            
  1725  or ax, word ptr [bp - 0x3e]             
  1728  je 0x1738                               
  172A  push word ptr [bp - 0x3e]               
  172D  push word ptr [bp - 0x40]               
  1730  lcall 0, 0xffff                         ; operator_delete_far
  1735  add sp, 4                               
L_1738:
  1738  cmp byte ptr [bp - 0x7b], 0             
  173C  je 0x1757                               
  173E  lcall 0, 0xffff                         ; PopErrorFrame
  1743  push word ptr [0x9860]                  
  1747  push word ptr [0x985e]                  
  174B  push word ptr [0x985c]                  
  174F  lcall 0, 0xffff                         ; rtl_throw_helper
  1754  add sp, 6                               
L_1757:
  1757  les bx, ptr [bp + 6]                    
  175A  mov word ptr es:[bx + 0x68], 0xffff     ; "Borland Intl."
  1760  mov dx, word ptr [bp - 0x32]            
  1763  mov ax, word ptr [bp - 0x34]            
  1766  mov word ptr es:[bx + 0x66], dx         ; "4 Borland Intl."
  176A  mov word ptr es:[bx + 0x64], ax         ; "994 Borland Intl."
L_176E:
  176E  les bx, ptr [bp + 6]                    
  1771  les bx, ptr es:[bx + 0x64]              ; "994 Borland Intl."
  1775  push word ptr es:[bx + 6]               
  1779  push word ptr es:[bx + 4]               
  177D  push word ptr [bp + 0xc]                
  1780  push word ptr [bp + 0xa]                
  1783  les bx, ptr [bp + 6]                    
  1786  les bx, ptr es:[bx + 0x5c]              ; "yright 1994 Borland Intl."
  178A  push word ptr es:[bx + 6]               
  178E  push word ptr es:[bx + 4]               
  1792  nop                                     
  1793  push cs                                 
  1794  call 0x185e                             
  1797  add sp, 0xc                             
  179A  mov word ptr [bp - 0x2a], ax            
  179D  les bx, ptr [bp + 6]                    
  17A0  cmp word ptr es:[bx + 0x56], 0          ; " - Copyright 1994 Borland Intl."
  17A5  je 0x17bc                               
  17A7  mov ax, word ptr es:[bx + 0x68]         ; "Borland Intl."
  17AB  cmp ax, word ptr [bp - 0x2a]            
  17AE  je 0x17b5                               
  17B0  mov ax, 1                               
  17B3  jmp 0x17b7                              
L_17B5:
  17B5  xor ax, ax                              
L_17B7:
  17B7  mov word ptr [bp - 0x30], ax            
  17BA  jmp 0x17e8                              
L_17BC:
  17BC  les bx, ptr [bp + 6]                    
  17BF  cmp word ptr es:[bx + 0x68], -1         ; "Borland Intl."
  17C4  je 0x17dc                               
  17C6  les bx, ptr [bp + 6]                    
  17C9  mov ax, word ptr [bp - 0x2a]            
  17CC  sub ax, word ptr es:[bx + 0x68]         ; "Borland Intl."
  17D0  push ax                                 
  17D1  nop                                     
  17D2  push cs                                 
  17D3  call 0x21c2                             
  17D6  pop cx                                  
  17D7  cmp ax, 0x19                            
  17DA  jl 0x17e3                               
L_17DC:
  17DC  mov word ptr [bp - 0x30], 1             
  17E1  jmp 0x17e8                              
L_17E3:
  17E3  mov word ptr [bp - 0x30], 0             
L_17E8:
  17E8  cmp word ptr [bp - 0x30], 0             
  17EC  je 0x1824                               
  17EE  push word ptr [bp - 0x2a]               
  17F1  push word ptr [bp + 0x14]               
  17F4  push word ptr [bp + 0x12]               
  17F7  les bx, ptr [bp + 6]                    
  17FA  push word ptr es:[bx + 0x62]            ; " 1994 Borland Intl."
  17FE  push word ptr es:[bx + 0x60]            ; "ht 1994 Borland Intl."
  1802  push word ptr es:[bx + 0x5a]            ; "opyright 1994 Borland Intl."
  1806  push word ptr es:[bx + 0x58]            ; " Copyright 1994 Borland Intl."
  180A  push word ptr es:[bx + 0x20]            
  180E  push word ptr es:[bx + 0x1e]            
  1812  lcall 0, 0xffff                         ; cFader::Blend
  1817  add sp, 0x12                            
  181A  les bx, ptr [bp + 6]                    
  181D  mov ax, word ptr [bp - 0x2a]            
  1820  mov word ptr es:[bx + 0x68], ax         ; "Borland Intl."
L_1824:
  1824  lcall 0, 0xffff                         ; PopErrorFrame
  1829  jmp 0x184a                              
L_182B:
  182B  cmp byte ptr [bp - 0x5d], 0             ; "right 1994 Borland Intl."
  182F  je 0x184a                               
  1831  lcall 0, 0xffff                         ; PopErrorFrame
  1836  push word ptr [0x9860]                  
  183A  push word ptr [0x985e]                  
  183E  push word ptr [0x985c]                  
  1842  lcall 0, 0xffff                         ; rtl_throw_helper
  1847  add sp, 6                               
L_184A:
  184A  mov ax, word ptr [bp - 0x30]            
  184D  mov dx, word ptr [bp - 0x28]            
  1850  mov word ptr ss:[0x14], dx              
  1855  pop di                                  
  1856  pop si                                  
  1857  lea sp, [bp - 2]                        
  185A  pop ds                                  
  185B  pop bp                                  
  185C  dec bp                                  
  185D  retf                                    

;--- Progress (seg15:185E) ------------------------------
  185E  mov ax, ss                              
  1860  nop                                     
  1861  inc bp                                  
  1862  push bp                                 
  1863  mov bp, sp                              
  1865  push ds                                 
  1866  mov ds, ax                              
  1868  push si                                 
  1869  push di                                 
  186A  mov dx, word ptr [bp + 8]               
  186D  mov ax, word ptr [bp + 6]               
  1870  cmp dx, word ptr [bp + 0x10]            
  1873  jl 0x187c                               
  1875  jg 0x188e                               
  1877  cmp ax, word ptr [bp + 0xe]             
  187A  ja 0x188e                               
L_187C:
  187C  mov dx, word ptr [bp + 0xc]             
  187F  mov ax, word ptr [bp + 0xa]             
  1882  cmp dx, word ptr [bp + 8]               
  1885  jg 0x1892                               
  1887  jne 0x188e                              
  1889  cmp ax, word ptr [bp + 6]               
  188C  ja 0x1892                               
L_188E:
  188E  xor ax, ax                              
  1890  jmp 0x18d4                              
L_1892:
  1892  mov dx, word ptr [bp + 0xc]             
  1895  mov ax, word ptr [bp + 0xa]             
  1898  cmp dx, word ptr [bp + 0x10]            
  189B  jl 0x18a9                               
  189D  jne 0x18a4                              
  189F  cmp ax, word ptr [bp + 0xe]             
  18A2  jb 0x18a9                               
L_18A4:
  18A4  mov ax, 0x3e8                           
  18A7  jmp 0x18d4                              
L_18A9:
  18A9  mov dx, word ptr [bp + 0x10]            
  18AC  mov ax, word ptr [bp + 0xe]             
  18AF  sub ax, word ptr [bp + 6]               
  18B2  sbb dx, word ptr [bp + 8]               
  18B5  push dx                                 
  18B6  push ax                                 
  18B7  mov cx, word ptr [bp + 0xc]             
  18BA  mov bx, word ptr [bp + 0xa]             
  18BD  sub bx, word ptr [bp + 6]               
  18C0  sbb cx, word ptr [bp + 8]               
  18C3  xor dx, dx                              
  18C5  mov ax, 0x3e8                           
  18C8  lcall 0, 0xffff                         ; rtl_lmul
  18CD  push dx                                 
  18CE  push ax                                 
  18CF  lcall 0, 0xffff                         ; rtl_ldiv
L_18D4:
  18D4  pop di                                  
  18D5  pop si                                  
  18D6  pop ds                                  
  18D7  pop bp                                  
  18D8  dec bp                                  
  18D9  retf                                    

;--- cMonth::AttachArt (seg15:18DA) ------------------------------
  18DA  mov ax, ss                              
  18DC  nop                                     
  18DD  inc bp                                  
  18DE  push bp                                 
  18DF  mov bp, sp                              
  18E1  push ds                                 
  18E2  mov ds, ax                              
  18E4  push si                                 
  18E5  push di                                 
  18E6  les bx, ptr [bp + 6]                    
  18E9  mov dx, word ptr [bp + 0xc]             
  18EC  mov ax, word ptr [bp + 0xa]             
  18EF  mov word ptr es:[bx + 0x32], dx         
  18F3  mov word ptr es:[bx + 0x30], ax         
  18F7  push word ptr es:[bx + 0x1c]            
  18FB  push word ptr es:[bx + 0x1a]            
  18FF  push word ptr es:[bx + 0xe]             
  1903  push word ptr es:[bx + 0x32]            
  1907  push word ptr es:[bx + 0x30]            
  190B  lcall 0, 0xffff                         ; cArtFile::LoadImage
  1910  add sp, 0xa                             
  1913  les bx, ptr [bp + 6]                    
  1916  push word ptr es:[bx + 0x1c]            
  191A  push word ptr es:[bx + 0x1a]            
  191E  lcall 0, 0xffff                         ; cImage::Rect
  1923  add sp, 4                               
  1926  push dx                                 
  1927  push ax                                 
  1928  les bx, ptr [bp + 6]                    
  192B  push word ptr es:[bx + 0x18]            
  192F  push word ptr es:[bx + 0x16]            
  1933  lcall 0, 0xffff                         ; cImage::SetRect
  1938  add sp, 8                               
  193B  les bx, ptr [bp + 6]                    
  193E  push word ptr es:[bx + 0x1c]            
  1942  push word ptr es:[bx + 0x1a]            
  1946  lcall 0, 0xffff                         ; cImage::Rect
  194B  add sp, 4                               
  194E  push dx                                 
  194F  push ax                                 
  1950  les bx, ptr [bp + 6]                    
  1953  push word ptr es:[bx + 0x4a]            
  1957  push word ptr es:[bx + 0x48]            
  195B  lcall 0, 0xffff                         ; cImage::SetRect
  1960  add sp, 8                               
  1963  les bx, ptr [bp + 6]                    
  1966  cmp word ptr es:[bx + 0x10], 0          
  196B  je 0x1989                               
  196D  push word ptr es:[bx + 0xa]             
  1971  push word ptr es:[bx + 8]               
  1975  push word ptr es:[bx + 0x10]            
  1979  push word ptr es:[bx + 0x32]            
  197D  push word ptr es:[bx + 0x30]            
  1981  lcall 0, 0xffff                         ; cArtFile::LoadCycleList
  1986  add sp, 0xa                             
L_1989:
  1989  pop di                                  
  198A  pop si                                  
  198B  pop ds                                  
  198C  pop bp                                  
  198D  dec bp                                  
  198E  retf                                    

;--- cMonth::PumpEvents (seg15:198F) ------------------------------
  198F  mov ax, ss                              
  1991  nop                                     
  1992  inc bp                                  
  1993  push bp                                 
  1994  mov bp, sp                              
  1996  push ds                                 
  1997  mov ds, ax                              
  1999  sub sp, 0x22                            
  199C  push si                                 
  199D  push di                                 
  199E  mov word ptr [bp - 4], 0                
  19A3  mov word ptr [bp - 6], 0                
  19A8  push ss                                 
  19A9  lea ax, [bp - 0x24]                     
  19AC  push ax                                 
  19AD  lcall 0, 0xffff                         ; PushErrorFrame
  19B2  add sp, 4                               
  19B5  push ss                                 
  19B6  lea ax, [bp - 0x22]                     
  19B9  push ax                                 
  19BA  lcall 0, 0xffff                         ; rtl_setjmp
  19BF  or ax, ax                               
  19C1  je 0x19c6                               
  19C3  jmp 0x1be6                              
L_19C6:
  19C6  les bx, ptr [bp + 6]                    
  19C9  cmp word ptr es:[bx + 0x72], 0          ; "tl."
  19CE  jne 0x19d3                              
  19D0  jmp 0x1af8                              
L_19D3:
  19D3  push word ptr es:[bx + 0x3a]            
  19D7  push word ptr es:[bx + 0x38]            
  19DB  lcall 0, 0xffff                         ; cWorkList::Count
  19E0  add sp, 4                               
  19E3  les bx, ptr [bp + 6]                    
  19E6  cmp ax, word ptr es:[bx + 0x70]         ; "Intl."
  19EA  jg 0x19ef                               
  19EC  jmp 0x1aec                              
L_19EF:
  19EF  push word ptr es:[bx + 0x70]            ; "Intl."
  19F3  push word ptr es:[bx + 0x3a]            
  19F7  push word ptr es:[bx + 0x38]            
  19FB  lcall 0, 0xffff                         ; cWorkList::At
  1A00  add sp, 6                               
  1A03  mov word ptr [bp - 4], dx               
  1A06  mov word ptr [bp - 6], ax               
  1A09  les bx, ptr [bp - 6]                    
  1A0C  mov dx, word ptr es:[bx + 6]            
  1A10  mov ax, word ptr es:[bx + 4]            
  1A14  cmp dx, word ptr [bp + 0xc]             
  1A17  jl 0x1a63                               
  1A19  jg 0x1a20                               
  1A1B  cmp ax, word ptr [bp + 0xa]             
  1A1E  jbe 0x1a63                              
L_1A20:
  1A20  push word ptr [bp - 4]                  
  1A23  push word ptr [bp - 6]                  
  1A26  lcall 0, 0xffff                         ; cArtEvent::Time
  1A2B  add sp, 4                               
  1A2E  les bx, ptr [bp + 6]                    
  1A31  mov word ptr es:[bx + 0x6c], dx         ; "and Intl."
  1A35  mov word ptr es:[bx + 0x6a], ax         ; "rland Intl."
  1A39  mov ax, word ptr es:[bx + 0x70]         ; "Intl."
  1A3D  mov word ptr es:[bx + 0x6e], ax         ; "d Intl."
  1A41  mov ax, word ptr [bp - 6]               
  1A44  or ax, word ptr [bp - 4]                
  1A47  je 0x1a57                               
  1A49  push word ptr [bp - 4]                  
  1A4C  push word ptr [bp - 6]                  
  1A4F  lcall 0, 0xffff                         ; operator_delete_far
  1A54  add sp, 4                               
L_1A57:
  1A57  les bx, ptr [bp + 6]                    
  1A5A  mov word ptr es:[bx + 0x72], 0          ; "tl."
  1A60  jmp 0x1ae2                              
L_1A63:
  1A63  les bx, ptr [bp - 6]                    
  1A66  mov dx, word ptr es:[bx + 6]            
  1A6A  mov ax, word ptr es:[bx + 4]            
  1A6E  add ax, word ptr es:[bx + 0xa]          
  1A72  adc dx, word ptr es:[bx + 0xc]          
  1A76  cmp dx, word ptr [bp + 0xc]             
  1A79  jg 0x1aab                               
  1A7B  jne 0x1a82                              
  1A7D  cmp ax, word ptr [bp + 0xa]             
  1A80  ja 0x1aab                               
L_1A82:
  1A82  les bx, ptr [bp - 6]                    
  1A85  mov dx, word ptr [bp + 0xc]             
  1A88  mov ax, word ptr [bp + 0xa]             
  1A8B  sub ax, word ptr es:[bx + 4]            
  1A8F  sbb dx, word ptr es:[bx + 6]            
  1A93  or dx, dx                               
  1A95  jg 0x1acc                               
  1A97  jl 0x1a9e                               
  1A99  cmp ax, 0x14                            
  1A9C  jae 0x1acc                              
L_1A9E:
  1A9E  les bx, ptr [bp - 6]                    
  1AA1  mov ax, word ptr es:[bx + 0xa]          
  1AA5  or ax, word ptr es:[bx + 0xc]           
  1AA9  jne 0x1acc                              
L_1AAB:
  1AAB  push word ptr [bp + 0xc]                
  1AAE  push word ptr [bp + 0xa]                
  1AB1  push word ptr [bp - 4]                  
  1AB4  push word ptr [bp - 6]                  
  1AB7  push word ptr [bp + 8]                  
  1ABA  push word ptr [bp + 6]                  
  1ABD  les bx, ptr [bp + 6]                    
  1AC0  mov bx, word ptr es:[bx + 2]            
  1AC4  lcall [bx + 0x20]                       
  1AC7  add sp, 0xc                             
  1ACA  jmp 0x1ae2                              
L_1ACC:
  1ACC  mov ax, word ptr [bp - 6]               
  1ACF  or ax, word ptr [bp - 4]                
  1AD2  je 0x1ae2                               
  1AD4  push word ptr [bp - 4]                  
  1AD7  push word ptr [bp - 6]                  
  1ADA  lcall 0, 0xffff                         ; operator_delete_far
  1ADF  add sp, 4                               
L_1AE2:
  1AE2  les bx, ptr [bp + 6]                    
  1AE5  inc word ptr es:[bx + 0x70]             ; "Intl."
  1AE9  jmp 0x1bdf                              
L_1AEC:
  1AEC  les bx, ptr [bp + 6]                    
  1AEF  mov word ptr es:[bx + 0x72], 0          ; "tl."
  1AF5  jmp 0x1bdf                              
L_1AF8:
  1AF8  les bx, ptr [bp + 6]                    
  1AFB  mov dx, word ptr es:[bx + 0x6c]         ; "and Intl."
  1AFF  mov ax, word ptr es:[bx + 0x6a]         ; "rland Intl."
  1B03  cmp dx, word ptr [bp + 0xc]             
  1B06  jle 0x1b0b                              
  1B08  jmp 0x1bdf                              
L_1B0B:
  1B0B  jne 0x1b15                              
  1B0D  cmp ax, word ptr [bp + 0xa]             
  1B10  jbe 0x1b15                              
  1B12  jmp 0x1bdf                              
L_1B15:
  1B15  les bx, ptr [bp + 6]                    
  1B18  cmp word ptr es:[bx + 0x6e], -1         ; "d Intl."
  1B1D  jne 0x1b22                              
  1B1F  jmp 0x1bbb                              
L_1B22:
  1B22  push word ptr es:[bx + 0x6e]            ; "d Intl."
  1B26  push word ptr es:[bx + 0x3a]            
  1B2A  push word ptr es:[bx + 0x38]            
  1B2E  lcall 0, 0xffff                         ; cWorkList::At
  1B33  add sp, 6                               
  1B36  mov word ptr [bp - 4], dx               
  1B39  mov word ptr [bp - 6], ax               
  1B3C  les bx, ptr [bp - 6]                    
  1B3F  mov dx, word ptr es:[bx + 6]            
  1B43  mov ax, word ptr es:[bx + 4]            
  1B47  add ax, word ptr es:[bx + 0xa]          
  1B4B  adc dx, word ptr es:[bx + 0xc]          
  1B4F  cmp dx, word ptr [bp + 0xc]             
  1B52  jg 0x1b84                               
  1B54  jne 0x1b5b                              
  1B56  cmp ax, word ptr [bp + 0xa]             
  1B59  ja 0x1b84                               
L_1B5B:
  1B5B  les bx, ptr [bp - 6]                    
  1B5E  mov dx, word ptr [bp + 0xc]             
  1B61  mov ax, word ptr [bp + 0xa]             
  1B64  sub ax, word ptr es:[bx + 4]            
  1B68  sbb dx, word ptr es:[bx + 6]            
  1B6C  or dx, dx                               
  1B6E  jg 0x1ba5                               
  1B70  jl 0x1b77                               
  1B72  cmp ax, 0x14                            
  1B75  jae 0x1ba5                              
L_1B77:
  1B77  les bx, ptr [bp - 6]                    
  1B7A  mov ax, word ptr es:[bx + 0xa]          
  1B7E  or ax, word ptr es:[bx + 0xc]           
  1B82  jne 0x1ba5                              
L_1B84:
  1B84  push word ptr [bp + 0xc]                
  1B87  push word ptr [bp + 0xa]                
  1B8A  push word ptr [bp - 4]                  
  1B8D  push word ptr [bp - 6]                  
  1B90  push word ptr [bp + 8]                  
  1B93  push word ptr [bp + 6]                  
  1B96  les bx, ptr [bp + 6]                    
  1B99  mov bx, word ptr es:[bx + 2]            
  1B9D  lcall [bx + 0x20]                       
  1BA0  add sp, 0xc                             
  1BA3  jmp 0x1bbb                              
L_1BA5:
  1BA5  mov ax, word ptr [bp - 6]               
  1BA8  or ax, word ptr [bp - 4]                
  1BAB  je 0x1bbb                               
  1BAD  push word ptr [bp - 4]                  
  1BB0  push word ptr [bp - 6]                  
  1BB3  lcall 0, 0xffff                         ; operator_delete_far
  1BB8  add sp, 4                               
L_1BBB:
  1BBB  les bx, ptr [bp + 6]                    
  1BBE  mov ax, word ptr es:[bx + 0x6e]         ; "d Intl."
  1BC2  inc ax                                  
  1BC3  mov word ptr es:[bx + 0x70], ax         ; "Intl."
  1BC7  mov word ptr es:[bx + 0x72], 1          ; "tl."
  1BCD  mov word ptr es:[bx + 0x6c], 0x7fff     ; "and Intl."  "ow Creation Failed"
  1BD3  mov word ptr es:[bx + 0x6a], 0xffff     ; "rland Intl."
  1BD9  mov word ptr es:[bx + 0x6e], 0xffff     ; "d Intl."
L_1BDF:
  1BDF  lcall 0, 0xffff                         ; PopErrorFrame
  1BE4  jmp 0x1c1b                              
L_1BE6:
  1BE6  mov ax, word ptr [bp - 6]               
  1BE9  or ax, word ptr [bp - 4]                
  1BEC  je 0x1bfc                               
  1BEE  push word ptr [bp - 4]                  
  1BF1  push word ptr [bp - 6]                  
  1BF4  lcall 0, 0xffff                         ; operator_delete_far
  1BF9  add sp, 4                               
L_1BFC:
  1BFC  cmp byte ptr [bp - 0x23], 0             
  1C00  je 0x1c1b                               
  1C02  lcall 0, 0xffff                         ; PopErrorFrame
  1C07  push word ptr [0x9860]                  
  1C0B  push word ptr [0x985e]                  
  1C0F  push word ptr [0x985c]                  
  1C13  lcall 0, 0xffff                         ; rtl_throw_helper
  1C18  add sp, 6                               
L_1C1B:
  1C1B  pop di                                  
  1C1C  pop si                                  
  1C1D  lea sp, [bp - 2]                        
  1C20  pop ds                                  
  1C21  pop bp                                  
  1C22  dec bp                                  
  1C23  retf                                    

;--- cMonth::SpawnEvent (seg15:1C24) ------------------------------
  1C24  mov ax, ss                              
  1C26  nop                                     
  1C27  push ds                                 
  1C28  mov ds, ax                              
  1C2A  push si                                 
  1C2B  push di                                 
  1C2C  pop di                                  
  1C2D  pop si                                  
  1C2E  pop ds                                  
  1C2F  retf                                    

;--- cMonth::SeekTo (seg15:1C30) ------------------------------
  1C30  mov ax, ss                              
  1C32  nop                                     
  1C33  inc bp                                  
  1C34  push bp                                 
  1C35  mov bp, sp                              
  1C37  push ds                                 
  1C38  mov ds, ax                              
  1C3A  sub sp, 0x2a                            
  1C3D  push si                                 
  1C3E  push di                                 
  1C3F  mov word ptr [bp - 4], 0                
  1C44  mov word ptr [bp - 6], 0                
  1C49  les bx, ptr [bp + 6]                    
  1C4C  cmp word ptr es:[bx + 0x4c], 0          ; "orland C++ - Copyright 1994 Borland Intl."
  1C51  je 0x1c56                               
  1C53  jmp 0x1e80                              
L_1C56:
  1C56  push 1                                  
  1C58  lcall 0, 0xffff                         ; SetWaitCursor
  1C5D  pop cx                                  
  1C5E  push ss                                 
  1C5F  lea ax, [bp - 0x2c]                     
  1C62  push ax                                 
  1C63  lcall 0, 0xffff                         ; PushErrorFrame
  1C68  add sp, 4                               
  1C6B  push ss                                 
  1C6C  lea ax, [bp - 0x2a]                     
  1C6F  push ax                                 
  1C70  lcall 0, 0xffff                         ; rtl_setjmp
  1C75  or ax, ax                               
  1C77  je 0x1c7c                               
  1C79  jmp 0x1e43                              
L_1C7C:
  1C7C  les bx, ptr [bp + 6]                    
  1C7F  push word ptr es:[bx + 0x26]            
  1C83  push word ptr es:[bx + 0x24]            
  1C87  lcall 0, 0xffff                         ; SceneTimeOfMonth
  1C8C  add sp, 4                               
  1C8F  mov word ptr [bp - 0xc], dx             
  1C92  mov word ptr [bp - 0xe], ax             
  1C95  push dx                                 
  1C96  push ax                                 
  1C97  les bx, ptr [bp + 6]                    
  1C9A  push word ptr es:[bx + 0x3e]            
  1C9E  push word ptr es:[bx + 0x3c]            
  1CA2  lcall 0, 0xffff                         ; cCycleEventList::SetAt
  1CA7  add sp, 8                               
  1CAA  mov dx, ax                              
  1CAC  cmp dx, -1                              
  1CAF  je 0x1ccd                               
  1CB1  les bx, ptr [bp + 6]                    
  1CB4  push word ptr es:[bx + 0xa]             
  1CB8  push word ptr es:[bx + 8]               
  1CBC  push ax                                 
  1CBD  push word ptr es:[bx + 0x32]            
  1CC1  push word ptr es:[bx + 0x30]            
  1CC5  lcall 0, 0xffff                         ; cArtFile::LoadCycleList
  1CCA  add sp, 0xa                             
L_1CCD:
  1CCD  push word ptr [bp - 0xc]                
  1CD0  push word ptr [bp - 0xe]                
  1CD3  les bx, ptr [bp + 6]                    
  1CD6  push word ptr es:[bx + 0x3e]            
  1CDA  push word ptr es:[bx + 0x3c]            
  1CDE  lcall 0, 0xffff                         ; cCycleEventList::NextTimeAfter
  1CE3  add sp, 8                               
  1CE6  les bx, ptr [bp + 6]                    
  1CE9  mov word ptr es:[bx + 0x42], dx         
  1CED  mov word ptr es:[bx + 0x40], ax         
  1CF1  mov word ptr es:[bx + 0x68], 0xffff     ; "Borland Intl."
  1CF7  push word ptr [bp - 0xc]                
  1CFA  push word ptr [bp - 0xe]                
  1CFD  push word ptr [bp + 8]                  
  1D00  push bx                                 
  1D01  nop                                     
  1D02  push cs                                 
  1D03  call 0x1e89                             
  1D06  add sp, 8                               
  1D09  push word ptr [bp + 8]                  
  1D0C  push word ptr [bp + 6]                  
  1D0F  les bx, ptr [bp + 6]                    
  1D12  mov bx, word ptr es:[bx + 2]            
  1D16  lcall [bx + 0x24]                       
  1D19  add sp, 4                               
  1D1C  les bx, ptr [bp + 6]                    
  1D1F  mov word ptr es:[bx + 0x6c], 0x7fff     ; "and Intl."  "ow Creation Failed"
  1D25  mov word ptr es:[bx + 0x6a], 0xffff     ; "rland Intl."
  1D2B  mov word ptr es:[bx + 0x6e], 0xffff     ; "d Intl."
  1D31  push word ptr es:[bx + 0x3a]            
  1D35  push word ptr es:[bx + 0x38]            
  1D39  lcall 0, 0xffff                         ; cWorkList::Count
  1D3E  add sp, 4                               
  1D41  mov word ptr [bp - 0xa], ax             
  1D44  mov word ptr [bp - 8], 0                
  1D49  jmp 0x1e1b                              
L_1D4C:
  1D4C  push word ptr [bp - 8]                  
  1D4F  les bx, ptr [bp + 6]                    
  1D52  push word ptr es:[bx + 0x3a]            
  1D56  push word ptr es:[bx + 0x38]            
  1D5A  lcall 0, 0xffff                         ; cWorkList::At
  1D5F  add sp, 6                               
  1D62  mov word ptr [bp - 4], dx               
  1D65  mov word ptr [bp - 6], ax               
  1D68  push dx                                 
  1D69  push ax                                 
  1D6A  lcall 0, 0xffff                         ; cArtEvent::Time
  1D6F  add sp, 4                               
  1D72  cmp dx, word ptr [bp - 0xc]             
  1D75  jg 0x1de0                               
  1D77  jne 0x1d7e                              
  1D79  cmp ax, word ptr [bp - 0xe]             
  1D7C  ja 0x1de0                               
L_1D7E:
  1D7E  les bx, ptr [bp - 6]                    
  1D81  mov dx, word ptr es:[bx + 6]            
  1D85  mov ax, word ptr es:[bx + 4]            
  1D89  add ax, word ptr es:[bx + 0xa]          
  1D8D  adc dx, word ptr es:[bx + 0xc]          
  1D91  cmp dx, word ptr [bp - 0xc]             
  1D94  jl 0x1dbe                               
  1D96  jg 0x1d9d                               
  1D98  cmp ax, word ptr [bp - 0xe]             
  1D9B  jbe 0x1dbe                              
L_1D9D:
  1D9D  push word ptr [bp - 0xc]                
  1DA0  push word ptr [bp - 0xe]                
  1DA3  push word ptr [bp - 4]                  
  1DA6  push word ptr [bp - 6]                  
  1DA9  push word ptr [bp + 8]                  
  1DAC  push word ptr [bp + 6]                  
  1DAF  les bx, ptr [bp + 6]                    
  1DB2  mov bx, word ptr es:[bx + 2]            
  1DB6  lcall [bx + 0x20]                       
  1DB9  add sp, 0xc                             
  1DBC  jmp 0x1e18                              
L_1DBE:
  1DBE  mov ax, word ptr [bp - 6]               
  1DC1  or ax, word ptr [bp - 4]                
  1DC4  je 0x1e18                               
  1DC6  push word ptr [bp - 4]                  
  1DC9  push word ptr [bp - 6]                  
  1DCC  lcall 0, 0xffff                         ; operator_delete_far
  1DD1  add sp, 4                               
  1DD4  mov word ptr [bp - 4], 0                
  1DD9  mov word ptr [bp - 6], 0                
  1DDE  jmp 0x1e18                              
L_1DE0:
  1DE0  push word ptr [bp - 4]                  
  1DE3  push word ptr [bp - 6]                  
  1DE6  lcall 0, 0xffff                         ; cArtEvent::Time
  1DEB  add sp, 4                               
  1DEE  les bx, ptr [bp + 6]                    
  1DF1  mov word ptr es:[bx + 0x6c], dx         ; "and Intl."
  1DF5  mov word ptr es:[bx + 0x6a], ax         ; "rland Intl."
  1DF9  mov ax, word ptr [bp - 8]               
  1DFC  mov word ptr es:[bx + 0x6e], ax         ; "d Intl."
  1E00  mov ax, word ptr [bp - 6]               
  1E03  or ax, word ptr [bp - 4]                
  1E06  je 0x1e26                               
  1E08  push word ptr [bp - 4]                  
  1E0B  push word ptr [bp - 6]                  
  1E0E  lcall 0, 0xffff                         ; operator_delete_far
  1E13  add sp, 4                               
  1E16  jmp 0x1e26                              
L_1E18:
  1E18  inc word ptr [bp - 8]                   
L_1E1B:
  1E1B  mov ax, word ptr [bp - 8]               
  1E1E  cmp ax, word ptr [bp - 0xa]             
  1E21  jge 0x1e26                              
  1E23  jmp 0x1d4c                              
L_1E26:
  1E26  push word ptr [bp + 8]                  
  1E29  push word ptr [bp + 6]                  
  1E2C  nop                                     
  1E2D  push cs                                 
  1E2E  call 0x209e                             
  1E31  add sp, 4                               
  1E34  push 0                                  
  1E36  lcall 0, 0xffff                         ; SetWaitCursor
  1E3B  pop cx                                  
  1E3C  lcall 0, 0xffff                         ; PopErrorFrame
  1E41  jmp 0x1e80                              
L_1E43:
  1E43  mov ax, word ptr [bp - 6]               
  1E46  or ax, word ptr [bp - 4]                
  1E49  je 0x1e59                               
  1E4B  push word ptr [bp - 4]                  
  1E4E  push word ptr [bp - 6]                  
  1E51  lcall 0, 0xffff                         ; operator_delete_far
  1E56  add sp, 4                               
L_1E59:
  1E59  push 0                                  
  1E5B  lcall 0, 0xffff                         ; SetWaitCursor
  1E60  pop cx                                  
  1E61  cmp byte ptr [bp - 0x2b], 0             
  1E65  je 0x1e80                               
  1E67  lcall 0, 0xffff                         ; PopErrorFrame
  1E6C  push word ptr [0x9860]                  
  1E70  push word ptr [0x985e]                  
  1E74  push word ptr [0x985c]                  
  1E78  lcall 0, 0xffff                         ; rtl_throw_helper
  1E7D  add sp, 6                               
L_1E80:
  1E80  pop di                                  
  1E81  pop si                                  
  1E82  lea sp, [bp - 2]                        
  1E85  pop ds                                  
  1E86  pop bp                                  
  1E87  dec bp                                  
  1E88  retf                                    

;--- cMonth::ApplyTime (seg15:1E89) ------------------------------
  1E89  mov ax, ss                              
  1E8B  nop                                     
  1E8C  inc bp                                  
  1E8D  push bp                                 
  1E8E  mov bp, sp                              
  1E90  push ds                                 
  1E91  mov ds, ax                              
  1E93  sub sp, 2                               
  1E96  push si                                 
  1E97  push di                                 
  1E98  les bx, ptr [bp + 6]                    
  1E9B  push word ptr es:[bx + 6]               
  1E9F  push word ptr es:[bx + 4]               
  1EA3  push word ptr es:[bx + 0x2e]            
  1EA7  push word ptr es:[bx + 0x2c]            
  1EAB  push word ptr [bp + 0xc]                
  1EAE  push word ptr [bp + 0xa]                
  1EB1  push word ptr [bp + 8]                  
  1EB4  push bx                                 
  1EB5  push cs                                 
  1EB6  call 0x1140                             
  1EB9  add sp, 0x10                            
  1EBC  mov word ptr [bp - 4], ax               
  1EBF  cmp word ptr [bp - 4], 0                
  1EC3  je 0x1f10                               
  1EC5  les bx, ptr [bp + 6]                    
  1EC8  cmp word ptr es:[bx + 0x56], 0          ; " - Copyright 1994 Borland Intl."
  1ECD  je 0x1ee7                               
  1ECF  push word ptr es:[bx + 6]               
  1ED3  push word ptr es:[bx + 4]               
  1ED7  push word ptr es:[bx + 0xa]             
  1EDB  push word ptr es:[bx + 8]               
  1EDF  lcall 0, 0xffff                         ; cColorCycleList::ApplyTo
  1EE4  add sp, 8                               
L_1EE7:
  1EE7  push 0x100                              
  1EEA  push ds                                 
  1EEB  les bx, ptr [bp + 6]                    
  1EEE  les bx, ptr es:[bx + 4]                 
  1EF2  push word ptr es:[bx + 4]               
  1EF6  lcall 0, 0xffff                         ; DisplayPalette::SetAll
  1EFB  add sp, 6                               
  1EFE  les bx, ptr [bp + 6]                    
  1F01  push word ptr es:[bx + 6]               
  1F05  push word ptr es:[bx + 4]               
  1F09  lcall 0, 0xffff                         ; cColorTable::Commit
  1F0E  jmp 0x1f1b                              
L_1F10:
  1F10  push word ptr [bp + 8]                  
  1F13  push word ptr [bp + 6]                  
  1F16  nop                                     
  1F17  push cs                                 
  1F18  call 0x200f                             
L_1F1B:
  1F1B  add sp, 4                               
  1F1E  pop di                                  
  1F1F  pop si                                  
  1F20  pop cx                                  
  1F21  pop ds                                  
  1F22  pop bp                                  
  1F23  dec bp                                  
  1F24  retf                                    

;--- cMonth::SetLevel (seg15:1F25) ------------------------------
  1F25  mov ax, ss                              
  1F27  nop                                     
  1F28  push ds                                 
  1F29  mov ds, ax                              
  1F2B  push si                                 
  1F2C  push di                                 
  1F2D  pop di                                  
  1F2E  pop si                                  
  1F2F  pop ds                                  
  1F30  retf                                    

;--- cMonth::SetBounds (seg15:1F31) ------------------------------
  1F31  mov ax, ss                              
  1F33  nop                                     
  1F34  inc bp                                  
  1F35  push bp                                 
  1F36  mov bp, sp                              
  1F38  push ds                                 
  1F39  mov ds, ax                              
  1F3B  push si                                 
  1F3C  push di                                 
  1F3D  les bx, ptr [bp + 6]                    
  1F40  push word ptr es:[bx + 0x14]            
  1F44  push word ptr es:[bx + 0x12]            
  1F48  push word ptr [bp + 0xc]                
  1F4B  push word ptr [bp + 0xa]                
  1F4E  lcall 0, 0xffff                         ; cRect::Copy
  1F53  add sp, 8                               
  1F56  pop di                                  
  1F57  pop si                                  
  1F58  pop ds                                  
  1F59  pop bp                                  
  1F5A  dec bp                                  
  1F5B  retf                                    

;--- cMonth::StepCycleEvents (seg15:1F5C) ------------------------------
  1F5C  mov ax, ss                              
  1F5E  nop                                     
  1F5F  inc bp                                  
  1F60  push bp                                 
  1F61  mov bp, sp                              
  1F63  push ds                                 
  1F64  mov ds, ax                              
  1F66  push si                                 
  1F67  push di                                 
  1F68  les bx, ptr [bp + 6]                    
  1F6B  cmp word ptr es:[bx + 0x42], -1         
  1F70  jne 0x1f79                              
  1F72  cmp word ptr es:[bx + 0x40], -1         
  1F77  je 0x1fd9                               
L_1F79:
  1F79  les bx, ptr [bp + 6]                    
  1F7C  mov dx, word ptr es:[bx + 0x42]         
  1F80  mov ax, word ptr es:[bx + 0x40]         
  1F84  cmp dx, word ptr [bp + 0xc]             
  1F87  jg 0x1ffd                               
  1F89  jne 0x1f90                              
  1F8B  cmp ax, word ptr [bp + 0xa]             
  1F8E  ja 0x1ffd                               
L_1F90:
  1F90  push word ptr [bp + 0xc]                
  1F93  push word ptr [bp + 0xa]                
  1F96  les bx, ptr [bp + 6]                    
  1F99  push word ptr es:[bx + 0x3e]            
  1F9D  push word ptr es:[bx + 0x3c]            
  1FA1  lcall 0, 0xffff                         ; cCycleEventList::SetAt
  1FA6  add sp, 8                               
  1FA9  mov dx, ax                              
  1FAB  cmp dx, -1                              
  1FAE  je 0x1fd9                               
  1FB0  push ax                                 
  1FB1  les bx, ptr [bp + 6]                    
  1FB4  push word ptr es:[bx + 0x32]            
  1FB8  push word ptr es:[bx + 0x30]            
  1FBC  lcall 0, 0xffff                         ; cArtFile::LoadCycleSet
  1FC1  add sp, 6                               
  1FC4  push dx                                 
  1FC5  push ax                                 
  1FC6  les bx, ptr [bp + 6]                    
  1FC9  push word ptr es:[bx + 0xa]             
  1FCD  push word ptr es:[bx + 8]               
  1FD1  lcall 0, 0xffff                         ; cColorCycleList::Install
  1FD6  add sp, 8                               
L_1FD9:
  1FD9  push word ptr [bp + 0xc]                
  1FDC  push word ptr [bp + 0xa]                
  1FDF  les bx, ptr [bp + 6]                    
  1FE2  push word ptr es:[bx + 0x3e]            
  1FE6  push word ptr es:[bx + 0x3c]            
  1FEA  lcall 0, 0xffff                         ; cCycleEventList::NextTimeAfter
  1FEF  add sp, 8                               
  1FF2  les bx, ptr [bp + 6]                    
  1FF5  mov word ptr es:[bx + 0x42], dx         
  1FF9  mov word ptr es:[bx + 0x40], ax         
L_1FFD:
  1FFD  pop di                                  
  1FFE  pop si                                  
  1FFF  pop ds                                  
  2000  pop bp                                  
  2001  dec bp                                  
  2002  retf                                    

;--- cMonth::UpdateEffects (seg15:2003) ------------------------------
  2003  mov ax, ss                              
  2005  nop                                     
  2006  push ds                                 
  2007  mov ds, ax                              
  2009  push si                                 
  200A  push di                                 
  200B  pop di                                  
  200C  pop si                                  
  200D  pop ds                                  
  200E  retf                                    

;--- cMonth::StepCycling (seg15:200F) ------------------------------
  200F  mov ax, ss                              
  2011  nop                                     
  2012  inc bp                                  
  2013  push bp                                 
  2014  mov bp, sp                              
  2016  push ds                                 
  2017  mov ds, ax                              
  2019  push si                                 
  201A  push di                                 
  201B  les bx, ptr [bp + 6]                    
  201E  cmp word ptr es:[bx + 0x56], 0          ; " - Copyright 1994 Borland Intl."
  2023  je 0x2056                               
  2025  push word ptr es:[bx + 6]               
  2029  push word ptr es:[bx + 4]               
  202D  push word ptr es:[bx + 0xa]             
  2031  push word ptr es:[bx + 8]               
  2035  lcall 0, 0xffff                         ; cColorCycleList::Tick
  203A  add sp, 8                               
  203D  or ax, ax                               
  203F  je 0x206d                               
  2041  les bx, ptr [bp + 6]                    
  2044  push word ptr es:[bx + 6]               
  2048  push word ptr es:[bx + 4]               
  204C  lcall 0, 0xffff                         ; cColorTable::Commit
  2051  add sp, 4                               
  2054  jmp 0x206d                              
L_2056:
  2056  push 0                                  
  2058  push 0                                  
  205A  les bx, ptr [bp + 6]                    
  205D  push word ptr es:[bx + 0xa]             
  2061  push word ptr es:[bx + 8]               
  2065  lcall 0, 0xffff                         ; cColorCycleList::Tick
  206A  add sp, 8                               
L_206D:
  206D  pop di                                  
  206E  pop si                                  
  206F  pop ds                                  
  2070  pop bp                                  
  2071  dec bp                                  
  2072  retf                                    

;--- cMonth::InvalidateRect (seg15:2073) ------------------------------
  2073  mov ax, ss                              
  2075  nop                                     
  2076  inc bp                                  
  2077  push bp                                 
  2078  mov bp, sp                              
  207A  push ds                                 
  207B  mov ds, ax                              
  207D  push si                                 
  207E  push di                                 
  207F  push word ptr [bp + 0xc]                
  2082  push word ptr [bp + 0xa]                
  2085  les bx, ptr [bp + 6]                    
  2088  push word ptr es:[bx + 0x54]            ; "++ - Copyright 1994 Borland Intl."
  208C  push word ptr es:[bx + 0x52]            ; " C++ - Copyright 1994 Borland Intl."
  2090  lcall 0, 0xffff                         ; cRgn::AddRect
  2095  add sp, 8                               
  2098  pop di                                  
  2099  pop si                                  
  209A  pop ds                                  
  209B  pop bp                                  
  209C  dec bp                                  
  209D  retf                                    

;--- cMonth::InvalidateScene (seg15:209E) ------------------------------
  209E  mov ax, ss                              
  20A0  nop                                     
  20A1  inc bp                                  
  20A2  push bp                                 
  20A3  mov bp, sp                              
  20A5  push ds                                 
  20A6  mov ds, ax                              
  20A8  push si                                 
  20A9  push di                                 
  20AA  les bx, ptr [bp + 6]                    
  20AD  push word ptr es:[bx + 0x18]            
  20B1  push word ptr es:[bx + 0x16]            
  20B5  lcall 0, 0xffff                         ; cImage::Rect
  20BA  add sp, 4                               
  20BD  push dx                                 
  20BE  push ax                                 
  20BF  les bx, ptr [bp + 6]                    
  20C2  push word ptr es:[bx + 0x54]            ; "++ - Copyright 1994 Borland Intl."
  20C6  push word ptr es:[bx + 0x52]            ; " C++ - Copyright 1994 Borland Intl."
  20CA  lcall 0, 0xffff                         ; cRgn::AddRect
  20CF  add sp, 8                               
  20D2  pop di                                  
  20D3  pop si                                  
  20D4  pop ds                                  
  20D5  pop bp                                  
  20D6  dec bp                                  
  20D7  retf                                    

;--- cMonth::Redraw_unused (seg15:20D8) ------------------------------
  20D8  mov ax, ss                              
  20DA  nop                                     
  20DB  inc bp                                  
  20DC  push bp                                 
  20DD  mov bp, sp                              
  20DF  push ds                                 
  20E0  mov ds, ax                              
  20E2  push si                                 
  20E3  push di                                 
  20E4  les bx, ptr [bp + 6]                    
  20E7  cmp word ptr es:[bx + 0x4c], 0          ; "orland C++ - Copyright 1994 Borland Intl."
  20EC  je 0x2105                               
  20EE  push word ptr es:[bx + 0x14]            
  20F2  push word ptr es:[bx + 0x12]            
  20F6  push word ptr es:[bx + 0x2a]            
  20FA  push word ptr es:[bx + 0x28]            
  20FE  lcall 0, 0xffff                         ; FillScreenBlack
  2103  jmp 0x2113                              
L_2105:
  2105  push 0                                  
  2107  push 0                                  
  2109  push word ptr [bp + 8]                  
  210C  push word ptr [bp + 6]                  
  210F  push cs                                 
  2110  call 0xf22                              
L_2113:
  2113  add sp, 8                               
  2116  pop di                                  
  2117  pop si                                  
  2118  pop ds                                  
  2119  pop bp                                  
  211A  dec bp                                  
  211B  retf                                    

;--- sub_15_211C (seg15:211C) ------------------------------
  211C  add al, 0                               
  211E  nop                                     
  211F  and byte ptr [bp + si], cl              
  2121  add bh, bh                              ; seg15:238A
  2123  inc word ptr [bx + si]                  
  2125  add byte ptr [bp + di + 0x43], ah       
  2128  outsw dx, word ptr [si]                 
  2129  insb byte ptr es:[di], dx               
  212A  outsw dx, word ptr [si]                 
  212B  jb 0x2179                               
  212D  imul si, word ptr [bp + di + 0x74], 0x2a20
  2132  add byte ptr [si], al                   
  2134  add byte ptr [bx + si + 0xa20], dl      
  2138  add bh, bh                              ; seg15:2344
  213A  inc word ptr [bx + si]                  
  213C  add byte ptr [bp + di + 0x43], ah       
  213F  outsw dx, word ptr [si]                 
  2140  insb byte ptr es:[di], dx               
  2141  outsw dx, word ptr [si]                 
  2142  jb 0x2198                               
  2144  popaw                                   
  2145  bound bp, dword ptr [si + 0x65]         ; "94 Borland Intl."
  2148  and byte ptr [bp + si], ch              
  214A  add byte ptr [si], al                   
  214C  add byte ptr [bx + si + 0xa20], dl      
  2150  add bh, bh                              ; seg15:22FA
  2152  inc word ptr [bx + si]                  
  2154  add byte ptr [bp + di + 0x43], ah       
  2157  outsw dx, word ptr [si]                 
  2158  insb byte ptr es:[di], dx               
  2159  outsw dx, word ptr [si]                 
  215A  jb 0x219f                               
  215C  jns 0x21c1                              
  215E  insb byte ptr es:[di], dx               
  215F  dec sp                                  
  2161  imul si, word ptr [bp + di + 0x74], 0x2a20
  2166  add byte ptr [si], al                   
  2168  add byte ptr [bx + si + 0xa20], dl      
  216C  add bh, bh                              ; seg15:22B8
  216E  inc word ptr [bx + si]                  
  2170  add byte ptr [bp + di + 0x46], ah       
  2173  popaw                                   
  2174  jb 0x2198                               
  2178  sub al, byte ptr [bx + si]              

;--- sub_15_217A (seg15:217A) ------------------------------
  217A  add al, 0                               
  217C  nop                                     
  217D  and byte ptr [bp + si], cl              
  217F  add bh, bh                              ; seg15:226E
  2181  inc word ptr [bx + si]                  
  2183  add byte ptr [bp + di + 0x45], ah       
  2186  jbe 0x21ed                              
  2188  outsb dx, byte ptr [si]                 
  2189  je 0x21e2                               
  218B  outsw dx, word ptr [si]                 
  218C  jb 0x21f9                               
  218E  dec sp                                  
  218F  imul si, word ptr [bp + di + 0x74], 0x2a20
  2194  add byte ptr [si], al                   
  2196  add byte ptr [bx + si + 0xa20], dl      
  219A  add bh, bh                              ; seg15:2224
  219C  inc word ptr [bx + si]                  
  219E  add byte ptr [bp + di + 0x43], ah       
  21A1  jns 0x2206                              
  21A3  insb byte ptr es:[di], dx               
  21A4  inc bp                                  
  21A6  jbe 0x220d                              
  21A8  outsb dx, byte ptr [si]                 
  21A9  je 0x21f7                               
  21AB  imul si, word ptr [bp + di + 0x74], 0x2a20
  21B0  add byte ptr [si], al                   
  21B2  add byte ptr [bx + si + 0xa20], dl      
  21B6  add bh, bh                              ; seg15:21E4
  21B8  inc word ptr [bx + si]                  
  21BA  add byte ptr [bp + di + 0x52], ah       ; " C++ - Copyright 1994 Borland Intl."
  21BD  outsb dx, byte ptr [esi]                
  21BF  and byte ptr [bp + si], ch              
L_21C1:
  21C1  add byte ptr [si - 0x6f30], cl          
  21C5  inc bp                                  
  21C6  push bp                                 
  21C7  mov bp, sp                              
  21C9  push ds                                 
  21CA  mov ds, ax                              
  21CC  push si                                 
  21CD  push di                                 
  21CE  mov dx, word ptr [bp + 6]               
  21D1  or dx, dx                               
  21D3  jge 0x21dc                              
  21D5  mov ax, dx                              
  21D7  imul ax, ax, -1                         
  21DA  jmp 0x21de                              
L_21DC:
  21DC  mov ax, dx                              
L_21DE:
  21DE  pop di                                  
  21DF  pop si                                  
  21E0  pop ds                                  
  21E1  pop bp                                  
L_21E2:
  21E2  dec bp                                  
  21E3  retf                                    

;--- sub_15_21E4 (seg15:21E4) ------------------------------
  21E4  push es                                 
  21E5  add byte ptr [bp + di], al              
  21E7  add byte ptr [0x200], ah                
  21EB  add byte ptr [bx], dh                   
  21EE  sub al, 0                               
  21F0  cmp byte ptr [bx + si], al              
  21F2  add byte ptr [bx + si], al              
  21F4  add byte ptr [bx + si], al              
  21F6  add byte ptr [bx + si], al              
  21F8  add byte ptr [bx + si], al              
  21FA  add byte ptr [bx + si], al              
  21FC  add byte ptr [bx + si], al              
  21FE  add al, byte ptr [bx + si]              
  2200  add al, byte ptr [bx + si]              
  2202  db 0xff                                 
  2203  inc word ptr [bx + si]                  
  2205  add byte ptr [di], al                   
  2207  add byte ptr [si], bh                   
  2209  add byte ptr [bp + di + 0x52], ah       ; " C++ - Copyright 1994 Borland Intl."
  220C  outsb dx, byte ptr [esi]                
  220E  add byte ptr [bx + si], al              
  2210  db 0xff                                 
  2211  inc word ptr [bx + si]                  
  2213  add byte ptr [bx + si], al              
  2215  add byte ptr [bp + di], al              
  2217  add byte ptr [bx + si], al              
  2219  add byte ptr [bx + si], al              
  221B  add byte ptr [bx + si], al              
  221D  add byte ptr [bx + si], al              
  221F  add byte ptr [bx + si], al              
  2221  add byte ptr [bx + si], al              
  2223  add byte ptr [si], cl                   
  2225  add byte ptr [bp + di], al              
  2227  add byte ptr [0x200], ah                
  222B  add byte ptr [bx], dh                   
  222E  add byte ptr ss:[bp + si], al           
  2232  add byte ptr [bx + si], al              
  2234  add byte ptr [bx + si], al              
  2236  add byte ptr [bx + si], al              
  2238  add byte ptr [bx + si], al              
  223A  add byte ptr [bx + si], al              
  223C  add byte ptr [bx + si], al              
  223E  add ax, word ptr [bx + si]              
  2240  add ax, word ptr [bx + si]              
  2242  db 0xff                                 
  2243  inc word ptr [bx + si]                  
  2245  add byte ptr [di], al                   
  2247  add byte ptr [bp], al                   
  224A  arpl word ptr [bp + di + 0x79], ax      
  224D  arpl word ptr [si + 0x65], bp           ; "94 Borland Intl."
  2250  inc bp                                  
  2251  jbe 0x22b8                              
  2253  outsb dx, byte ptr [si]                 
  2254  je 0x22a2                               
  2256  imul si, word ptr [bp + di + 0x74], 0xff00; seg6:1414
  225B  inc word ptr [bx + si]                  
  225D  add byte ptr [bx + si], al              
  225F  add byte ptr [bp + di], al              
  2261  add byte ptr [bx + si], al              
  2263  add byte ptr [bx + si], al              
  2265  add byte ptr [bx + si], al              
  2267  add byte ptr [bx + si], al              
  2269  add byte ptr [bx + si], al              
  226B  add byte ptr [bx + si], al              
  226D  add byte ptr [0x300], cl                
  2271  add byte ptr [0x200], ah                
  2275  add byte ptr [bx], dh                   
  2278  add byte ptr ss:[bp + si], al           
  227C  add byte ptr [bx + si], al              
  227E  add byte ptr [bx + si], al              
  2280  add byte ptr [bx + si], al              
  2282  add byte ptr [bx + si], al              
  2284  add byte ptr [bx + si], al              
  2286  add byte ptr [bx + si], al              
  2288  add ax, word ptr [bx + si]              
  228A  add ax, word ptr [bx + si]              
  228C  db 0xff                                 
  228D  inc word ptr [bx + si]                  
  228F  add byte ptr [di], al                   
  2291  add byte ptr [bp], al                   
  2294  arpl word ptr [di + 0x76], ax           
  2297  outsb dx, byte ptr gs:[si]              
  2299  je 0x22f2                               
  229B  outsw dx, word ptr [si]                 
  229C  jb 0x2309                               
  229E  dec sp                                  
  229F  imul si, word ptr [bp + di + 0x74], 0   
  22A4  db 0xff                                 
  22A5  inc word ptr [bx + si]                  
  22A7  add byte ptr [bx + si], al              
  22A9  add byte ptr [bp + di], al              
  22AB  add byte ptr [bx + si], al              
  22AD  add byte ptr [bx + si], al              
  22AF  add byte ptr [bx + si], al              
  22B1  add byte ptr [bx + si], al              
  22B3  add byte ptr [bx + si], al              
  22B5  add byte ptr [bx + si], al              
  22B7  add byte ptr [si], ah                   
  22B9  add byte ptr [bp + di], al              
  22BB  add byte ptr [0x200], ah                
  22BF  add byte ptr [bx], dh                   
  22C2  add byte ptr cs:[bp + si], bh           
  22C5  add byte ptr [bx + si], al              
  22C7  add byte ptr [bx + si], al              
  22C9  add byte ptr [bx + si], al              
  22CB  add byte ptr [bx + si], al              
  22CD  add byte ptr [bx + si], al              
  22CF  add byte ptr [bx + si], al              
  22D1  add byte ptr [bp + si], al              
  22D3  add byte ptr [bp + si], al              
  22D5  add bh, bh                              ; cFader::vf2
  22D7  inc word ptr [bx + si]                  
  22D9  add byte ptr [di], al                   
  22DB  add byte ptr [0x6300], bh               
  22DF  inc si                                  
  22E0  popaw                                   
  22E1  jb 0x22e5                               
L_22E5:
  22E5  add bh, bh                              ; seg2:22DD
  22E7  inc word ptr [bx + si]                  
  22E9  add byte ptr [bx + si], al              
  22EB  add byte ptr [bp + di], al              
  22ED  add byte ptr [bx + si], al              
  22EF  add byte ptr [bx + si], al              
  22F1  add byte ptr [bx + si], al              
  22F3  add byte ptr [bx + si], al              
  22F5  add byte ptr [bx + si], al              
  22F7  add byte ptr [bx + si], al              
  22F9  add byte ptr [0x300], dl                
  22FD  add byte ptr [0x200], ah                
  2301  add byte ptr [bx], dh                   
  2304  add byte ptr ss:[bp + si], al           
  2308  add byte ptr [bx + si], al              
  230A  add byte ptr [bx + si], al              
  230C  add byte ptr [bx + si], al              
  230E  add byte ptr [bx + si], al              
  2310  add byte ptr [bx + si], al              
  2312  add byte ptr [bx + si], al              
  2314  add al, byte ptr [bx + si]              
  2316  add al, byte ptr [bx + si]              
  2318  db 0xff                                 
  2319  inc word ptr [bx + si]                  
  231B  add byte ptr [di], al                   
  231D  add byte ptr [bp], al                   
  2320  arpl word ptr [bp + di + 0x6f], ax      ; " Intl."
  2323  insb byte ptr es:[di], dx               
  2324  outsw dx, word ptr [si]                 
  2325  jb 0x236a                               
  2327  jns 0x238c                              
  2329  insb byte ptr es:[di], dx               
  232A  dec sp                                  
  232C  imul si, word ptr [bp + di + 0x74], 0xff00; seg2:22DD
  2331  inc word ptr [bx + si]                  
  2333  add byte ptr [bx + si], al              
  2335  add byte ptr [bp + di], al              
  2337  add byte ptr [bx + si], al              
  2339  add byte ptr [bx + si], al              
  233B  add byte ptr [bx + si], al              
  233D  add byte ptr [bx + si], al              
  233F  add byte ptr [bx + si], al              
  2341  add byte ptr [bx + si], al              
  2343  add byte ptr [bx + si], cl              
  2345  add byte ptr [bp + di], al              
  2347  add byte ptr [0x200], ah                
  234B  add byte ptr [bx], dh                   
  234E  xor al, byte ptr [bx + si]              
  2350  add byte ptr ds:[bx + si], al           
  2353  add byte ptr [bx + si], al              
  2355  add byte ptr [bx + si], al              
  2357  add byte ptr [bx + si], al              
  2359  add byte ptr [bx + si], al              
  235B  add byte ptr [bx + si], al              
  235D  add byte ptr [bp + si], al              
  235F  add byte ptr [bp + si], al              
  2361  add bh, bh                              ; cColorTable::~cColorTable
  2363  inc word ptr [bx + si]                  
  2365  add byte ptr [di], al                   
  2367  add byte ptr [bp + si], al              
L_236A:
  236A  arpl word ptr [bp + di + 0x6f], ax      ; " Intl."
  236D  insb byte ptr es:[di], dx               
  236E  outsw dx, word ptr [si]                 
  236F  jb 0x23c5                               
  2371  popaw                                   
  2372  bound bp, dword ptr [si + 0x65]         ; "94 Borland Intl."
  2375  add bh, bh                              ; seg2:22DD
  2377  inc word ptr [bx + si]                  
  2379  add byte ptr [bx + si], al              
  237B  add byte ptr [bp + di], al              
  237D  add byte ptr [bx + si], al              
  237F  add byte ptr [bx + si], al              
  2381  add byte ptr [bx + si], al              
  2383  add byte ptr [bx + si], al              
  2385  add byte ptr [bx + si], al              
  2387  add byte ptr [bx + si], al              
  2389  add byte ptr [si], cl                   
  238B  add byte ptr [bp + di], al              
  238D  add byte ptr [0x200], ah                
  2391  add byte ptr [bx], dh                   
  2394  xor al, byte ptr [bx + si]              
  2396  add byte ptr ds:[bx + si], al           
  2399  add byte ptr [bx + si], al              
  239B  add byte ptr [bx + si], al              
  239D  add byte ptr [bx + si], al              
  239F  add byte ptr [bx + si], al              
  23A1  add byte ptr [bx + si], al              
  23A3  add byte ptr [bp + di], al              
  23A5  add byte ptr [bp + di], al              
  23A7  add bh, bh                              ; cColorList::vf2
  23A9  inc word ptr [bx + si]                  
  23AB  add byte ptr [di], al                   
  23AD  add byte ptr [bp + si], al              
  23B0  arpl word ptr [bp + di + 0x6f], ax      ; " Intl."
  23B3  insb byte ptr es:[di], dx               
  23B4  outsw dx, word ptr [si]                 
  23B5  jb 0x2403                               
  23B7  imul si, word ptr [bp + di + 0x74], 0   
  23BC  db 0xff                                 
  23BD  inc word ptr [bx + si]                  
  23BF  add byte ptr [bx + si], al              
  23C1  add byte ptr [bp + di], al              
  23C3  add byte ptr [bx + si], al              
L_23C5:
  23C5  add byte ptr [bx + si], al              
  23C7  add byte ptr [bx + si], al              
  23C9  add byte ptr [bx + si], al              
  23CB  add byte ptr [bx + si], al              
  23CD  add byte ptr [bx + si], al              
  23CF  add byte ptr [si - 0x6f30], cl          
  23D3  inc bp                                  
  23D4  push bp                                 
  23D5  mov bp, sp                              
  23D7  push ds                                 
  23D8  mov ds, ax                              
  23DA  push si                                 
  23DB  push di                                 
  23DC  mov ax, word ptr [bp + 6]               
  23DF  or ax, word ptr [bp + 8]                
  23E2  je 0x2418                               
  23E4  sub word ptr ss:[0x10], 1               
  23EA  sbb word ptr ss:[0x12], 0               
  23F0  push 0                                  
  23F2  push word ptr [bp + 8]                  
  23F5  push word ptr [bp + 6]                  
  23F8  lcall 0, 0xffff                         ; cList::vf2
  23FD  add sp, 6                               
  2400  test byte ptr [bp + 0xa], 1             
  2404  je 0x2416                               
  2406  push word ptr [bp + 8]                  
  2409  push word ptr [bp + 6]                  
  240C  lcall 0, 0xffff                         ; operator_delete
  2411  add sp, 4                               
  2414  jmp 0x241a                              
L_2416:
  2416  jmp 0x241a                              
L_2418:
  2418  xor ax, ax                              
L_241A:
  241A  pop di                                  
  241B  pop si                                  
  241C  pop ds                                  
  241D  pop bp                                  
  241E  dec bp                                  
  241F  retf                                    

;--- sub_15_2420 (seg15:2420) ------------------------------
  2420  push cs                                 
  2421  add byte ptr [bp + di], al              
  2423  add byte ptr [0x200], ah                
  2427  add byte ptr [bx], dh                   
  242A  xor byte ptr [bx + si], al              
  242C  cmp al, 0                               
  242E  add byte ptr [bx + si], al              
  2430  add byte ptr [bx + si], al              
  2432  add byte ptr [bx + si], al              
  2434  add byte ptr [bx + si], al              
  2436  add byte ptr [bx + si], al              
  2438  add byte ptr [bx + si], al              
  243A  add al, byte ptr [bx + si]              
  243C  add al, byte ptr [bx + si]              
  243E  db 0xff                                 
  243F  inc word ptr [bx + si]                  
  2441  add byte ptr [di], al                   
  2443  add byte ptr [bx + si], al              
  2446  arpl word ptr [bx + 0x6f], dx           ; " Intl."
  2449  jb 0x24b6                               
  244B  dec sp                                  
  244C  imul si, word ptr [bp + di + 0x74], 0xff00; seg2:22DD
  2451  inc word ptr [bx + si]                  
  2453  add byte ptr [bx + si], al              
  2455  add byte ptr [bp + di], al              
  2457  add byte ptr [bx + si], al              
  2459  add byte ptr [bx + si], al              
  245B  add byte ptr [bx + si], al              
  245D  add byte ptr [bx + si], al              
  245F  add byte ptr [bx + si], al              
  2461  add byte ptr [bx + si], al              
  2463  add byte ptr [si - 0x6f30], cl          
  2467  inc bp                                  
  2468  push bp                                 
  2469  mov bp, sp                              
  246B  push ds                                 
  246C  mov ds, ax                              
  246E  push si                                 
  246F  push di                                 
  2470  mov ax, word ptr [bp + 6]               
  2473  or ax, word ptr [bp + 8]                
  2476  je 0x24ac                               
  2478  sub word ptr ss:[0x10], 1               
  247E  sbb word ptr ss:[0x12], 0               
  2484  push 0                                  
  2486  push word ptr [bp + 8]                  
  2489  push word ptr [bp + 6]                  
  248C  lcall 0, 0xffff                         ; cWorkList::vf2
  2491  add sp, 6                               
  2494  test byte ptr [bp + 0xa], 1             
  2498  je 0x24aa                               
  249A  push word ptr [bp + 8]                  
  249D  push word ptr [bp + 6]                  
  24A0  lcall 0, 0xffff                         ; operator_delete
  24A5  add sp, 4                               
  24A8  jmp 0x24ae                              
L_24AA:
  24AA  jmp 0x24ae                              
L_24AC:
  24AC  xor ax, ax                              
L_24AE:
  24AE  pop di                                  
  24AF  pop si                                  
  24B0  pop ds                                  
  24B1  pop bp                                  
  24B2  dec bp                                  
  24B3  retf                                    

;--- cFader::vf2 (seg15:24B4) ------------------------------
  24B4  mov ax, ss                              
L_24B6:
  24B6  nop                                     
  24B7  inc bp                                  
  24B8  push bp                                 
  24B9  mov bp, sp                              
  24BB  push ds                                 
  24BC  mov ds, ax                              
  24BE  push si                                 
  24BF  push di                                 
  24C0  mov ax, word ptr [bp + 6]               
  24C3  or ax, word ptr [bp + 8]                
  24C6  je 0x24fc                               
  24C8  sub word ptr ss:[0x10], 1               
  24CE  sbb word ptr ss:[0x12], 0               
  24D4  push 0                                  
  24D6  push word ptr [bp + 8]                  
  24D9  push word ptr [bp + 6]                  
  24DC  lcall 0, 0xffff                         ; cObject::~cObject
  24E1  add sp, 6                               
  24E4  test byte ptr [bp + 0xa], 1             
  24E8  je 0x24fa                               
  24EA  push word ptr [bp + 8]                  
  24ED  push word ptr [bp + 6]                  
  24F0  lcall 0, 0xffff                         ; operator_delete
  24F5  add sp, 4                               
  24F8  jmp 0x24fe                              
L_24FA:
  24FA  jmp 0x24fe                              
L_24FC:
  24FC  xor ax, ax                              
L_24FE:
  24FE  pop di                                  
  24FF  pop si                                  
  2500  pop ds                                  
  2501  pop bp                                  
  2502  dec bp                                  
  2503  retf                                    

;--- cColorList::vf2 (seg15:2504) ------------------------------
  2504  mov ax, ss                              
  2506  nop                                     
  2507  inc bp                                  
  2508  push bp                                 
  2509  mov bp, sp                              
  250B  push ds                                 
  250C  mov ds, ax                              
  250E  push si                                 
  250F  push di                                 
  2510  mov ax, word ptr [bp + 6]               
  2513  or ax, word ptr [bp + 8]                
  2516  je 0x254c                               
  2518  sub word ptr ss:[0x10], 1               
  251E  sbb word ptr ss:[0x12], 0               
  2524  push 0                                  
  2526  push word ptr [bp + 8]                  
  2529  push word ptr [bp + 6]                  
  252C  lcall 0, 0xffff                         ; cList::vf2
  2531  add sp, 6                               
  2534  test byte ptr [bp + 0xa], 1             
  2538  je 0x254a                               
  253A  push word ptr [bp + 8]                  
  253D  push word ptr [bp + 6]                  
  2540  lcall 0, 0xffff                         ; operator_delete
  2545  add sp, 4                               
  2548  jmp 0x254e                              
L_254A:
  254A  jmp 0x254e                              
L_254C:
  254C  xor ax, ax                              
L_254E:
  254E  pop di                                  
  254F  pop si                                  
  2550  pop ds                                  
  2551  pop bp                                  
  2552  dec bp                                  
  2553  retf                                    
