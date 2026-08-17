; ================ SEGMENT 10 (CODE) len=0x1623 file=0x14E00 ================

;--- cFerrari::Init (seg10:0000) ------------------------------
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
  0012  lcall 0, 0xffff                         ; cArt::vf0
  0017  add sp, 4                               
  001A  les bx, ptr [bp + 6]                    
  001D  mov word ptr es:[bx + 0x1c], 0          
  0023  mov word ptr es:[bx + 0x1a], 0          
  0029  mov word ptr es:[bx + 0x1e], 1          
  002F  pop di                                  
  0030  pop si                                  
  0031  pop ds                                  
  0032  pop bp                                  
  0033  dec bp                                  
  0034  retf                                    

;--- cFerrari::Construct (seg10:0035) ------------------------------
  0035  mov ax, ss                              
  0037  nop                                     
  0038  inc bp                                  
  0039  push bp                                 
  003A  mov bp, sp                              
  003C  push ds                                 
  003D  mov ds, ax                              
  003F  push si                                 
  0040  push di                                 
  0041  push word ptr [bp + 8]                  
  0044  push word ptr [bp + 6]                  
  0047  lcall 0, 0xffff                         ; cArt::vf1
  004C  add sp, 4                               
  004F  pop di                                  
  0050  pop si                                  
  0051  pop ds                                  
  0052  pop bp                                  
  0053  dec bp                                  
  0054  retf                                    

;--- cFerrari::~cFerrari (seg10:0055) ------------------------------
  0055  mov ax, ss                              
  0057  nop                                     
  0058  inc bp                                  
  0059  push bp                                 
  005A  mov bp, sp                              
  005C  push ds                                 
  005D  mov ds, ax                              
  005F  push si                                 
  0060  push di                                 
  0061  sub word ptr ss:[0x10], 1               
  0067  sbb word ptr ss:[0x12], 0               
  006D  mov ax, word ptr [bp + 6]               
  0070  or ax, word ptr [bp + 8]                
  0073  je 0xcb                                 
  0075  les bx, ptr [bp + 6]                    
  0078  mov word ptr es:[bx + 2], 0x81f5        
  007E  mov ax, word ptr es:[bx + 0x1a]         
  0082  or ax, word ptr es:[bx + 0x1c]          
  0086  je 0xa7                                 
  0088  push word ptr es:[bx + 0x1c]            
  008C  push word ptr es:[bx + 0x1a]            
  0090  lcall 0, 0xffff                         ; operator_delete_far
  0095  add sp, 4                               
  0098  les bx, ptr [bp + 6]                    
  009B  mov word ptr es:[bx + 0x1c], 0          
  00A1  mov word ptr es:[bx + 0x1a], 0          
L_00A7:
  00A7  push 0                                  
  00A9  push word ptr [bp + 8]                  
  00AC  push word ptr [bp + 6]                  
  00AF  lcall 0, 0xffff                         ; cArt::vf2
  00B4  add sp, 6                               
  00B7  test byte ptr [bp + 0xa], 1             
  00BB  je 0xcb                                 
  00BD  push word ptr [bp + 8]                  
  00C0  push word ptr [bp + 6]                  
  00C3  lcall 0, 0xffff                         ; operator_delete
  00C8  add sp, 4                               
L_00CB:
  00CB  pop di                                  
  00CC  pop si                                  
  00CD  pop ds                                  
  00CE  pop bp                                  
  00CF  dec bp                                  
  00D0  retf                                    

;--- cFerrari::Tick (seg10:00D1) ------------------------------
  00D1  mov ax, ss                              
  00D3  nop                                     
  00D4  inc bp                                  
  00D5  push bp                                 
  00D6  mov bp, sp                              
  00D8  push ds                                 
  00D9  mov ds, ax                              
  00DB  push si                                 
  00DC  push di                                 
  00DD  les bx, ptr [bp + 6]                    
  00E0  mov ax, word ptr es:[bx + 0x1a]         
  00E4  or ax, word ptr es:[bx + 0x1c]          
  00E8  je 0x100                                
  00EA  push word ptr es:[bx + 0x1c]            
  00EE  push word ptr es:[bx + 0x1a]            
  00F2  les bx, ptr es:[bx + 0x1a]              
  00F6  mov bx, word ptr es:[bx + 2]            
  00FA  lcall [bx + 0x10]                       
  00FD  add sp, 4                               
L_0100:
  0100  pop di                                  
  0101  pop si                                  
  0102  pop ds                                  
  0103  pop bp                                  
  0104  dec bp                                  
  0105  retf                                    

;--- sub_10_0106 (seg10:0106) ------------------------------
  0106  db 0xff                                 
  0107  inc word ptr [bx + si]                  
  0109  add byte ptr [bx - 0x5e0], al           
  010D  inc word ptr [bx + si]                  
  010F  add byte ptr [bx + si], al              
  0111  add byte ptr [bx + si], al              
  0113  add bh, bh                              ; seg10:0A7B
  0115  inc word ptr [bx + si]                  
  0117  add byte ptr [bx - 0x9e0], al           
  011B  inc word ptr [bx + si]                  
  011D  add byte ptr [bx + si], al              
  011F  add byte ptr [bx + si], al              
  0121  add bh, bh                              ; seg10:0A8C
  0123  inc word ptr [bx + si]                  
  0125  add byte ptr [bx - 0xde0], al           
  0129  inc word ptr [bx + si]                  
  012B  add byte ptr [bx + si], al              
  012D  add byte ptr [bx + si], al              
  012F  add bh, bh                              ; seg10:0A9D
  0131  inc word ptr [bx + si]                  
  0133  add byte ptr [bx - 0x11e0], al          
  0137  inc word ptr [bx + si]                  
  0139  add byte ptr [bx + si], al              
  013B  add byte ptr [bx + si], al              
  013D  add bh, bh                              ; seg10:0AAE
  013F  inc word ptr [bx + si]                  
  0141  add byte ptr [bx - 0x15e0], al          
  0145  inc word ptr [bx + si]                  
  0147  add byte ptr [bx + si], al              
  0149  add byte ptr [bx + si], al              
  014B  add bh, bh                              ; seg10:0ABF
  014D  inc word ptr [bx + si]                  
  014F  add byte ptr [bx - 0x19e0], al          
  0153  inc word ptr [bx + si]                  
  0155  add byte ptr [bx + si], al              
  0157  add byte ptr [bx + si], al              
  0159  add bh, bh                              ; seg10:0AD0
  015B  inc word ptr [bx + si]                  
  015D  add byte ptr [bx - 0x1de0], al          
  0161  inc word ptr [bx + si]                  
  0163  add byte ptr [bx + si], al              
  0165  add byte ptr [bx + si], al              
  0167  add bh, bh                              ; seg10:0AE1
  0169  inc word ptr [bx + si]                  
  016B  add byte ptr [bx - 0x21e0], al          
  016F  inc word ptr [bx + si]                  
  0171  add byte ptr [bx + si], al              
  0173  add byte ptr [bx + si], al              
  0175  add bh, bh                              ; seg10:0AF2
  0177  inc word ptr [bx + si]                  
  0179  add byte ptr [bx - 0x25e0], al          
  017D  inc word ptr [bx + si]                  
  017F  add byte ptr [bx + si], al              
  0181  add byte ptr [bx + si], al              
  0183  add bh, bh                              ; seg10:0B03
  0185  inc word ptr [bx + si]                  
  0187  add byte ptr [bx - 0x29e0], al          
  018B  inc word ptr [bx + si]                  
  018D  add byte ptr [bx + si], al              
  018F  add byte ptr [bx + si], al              
  0191  add bh, bh                              ; seg10:0B14
  0193  inc word ptr [bx + si]                  
  0195  add byte ptr [bx - 0x2de0], al          
  0199  inc word ptr [bx + si]                  
  019B  add byte ptr [bx + si], al              
  019D  add byte ptr [bx + si], al              
  019F  add bh, bh                              ; seg10:0B25
  01A1  inc word ptr [bx + si]                  
  01A3  add byte ptr [bx - 0x31e0], al          
  01A7  inc word ptr [bx + si]                  
  01A9  add byte ptr [bx + si], al              
  01AB  add byte ptr [bx + si], al              
  01AD  add byte ptr [bx + si], al              
  01AF  add byte ptr [bx + si], al              
  01B1  add byte ptr [bx + si + 0xff], dh       
  01B5  add byte ptr [di], al                   
  01B7  add byte ptr [bx + si], al              
  01B9  add bh, bh                              
  01BB  inc word ptr [0x500]                    
  01BF  add byte ptr [bx + si], al              
  01C1  add bh, bh                              ; seg10:0106
  01C3  inc word ptr [bx + si]                  
  01C5  add byte ptr [di], al                   
  01C7  add byte ptr [bx + si], al              
  01C9  add bh, bh                              
  01CB  call word ptr [0x500]                   
  01CF  add byte ptr [bx + si], al              
  01D1  add bh, bh                              ; seg10:0114
  01D3  inc word ptr [bx + si]                  
  01D5  add byte ptr [di], al                   
  01D7  add byte ptr [bx + si], al              
  01D9  add bh, bh                              
  01DB  jmp word ptr [0x500]                    
  01DF  add byte ptr [bx + si], al              
  01E1  add bh, bh                              ; seg10:0122
  01E3  inc word ptr [bx + si]                  
  01E5  add byte ptr [di], al                   
  01E7  add byte ptr [bx + si], al              
  01E9  add bh, bh                              
  01EB  push word ptr [0x500]                   
  01EF  add byte ptr [bx + si], al              
  01F1  add bh, bh                              ; seg10:0130
  01F3  inc word ptr [bx + si]                  
  01F5  add byte ptr [di], al                   
  01F7  add byte ptr [bx + si], al              
  01F9  add bh, bh                              
  01FB  inc word ptr [bp]                       
  01FE  add ax, 0                               
  0201  add bh, bh                              ; seg10:013E
  0203  inc word ptr [bx + si]                  
  0205  add byte ptr [di], al                   
  0207  add byte ptr [bx + si], al              
  0209  add bh, bh                              
  020B  call word ptr [bp]                      
  020E  add ax, 0                               
  0211  add bh, bh                              ; seg10:014C
  0213  inc word ptr [bx + si]                  
  0215  add byte ptr [di], al                   
  0217  add byte ptr [bx + si], al              
  0219  add bh, bh                              
  021B  jmp word ptr [bp]                       
  021E  add ax, 0                               
  0221  add bh, bh                              ; seg10:015A
  0223  inc word ptr [bx + si]                  
  0225  add byte ptr [di], al                   
  0227  add byte ptr [bx + si], al              
  0229  add bh, bh                              
  022B  push word ptr [bp]                      
  022E  add ax, 0                               
  0231  add bh, bh                              ; seg10:0168
  0233  inc word ptr [bx + si]                  
  0235  add byte ptr [di], al                   
  0237  add byte ptr [bx + si], al              
  0239  add bh, bh                              
  023B  inc word ptr [bp + 0x500]               
  023F  add byte ptr [bx + si], al              
  0241  add bh, bh                              ; seg10:0176
  0243  inc word ptr [bx + si]                  
  0245  add byte ptr [di], al                   
  0247  add byte ptr [bx + si], al              
  0249  add bh, bh                              
  024B  call word ptr [bp + 0x500]              
  024F  add byte ptr [bx + si], al              
  0251  add bh, bh                              ; seg10:0184
  0253  inc word ptr [bx + si]                  
  0255  add byte ptr [di], al                   
  0257  add byte ptr [bx + si], al              
  0259  add bh, bh                              
  025B  jmp word ptr [bp + 0x500]               
  025F  add byte ptr [bx + si], al              
  0261  add bh, bh                              ; seg10:0192
  0263  inc word ptr [bx + si]                  
  0265  add byte ptr [di], al                   
  0267  add byte ptr [bx + si], al              
  0269  add bh, bh                              
  026B  push word ptr [bp + 0x500]              
  026F  add byte ptr [bx + si], al              
  0271  add bh, bh                              ; seg10:01A0
  0273  dec word ptr [si - 0x6f30]              
  0277  inc bp                                  
  0278  push bp                                 
  0279  mov bp, sp                              
  027B  push ds                                 
  027C  mov ds, ax                              
  027E  sub sp, 0x6c                            ; "and Intl."
  0281  push si                                 
  0282  push di                                 
  0283  mov ax, 0xffff                          ; SEG cFerrari::Init
  0286  mov bx, 0xffff                          ; seg10:01AE
  0289  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  028E  push ss                                 
  028F  lea ax, [bp - 0x6e]                     ; "d Intl."
  0292  push ax                                 
  0293  lcall 0, 0xffff                         ; PushErrorFrame
  0298  add sp, 4                               
  029B  push ss                                 
  029C  lea ax, [bp - 0x6c]                     ; "and Intl."
  029F  push ax                                 
  02A0  lcall 0, 0xffff                         ; rtl_setjmp
  02A5  or ax, ax                               
  02A7  je 0x2ac                                
  02A9  jmp 0x8e4                               
L_02AC:
  02AC  push word ptr [bp + 8]                  
  02AF  push word ptr [bp + 6]                  
  02B2  lcall 0, 0xffff                         ; cArt::vf4
  02B7  add sp, 4                               
  02BA  les bx, ptr [bp + 6]                    
  02BD  mov ax, word ptr es:[bx + 0x1a]         
  02C1  or ax, word ptr es:[bx + 0x1c]          
  02C5  je 0x2e6                                
  02C7  push word ptr es:[bx + 0x1c]            
  02CB  push word ptr es:[bx + 0x1a]            
  02CF  lcall 0, 0xffff                         ; operator_delete_far
  02D4  add sp, 4                               
  02D7  les bx, ptr [bp + 6]                    
  02DA  mov word ptr es:[bx + 0x1c], 0          
  02E0  mov word ptr es:[bx + 0x1a], 0          
L_02E6:
  02E6  les bx, ptr [bp + 6]                    
  02E9  mov bx, word ptr es:[bx + 0xa]          
  02ED  inc bx                                  
  02EE  dec bx                                  
  02EF  cmp bx, 0xb                             
  02F2  jbe 0x2f7                               
  02F4  jmp 0x811                               
L_02F7:
  02F7  add bx, bx                              
  02F9  jmp word ptr cs:[bx + 0x93f]            
  02FE  push 0x9c                               
  0301  lcall 0, 0xffff                         ; operator_new
  0306  pop cx                                  
  0307  mov word ptr [bp - 4], dx               
  030A  mov word ptr [bp - 6], ax               
  030D  or ax, dx                               
  030F  je 0x360                                
  0311  mov word ptr [bp - 0x44], 0xe           
  0316  les bx, ptr [bp - 6]                    
  0319  mov word ptr es:[bx + 2], 0x82c9        
  031F  add word ptr ss:[0x10], 1               
  0325  adc word ptr ss:[0x12], 0               
  032B  mov word ptr es:[bx + 2], 0x888a        
  0331  add word ptr ss:[0x10], 1               
  0337  adc word ptr ss:[0x12], 0               
  033D  mov word ptr es:[bx + 2], 0x88be        
  0343  add word ptr ss:[0x10], 1               
  0349  adc word ptr ss:[0x12], 0               
  034F  sub word ptr ss:[0x10], 3               
  0355  sbb word ptr ss:[0x12], 0               
  035B  mov word ptr [bp - 0x44], 6             
L_0360:
  0360  mov dx, word ptr [bp - 4]               
  0363  mov ax, word ptr [bp - 6]               
  0366  jmp 0x7fc                               
  0369  push 0x90                               
  036C  lcall 0, 0xffff                         ; operator_new
  0371  pop cx                                  
  0372  mov word ptr [bp - 8], dx               
  0375  mov word ptr [bp - 0xa], ax             
  0378  or ax, dx                               
  037A  je 0x3cb                                
  037C  mov word ptr [bp - 0x44], 0x1e          
  0381  les bx, ptr [bp - 0xa]                  
  0384  mov word ptr es:[bx + 2], 0x82c9        
  038A  add word ptr ss:[0x10], 1               
  0390  adc word ptr ss:[0x12], 0               
  0396  mov word ptr es:[bx + 2], 0x888a        
  039C  add word ptr ss:[0x10], 1               
  03A2  adc word ptr ss:[0x12], 0               
  03A8  mov word ptr es:[bx + 2], 0x86ea        
  03AE  add word ptr ss:[0x10], 1               
  03B4  adc word ptr ss:[0x12], 0               
  03BA  sub word ptr ss:[0x10], 3               
  03C0  sbb word ptr ss:[0x12], 0               
  03C6  mov word ptr [bp - 0x44], 0x16          
L_03CB:
  03CB  mov dx, word ptr [bp - 8]               
  03CE  mov ax, word ptr [bp - 0xa]             
  03D1  jmp 0x7fc                               
  03D4  push 0x90                               
  03D7  lcall 0, 0xffff                         ; operator_new
  03DC  pop cx                                  
  03DD  mov word ptr [bp - 0xc], dx             
  03E0  mov word ptr [bp - 0xe], ax             
  03E3  or ax, dx                               
  03E5  je 0x436                                
  03E7  mov word ptr [bp - 0x44], 0x2e          
  03EC  les bx, ptr [bp - 0xe]                  
  03EF  mov word ptr es:[bx + 2], 0x82c9        
  03F5  add word ptr ss:[0x10], 1               
  03FB  adc word ptr ss:[0x12], 0               
  0401  mov word ptr es:[bx + 2], 0x888a        
  0407  add word ptr ss:[0x10], 1               
  040D  adc word ptr ss:[0x12], 0               
  0413  mov word ptr es:[bx + 2], 0x8856        
  0419  add word ptr ss:[0x10], 1               
  041F  adc word ptr ss:[0x12], 0               
  0425  sub word ptr ss:[0x10], 3               
  042B  sbb word ptr ss:[0x12], 0               
  0431  mov word ptr [bp - 0x44], 0x26          
L_0436:
  0436  mov dx, word ptr [bp - 0xc]             
  0439  mov ax, word ptr [bp - 0xe]             
  043C  jmp 0x7fc                               
  043F  push 0x84                               
  0442  lcall 0, 0xffff                         ; operator_new
  0447  pop cx                                  
  0448  mov word ptr [bp - 0x10], dx            
  044B  mov word ptr [bp - 0x12], ax            
  044E  or ax, dx                               
  0450  je 0x4a1                                
  0452  mov word ptr [bp - 0x44], 0x3e          
  0457  les bx, ptr [bp - 0x12]                 
  045A  mov word ptr es:[bx + 2], 0x82c9        
  0460  add word ptr ss:[0x10], 1               
  0466  adc word ptr ss:[0x12], 0               
  046C  mov word ptr es:[bx + 2], 0x888a        
  0472  add word ptr ss:[0x10], 1               
  0478  adc word ptr ss:[0x12], 0               
  047E  mov word ptr es:[bx + 2], 0x856e        
  0484  add word ptr ss:[0x10], 1               
  048A  adc word ptr ss:[0x12], 0               
  0490  sub word ptr ss:[0x10], 3               
  0496  sbb word ptr ss:[0x12], 0               
  049C  mov word ptr [bp - 0x44], 0x36          
L_04A1:
  04A1  mov dx, word ptr [bp - 0x10]            
  04A4  mov ax, word ptr [bp - 0x12]            
  04A7  jmp 0x7fc                               
  04AA  push 0x94                               
  04AD  lcall 0, 0xffff                         ; operator_new
  04B2  pop cx                                  
  04B3  mov word ptr [bp - 0x14], dx            
  04B6  mov word ptr [bp - 0x16], ax            
  04B9  or ax, dx                               
  04BB  je 0x50c                                
  04BD  mov word ptr [bp - 0x44], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  04C2  les bx, ptr [bp - 0x16]                 
  04C5  mov word ptr es:[bx + 2], 0x82c9        
  04CB  add word ptr ss:[0x10], 1               
  04D1  adc word ptr ss:[0x12], 0               
  04D7  mov word ptr es:[bx + 2], 0x888a        
  04DD  add word ptr ss:[0x10], 1               
  04E3  adc word ptr ss:[0x12], 0               
  04E9  mov word ptr es:[bx + 2], 0x8822        
  04EF  add word ptr ss:[0x10], 1               
  04F5  adc word ptr ss:[0x12], 0               
  04FB  sub word ptr ss:[0x10], 3               
  0501  sbb word ptr ss:[0x12], 0               
  0507  mov word ptr [bp - 0x44], 0x46          
L_050C:
  050C  mov dx, word ptr [bp - 0x14]            
  050F  mov ax, word ptr [bp - 0x16]            
  0512  jmp 0x7fc                               
  0515  push 0x7c                               
  0517  lcall 0, 0xffff                         ; operator_new
  051C  pop cx                                  
  051D  mov word ptr [bp - 0x18], dx            
  0520  mov word ptr [bp - 0x1a], ax            
  0523  or ax, dx                               
  0525  je 0x576                                
  0527  mov word ptr [bp - 0x44], 0x5e          ; "ight 1994 Borland Intl."
  052C  les bx, ptr [bp - 0x1a]                 
  052F  mov word ptr es:[bx + 2], 0x82c9        
  0535  add word ptr ss:[0x10], 1               
  053B  adc word ptr ss:[0x12], 0               
  0541  mov word ptr es:[bx + 2], 0x888a        
  0547  add word ptr ss:[0x10], 1               
  054D  adc word ptr ss:[0x12], 0               
  0553  mov word ptr es:[bx + 2], 0x87ee        
  0559  add word ptr ss:[0x10], 1               
  055F  adc word ptr ss:[0x12], 0               
  0565  sub word ptr ss:[0x10], 3               
  056B  sbb word ptr ss:[0x12], 0               
  0571  mov word ptr [bp - 0x44], 0x56          ; " - Copyright 1994 Borland Intl."
L_0576:
  0576  mov dx, word ptr [bp - 0x18]            
  0579  mov ax, word ptr [bp - 0x1a]            
  057C  jmp 0x7fc                               
  057F  push 0x8c                               
  0582  lcall 0, 0xffff                         ; operator_new
  0587  pop cx                                  
  0588  mov word ptr [bp - 0x1c], dx            
  058B  mov word ptr [bp - 0x1e], ax            
  058E  or ax, dx                               
  0590  je 0x5e1                                
  0592  mov word ptr [bp - 0x44], 0x6e          ; "d Intl."
  0597  les bx, ptr [bp - 0x1e]                 
  059A  mov word ptr es:[bx + 2], 0x82c9        
  05A0  add word ptr ss:[0x10], 1               
  05A6  adc word ptr ss:[0x12], 0               
  05AC  mov word ptr es:[bx + 2], 0x888a        
  05B2  add word ptr ss:[0x10], 1               
  05B8  adc word ptr ss:[0x12], 0               
  05BE  mov word ptr es:[bx + 2], 0x87ba        
  05C4  add word ptr ss:[0x10], 1               
  05CA  adc word ptr ss:[0x12], 0               
  05D0  sub word ptr ss:[0x10], 3               
  05D6  sbb word ptr ss:[0x12], 0               
  05DC  mov word ptr [bp - 0x44], 0x66          ; "4 Borland Intl."
L_05E1:
  05E1  mov dx, word ptr [bp - 0x1c]            
  05E4  mov ax, word ptr [bp - 0x1e]            
  05E7  jmp 0x7fc                               
  05EA  push 0x7c                               
  05EC  lcall 0, 0xffff                         ; operator_new
  05F1  pop cx                                  
  05F2  mov word ptr [bp - 0x20], dx            
  05F5  mov word ptr [bp - 0x22], ax            
  05F8  or ax, dx                               
  05FA  je 0x64b                                
  05FC  mov word ptr [bp - 0x44], 0x7e          
  0601  les bx, ptr [bp - 0x22]                 
  0604  mov word ptr es:[bx + 2], 0x82c9        
  060A  add word ptr ss:[0x10], 1               
  0610  adc word ptr ss:[0x12], 0               
  0616  mov word ptr es:[bx + 2], 0x888a        
  061C  add word ptr ss:[0x10], 1               
  0622  adc word ptr ss:[0x12], 0               
  0628  mov word ptr es:[bx + 2], 0x85ba        
  062E  add word ptr ss:[0x10], 1               
  0634  adc word ptr ss:[0x12], 0               
  063A  sub word ptr ss:[0x10], 3               
  0640  sbb word ptr ss:[0x12], 0               
  0646  mov word ptr [bp - 0x44], 0x76          
L_064B:
  064B  mov dx, word ptr [bp - 0x20]            
  064E  mov ax, word ptr [bp - 0x22]            
  0651  jmp 0x7fc                               
  0654  push 0x96                               
  0657  lcall 0, 0xffff                         ; operator_new
  065C  pop cx                                  
  065D  mov word ptr [bp - 0x24], dx            
  0660  mov word ptr [bp - 0x26], ax            
  0663  or ax, dx                               
  0665  je 0x6b6                                
  0667  mov word ptr [bp - 0x44], 0x8e          
  066C  les bx, ptr [bp - 0x26]                 
  066F  mov word ptr es:[bx + 2], 0x82c9        
  0675  add word ptr ss:[0x10], 1               
  067B  adc word ptr ss:[0x12], 0               
  0681  mov word ptr es:[bx + 2], 0x888a        
  0687  add word ptr ss:[0x10], 1               
  068D  adc word ptr ss:[0x12], 0               
  0693  mov word ptr es:[bx + 2], 0x8786        
  0699  add word ptr ss:[0x10], 1               
  069F  adc word ptr ss:[0x12], 0               
  06A5  sub word ptr ss:[0x10], 3               
  06AB  sbb word ptr ss:[0x12], 0               
  06B1  mov word ptr [bp - 0x44], 0x86          
L_06B6:
  06B6  mov dx, word ptr [bp - 0x24]            
  06B9  mov ax, word ptr [bp - 0x26]            
  06BC  jmp 0x7fc                               
  06BF  push 0x94                               
  06C2  lcall 0, 0xffff                         ; operator_new
  06C7  pop cx                                  
  06C8  mov word ptr [bp - 0x28], dx            
  06CB  mov word ptr [bp - 0x2a], ax            
  06CE  or ax, dx                               
  06D0  je 0x721                                
  06D2  mov word ptr [bp - 0x44], 0x9e          
  06D7  les bx, ptr [bp - 0x2a]                 
  06DA  mov word ptr es:[bx + 2], 0x82c9        
  06E0  add word ptr ss:[0x10], 1               
  06E6  adc word ptr ss:[0x12], 0               
  06EC  mov word ptr es:[bx + 2], 0x888a        
  06F2  add word ptr ss:[0x10], 1               
  06F8  adc word ptr ss:[0x12], 0               
  06FE  mov word ptr es:[bx + 2], 0x8752        
  0704  add word ptr ss:[0x10], 1               
  070A  adc word ptr ss:[0x12], 0               
  0710  sub word ptr ss:[0x10], 3               
  0716  sbb word ptr ss:[0x12], 0               
  071C  mov word ptr [bp - 0x44], 0x96          
L_0721:
  0721  mov dx, word ptr [bp - 0x28]            
  0724  mov ax, word ptr [bp - 0x2a]            
  0727  jmp 0x7fc                               
  072A  push 0x88                               
  072D  lcall 0, 0xffff                         ; operator_new
  0732  pop cx                                  
  0733  mov word ptr [bp - 0x2c], dx            
  0736  mov word ptr [bp - 0x2e], ax            
  0739  or ax, dx                               
  073B  je 0x78c                                
  073D  mov word ptr [bp - 0x44], 0xae          
  0742  les bx, ptr [bp - 0x2e]                 
  0745  mov word ptr es:[bx + 2], 0x82c9        
  074B  add word ptr ss:[0x10], 1               
  0751  adc word ptr ss:[0x12], 0               
  0757  mov word ptr es:[bx + 2], 0x888a        
  075D  add word ptr ss:[0x10], 1               
  0763  adc word ptr ss:[0x12], 0               
  0769  mov word ptr es:[bx + 2], 0x871e        
  076F  add word ptr ss:[0x10], 1               
  0775  adc word ptr ss:[0x12], 0               
  077B  sub word ptr ss:[0x10], 3               
  0781  sbb word ptr ss:[0x12], 0               
  0787  mov word ptr [bp - 0x44], 0xa6          
L_078C:
  078C  mov dx, word ptr [bp - 0x2c]            
  078F  mov ax, word ptr [bp - 0x2e]            
  0792  jmp 0x7fc                               
  0794  push 0xa0                               
  0797  lcall 0, 0xffff                         ; operator_new
  079C  pop cx                                  
  079D  mov word ptr [bp - 0x30], dx            
  07A0  mov word ptr [bp - 0x32], ax            
  07A3  or ax, dx                               
  07A5  je 0x7f6                                
  07A7  mov word ptr [bp - 0x44], 0xbe          
  07AC  les bx, ptr [bp - 0x32]                 
  07AF  mov word ptr es:[bx + 2], 0x82c9        
  07B5  add word ptr ss:[0x10], 1               
  07BB  adc word ptr ss:[0x12], 0               
  07C1  mov word ptr es:[bx + 2], 0x888a        
  07C7  add word ptr ss:[0x10], 1               
  07CD  adc word ptr ss:[0x12], 0               
  07D3  mov word ptr es:[bx + 2], 0x8676        
  07D9  add word ptr ss:[0x10], 1               
  07DF  adc word ptr ss:[0x12], 0               
  07E5  sub word ptr ss:[0x10], 3               
  07EB  sbb word ptr ss:[0x12], 0               
  07F1  mov word ptr [bp - 0x44], 0xb6          
L_07F6:
  07F6  mov dx, word ptr [bp - 0x30]            
  07F9  mov ax, word ptr [bp - 0x32]            
L_07FC:
  07FC  push dx                                 
  07FD  push ax                                 
  07FE  lcall 0, 0xffff                         ; ConstructObject
  0803  add sp, 4                               
  0806  les bx, ptr [bp + 6]                    
  0809  mov word ptr es:[bx + 0x1c], dx         
  080D  mov word ptr es:[bx + 0x1a], ax         
L_0811:
  0811  les bx, ptr [bp + 6]                    
  0814  mov ax, word ptr es:[bx + 0x1a]         
  0818  or ax, word ptr es:[bx + 0x1c]          
  081C  jne 0x821                               
  081E  jmp 0x8dd                               
L_0821:
  0821  les bx, ptr es:[bx + 0x1a]              
  0825  mov ax, word ptr [0x8f6a]               
  0828  mov word ptr es:[bx + 0x56], ax         ; " - Copyright 1994 Borland Intl."
  082C  les bx, ptr [bp + 6]                    
  082F  push word ptr es:[bx + 0xe]             
  0833  push word ptr es:[bx + 0xc]             
  0837  push word ptr es:[bx + 0x1c]            
  083B  push word ptr es:[bx + 0x1a]            
  083F  lcall 0, 0xffff                         ; cMonth::SetWindow
  0844  add sp, 8                               
  0847  les bx, ptr [bp + 6]                    
  084A  push word ptr es:[bx + 0x16]            
  084E  push word ptr es:[bx + 0x14]            
  0852  push word ptr es:[bx + 0x1c]            
  0856  push word ptr es:[bx + 0x1a]            
  085A  lcall 0, 0xffff                         ; cMonth::SetBounds
  085F  add sp, 8                               
  0862  les bx, ptr [bp + 6]                    
  0865  push word ptr es:[bx + 0x12]            
  0869  push word ptr es:[bx + 0x10]            
  086D  push word ptr es:[bx + 0x1c]            
  0871  push word ptr es:[bx + 0x1a]            
  0875  les bx, ptr es:[bx + 0x1a]              
  0879  mov bx, word ptr es:[bx + 2]            
  087D  lcall [bx + 0x1c]                       
  0880  add sp, 8                               
  0883  les bx, ptr [bp + 6]                    
  0886  push word ptr es:[bx + 6]               
  088A  push word ptr es:[bx + 4]               
  088E  push word ptr es:[bx + 0x1c]            
  0892  push word ptr es:[bx + 0x1a]            
  0896  les bx, ptr es:[bx + 0x1a]              
  089A  mov bx, word ptr es:[bx + 2]            
  089E  lcall [bx + 0x14]                       
  08A1  add sp, 8                               
  08A4  les bx, ptr [bp + 6]                    
  08A7  push word ptr es:[bx + 0x1c]            
  08AB  push word ptr es:[bx + 0x1a]            
  08AF  lcall 0, 0xffff                         ; cMonth::Reapply
  08B4  add sp, 4                               
  08B7  les bx, ptr [bp + 6]                    
  08BA  push word ptr es:[bx + 0x1c]            
  08BE  push word ptr es:[bx + 0x1a]            
  08C2  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  08C7  add sp, 4                               
  08CA  les bx, ptr [bp + 6]                    
  08CD  push word ptr es:[bx + 0x1c]            
  08D1  push word ptr es:[bx + 0x1a]            
  08D5  lcall 0, 0xffff                         ; cMonth::SeekTo
  08DA  add sp, 4                               
L_08DD:
  08DD  lcall 0, 0xffff                         ; PopErrorFrame
  08E2  jmp 0x92f                               
L_08E4:
  08E4  les bx, ptr [bp + 6]                    
  08E7  mov ax, word ptr es:[bx + 0x1a]         
  08EB  or ax, word ptr es:[bx + 0x1c]          
  08EF  je 0x910                                
  08F1  push word ptr es:[bx + 0x1c]            
  08F5  push word ptr es:[bx + 0x1a]            
  08F9  lcall 0, 0xffff                         ; operator_delete_far
  08FE  add sp, 4                               
  0901  les bx, ptr [bp + 6]                    
  0904  mov word ptr es:[bx + 0x1c], 0          
  090A  mov word ptr es:[bx + 0x1a], 0          
L_0910:
  0910  cmp byte ptr [bp - 0x6d], 0             ; "nd Intl."
  0914  je 0x92f                                
  0916  lcall 0, 0xffff                         ; PopErrorFrame
  091B  push word ptr [0x9860]                  
  091F  push word ptr [0x985e]                  
  0923  push word ptr [0x985c]                  
  0927  lcall 0, 0xffff                         ; rtl_throw_helper
  092C  add sp, 6                               
L_092F:
  092F  mov ax, word ptr [bp - 0x50]            ; "nd C++ - Copyright 1994 Borland Intl."
  0932  mov word ptr ss:[0x14], ax              
  0936  pop di                                  
  0937  pop si                                  
  0938  lea sp, [bp - 2]                        
  093B  pop ds                                  
  093C  pop bp                                  
  093D  dec bp                                  
  093E  retf                                    
  093F  inc byte ptr [bp + si]                  
  0941  imul ax, word ptr [bp + di], 0x3d4      
  0945  aas                                     
  0946  add al, 0xaa                            
  0948  add al, 0x15                            
  094A  add ax, 0x57f                           
  094D  ljmp 0xbf06:0x5405                      
  0952  push es                                 
  0953  sub al, byte ptr [bx]                   
  0955  xchg sp, ax                             
  0956  pop es                                  

;--- cFerrari::Reseek (seg10:0957) ------------------------------
  0957  mov ax, ss                              
  0959  nop                                     
  095A  inc bp                                  
  095B  push bp                                 
  095C  mov bp, sp                              
  095E  push ds                                 
  095F  mov ds, ax                              
  0961  push si                                 
  0962  push di                                 
  0963  push word ptr [bp + 8]                  
  0966  push word ptr [bp + 6]                  
  0969  lcall 0, 0xffff                         ; cArt::vf5
  096E  add sp, 4                               
  0971  les bx, ptr [bp + 6]                    
  0974  mov ax, word ptr es:[bx + 0x1a]         
  0978  or ax, word ptr es:[bx + 0x1c]          
  097C  je 0x98e                                
  097E  push word ptr es:[bx + 0x1c]            
  0982  push word ptr es:[bx + 0x1a]            
  0986  lcall 0, 0xffff                         ; cMonth::SeekTo
  098B  add sp, 4                               
L_098E:
  098E  pop di                                  
  098F  pop si                                  
  0990  pop ds                                  
  0991  pop bp                                  
  0992  dec bp                                  
  0993  retf                                    

;--- cFerrari::Redraw (seg10:0994) ------------------------------
  0994  mov ax, ss                              
  0996  nop                                     
  0997  inc bp                                  
  0998  push bp                                 
  0999  mov bp, sp                              
  099B  push ds                                 
  099C  mov ds, ax                              
  099E  push si                                 
  099F  push di                                 
  09A0  les bx, ptr [bp + 6]                    
  09A3  mov ax, word ptr es:[bx + 0x1a]         
  09A7  or ax, word ptr es:[bx + 0x1c]          
  09AB  je 0x9bd                                
  09AD  push word ptr es:[bx + 0x1c]            
  09B1  push word ptr es:[bx + 0x1a]            
  09B5  lcall 0, 0xffff                         ; cMonth::Redraw
  09BA  add sp, 4                               
L_09BD:
  09BD  pop di                                  
  09BE  pop si                                  
  09BF  pop ds                                  
  09C0  pop bp                                  
  09C1  dec bp                                  
  09C2  retf                                    

;--- cFerrari::vf7_nop (seg10:09C3) ------------------------------
  09C3  mov ax, ss                              
  09C5  nop                                     
  09C6  push ds                                 
  09C7  mov ds, ax                              
  09C9  push si                                 
  09CA  push di                                 
  09CB  pop di                                  
  09CC  pop si                                  
  09CD  pop ds                                  
  09CE  retf                                    

;--- cFerrari::vf8_AlmanacId (seg10:09CF) ------------------------------
  09CF  mov ax, ss                              
  09D1  nop                                     
  09D2  inc bp                                  
  09D3  push bp                                 
  09D4  mov bp, sp                              
  09D6  push ds                                 
  09D7  mov ds, ax                              
  09D9  push si                                 
  09DA  push di                                 
  09DB  push word ptr [bp + 0xa]                
  09DE  nop                                     
  09DF  push cs                                 
  09E0  call 0x9ea                              
  09E3  pop cx                                  
  09E4  pop di                                  
  09E5  pop si                                  
  09E6  pop ds                                  
  09E7  pop bp                                  
  09E8  dec bp                                  
  09E9  retf                                    

;--- cFerrari::AlmanacIdFor (seg10:09EA) ------------------------------
  09EA  mov ax, ss                              
  09EC  nop                                     
  09ED  inc bp                                  
  09EE  push bp                                 
  09EF  mov bp, sp                              
  09F1  push ds                                 
  09F2  mov ds, ax                              
  09F4  push si                                 
  09F5  push di                                 
  09F6  mov ax, word ptr [bp + 6]               
  09F9  imul ax, ax, 0x3e8                      
  09FD  add ax, 0x3e8                           
  0A00  pop di                                  
  0A01  pop si                                  
  0A02  pop ds                                  
  0A03  pop bp                                  
  0A04  dec bp                                  
  0A05  retf                                    

;--- cFerrari::SetSceneIndex (seg10:0A06) ------------------------------
  0A06  mov ax, ss                              
  0A08  nop                                     
  0A09  inc bp                                  
  0A0A  push bp                                 
  0A0B  mov bp, sp                              
  0A0D  push ds                                 
  0A0E  mov ds, ax                              
  0A10  push si                                 
  0A11  push di                                 
  0A12  push 0                                  
  0A14  push 0                                  
  0A16  push 9                                  
  0A18  push 1                                  
  0A1A  mov ax, word ptr [bp + 0xa]             
  0A1D  inc ax                                  
  0A1E  push ax                                 
  0A1F  les bx, ptr [bp + 6]                    
  0A22  push word ptr es:[bx + 6]               
  0A26  push word ptr es:[bx + 4]               
  0A2A  lcall 0, 0xffff                         ; cTime::SetTo
  0A2F  add sp, 0xe                             
  0A32  pop di                                  
  0A33  pop si                                  
  0A34  pop ds                                  
  0A35  pop bp                                  
  0A36  dec bp                                  
  0A37  retf                                    

;--- dead_cFerrari_SetCycling (seg10:0A38) ------------------------------
  0A38  mov ax, ss                              
  0A3A  nop                                     
  0A3B  inc bp                                  
  0A3C  push bp                                 
  0A3D  mov bp, sp                              
  0A3F  push ds                                 
  0A40  mov ds, ax                              
  0A42  push si                                 
  0A43  push di                                 
  0A44  les bx, ptr [bp + 6]                    
  0A47  mov ax, word ptr [bp + 0xa]             
  0A4A  mov word ptr es:[bx + 0x1e], ax         
  0A4E  mov ax, word ptr es:[bx + 0x1a]         
  0A52  or ax, word ptr es:[bx + 0x1c]          
  0A56  je 0xa64                                
  0A58  mov ax, word ptr es:[bx + 0x1e]         
  0A5C  les bx, ptr es:[bx + 0x1a]              
  0A60  mov word ptr es:[bx + 0x56], ax         ; " - Copyright 1994 Borland Intl."
L_0A64:
  0A64  pop di                                  
  0A65  pop si                                  
  0A66  pop ds                                  
  0A67  pop bp                                  
  0A68  dec bp                                  
  0A69  retf                                    

;--- sub_10_0A6A (seg10:0A6A) ------------------------------
  0A6A  add al, 0                               
  0A6C  nop                                     
  0A6D  and byte ptr [bp + si], cl              
  0A6F  add bh, bh                              ; seg10:0CF6
  0A71  inc word ptr [bx + si]                  
  0A73  add byte ptr [bp + di + 0x4a], ah       
  0A76  popaw                                   
  0A77  outsb dx, byte ptr [si]                 
  0A78  and byte ptr [bp + si], ch              
  0A7A  add byte ptr [si], al                   
  0A7C  add byte ptr [bx + si + 0xa20], dl      
  0A80  add bh, bh                              ; seg9:1ABF
  0A82  inc word ptr [bx + si]                  
  0A84  add byte ptr [bp + di + 0x46], ah       
  0A87  bound sp, dword ptr gs:[bx + si]        
  0A8A  sub al, byte ptr [bx + si]              

;--- sub_10_0A8C (seg10:0A8C) ------------------------------
  0A8C  add al, 0                               
  0A8E  nop                                     
  0A8F  and byte ptr [bp + si], cl              
  0A91  add bh, bh                              ; seg10:0CB6
  0A93  inc word ptr [bx + si]                  
  0A95  add byte ptr [bp + di + 0x4d], ah       ; "rland C++ - Copyright 1994 Borland Intl."
  0A98  popaw                                   
  0A99  jb 0xabb                                
  0A9B  sub al, byte ptr [bx + si]              

;--- sub_10_0A9D (seg10:0A9D) ------------------------------
  0A9D  add al, 0                               
  0A9F  nop                                     
  0AA0  and byte ptr [bp + si], cl              
  0AA2  add bh, bh                              ; seg6:156E
  0AA4  inc word ptr [bx + si]                  
  0AA6  add byte ptr [bp + di + 0x41], ah       
  0AA9  jo 0xb1d                                
  0AAB  and byte ptr [bp + si], ch              
  0AAD  add byte ptr [si], al                   
  0AAF  add byte ptr [bx + si + 0xa20], dl      
  0AB3  add bh, bh                              ; seg10:0C76
  0AB5  inc word ptr [bx + si]                  
  0AB7  add byte ptr [bp + di + 0x4d], ah       ; "rland C++ - Copyright 1994 Borland Intl."
  0ABA  popaw                                   
L_0ABB:
  0ABB  jns 0xadd                               
  0ABD  sub al, byte ptr [bx + si]              

;--- sub_10_0ABF (seg10:0ABF) ------------------------------
  0ABF  add al, 0                               
  0AC1  nop                                     
  0AC2  and byte ptr [bp + si], cl              
  0AC4  add bh, bh                              ; seg10:0C36
  0AC6  inc word ptr [bx + si]                  
  0AC8  add byte ptr [bp + di + 0x4a], ah       
  0ACB  jne 0xb3b                               
  0ACD  and byte ptr [bp + si], ch              
  0ACF  add byte ptr [si], al                   
  0AD1  add byte ptr [bx + si + 0xa20], dl      
  0AD5  add bh, bh                              ; seg10:0BF6
  0AD7  inc word ptr [bx + si]                  
  0AD9  add byte ptr [bp + di + 0x4a], ah       
  0ADC  jne 0xb4a                               
  0ADE  and byte ptr [bp + si], ch              
  0AE0  add byte ptr [si], al                   
  0AE2  add byte ptr [bx + si + 0xa20], dl      
  0AE6  add bh, bh                              ; seg6:1D87
  0AE8  inc word ptr [bx + si]                  
  0AEA  add byte ptr [bp + di + 0x41], ah       
  0AED  jne 0xb56                               
  0AEF  and byte ptr [bp + si], ch              
  0AF1  add byte ptr [si], al                   
  0AF3  add byte ptr [bx + si + 0xa20], dl      
  0AF7  add bh, bh                              ; seg10:0BB6
  0AF9  inc word ptr [bx + si]                  
  0AFB  add byte ptr [bp + di + 0x53], ah       ; "C++ - Copyright 1994 Borland Intl."
  0AFE  jo 0xb21                                
  0B01  sub al, byte ptr [bx + si]              

;--- sub_10_0B03 (seg10:0B03) ------------------------------
  0B03  add al, 0                               
  0B05  nop                                     
  0B06  and byte ptr [bp + si], cl              
  0B08  add bh, bh                              ; seg10:0B76
  0B0A  inc word ptr [bx + si]                  
  0B0C  add byte ptr [bp + di + 0x4f], ah       ; "and C++ - Copyright 1994 Borland Intl."
  0B0F  arpl word ptr [si + 0x20], si           
  0B12  sub al, byte ptr [bx + si]              

;--- sub_10_0B14 (seg10:0B14) ------------------------------
  0B14  add al, 0                               
  0B16  nop                                     
  0B17  and byte ptr [bp + si], cl              
  0B19  add bh, bh                              ; seg10:0B36
  0B1B  inc word ptr [bx + si]                  
L_0B1D:
  0B1D  add byte ptr [bp + di + 0x4e], ah       ; "land C++ - Copyright 1994 Borland Intl."
  0B20  outsw dx, word ptr [si]                 
L_0B21:
  0B21  jbe 0xb43                               
  0B23  sub al, byte ptr [bx + si]              

;--- sub_10_0B25 (seg10:0B25) ------------------------------
  0B25  add al, 0                               
  0B27  nop                                     
  0B28  and byte ptr [bp + si], cl              
  0B2A  add bh, bh                              ; seg8:1C52
  0B2C  inc word ptr [bx + si]                  
  0B2E  add byte ptr [bp + di + 0x44], ah       
  0B31  arpl word ptr gs:[bx + si], sp          
  0B34  sub al, byte ptr [bx + si]              

;--- sub_10_0B36 (seg10:0B36) ------------------------------
  0B36  mov byte ptr [bx + si], al              
  0B38  add ax, word ptr [bx + si]              
  0B3A  add byte ptr es:[bp + si], al           
  0B3D  add byte ptr [bx], dh                   
  0B40  sub al, 0                               
  0B42  cmp byte ptr [bx + si], al              
  0B44  add byte ptr [bx + si], al              
  0B46  add byte ptr [bx + si], al              
  0B48  add byte ptr [bx + si], al              
L_0B4A:
  0B4A  add byte ptr [bx + si], al              
  0B4C  add byte ptr [bx + si], al              
  0B4E  add byte ptr [bx + si], al              
  0B50  add ax, word ptr [bx + si]              
  0B52  add ax, word ptr [bx + si]              
  0B54  db 0xff                                 
  0B55  inc word ptr [bx + si]                  
  0B57  add byte ptr [di], al                   
  0B59  add byte ptr [si], bh                   
  0B5B  add byte ptr [bp + di + 0x4e], ah       ; "land C++ - Copyright 1994 Borland Intl."
  0B5E  outsw dx, word ptr [si]                 
  0B5F  jbe 0xb61                               
L_0B61:
  0B61  add bh, bh                              ; seg6:15AE
  0B63  inc word ptr [bx + si]                  
  0B65  add byte ptr [bx + si], al              
  0B67  add byte ptr [bp + di], al              
  0B69  add byte ptr [bx + si], al              
  0B6B  add byte ptr [bx + si], al              
  0B6D  add byte ptr [bx + si], al              
  0B6F  add byte ptr [bx + si], al              
  0B71  add byte ptr [bx + si], al              
  0B73  add byte ptr [bx + si], al              
  0B75  add byte ptr [si + 0x300], dl           
  0B79  add byte ptr [0x200], ah                
  0B7D  add byte ptr [bx], dh                   
  0B80  sub al, 0                               
  0B82  cmp byte ptr [bx + si], al              
  0B84  add byte ptr [bx + si], al              
  0B86  add byte ptr [bx + si], al              
  0B88  add byte ptr [bx + si], al              
  0B8A  add byte ptr [bx + si], al              
  0B8C  add byte ptr [bx + si], al              
  0B8E  add byte ptr [bx + si], al              
  0B90  add ax, word ptr [bx + si]              
  0B92  add ax, word ptr [bx + si]              
  0B94  db 0xff                                 
  0B95  inc word ptr [bx + si]                  
  0B97  add byte ptr [di], al                   
  0B99  add byte ptr [si], bh                   
  0B9B  add byte ptr [bp + di + 0x4f], ah       ; "and C++ - Copyright 1994 Borland Intl."
  0B9E  arpl word ptr [si], si                  
  0BA1  add bh, bh                              ; seg6:15AE
  0BA3  inc word ptr [bx + si]                  
  0BA5  add byte ptr [bx + si], al              
  0BA7  add byte ptr [bp + di], al              
  0BA9  add byte ptr [bx + si], al              
  0BAB  add byte ptr [bx + si], al              
  0BAD  add byte ptr [bx + si], al              
  0BAF  add byte ptr [bx + si], al              
  0BB1  add byte ptr [bx + si], al              
  0BB3  add byte ptr [bx + si], al              
  0BB5  add byte ptr [bp + 0x300], dl           
  0BB9  add byte ptr [0x200], ah                
  0BBD  add byte ptr [bx], dh                   
  0BC0  sub al, 0                               
  0BC2  cmp byte ptr [bx + si], al              
  0BC4  add byte ptr [bx + si], al              
  0BC6  add byte ptr [bx + si], al              
  0BC8  add byte ptr [bx + si], al              
  0BCA  add byte ptr [bx + si], al              
  0BCC  add byte ptr [bx + si], al              
  0BCE  add byte ptr [bx + si], al              
  0BD0  add ax, word ptr [bx + si]              
  0BD2  add ax, word ptr [bx + si]              
  0BD4  db 0xff                                 
  0BD5  inc word ptr [bx + si]                  
  0BD7  add byte ptr [di], al                   
  0BD9  add byte ptr [si], bh                   
  0BDB  add byte ptr [bp + di + 0x53], ah       ; "C++ - Copyright 1994 Borland Intl."
  0BDE  jo 0xbe1                                
L_0BE1:
  0BE1  add bh, bh                              ; seg6:15AE
  0BE3  inc word ptr [bx + si]                  
  0BE5  add byte ptr [bx + si], al              
  0BE7  add byte ptr [bp + di], al              
  0BE9  add byte ptr [bx + si], al              
  0BEB  add byte ptr [bx + si], al              
  0BED  add byte ptr [bx + si], al              
  0BEF  add byte ptr [bx + si], al              
  0BF1  add byte ptr [bx + si], al              
  0BF3  add byte ptr [bx + si], al              
  0BF5  add byte ptr [si + 0x300], cl           
  0BF9  add byte ptr [0x200], ah                
  0BFD  add byte ptr [bx], dh                   
  0C00  sub al, 0                               
  0C02  cmp byte ptr [bx + si], al              
  0C04  add byte ptr [bx + si], al              
  0C06  add byte ptr [bx + si], al              
  0C08  add byte ptr [bx + si], al              
  0C0A  add byte ptr [bx + si], al              
  0C0C  add byte ptr [bx + si], al              
  0C0E  add byte ptr [bx + si], al              
  0C10  add ax, word ptr [bx + si]              
  0C12  add ax, word ptr [bx + si]              
  0C14  db 0xff                                 
  0C15  inc word ptr [bx + si]                  
  0C17  add byte ptr [di], al                   
  0C19  add byte ptr [si], bh                   
  0C1B  add byte ptr [bp + di + 0x4a], ah       
  0C1E  jne 0xc8c                               
  0C20  add byte ptr [bx + si], al              
  0C22  db 0xff                                 
  0C23  inc word ptr [bx + si]                  
  0C25  add byte ptr [bx + si], al              
  0C27  add byte ptr [bp + di], al              
  0C29  add byte ptr [bx + si], al              
  0C2B  add byte ptr [bx + si], al              
  0C2D  add byte ptr [bx + si], al              
  0C2F  add byte ptr [bx + si], al              
  0C31  add byte ptr [bx + si], al              
  0C33  add byte ptr [bx + si], al              
  0C35  add byte ptr [si], bh                   
  0C38  add ax, word ptr [bx + si]              
  0C3A  add byte ptr es:[bp + si], al           
  0C3D  add byte ptr [bx], dh                   
  0C40  sub al, 0                               
  0C42  cmp byte ptr [bx + si], al              
  0C44  add byte ptr [bx + si], al              
  0C46  add byte ptr [bx + si], al              
  0C48  add byte ptr [bx + si], al              
  0C4A  add byte ptr [bx + si], al              
  0C4C  add byte ptr [bx + si], al              
  0C4E  add byte ptr [bx + si], al              
  0C50  add ax, word ptr [bx + si]              
  0C52  add ax, word ptr [bx + si]              
  0C54  db 0xff                                 
  0C55  inc word ptr [bx + si]                  
  0C57  add byte ptr [di], al                   
  0C59  add byte ptr [si], bh                   
  0C5B  add byte ptr [bp + di + 0x4a], ah       
  0C5E  jne 0xcce                               
  0C60  add byte ptr [bx + si], al              
  0C62  db 0xff                                 
  0C63  inc word ptr [bx + si]                  
  0C65  add byte ptr [bx + si], al              
  0C67  add byte ptr [bp + di], al              
  0C69  add byte ptr [bx + si], al              
  0C6B  add byte ptr [bx + si], al              
  0C6D  add byte ptr [bx + si], al              
  0C6F  add byte ptr [bx + si], al              
  0C71  add byte ptr [bx + si], al              
  0C73  add byte ptr [bx + si], al              
  0C75  add byte ptr [si + 0x300], dl           
  0C79  add byte ptr [0x200], ah                
  0C7D  add byte ptr [bx], dh                   
  0C80  sub al, 0                               
  0C82  cmp byte ptr [bx + si], al              
  0C84  add byte ptr [bx + si], al              
  0C86  add byte ptr [bx + si], al              
  0C88  add byte ptr [bx + si], al              
  0C8A  add byte ptr [bx + si], al              
L_0C8C:
  0C8C  add byte ptr [bx + si], al              
  0C8E  add byte ptr [bx + si], al              
  0C90  add ax, word ptr [bx + si]              
  0C92  add ax, word ptr [bx + si]              
  0C94  db 0xff                                 
  0C95  inc word ptr [bx + si]                  
  0C97  add byte ptr [di], al                   
  0C99  add byte ptr [si], bh                   
  0C9B  add byte ptr [bp + di + 0x4d], ah       ; "rland C++ - Copyright 1994 Borland Intl."
  0C9E  popaw                                   
  0C9F  jns 0xca1                               
L_0CA1:
  0CA1  add bh, bh                              ; seg6:15AE
  0CA3  inc word ptr [bx + si]                  
  0CA5  add byte ptr [bx + si], al              
  0CA7  add byte ptr [bp + di], al              
  0CA9  add byte ptr [bx + si], al              
  0CAB  add byte ptr [bx + si], al              
  0CAD  add byte ptr [bx + si], al              
  0CAF  add byte ptr [bx + si], al              
  0CB1  add byte ptr [bx + si], al              
  0CB3  add byte ptr [bx + si], al              
  0CB5  add byte ptr [bx + si + 0x300], dl      
  0CB9  add byte ptr [0x200], ah                
  0CBD  add byte ptr [bx], dh                   
  0CC0  sub al, 0                               
  0CC2  cmp byte ptr [bx + si], al              
  0CC4  add byte ptr [bx + si], al              
  0CC6  add byte ptr [bx + si], al              
  0CC8  add byte ptr [bx + si], al              
  0CCA  add byte ptr [bx + si], al              
  0CCC  add byte ptr [bx + si], al              
L_0CCE:
  0CCE  add byte ptr [bx + si], al              
  0CD0  add ax, word ptr [bx + si]              
  0CD2  add ax, word ptr [bx + si]              
  0CD4  db 0xff                                 
  0CD5  inc word ptr [bx + si]                  
  0CD7  add byte ptr [di], al                   
  0CD9  add byte ptr [si], bh                   
  0CDB  add byte ptr [bp + di + 0x4d], ah       ; "rland C++ - Copyright 1994 Borland Intl."
  0CDE  popaw                                   
  0CDF  jb 0xce1                                
L_0CE1:
  0CE1  add bh, bh                              ; seg6:15AE
  0CE3  inc word ptr [bx + si]                  
  0CE5  add byte ptr [bx + si], al              
  0CE7  add byte ptr [bp + di], al              
  0CE9  add byte ptr [bx + si], al              
  0CEB  add byte ptr [bx + si], al              
  0CED  add byte ptr [bx + si], al              
  0CEF  add byte ptr [bx + si], al              
  0CF1  add byte ptr [bx + si], al              
  0CF3  add byte ptr [bx + si], al              
  0CF5  add byte ptr [si + 0x300], bl           
  0CF9  add byte ptr [0x200], ah                
  0CFD  add byte ptr [bx], dh                   
  0D00  sub al, 0                               
  0D02  cmp byte ptr [bx + si], al              
  0D04  add byte ptr [bx + si], al              
  0D06  add byte ptr [bx + si], al              
  0D08  add byte ptr [bx + si], al              
  0D0A  add byte ptr [bx + si], al              
  0D0C  add byte ptr [bx + si], al              
  0D0E  add byte ptr [bx + si], al              
  0D10  add ax, word ptr [bx + si]              
  0D12  add ax, word ptr [bx + si]              
  0D14  db 0xff                                 
  0D15  inc word ptr [bx + si]                  
  0D17  add byte ptr [di], al                   
  0D19  add byte ptr [si], bh                   
  0D1B  add byte ptr [bp + di + 0x4a], ah       
  0D1E  popaw                                   
  0D1F  outsb dx, byte ptr [si]                 
  0D20  add byte ptr [bx + si], al              
  0D22  db 0xff                                 
  0D23  inc word ptr [bx + si]                  
  0D25  add byte ptr [bx + si], al              
  0D27  add byte ptr [bp + di], al              
  0D29  add byte ptr [bx + si], al              
  0D2B  add byte ptr [bx + si], al              
  0D2D  add byte ptr [bx + si], al              
  0D2F  add byte ptr [bx + si], al              
  0D31  add byte ptr [bx + si], al              
  0D33  add byte ptr [bx + si], al              
  0D35  add byte ptr [si - 0x6f30], cl          
  0D39  inc bp                                  
  0D3A  push bp                                 
  0D3B  mov bp, sp                              
  0D3D  push ds                                 
  0D3E  mov ds, ax                              
  0D40  push si                                 
  0D41  push di                                 
  0D42  push word ptr [bp + 8]                  
  0D45  push word ptr [bp + 6]                  
  0D48  lcall 0, 0xffff                         ; cSprite::Init
  0D4D  add sp, 4                               
  0D50  les bx, ptr [bp + 6]                    
  0D53  mov word ptr es:[bx + 0x20], 0          
  0D59  mov word ptr es:[bx + 0x1e], 0          
  0D5F  mov word ptr es:[bx + 0x26], 0          
  0D65  mov word ptr es:[bx + 0x24], 0          
  0D6B  pop di                                  
  0D6C  pop si                                  
  0D6D  pop ds                                  
  0D6E  pop bp                                  
  0D6F  dec bp                                  
  0D70  retf                                    

;--- cFireFly::Destroy (seg10:0D71) ------------------------------
  0D71  mov ax, ss                              
  0D73  nop                                     
  0D74  inc bp                                  
  0D75  push bp                                 
  0D76  mov bp, sp                              
  0D78  push ds                                 
  0D79  mov ds, ax                              
  0D7B  push si                                 
  0D7C  push di                                 
  0D7D  sub word ptr ss:[0x10], 1               
  0D83  sbb word ptr ss:[0x12], 0               
  0D89  mov ax, word ptr [bp + 6]               
  0D8C  or ax, word ptr [bp + 8]                
  0D8F  je 0xde7                                
  0D91  les bx, ptr [bp + 6]                    
  0D94  mov word ptr es:[bx + 2], 0x8526        
  0D9A  mov ax, word ptr es:[bx + 0x1e]         
  0D9E  or ax, word ptr es:[bx + 0x20]          
  0DA2  je 0xdc3                                
  0DA4  push word ptr es:[bx + 0x20]            
  0DA8  push word ptr es:[bx + 0x1e]            
  0DAC  lcall 0, 0xffff                         ; operator_delete_far
  0DB1  add sp, 4                               
  0DB4  les bx, ptr [bp + 6]                    
  0DB7  mov word ptr es:[bx + 0x20], 0          
  0DBD  mov word ptr es:[bx + 0x1e], 0          
L_0DC3:
  0DC3  push 0                                  
  0DC5  push word ptr [bp + 8]                  
  0DC8  push word ptr [bp + 6]                  
  0DCB  lcall 0, 0xffff                         ; cSprite::Destroy
  0DD0  add sp, 6                               
  0DD3  test byte ptr [bp + 0xa], 1             
  0DD7  je 0xde7                                
  0DD9  push word ptr [bp + 8]                  
  0DDC  push word ptr [bp + 6]                  
  0DDF  lcall 0, 0xffff                         ; operator_delete
  0DE4  add sp, 4                               
L_0DE7:
  0DE7  pop di                                  
  0DE8  pop si                                  
  0DE9  pop ds                                  
  0DEA  pop bp                                  
  0DEB  dec bp                                  
  0DEC  retf                                    

;--- sub_10_0DED (seg10:0DED) ------------------------------
  0DED  db 0xff                                 
  0DEE  inc word ptr [bx + si]                  
  0DF0  add byte ptr [bx - 0x5e0], al           
  0DF4  inc word ptr [bx + si]                  
  0DF6  add byte ptr [bx + si], al              
  0DF8  add byte ptr [bx + si], al              
  0DFA  add byte ptr [bx + si], al              
  0DFC  add byte ptr [bx + si], al              
  0DFE  add ah, bl                              
  0E00  inc word ptr [bx + si]                  
  0E02  add byte ptr [di], al                   
  0E04  add byte ptr [bx + si], al              
  0E06  add bh, bh                              
  0E08  inc word ptr [0x500]                    
  0E0C  add byte ptr [bx + si], al              
  0E0E  add bh, bh                              ; seg10:0DED
  0E10  dec word ptr [si - 0x6f30]              
  0E14  inc bp                                  
  0E15  push bp                                 
  0E16  mov bp, sp                              
  0E18  push ds                                 
  0E19  mov ds, ax                              
  0E1B  sub sp, 0x44                            
  0E1E  push si                                 
  0E1F  push di                                 
  0E20  mov ax, 0xffff                          ; SEG cFireFly::Init
  0E23  mov bx, 0xffff                          ; seg10:0DFB
  0E26  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0E2B  push ss                                 
  0E2C  lea ax, [bp - 0x46]                     
  0E2F  push ax                                 
  0E30  lcall 0, 0xffff                         ; PushErrorFrame
  0E35  add sp, 4                               
  0E38  push ss                                 
  0E39  lea ax, [bp - 0x44]                     
  0E3C  push ax                                 
  0E3D  lcall 0, 0xffff                         ; rtl_setjmp
  0E42  or ax, ax                               
  0E44  je 0xe49                                
  0E46  jmp 0xf47                               
L_0E49:
  0E49  les bx, ptr [bp + 6]                    
  0E4C  mov ax, word ptr [bp + 0xa]             
  0E4F  mov word ptr es:[bx + 0x28], ax         
  0E53  mov ax, word ptr [bp + 0xc]             
  0E56  mov word ptr es:[bx + 0x2a], ax         
  0E5A  mov ax, word ptr [bp + 0xe]             
  0E5D  mov word ptr es:[bx + 0x2c], ax         
  0E61  mov ax, word ptr [bp + 0x10]            
  0E64  mov word ptr es:[bx + 0x2e], ax         
  0E68  les bx, ptr es:[bx + 0xc]               
  0E6C  push word ptr es:[bx + 0xe]             
  0E70  les bx, ptr [bp + 6]                    
  0E73  push word ptr es:[bx + 6]               
  0E77  push word ptr es:[bx + 4]               
  0E7B  lcall 0, 0xffff                         ; cArtFile::NewPointList
  0E80  add sp, 6                               
  0E83  les bx, ptr [bp + 6]                    
  0E86  mov word ptr es:[bx + 0x20], dx         
  0E8A  mov word ptr es:[bx + 0x1e], ax         
  0E8E  push 0xc                                
  0E90  lcall 0, 0xffff                         ; operator_new
  0E95  pop cx                                  
  0E96  mov word ptr [bp - 4], dx               
  0E99  mov word ptr [bp - 6], ax               
  0E9C  or ax, dx                               
  0E9E  je 0xedd                                
  0EA0  mov word ptr [bp - 0x18], 0xe           
  0EA5  les bx, ptr [bp - 6]                    
  0EA8  mov word ptr es:[bx + 2], 0x82c9        
  0EAE  add word ptr ss:[0x10], 1               
  0EB4  adc word ptr ss:[0x12], 0               
  0EBA  mov word ptr es:[bx + 2], 0x8308        
  0EC0  add word ptr ss:[0x10], 1               
  0EC6  adc word ptr ss:[0x12], 0               
  0ECC  sub word ptr ss:[0x10], 2               
  0ED2  sbb word ptr ss:[0x12], 0               
  0ED8  mov word ptr [bp - 0x18], 6             
L_0EDD:
  0EDD  mov dx, word ptr [bp - 4]               
  0EE0  mov ax, word ptr [bp - 6]               
  0EE3  push dx                                 
  0EE4  push ax                                 
  0EE5  lcall 0, 0xffff                         ; ConstructObject
  0EEA  add sp, 4                               
  0EED  mov word ptr [bp - 0x26], dx            
  0EF0  mov word ptr [bp - 0x28], ax            
  0EF3  les bx, ptr [bp + 6]                    
  0EF6  push word ptr es:[bx + 0x2c]            
  0EFA  push word ptr es:[bx + 0x2a]            
  0EFE  push 0                                  
  0F00  push 0                                  
  0F02  push dx                                 
  0F03  push ax                                 
  0F04  lcall 0, 0xffff                         ; cRect::Set
  0F09  add sp, 0xc                             
  0F0C  push 8                                  
  0F0E  push word ptr [bp - 0x26]               
  0F11  push word ptr [bp - 0x28]               
  0F14  les bx, ptr [bp + 6]                    
  0F17  push word ptr es:[bx + 0x16]            
  0F1B  push word ptr es:[bx + 0x14]            
  0F1F  lcall 0, 0xffff                         ; cImage::CreateFromRect
  0F24  add sp, 0xa                             
  0F27  les bx, ptr [bp + 6]                    
  0F2A  mov word ptr es:[bx + 0x22], 0          
  0F30  lcall 0, 0xffff                         ; EngineTick
  0F35  les bx, ptr [bp + 6]                    
  0F38  mov word ptr es:[bx + 0x26], dx         
  0F3C  mov word ptr es:[bx + 0x24], ax         
  0F40  lcall 0, 0xffff                         ; PopErrorFrame
  0F45  jmp 0xf7c                               
L_0F47:
  0F47  mov ax, word ptr [bp - 0x28]            
  0F4A  or ax, word ptr [bp - 0x26]             
  0F4D  je 0xf5d                                
  0F4F  push word ptr [bp - 0x26]               
  0F52  push word ptr [bp - 0x28]               
  0F55  lcall 0, 0xffff                         ; operator_delete_far
  0F5A  add sp, 4                               
L_0F5D:
  0F5D  cmp byte ptr [bp - 0x45], 0             
  0F61  je 0xf7c                                
  0F63  lcall 0, 0xffff                         ; PopErrorFrame
  0F68  push word ptr [0x9860]                  
  0F6C  push word ptr [0x985e]                  
  0F70  push word ptr [0x985c]                  
  0F74  lcall 0, 0xffff                         ; rtl_throw_helper
  0F79  add sp, 6                               
L_0F7C:
  0F7C  mov ax, word ptr [bp - 0x24]            
  0F7F  mov word ptr ss:[0x14], ax              
  0F83  pop di                                  
  0F84  pop si                                  
  0F85  lea sp, [bp - 2]                        
  0F88  pop ds                                  
  0F89  pop bp                                  
  0F8A  dec bp                                  
  0F8B  retf                                    

;--- sub_10_0F8C (seg10:0F8C) ------------------------------
  0F8C  db 0xff                                 
  0F8D  inc word ptr [bx + si]                  
  0F8F  add byte ptr [bx - 0x5e0], al           
  0F93  inc word ptr [bx + si]                  
  0F95  add byte ptr [bx + si], al              
  0F97  add byte ptr [bx + si], al              
  0F99  add byte ptr [bx + si], al              
  0F9B  add byte ptr [bx + si], al              
  0F9D  add ah, bl                              
  0F9F  inc word ptr [bx + si]                  
  0FA1  add byte ptr [di], al                   
  0FA3  add byte ptr [bx + si], al              
  0FA5  add bh, bh                              
  0FA7  inc word ptr [0x500]                    
  0FAB  add byte ptr [bx + si], al              
  0FAD  add bh, bh                              ; seg10:0F8C
  0FAF  dec word ptr [si - 0x6f30]              
  0FB3  inc bp                                  
  0FB4  push bp                                 
  0FB5  mov bp, sp                              
  0FB7  push ds                                 
  0FB8  mov ds, ax                              
  0FBA  sub sp, 0x4a                            
  0FBD  push si                                 
  0FBE  push di                                 
  0FBF  mov ax, 0xffff                          ; SEG cFireFly::Init
  0FC2  mov bx, 0xffff                          ; seg10:0F9A
  0FC5  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0FCA  mov word ptr [bp - 0x26], 0             
  0FCF  mov word ptr [bp - 0x28], 0             
  0FD4  mov word ptr [bp - 0x2c], 0             
  0FD9  mov word ptr [bp - 0x2e], 0             
  0FDE  lcall 0, 0xffff                         ; EngineTick
  0FE3  les bx, ptr [bp + 6]                    
  0FE6  cmp dx, word ptr es:[bx + 0x26]         
  0FEA  jge 0xfef                               
  0FEC  jmp 0x1335                              
L_0FEF:
  0FEF  jne 0xffa                               
  0FF1  cmp ax, word ptr es:[bx + 0x24]         
  0FF5  jae 0xffa                               
  0FF7  jmp 0x1335                              
L_0FFA:
  0FFA  push ss                                 
  0FFB  lea ax, [bp - 0x4c]                     ; "orland C++ - Copyright 1994 Borland Intl."
  0FFE  push ax                                 
  0FFF  lcall 0, 0xffff                         ; PushErrorFrame
  1004  add sp, 4                               
  1007  push ss                                 
  1008  lea ax, [bp - 0x4a]                     
  100B  push ax                                 
  100C  lcall 0, 0xffff                         ; rtl_setjmp
  1011  or ax, ax                               
  1013  je 0x1018                               
  1015  jmp 0x1218                              
L_1018:
  1018  les bx, ptr [bp + 6]                    
  101B  push word ptr es:[bx + 0x22]            
  101F  push word ptr es:[bx + 0x20]            
  1023  push word ptr es:[bx + 0x1e]            
  1027  lcall 0, 0xffff                         ; cWorkList::At
  102C  add sp, 6                               
  102F  mov word ptr [bp - 0x26], dx            
  1032  mov word ptr [bp - 0x28], ax            
  1035  push 0xc                                
  1037  lcall 0, 0xffff                         ; operator_new
  103C  pop cx                                  
  103D  mov word ptr [bp - 4], dx               
  1040  mov word ptr [bp - 6], ax               
  1043  or ax, dx                               
  1045  je 0x1084                               
  1047  mov word ptr [bp - 0x18], 0xe           
  104C  les bx, ptr [bp - 6]                    
  104F  mov word ptr es:[bx + 2], 0x82c9        
  1055  add word ptr ss:[0x10], 1               
  105B  adc word ptr ss:[0x12], 0               
  1061  mov word ptr es:[bx + 2], 0x8308        
  1067  add word ptr ss:[0x10], 1               
  106D  adc word ptr ss:[0x12], 0               
  1073  sub word ptr ss:[0x10], 2               
  1079  sbb word ptr ss:[0x12], 0               
  107F  mov word ptr [bp - 0x18], 6             
L_1084:
  1084  mov dx, word ptr [bp - 4]               
  1087  mov ax, word ptr [bp - 6]               
  108A  push dx                                 
  108B  push ax                                 
  108C  lcall 0, 0xffff                         ; ConstructObject
  1091  add sp, 4                               
  1094  mov word ptr [bp - 0x2c], dx            
  1097  mov word ptr [bp - 0x2e], ax            
  109A  les bx, ptr [bp + 6]                    
  109D  push word ptr es:[bx + 0x2c]            
  10A1  push word ptr es:[bx + 0x2a]            
  10A5  push 0                                  
  10A7  push 0                                  
  10A9  push dx                                 
  10AA  push ax                                 
  10AB  lcall 0, 0xffff                         ; cRect::Set
  10B0  add sp, 0xc                             
  10B3  push word ptr [bp - 0x26]               
  10B6  push word ptr [bp - 0x28]               
  10B9  lcall 0, 0xffff                         ; cPoint::Y
  10BE  add sp, 4                               
  10C1  push ax                                 
  10C2  push word ptr [bp - 0x26]               
  10C5  push word ptr [bp - 0x28]               
  10C8  lcall 0, 0xffff                         ; cPoint::X
  10CD  add sp, 4                               
  10D0  push ax                                 
  10D1  push word ptr [bp - 0x2c]               
  10D4  push word ptr [bp - 0x2e]               
  10D7  lcall 0, 0xffff                         ; cRect::Offset
  10DC  add sp, 8                               
  10DF  les bx, ptr [bp + 6]                    
  10E2  cmp word ptr es:[bx + 0x22], 0          
  10E7  jle 0x1127                              
  10E9  push 0                                  
  10EB  push word ptr es:[bx + 0x1a]            
  10EF  push word ptr es:[bx + 0x18]            
  10F3  push word ptr es:[bx + 0x16]            
  10F7  push word ptr es:[bx + 0x14]            
  10FB  lcall 0, 0xffff                         ; cImage::Rect
  1100  add sp, 4                               
  1103  push dx                                 
  1104  push ax                                 
  1105  les bx, ptr [bp + 6]                    
  1108  les bx, ptr es:[bx + 8]                 
  110C  push word ptr es:[bx + 0x18]            
  1110  push word ptr es:[bx + 0x16]            
  1114  les bx, ptr [bp + 6]                    
  1117  push word ptr es:[bx + 0x16]            
  111B  push word ptr es:[bx + 0x14]            
  111F  lcall 0, 0xffff                         ; BlitClipped
  1124  add sp, 0x12                            
L_1127:
  1127  push 0                                  
  1129  les bx, ptr [bp + 6]                    
  112C  push word ptr es:[bx + 0x16]            
  1130  push word ptr es:[bx + 0x14]            
  1134  lcall 0, 0xffff                         ; cImage::Rect
  1139  add sp, 4                               
  113C  push dx                                 
  113D  push ax                                 
  113E  push word ptr [bp - 0x2c]               
  1141  push word ptr [bp - 0x2e]               
  1144  les bx, ptr [bp + 6]                    
  1147  push word ptr es:[bx + 0x16]            
  114B  push word ptr es:[bx + 0x14]            
  114F  les bx, ptr es:[bx + 8]                 
  1153  push word ptr es:[bx + 0x18]            
  1157  push word ptr es:[bx + 0x16]            
  115B  lcall 0, 0xffff                         ; BlitClipped
  1160  add sp, 0x12                            
  1163  les bx, ptr [bp + 6]                    
  1166  push word ptr es:[bx + 0x28]            
  116A  push word ptr [bp - 0x2c]               
  116D  push word ptr [bp - 0x2e]               
  1170  les bx, ptr es:[bx + 8]                 
  1174  push word ptr es:[bx + 0x18]            
  1178  push word ptr es:[bx + 0x16]            
  117C  lcall 0, 0xffff                         ; FillImageRect
  1181  add sp, 0xa                             
  1184  push 0                                  
  1186  push word ptr [bp - 0x2c]               
  1189  push word ptr [bp - 0x2e]               
  118C  push word ptr [bp - 0x2c]               
  118F  push word ptr [bp - 0x2e]               
  1192  les bx, ptr [bp + 6]                    
  1195  les bx, ptr es:[bx + 8]                 
  1199  push word ptr es:[bx + 0x2a]            
  119D  push word ptr es:[bx + 0x28]            
  11A1  push word ptr es:[bx + 0x18]            
  11A5  push word ptr es:[bx + 0x16]            
  11A9  lcall 0, 0xffff                         ; MarkBlitDirty
  11AE  add sp, 0x12                            
  11B1  push 0                                  
  11B3  les bx, ptr [bp + 6]                    
  11B6  push word ptr es:[bx + 0x1a]            
  11BA  push word ptr es:[bx + 0x18]            
  11BE  push word ptr es:[bx + 0x1a]            
  11C2  push word ptr es:[bx + 0x18]            
  11C6  les bx, ptr es:[bx + 8]                 
  11CA  push word ptr es:[bx + 0x2a]            
  11CE  push word ptr es:[bx + 0x28]            
  11D2  push word ptr es:[bx + 0x18]            
  11D6  push word ptr es:[bx + 0x16]            
  11DA  lcall 0, 0xffff                         ; MarkBlitDirty
  11DF  add sp, 0x12                            
  11E2  les bx, ptr [bp + 6]                    
  11E5  push word ptr es:[bx + 0x1a]            
  11E9  push word ptr es:[bx + 0x18]            
  11ED  push word ptr [bp - 0x2c]               
  11F0  push word ptr [bp - 0x2e]               
  11F3  lcall 0, 0xffff                         ; cRect::Copy
  11F8  add sp, 8                               
  11FB  mov ax, word ptr [bp - 0x28]            
  11FE  or ax, word ptr [bp - 0x26]             
  1201  je 0x1211                               
  1203  push word ptr [bp - 0x26]               
  1206  push word ptr [bp - 0x28]               
  1209  lcall 0, 0xffff                         ; operator_delete_far
  120E  add sp, 4                               
L_1211:
  1211  lcall 0, 0xffff                         ; PopErrorFrame
  1216  jmp 0x124d                              
L_1218:
  1218  mov ax, word ptr [bp - 0x28]            
  121B  or ax, word ptr [bp - 0x26]             
  121E  je 0x122e                               
  1220  push word ptr [bp - 0x26]               
  1223  push word ptr [bp - 0x28]               
  1226  lcall 0, 0xffff                         ; operator_delete_far
  122B  add sp, 4                               
L_122E:
  122E  cmp byte ptr [bp - 0x4b], 0             ; "Borland C++ - Copyright 1994 Borland Intl."
  1232  je 0x124d                               
  1234  lcall 0, 0xffff                         ; PopErrorFrame
  1239  push word ptr [0x9860]                  
  123D  push word ptr [0x985e]                  
  1241  push word ptr [0x985c]                  
  1245  lcall 0, 0xffff                         ; rtl_throw_helper
  124A  add sp, 6                               
L_124D:
  124D  les bx, ptr [bp + 6]                    
  1250  inc word ptr es:[bx + 0x22]             
  1254  push word ptr es:[bx + 0x20]            
  1258  push word ptr es:[bx + 0x1e]            
  125C  lcall 0, 0xffff                         ; cWorkList::Count
  1261  add sp, 4                               
  1264  mov word ptr [bp - 0x2a], ax            
  1267  les bx, ptr [bp + 6]                    
  126A  mov ax, word ptr es:[bx + 0x22]         
  126E  cmp ax, word ptr [bp - 0x2a]            
  1271  jge 0x1276                              
  1273  jmp 0x1315                              
L_1276:
  1276  push 0                                  
  1278  push word ptr es:[bx + 0x1a]            
  127C  push word ptr es:[bx + 0x18]            
  1280  push word ptr es:[bx + 0x16]            
  1284  push word ptr es:[bx + 0x14]            
  1288  lcall 0, 0xffff                         ; cImage::Rect
  128D  add sp, 4                               
  1290  push dx                                 
  1291  push ax                                 
  1292  les bx, ptr [bp + 6]                    
  1295  les bx, ptr es:[bx + 8]                 
  1299  push word ptr es:[bx + 0x18]            
  129D  push word ptr es:[bx + 0x16]            
  12A1  les bx, ptr [bp + 6]                    
  12A4  push word ptr es:[bx + 0x16]            
  12A8  push word ptr es:[bx + 0x14]            
  12AC  lcall 0, 0xffff                         ; BlitClipped
  12B1  add sp, 0x12                            
  12B4  push 0                                  
  12B6  les bx, ptr [bp + 6]                    
  12B9  push word ptr es:[bx + 0x1a]            
  12BD  push word ptr es:[bx + 0x18]            
  12C1  push word ptr es:[bx + 0x1a]            
  12C5  push word ptr es:[bx + 0x18]            
  12C9  les bx, ptr es:[bx + 8]                 
  12CD  push word ptr es:[bx + 0x2a]            
  12D1  push word ptr es:[bx + 0x28]            
  12D5  push word ptr es:[bx + 0x18]            
  12D9  push word ptr es:[bx + 0x16]            
  12DD  lcall 0, 0xffff                         ; MarkBlitDirty
  12E2  add sp, 0x12                            
  12E5  les bx, ptr [bp + 6]                    
  12E8  mov ax, word ptr es:[bx + 0x1e]         
  12EC  or ax, word ptr es:[bx + 0x20]          
  12F0  je 0x1311                               
  12F2  push word ptr es:[bx + 0x20]            
  12F6  push word ptr es:[bx + 0x1e]            
  12FA  lcall 0, 0xffff                         ; operator_delete_far
  12FF  add sp, 4                               
  1302  les bx, ptr [bp + 6]                    
  1305  mov word ptr es:[bx + 0x20], 0          
  130B  mov word ptr es:[bx + 0x1e], 0          
L_1311:
  1311  xor ax, ax                              
  1313  jmp 0x1338                              
L_1315:
  1315  lcall 0, 0xffff                         ; EngineTick
  131A  les bx, ptr [bp + 6]                    
  131D  push ax                                 
  131E  mov ax, word ptr es:[bx + 0x2e]         
  1322  push dx                                 
  1323  cdq                                     
  1324  pop bx                                  
  1325  pop cx                                  
  1326  add cx, ax                              
  1328  adc bx, dx                              
  132A  mov si, word ptr [bp + 6]               
  132D  mov word ptr es:[si + 0x26], bx         
  1331  mov word ptr es:[si + 0x24], cx         
L_1335:
  1335  mov ax, 1                               
L_1338:
  1338  mov dx, word ptr [bp - 0x24]            
  133B  mov word ptr ss:[0x14], dx              
  1340  pop di                                  
  1341  pop si                                  
  1342  lea sp, [bp - 2]                        
  1345  pop ds                                  
  1346  pop bp                                  
  1347  dec bp                                  
  1348  retf                                    
  1349  add byte ptr [si - 0x6f30], cl          
  134D  inc bp                                  
  134E  push bp                                 
  134F  mov bp, sp                              
  1351  push ds                                 
  1352  mov ds, ax                              
  1354  push si                                 
  1355  push di                                 
  1356  les bx, ptr [bp + 6]                    
  1359  mov ax, word ptr [bp + 0xa]             
  135C  mov word ptr es:[bx + 0x24], ax         
  1360  mov ax, word ptr [bp + 0xc]             
  1363  mov word ptr es:[bx + 0x2c], ax         
  1367  mov ax, word ptr [bp + 0xe]             
  136A  mov word ptr es:[bx + 0x26], ax         
  136E  cmp word ptr es:[bx + 0x24], 0x1bbc     
  1374  je 0x137e                               
  1376  cmp word ptr es:[bx + 0x24], 0x1bc3     
  137C  jne 0x138a                              
L_137E:
  137E  les bx, ptr [bp + 6]                    
  1381  mov word ptr es:[bx + 0x2e], 0x17       
  1387  jmp 0x143b                              
L_138A:
  138A  les bx, ptr [bp + 6]                    
  138D  cmp word ptr es:[bx + 0x24], 0x1bbd     
  1393  jne 0x139e                              
  1395  mov word ptr es:[bx + 0x2e], 0x14       
  139B  jmp 0x143b                              
L_139E:
  139E  les bx, ptr [bp + 6]                    
  13A1  cmp word ptr es:[bx + 0x24], 0x1bbf     
  13A7  jne 0x13b2                              
  13A9  mov word ptr es:[bx + 0x2e], 1          
  13AF  jmp 0x143b                              
L_13B2:
  13B2  les bx, ptr [bp + 6]                    
  13B5  cmp word ptr es:[bx + 0x24], 0x1bbe     
  13BB  je 0x13c5                               
  13BD  cmp word ptr es:[bx + 0x24], 0x1bc6     
  13C3  jne 0x13d0                              
L_13C5:
  13C5  les bx, ptr [bp + 6]                    
  13C8  mov word ptr es:[bx + 0x2e], 0x1d       
  13CE  jmp 0x143b                              
L_13D0:
  13D0  les bx, ptr [bp + 6]                    
  13D3  cmp word ptr es:[bx + 0x24], 0x1bc0     
  13D9  jne 0x13e3                              
  13DB  mov word ptr es:[bx + 0x2e], 2          
  13E1  jmp 0x143b                              
L_13E3:
  13E3  les bx, ptr [bp + 6]                    
  13E6  cmp word ptr es:[bx + 0x24], 0x1bc1     
  13EC  je 0x1432                               
  13EE  les bx, ptr [bp + 6]                    
  13F1  cmp word ptr es:[bx + 0x24], 0x1bc5     
  13F7  jne 0x1401                              
  13F9  mov word ptr es:[bx + 0x2e], 0          
  13FF  jmp 0x143b                              
L_1401:
  1401  les bx, ptr [bp + 6]                    
  1404  cmp word ptr es:[bx + 0x24], 0x1bc2     
  140A  jne 0x1414                              
  140C  mov word ptr es:[bx + 0x2e], 0xf        
  1412  jmp 0x143b                              
L_1414:
  1414  les bx, ptr [bp + 6]                    
  1417  cmp word ptr es:[bx + 0x24], 0x1bc4     
  141D  jne 0x1427                              
  141F  mov word ptr es:[bx + 0x2e], 5          
  1425  jmp 0x143b                              
L_1427:
  1427  les bx, ptr [bp + 6]                    
  142A  cmp word ptr es:[bx + 0x24], 0x1bc7     
  1430  jne 0x143b                              
L_1432:
  1432  les bx, ptr [bp + 6]                    
  1435  mov word ptr es:[bx + 0x2e], 0xc        
L_143B:
  143B  push word ptr [bp + 8]                  
  143E  push word ptr [bp + 6]                  
  1441  les bx, ptr [bp + 6]                    
  1444  mov bx, word ptr es:[bx + 2]            
  1448  lcall [bx + 0x10]                       
  144B  add sp, 4                               
  144E  pop di                                  
  144F  pop si                                  
  1450  pop ds                                  
  1451  pop bp                                  
  1452  dec bp                                  
  1453  retf                                    

;--- cFirewrk::Step (seg10:1454) ------------------------------
  1454  mov ax, ss                              
  1456  nop                                     
  1457  inc bp                                  
  1458  push bp                                 
  1459  mov bp, sp                              
  145B  push ds                                 
  145C  mov ds, ax                              
  145E  push si                                 
  145F  push di                                 
  1460  les bx, ptr [bp + 6]                    
  1463  les bx, ptr es:[bx + 0x1c]              
  1467  mov ax, word ptr es:[bx + 0xc]          
  146B  les bx, ptr [bp + 6]                    
  146E  cmp ax, word ptr es:[bx + 0x2e]         
  1472  jne 0x149e                              
  1474  cmp word ptr es:[bx + 0x18], 0          
  1479  jne 0x149e                              
  147B  push word ptr es:[bx + 0x22]            
  147F  push word ptr es:[bx + 0x20]            
  1483  push word ptr es:[bx + 0xa]             
  1487  push word ptr es:[bx + 8]               
  148B  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  1490  add sp, 8                               
  1493  les bx, ptr [bp + 6]                    
  1496  mov word ptr es:[bx + 0x18], 1          
  149C  jmp 0x1503                              
L_149E:
  149E  les bx, ptr [bp + 6]                    
  14A1  cmp word ptr es:[bx + 0x18], 1          
  14A6  jne 0x14c1                              
  14A8  les bx, ptr es:[bx + 0x1c]              
  14AC  mov ax, word ptr es:[bx + 0xc]          
  14B0  les bx, ptr [bp + 6]                    
  14B3  cmp ax, word ptr es:[bx + 0x2e]         
  14B7  je 0x14c1                               
  14B9  mov word ptr es:[bx + 0x18], 2          
  14BF  jmp 0x1503                              
L_14C1:
  14C1  les bx, ptr [bp + 6]                    
  14C4  les bx, ptr es:[bx + 0x1c]              
  14C8  mov ax, word ptr es:[bx + 0xc]          
  14CC  les bx, ptr [bp + 6]                    
  14CF  cmp ax, word ptr es:[bx + 0x2e]         
  14D3  jne 0x1503                              
  14D5  cmp word ptr es:[bx + 0x18], 2          
  14DA  jne 0x1503                              
  14DC  push word ptr es:[bx + 0x22]            
  14E0  push word ptr es:[bx + 0x20]            
  14E4  push word ptr es:[bx + 0xa]             
  14E8  push word ptr es:[bx + 8]               
  14EC  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  14F1  add sp, 8                               
  14F4  les bx, ptr [bp + 6]                    
  14F7  mov word ptr es:[bx + 0x18], 0          
  14FD  mov word ptr es:[bx + 0x1a], 0          
L_1503:
  1503  les bx, ptr [bp + 6]                    
  1506  cmp word ptr es:[bx + 0x1a], 0          
  150B  je 0x1512                               
  150D  mov ax, 1                               
  1510  jmp 0x1514                              
L_1512:
  1512  xor ax, ax                              
L_1514:
  1514  pop di                                  
  1515  pop si                                  
  1516  pop ds                                  
  1517  pop bp                                  
  1518  dec bp                                  
  1519  retf                                    

;--- cGraphic::vf0 (seg10:151A) ------------------------------
  151A  mov ax, ss                              
  151C  nop                                     
  151D  inc bp                                  
  151E  push bp                                 
  151F  mov bp, sp                              
  1521  push ds                                 
  1522  mov ds, ax                              
  1524  push si                                 
  1525  push di                                 
  1526  push word ptr [bp + 8]                  
  1529  push word ptr [bp + 6]                  
  152C  lcall 0, 0xffff                         ; cObject::vf0_nop
  1531  add sp, 4                               
  1534  les bx, ptr [bp + 6]                    
  1537  mov word ptr es:[bx + 0xe], 0           
  153D  mov word ptr es:[bx + 0xc], 0           
  1543  pop di                                  
  1544  pop si                                  
  1545  pop ds                                  
  1546  pop bp                                  
  1547  dec bp                                  
  1548  retf                                    

;--- cGraphic::vf2 (seg10:1549) ------------------------------
  1549  mov ax, ss                              
  154B  nop                                     
  154C  inc bp                                  
  154D  push bp                                 
  154E  mov bp, sp                              
  1550  push ds                                 
  1551  mov ds, ax                              
  1553  push si                                 
  1554  push di                                 
  1555  sub word ptr ss:[0x10], 1               
  155B  sbb word ptr ss:[0x12], 0               
  1561  mov ax, word ptr [bp + 6]               
  1564  or ax, word ptr [bp + 8]                
  1567  je 0x15bf                               
  1569  les bx, ptr [bp + 6]                    
  156C  mov word ptr es:[bx + 2], 0x853a        
  1572  mov ax, word ptr es:[bx + 0xc]          
  1576  or ax, word ptr es:[bx + 0xe]           
  157A  je 0x159b                               
  157C  push word ptr es:[bx + 0xe]             
  1580  push word ptr es:[bx + 0xc]             
  1584  lcall 0, 0xffff                         ; operator_delete_far
  1589  add sp, 4                               
  158C  les bx, ptr [bp + 6]                    
  158F  mov word ptr es:[bx + 0xe], 0           
  1595  mov word ptr es:[bx + 0xc], 0           
L_159B:
  159B  push 0                                  
  159D  push word ptr [bp + 8]                  
  15A0  push word ptr [bp + 6]                  
  15A3  lcall 0, 0xffff                         ; cObject::~cObject
  15A8  add sp, 6                               
  15AB  test byte ptr [bp + 0xa], 1             
  15AF  je 0x15bf                               
  15B1  push word ptr [bp + 8]                  
  15B4  push word ptr [bp + 6]                  
  15B7  lcall 0, 0xffff                         ; operator_delete
  15BC  add sp, 4                               
L_15BF:
  15BF  pop di                                  
  15C0  pop si                                  
  15C1  pop ds                                  
  15C2  pop bp                                  
  15C3  dec bp                                  
  15C4  retf                                    

;--- cGraphic::Attach (seg10:15C5) ------------------------------
  15C5  mov ax, ss                              
  15C7  nop                                     
  15C8  inc bp                                  
  15C9  push bp                                 
  15CA  mov bp, sp                              
  15CC  push ds                                 
  15CD  mov ds, ax                              
  15CF  push si                                 
  15D0  push di                                 
  15D1  les bx, ptr [bp + 6]                    
  15D4  mov dx, word ptr [bp + 0xc]             
  15D7  mov ax, word ptr [bp + 0xa]             
  15DA  mov word ptr es:[bx + 0xa], dx          
  15DE  mov word ptr es:[bx + 8], ax            
  15E2  mov dx, word ptr [bp + 0x10]            
  15E5  mov ax, word ptr [bp + 0xe]             
  15E8  mov word ptr es:[bx + 6], dx            
  15EC  mov word ptr es:[bx + 4], ax            
  15F0  mov dx, word ptr [bp + 0x14]            
  15F3  mov ax, word ptr [bp + 0x12]            
  15F6  mov word ptr es:[bx + 0xe], dx          
  15FA  mov word ptr es:[bx + 0xc], ax          
  15FE  les bx, ptr es:[bx + 0xc]               
  1602  mov dx, word ptr es:[bx + 6]            
  1606  mov ax, word ptr es:[bx + 4]            
  160A  add ax, word ptr es:[bx + 0xa]          
  160E  adc dx, word ptr es:[bx + 0xc]          
  1612  les bx, ptr [bp + 6]                    
  1615  mov word ptr es:[bx + 0x12], dx         
  1619  mov word ptr es:[bx + 0x10], ax         
  161D  pop di                                  
  161E  pop si                                  
  161F  pop ds                                  
  1620  pop bp                                  
  1621  dec bp                                  
  1622  retf                                    
