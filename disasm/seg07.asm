; ================ SEGMENT 7 (CODE) len=0x14F2 file=0xE800 ================

;--- cCloud::Init (seg7:0000) ------------------------------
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
  0012  lcall 0, 0xffff                         ; cGraphic::vf0
  0017  add sp, 4                               
  001A  les bx, ptr [bp + 6]                    
  001D  mov word ptr es:[bx + 0x16], 0          
  0023  mov word ptr es:[bx + 0x14], 0          
  0029  mov word ptr es:[bx + 0x1a], 0          
  002F  mov word ptr es:[bx + 0x18], 0          
  0035  mov word ptr es:[bx + 0x1e], 0          
  003B  mov word ptr es:[bx + 0x1c], 0          
  0041  mov word ptr es:[bx + 0x22], 0          
  0047  mov word ptr es:[bx + 0x20], 0          
  004D  mov word ptr es:[bx + 0x30], 0          
  0053  mov word ptr es:[bx + 0x2e], 0          
  0059  pop di                                  
  005A  pop si                                  
  005B  pop ds                                  
  005C  pop bp                                  
  005D  dec bp                                  
  005E  retf                                    

;--- sub_7_005F (seg7:005F) ------------------------------
  005F  db 0xff                                 
  0060  inc word ptr [bx + si]                  
  0062  add byte ptr [bx - 0x5e0], al           
  0066  inc word ptr [bx + si]                  
  0068  add byte ptr [bx + si], al              
  006A  add byte ptr [bx + si], al              
  006C  add bh, bh                              ; seg3:13C9
  006E  inc word ptr [bx + si]                  
  0070  add byte ptr [bx - 0x9e0], al           
  0074  inc word ptr [bx + si]                  
  0076  add byte ptr [bx + si], al              
  0078  add byte ptr [bx + si], al              
  007A  add bh, bh                              ; seg3:13C9
  007C  inc word ptr [bx + si]                  
  007E  add byte ptr [bx - 0xde0], al           
  0082  inc word ptr [bx + si]                  
  0084  add byte ptr [bx + si], al              
  0086  add byte ptr [bx + si], al              
  0088  add bh, bh                              ; seg3:13C9
  008A  inc word ptr [bx + si]                  
  008C  add byte ptr [bx - 0x11e0], al          
  0090  inc word ptr [bx + si]                  
  0092  add byte ptr [bx + si], al              
  0094  add byte ptr [bx + si], al              
  0096  add bh, bh                              ; seg3:13C9
  0098  inc word ptr [bx + si]                  
  009A  add byte ptr [bx - 0x15e0], al          
  009E  inc word ptr [bx + si]                  
  00A0  add byte ptr [bx + si], al              
  00A2  add byte ptr [bx + si], al              
  00A4  add byte ptr [bx + si], al              
  00A6  add byte ptr [bx + si], al              
  00A8  add ah, cl                              
  00AA  inc word ptr [bx + si]                  
  00AC  add byte ptr [di], al                   
  00AE  add byte ptr [bx + si], al              
  00B0  add bh, bh                              
  00B2  inc word ptr [0x500]                    
  00B6  add byte ptr [bx + si], al              
  00B8  add bh, bh                              ; seg7:005F
  00BA  inc word ptr [bx + si]                  
  00BC  add byte ptr [di], al                   
  00BE  add byte ptr [bx + si], al              
  00C0  add bh, bh                              
  00C2  call word ptr [0x500]                   
  00C6  add byte ptr [bx + si], al              
  00C8  add bh, bh                              ; seg7:006D
  00CA  inc word ptr [bx + si]                  
  00CC  add byte ptr [di], al                   
  00CE  add byte ptr [bx + si], al              
  00D0  add bh, bh                              
  00D2  jmp word ptr [0x500]                    
  00D6  add byte ptr [bx + si], al              
  00D8  add bh, bh                              ; seg7:007B
  00DA  inc word ptr [bx + si]                  
  00DC  add byte ptr [di], al                   
  00DE  add byte ptr [bx + si], al              
  00E0  add bh, bh                              
  00E2  push word ptr [0x500]                   
  00E6  add byte ptr [bx + si], al              
  00E8  add bh, bh                              ; seg7:0089
  00EA  inc word ptr [bx + si]                  
  00EC  add byte ptr [di], al                   
  00EE  add byte ptr [bx + si], al              
  00F0  add bh, bh                              
  00F2  inc word ptr [bp]                       
  00F5  add ax, 0                               
  00F8  add bh, bh                              ; seg7:0097
  00FA  dec word ptr [si - 0x6f30]              
  00FE  inc bp                                  
  00FF  push bp                                 
  0100  mov bp, sp                              
  0102  push ds                                 
  0103  mov ds, ax                              
  0105  sub sp, 0x32                            
  0108  push si                                 
  0109  push di                                 
  010A  mov ax, 0xffff                          ; SEG cCloud::Init
  010D  mov bx, 0xffff                          ; seg7:00A5
  0110  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0115  push word ptr [bp + 8]                  
  0118  push word ptr [bp + 6]                  
  011B  lcall 0, 0xffff                         ; cObject::vf1_nop
  0120  add sp, 4                               
  0123  push 0x15                               
  0125  lcall 0, 0xffff                         ; operator_new
  012A  pop cx                                  
  012B  mov word ptr [bp - 4], dx               
  012E  mov word ptr [bp - 6], ax               
  0131  or ax, dx                               
  0133  je 0x172                                
  0135  mov word ptr [bp - 0x28], 0xe           
  013A  les bx, ptr [bp - 6]                    
  013D  mov word ptr es:[bx + 2], 0x82c9        
  0143  add word ptr ss:[0x10], 1               
  0149  adc word ptr ss:[0x12], 0               
  014F  mov word ptr es:[bx + 2], 0x82f4        
  0155  add word ptr ss:[0x10], 1               
  015B  adc word ptr ss:[0x12], 0               
  0161  sub word ptr ss:[0x10], 2               
  0167  sbb word ptr ss:[0x12], 0               
  016D  mov word ptr [bp - 0x28], 6             
L_0172:
  0172  mov dx, word ptr [bp - 4]               
  0175  mov ax, word ptr [bp - 6]               
  0178  push dx                                 
  0179  push ax                                 
  017A  lcall 0, 0xffff                         ; ConstructObject
  017F  add sp, 4                               
  0182  les bx, ptr [bp + 6]                    
  0185  mov word ptr es:[bx + 0x16], dx         
  0189  mov word ptr es:[bx + 0x14], ax         
  018D  push 0xc                                
  018F  lcall 0, 0xffff                         ; operator_new
  0194  pop cx                                  
  0195  mov word ptr [bp - 8], dx               
  0198  mov word ptr [bp - 0xa], ax             
  019B  or ax, dx                               
  019D  je 0x1dc                                
  019F  mov word ptr [bp - 0x28], 0x1e          
  01A4  les bx, ptr [bp - 0xa]                  
  01A7  mov word ptr es:[bx + 2], 0x82c9        
  01AD  add word ptr ss:[0x10], 1               
  01B3  adc word ptr ss:[0x12], 0               
  01B9  mov word ptr es:[bx + 2], 0x8308        
  01BF  add word ptr ss:[0x10], 1               
  01C5  adc word ptr ss:[0x12], 0               
  01CB  sub word ptr ss:[0x10], 2               
  01D1  sbb word ptr ss:[0x12], 0               
  01D7  mov word ptr [bp - 0x28], 0x16          
L_01DC:
  01DC  mov dx, word ptr [bp - 8]               
  01DF  mov ax, word ptr [bp - 0xa]             
  01E2  push dx                                 
  01E3  push ax                                 
  01E4  lcall 0, 0xffff                         ; ConstructObject
  01E9  add sp, 4                               
  01EC  les bx, ptr [bp + 6]                    
  01EF  mov word ptr es:[bx + 0x1a], dx         
  01F3  mov word ptr es:[bx + 0x18], ax         
  01F7  push 0xc                                
  01F9  lcall 0, 0xffff                         ; operator_new
  01FE  pop cx                                  
  01FF  mov word ptr [bp - 0xc], dx             
  0202  mov word ptr [bp - 0xe], ax             
  0205  or ax, dx                               
  0207  je 0x246                                
  0209  mov word ptr [bp - 0x28], 0x2e          
  020E  les bx, ptr [bp - 0xe]                  
  0211  mov word ptr es:[bx + 2], 0x82c9        
  0217  add word ptr ss:[0x10], 1               
  021D  adc word ptr ss:[0x12], 0               
  0223  mov word ptr es:[bx + 2], 0x8308        
  0229  add word ptr ss:[0x10], 1               
  022F  adc word ptr ss:[0x12], 0               
  0235  sub word ptr ss:[0x10], 2               
  023B  sbb word ptr ss:[0x12], 0               
  0241  mov word ptr [bp - 0x28], 0x26          
L_0246:
  0246  mov dx, word ptr [bp - 0xc]             
  0249  mov ax, word ptr [bp - 0xe]             
  024C  push dx                                 
  024D  push ax                                 
  024E  lcall 0, 0xffff                         ; ConstructObject
  0253  add sp, 4                               
  0256  les bx, ptr [bp + 6]                    
  0259  mov word ptr es:[bx + 0x1e], dx         
  025D  mov word ptr es:[bx + 0x1c], ax         
  0261  push 0xc                                
  0263  lcall 0, 0xffff                         ; operator_new
  0268  pop cx                                  
  0269  mov word ptr [bp - 0x10], dx            
  026C  mov word ptr [bp - 0x12], ax            
  026F  or ax, dx                               
  0271  je 0x2b0                                
  0273  mov word ptr [bp - 0x28], 0x3e          
  0278  les bx, ptr [bp - 0x12]                 
  027B  mov word ptr es:[bx + 2], 0x82c9        
  0281  add word ptr ss:[0x10], 1               
  0287  adc word ptr ss:[0x12], 0               
  028D  mov word ptr es:[bx + 2], 0x8308        
  0293  add word ptr ss:[0x10], 1               
  0299  adc word ptr ss:[0x12], 0               
  029F  sub word ptr ss:[0x10], 2               
  02A5  sbb word ptr ss:[0x12], 0               
  02AB  mov word ptr [bp - 0x28], 0x36          
L_02B0:
  02B0  mov dx, word ptr [bp - 0x10]            
  02B3  mov ax, word ptr [bp - 0x12]            
  02B6  push dx                                 
  02B7  push ax                                 
  02B8  lcall 0, 0xffff                         ; ConstructObject
  02BD  add sp, 4                               
  02C0  les bx, ptr [bp + 6]                    
  02C3  mov word ptr es:[bx + 0x22], dx         
  02C7  mov word ptr es:[bx + 0x20], ax         
  02CB  push 0xc                                
  02CD  lcall 0, 0xffff                         ; operator_new
  02D2  pop cx                                  
  02D3  mov word ptr [bp - 0x14], dx            
  02D6  mov word ptr [bp - 0x16], ax            
  02D9  or ax, dx                               
  02DB  je 0x31a                                
  02DD  mov word ptr [bp - 0x28], 0x4e          ; "land C++ - Copyright 1994 Borland Intl."
  02E2  les bx, ptr [bp - 0x16]                 
  02E5  mov word ptr es:[bx + 2], 0x82c9        
  02EB  add word ptr ss:[0x10], 1               
  02F1  adc word ptr ss:[0x12], 0               
  02F7  mov word ptr es:[bx + 2], 0x8308        
  02FD  add word ptr ss:[0x10], 1               
  0303  adc word ptr ss:[0x12], 0               
  0309  sub word ptr ss:[0x10], 2               
  030F  sbb word ptr ss:[0x12], 0               
  0315  mov word ptr [bp - 0x28], 0x46          
L_031A:
  031A  mov dx, word ptr [bp - 0x14]            
  031D  mov ax, word ptr [bp - 0x16]            
  0320  push dx                                 
  0321  push ax                                 
  0322  lcall 0, 0xffff                         ; ConstructObject
  0327  add sp, 4                               
  032A  les bx, ptr [bp + 6]                    
  032D  mov word ptr es:[bx + 0x2c], dx         
  0331  mov word ptr es:[bx + 0x2a], ax         
  0335  mov ax, word ptr [bp - 0x34]            
  0338  mov word ptr ss:[0x14], ax              
  033C  pop di                                  
  033D  pop si                                  
  033E  lea sp, [bp - 2]                        
  0341  pop ds                                  
  0342  pop bp                                  
  0343  dec bp                                  
  0344  retf                                    

;--- cCloud::~cCloud (seg7:0345) ------------------------------
  0345  mov ax, ss                              
  0347  nop                                     
  0348  inc bp                                  
  0349  push bp                                 
  034A  mov bp, sp                              
  034C  push ds                                 
  034D  mov ds, ax                              
  034F  push si                                 
  0350  push di                                 
  0351  sub word ptr ss:[0x10], 1               
  0357  sbb word ptr ss:[0x12], 0               
  035D  mov ax, word ptr [bp + 6]               
  0360  or ax, word ptr [bp + 8]                
  0363  jne 0x368                               
  0365  jmp 0x49a                               
L_0368:
  0368  les bx, ptr [bp + 6]                    
  036B  mov word ptr es:[bx + 2], 0x8602        
  0371  mov ax, word ptr es:[bx + 0x14]         
  0375  or ax, word ptr es:[bx + 0x16]          
  0379  je 0x39a                                
  037B  push word ptr es:[bx + 0x16]            
  037F  push word ptr es:[bx + 0x14]            
  0383  lcall 0, 0xffff                         ; operator_delete_far
  0388  add sp, 4                               
  038B  les bx, ptr [bp + 6]                    
  038E  mov word ptr es:[bx + 0x16], 0          
  0394  mov word ptr es:[bx + 0x14], 0          
L_039A:
  039A  les bx, ptr [bp + 6]                    
  039D  mov ax, word ptr es:[bx + 0x18]         
  03A1  or ax, word ptr es:[bx + 0x1a]          
  03A5  je 0x3c6                                
  03A7  push word ptr es:[bx + 0x1a]            
  03AB  push word ptr es:[bx + 0x18]            
  03AF  lcall 0, 0xffff                         ; operator_delete_far
  03B4  add sp, 4                               
  03B7  les bx, ptr [bp + 6]                    
  03BA  mov word ptr es:[bx + 0x1a], 0          
  03C0  mov word ptr es:[bx + 0x18], 0          
L_03C6:
  03C6  les bx, ptr [bp + 6]                    
  03C9  mov ax, word ptr es:[bx + 0x1c]         
  03CD  or ax, word ptr es:[bx + 0x1e]          
  03D1  je 0x3f2                                
  03D3  push word ptr es:[bx + 0x1e]            
  03D7  push word ptr es:[bx + 0x1c]            
  03DB  lcall 0, 0xffff                         ; operator_delete_far
  03E0  add sp, 4                               
  03E3  les bx, ptr [bp + 6]                    
  03E6  mov word ptr es:[bx + 0x1e], 0          
  03EC  mov word ptr es:[bx + 0x1c], 0          
L_03F2:
  03F2  les bx, ptr [bp + 6]                    
  03F5  mov ax, word ptr es:[bx + 0x20]         
  03F9  or ax, word ptr es:[bx + 0x22]          
  03FD  je 0x41e                                
  03FF  push word ptr es:[bx + 0x22]            
  0403  push word ptr es:[bx + 0x20]            
  0407  lcall 0, 0xffff                         ; operator_delete_far
  040C  add sp, 4                               
  040F  les bx, ptr [bp + 6]                    
  0412  mov word ptr es:[bx + 0x22], 0          
  0418  mov word ptr es:[bx + 0x20], 0          
L_041E:
  041E  les bx, ptr [bp + 6]                    
  0421  mov ax, word ptr es:[bx + 0x2a]         
  0425  or ax, word ptr es:[bx + 0x2c]          
  0429  je 0x44a                                
  042B  push word ptr es:[bx + 0x2c]            
  042F  push word ptr es:[bx + 0x2a]            
  0433  lcall 0, 0xffff                         ; operator_delete_far
  0438  add sp, 4                               
  043B  les bx, ptr [bp + 6]                    
  043E  mov word ptr es:[bx + 0x2c], 0          
  0444  mov word ptr es:[bx + 0x2a], 0          
L_044A:
  044A  les bx, ptr [bp + 6]                    
  044D  mov ax, word ptr es:[bx + 0x2e]         
  0451  or ax, word ptr es:[bx + 0x30]          
  0455  je 0x476                                
  0457  push word ptr es:[bx + 0x30]            
  045B  push word ptr es:[bx + 0x2e]            
  045F  lcall 0, 0xffff                         ; operator_delete_far
  0464  add sp, 4                               
  0467  les bx, ptr [bp + 6]                    
  046A  mov word ptr es:[bx + 0x30], 0          
  0470  mov word ptr es:[bx + 0x2e], 0          
L_0476:
  0476  push 0                                  
  0478  push word ptr [bp + 8]                  
  047B  push word ptr [bp + 6]                  
  047E  lcall 0, 0xffff                         ; cGraphic::vf2
  0483  add sp, 6                               
  0486  test byte ptr [bp + 0xa], 1             
  048A  je 0x49a                                
  048C  push word ptr [bp + 8]                  
  048F  push word ptr [bp + 6]                  
  0492  lcall 0, 0xffff                         ; operator_delete
  0497  add sp, 4                               
L_049A:
  049A  pop di                                  
  049B  pop si                                  
  049C  pop ds                                  
  049D  pop bp                                  
  049E  dec bp                                  
  049F  retf                                    

;--- sub_7_04A0 (seg7:04A0) ------------------------------
  04A0  db 0xff                                 
  04A1  inc word ptr [bx + si]                  
  04A3  add byte ptr [bx - 0x5e0], al           
  04A7  inc word ptr [bx + si]                  
  04A9  add byte ptr [bx + si], al              
  04AB  add byte ptr [bx + si], al              
  04AD  add byte ptr [bx + si], al              
  04AF  add byte ptr [bx + si], al              
  04B1  add ah, bl                              
  04B3  inc word ptr [bx + si]                  
  04B5  add byte ptr [di], al                   
  04B7  add byte ptr [bx + si], al              
  04B9  add bh, bh                              
  04BB  inc word ptr [0x500]                    
  04BF  add byte ptr [bx + si], al              
  04C1  add bh, bh                              ; seg7:04A0
  04C3  dec word ptr [si - 0x6f30]              
  04C7  inc bp                                  
  04C8  push bp                                 
  04C9  mov bp, sp                              
  04CB  push ds                                 
  04CC  mov ds, ax                              
  04CE  sub sp, 0x48                            
  04D1  push si                                 
  04D2  push di                                 
  04D3  mov ax, 0xffff                          ; SEG cCloud::Init
  04D6  mov bx, 0xffff                          ; seg7:04AE
  04D9  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  04DE  mov word ptr [bp - 0x2a], 0             
  04E3  mov word ptr [bp - 0x2c], 0             
  04E8  push ss                                 
  04E9  lea ax, [bp - 0x4a]                     
  04EC  push ax                                 
  04ED  lcall 0, 0xffff                         ; PushErrorFrame
  04F2  add sp, 4                               
  04F5  push ss                                 
  04F6  lea ax, [bp - 0x48]                     
  04F9  push ax                                 
  04FA  lcall 0, 0xffff                         ; rtl_setjmp
  04FF  or ax, ax                               
  0501  je 0x506                                
  0503  jmp 0x6cc                               
L_0506:
  0506  les bx, ptr [bp + 6]                    
  0509  push word ptr es:[bx + 0x16]            
  050D  push word ptr es:[bx + 0x14]            
  0511  les bx, ptr es:[bx + 0xc]               
  0515  push word ptr es:[bx + 0xe]             
  0519  les bx, ptr [bp + 6]                    
  051C  push word ptr es:[bx + 6]               
  0520  push word ptr es:[bx + 4]               
  0524  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0529  add sp, 0xa                             
  052C  les bx, ptr [bp + 6]                    
  052F  push word ptr es:[bx + 0x16]            
  0533  push word ptr es:[bx + 0x14]            
  0537  lcall 0, 0xffff                         ; cImage::Rect
  053C  add sp, 4                               
  053F  mov word ptr [bp - 0x26], dx            
  0542  mov word ptr [bp - 0x28], ax            
  0545  les bx, ptr [bp + 6]                    
  0548  push word ptr es:[bx + 0x1a]            
  054C  push word ptr es:[bx + 0x18]            
  0550  push dx                                 
  0551  push ax                                 
  0552  lcall 0, 0xffff                         ; cRect::Copy
  0557  add sp, 8                               
  055A  les bx, ptr [bp + 6]                    
  055D  push word ptr es:[bx + 0x16]            
  0561  push word ptr es:[bx + 0x14]            
  0565  lcall 0, 0xffff                         ; BuildMask
  056A  add sp, 4                               
  056D  les bx, ptr [bp + 6]                    
  0570  mov word ptr es:[bx + 0x30], dx         
  0574  mov word ptr es:[bx + 0x2e], ax         
  0578  push 8                                  
  057A  lcall 0, 0xffff                         ; operator_new
  057F  pop cx                                  
  0580  mov word ptr [bp - 4], dx               
  0583  mov word ptr [bp - 6], ax               
  0586  or ax, dx                               
  0588  je 0x5c7                                
  058A  mov word ptr [bp - 0x18], 0xe           
  058F  les bx, ptr [bp - 6]                    
  0592  mov word ptr es:[bx + 2], 0x82c9        
  0598  add word ptr ss:[0x10], 1               
  059E  adc word ptr ss:[0x12], 0               
  05A4  mov word ptr es:[bx + 2], 0x85ee        
  05AA  add word ptr ss:[0x10], 1               
  05B0  adc word ptr ss:[0x12], 0               
  05B6  sub word ptr ss:[0x10], 2               
  05BC  sbb word ptr ss:[0x12], 0               
  05C2  mov word ptr [bp - 0x18], 6             
L_05C7:
  05C7  mov dx, word ptr [bp - 4]               
  05CA  mov ax, word ptr [bp - 6]               
  05CD  push dx                                 
  05CE  push ax                                 
  05CF  lcall 0, 0xffff                         ; ConstructObject
  05D4  add sp, 4                               
  05D7  mov word ptr [bp - 0x2a], dx            
  05DA  mov word ptr [bp - 0x2c], ax            
  05DD  les bx, ptr [bp + 6]                    
  05E0  les bx, ptr es:[bx + 0xc]               
  05E4  push word ptr es:[bx + 0x10]            
  05E8  push 0                                  
  05EA  push dx                                 
  05EB  push ax                                 
  05EC  lcall 0, 0xffff                         ; cPoint::Set
  05F1  add sp, 8                               
  05F4  les bx, ptr [bp + 6]                    
  05F7  push word ptr es:[bx + 0x1a]            
  05FB  push word ptr es:[bx + 0x18]            
  05FF  push word ptr [bp - 0x2a]               
  0602  push word ptr [bp - 0x2c]               
  0605  lcall 0, 0xffff                         ; cRect::CentreOnY
  060A  add sp, 8                               
  060D  mov ax, word ptr [bp - 0x2c]            
  0610  or ax, word ptr [bp - 0x2a]             
  0613  je 0x623                                
  0615  push word ptr [bp - 0x2a]               
  0618  push word ptr [bp - 0x2c]               
  061B  lcall 0, 0xffff                         ; operator_delete_far
  0620  add sp, 4                               
L_0623:
  0623  push 0                                  
  0625  push word ptr [bp - 0x26]               
  0628  push word ptr [bp - 0x28]               
  062B  lcall 0, 0xffff                         ; cRect::Right
  0630  add sp, 4                               
  0633  push ax                                 
  0634  push word ptr [bp - 0x26]               
  0637  push word ptr [bp - 0x28]               
  063A  lcall 0, 0xffff                         ; cRect::Left
  063F  add sp, 4                               
  0642  pop dx                                  
  0643  sub dx, ax                              
  0645  neg dx                                  
  0647  push dx                                 
  0648  les bx, ptr [bp + 6]                    
  064B  push word ptr es:[bx + 0x1a]            
  064F  push word ptr es:[bx + 0x18]            
  0653  lcall 0, 0xffff                         ; cRect::Offset
  0658  add sp, 8                               
  065B  les bx, ptr [bp + 6]                    
  065E  push word ptr es:[bx + 0x1a]            
  0662  push word ptr es:[bx + 0x18]            
  0666  lcall 0, 0xffff                         ; cRect::Left
  066B  add sp, 4                               
  066E  les bx, ptr [bp + 6]                    
  0671  mov word ptr es:[bx + 0x26], ax         
  0675  push word ptr es:[bx + 0x1a]            
  0679  push word ptr es:[bx + 0x18]            
  067D  lcall 0, 0xffff                         ; cRect::Width
  0682  add sp, 4                               
  0685  push ax                                 
  0686  les bx, ptr [bp + 6]                    
  0689  les bx, ptr es:[bx + 8]                 
  068D  push word ptr es:[bx + 0x14]            
  0691  push word ptr es:[bx + 0x12]            
  0695  lcall 0, 0xffff                         ; cRect::Width
  069A  add sp, 4                               
  069D  pop dx                                  
  069E  add dx, ax                              
  06A0  les bx, ptr [bp + 6]                    
  06A3  mov word ptr es:[bx + 0x28], dx         
  06A7  mov word ptr es:[bx + 0x24], 0xffff     
  06AD  push 0                                  
  06AF  push 0                                  
  06B1  push 0                                  
  06B3  push 0                                  
  06B5  push word ptr es:[bx + 0x22]            
  06B9  push word ptr es:[bx + 0x20]            
  06BD  lcall 0, 0xffff                         ; cRect::Set
  06C2  add sp, 0xc                             
  06C5  lcall 0, 0xffff                         ; PopErrorFrame
  06CA  jmp 0x701                               
L_06CC:
  06CC  mov ax, word ptr [bp - 0x2c]            
  06CF  or ax, word ptr [bp - 0x2a]             
  06D2  je 0x6e2                                
  06D4  push word ptr [bp - 0x2a]               
  06D7  push word ptr [bp - 0x2c]               
  06DA  lcall 0, 0xffff                         ; operator_delete_far
  06DF  add sp, 4                               
L_06E2:
  06E2  cmp byte ptr [bp - 0x49], 0             
  06E6  je 0x701                                
  06E8  lcall 0, 0xffff                         ; PopErrorFrame
  06ED  push word ptr [0x9860]                  
  06F1  push word ptr [0x985e]                  
  06F5  push word ptr [0x985c]                  
  06F9  lcall 0, 0xffff                         ; rtl_throw_helper
  06FE  add sp, 6                               
L_0701:
  0701  mov ax, word ptr [bp - 0x24]            
  0704  mov word ptr ss:[0x14], ax              
  0708  pop di                                  
  0709  pop si                                  
  070A  lea sp, [bp - 2]                        
  070D  pop ds                                  
  070E  pop bp                                  
  070F  dec bp                                  
  0710  retf                                    

;--- cCloud::Move (seg7:0711) ------------------------------
  0711  mov ax, ss                              
  0713  nop                                     
  0714  inc bp                                  
  0715  push bp                                 
  0716  mov bp, sp                              
  0718  push ds                                 
  0719  mov ds, ax                              
  071B  sub sp, 4                               
  071E  push si                                 
  071F  push di                                 
  0720  les bx, ptr [bp + 6]                    
  0723  push word ptr es:[bx + 0x12]            
  0727  push word ptr es:[bx + 0x10]            
  072B  push word ptr [bp + 0xc]                
  072E  push word ptr [bp + 0xa]                
  0731  les bx, ptr es:[bx + 0xc]               
  0735  push word ptr es:[bx + 6]               
  0739  push word ptr es:[bx + 4]               
  073D  lcall 0, 0xffff                         ; Progress
  0742  add sp, 0xc                             
  0745  mov cx, ax                              
  0747  les bx, ptr [bp + 6]                    
  074A  cmp word ptr es:[bx + 0x24], cx         
  074E  je 0x79c                                
  0750  les bx, ptr [bp + 6]                    
  0753  mov word ptr es:[bx + 0x24], cx         
  0757  push 0                                  
  0759  push 0x3e8                              
  075C  mov ax, word ptr es:[bx + 0x28]         
  0760  cdq                                     
  0761  push ax                                 
  0762  mov ax, cx                              
  0764  push dx                                 
  0765  cdq                                     
  0766  pop cx                                  
  0767  pop bx                                  
  0768  lcall 0, 0xffff                         ; rtl_lmul
  076D  push dx                                 
  076E  push ax                                 
  076F  lcall 0, 0xffff                         ; rtl_ldiv
  0774  les bx, ptr [bp + 6]                    
  0777  add ax, word ptr es:[bx + 0x26]         
  077B  mov word ptr [bp - 4], ax               
  077E  push word ptr es:[bx + 0x1a]            
  0782  push word ptr es:[bx + 0x18]            
  0786  lcall 0, 0xffff                         ; cRect::Left
  078B  add sp, 4                               
  078E  mov dx, word ptr [bp - 4]               
  0791  sub dx, ax                              
  0793  mov word ptr [bp - 6], dx               
  0796  cmp word ptr [bp - 6], 0                
  079A  jne 0x7a1                               
L_079C:
  079C  xor ax, ax                              
  079E  jmp 0x89f                               
L_07A1:
  07A1  les bx, ptr [bp + 6]                    
  07A4  push word ptr es:[bx + 0x2c]            
  07A8  push word ptr es:[bx + 0x2a]            
  07AC  push word ptr es:[bx + 0x22]            
  07B0  push word ptr es:[bx + 0x20]            
  07B4  lcall 0, 0xffff                         ; cRect::Copy
  07B9  add sp, 8                               
  07BC  push 0                                  
  07BE  push word ptr [bp - 6]                  
  07C1  les bx, ptr [bp + 6]                    
  07C4  push word ptr es:[bx + 0x1a]            
  07C8  push word ptr es:[bx + 0x18]            
  07CC  lcall 0, 0xffff                         ; cRect::Offset
  07D1  add sp, 8                               
  07D4  les bx, ptr [bp + 6]                    
  07D7  push word ptr es:[bx + 0x22]            
  07DB  push word ptr es:[bx + 0x20]            
  07DF  les bx, ptr es:[bx + 8]                 
  07E3  push word ptr es:[bx + 0x1c]            
  07E7  push word ptr es:[bx + 0x1a]            
  07EB  lcall 0, 0xffff                         ; cImage::Rect
  07F0  add sp, 4                               
  07F3  push dx                                 
  07F4  push ax                                 
  07F5  les bx, ptr [bp + 6]                    
  07F8  push word ptr es:[bx + 0x1a]            
  07FC  push word ptr es:[bx + 0x18]            
  0800  lcall 0, 0xffff                         ; cRect::Intersect
  0805  add sp, 0xc                             
  0808  or ax, ax                               
  080A  je 0x866                                
  080C  les bx, ptr [bp + 6]                    
  080F  push word ptr es:[bx + 0x1e]            
  0813  push word ptr es:[bx + 0x1c]            
  0817  push word ptr es:[bx + 0x22]            
  081B  push word ptr es:[bx + 0x20]            
  081F  lcall 0, 0xffff                         ; cRect::Copy
  0824  add sp, 8                               
  0827  les bx, ptr [bp + 6]                    
  082A  push word ptr es:[bx + 0x1a]            
  082E  push word ptr es:[bx + 0x18]            
  0832  lcall 0, 0xffff                         ; cRect::Top
  0837  add sp, 4                               
  083A  neg ax                                  
  083C  push ax                                 
  083D  les bx, ptr [bp + 6]                    
  0840  push word ptr es:[bx + 0x1a]            
  0844  push word ptr es:[bx + 0x18]            
  0848  lcall 0, 0xffff                         ; cRect::Left
  084D  add sp, 4                               
  0850  neg ax                                  
  0852  push ax                                 
  0853  les bx, ptr [bp + 6]                    
  0856  push word ptr es:[bx + 0x1e]            
  085A  push word ptr es:[bx + 0x1c]            
  085E  lcall 0, 0xffff                         ; cRect::Offset
  0863  add sp, 8                               
L_0866:
  0866  les bx, ptr [bp + 6]                    
  0869  push word ptr es:[bx + 0x2c]            
  086D  push word ptr es:[bx + 0x2a]            
  0871  push word ptr es:[bx + 0x22]            
  0875  push word ptr es:[bx + 0x20]            
  0879  push word ptr es:[bx + 0x2c]            
  087D  push word ptr es:[bx + 0x2a]            
  0881  lcall 0, 0xffff                         ; cRect::Union
  0886  add sp, 0xc                             
  0889  les bx, ptr [bp + 6]                    
  088C  push word ptr es:[bx + 0xa]             
  0890  push word ptr es:[bx + 8]               
  0894  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0899  add sp, 4                               
  089C  mov ax, 1                               
L_089F:
  089F  pop di                                  
  08A0  pop si                                  
  08A1  pop cx                                  
  08A2  pop cx                                  
  08A3  pop ds                                  
  08A4  pop bp                                  
  08A5  dec bp                                  
  08A6  retf                                    

;--- cCloud::Draw (seg7:08A7) ------------------------------
  08A7  mov ax, ss                              
  08A9  nop                                     
  08AA  inc bp                                  
  08AB  push bp                                 
  08AC  mov bp, sp                              
  08AE  push ds                                 
  08AF  mov ds, ax                              
  08B1  push si                                 
  08B2  push di                                 
  08B3  push 0                                  
  08B5  les bx, ptr [bp + 6]                    
  08B8  push word ptr es:[bx + 0x22]            
  08BC  push word ptr es:[bx + 0x20]            
  08C0  push word ptr es:[bx + 0x1e]            
  08C4  push word ptr es:[bx + 0x1c]            
  08C8  les bx, ptr es:[bx + 8]                 
  08CC  push word ptr es:[bx + 0x4a]            
  08D0  push word ptr es:[bx + 0x48]            
  08D4  les bx, ptr [bp + 6]                    
  08D7  push word ptr es:[bx + 0x30]            
  08DB  push word ptr es:[bx + 0x2e]            
  08DF  lcall 0, 0xffff                         ; BlitClipped
  08E4  add sp, 0x12                            
  08E7  les bx, ptr [bp + 6]                    
  08EA  push word ptr es:[bx + 0x22]            
  08EE  push word ptr es:[bx + 0x20]            
  08F2  push word ptr es:[bx + 0x22]            
  08F6  push word ptr es:[bx + 0x20]            
  08FA  les bx, ptr es:[bx + 8]                 
  08FE  push word ptr es:[bx + 0x4a]            
  0902  push word ptr es:[bx + 0x48]            
  0906  push word ptr es:[bx + 0x46]            
  090A  push word ptr es:[bx + 0x44]            
  090E  lcall 0, 0xffff                         ; BlitBackdrop
  0913  add sp, 0x10                            
  0916  les bx, ptr [bp + 6]                    
  0919  push word ptr es:[bx + 0x22]            
  091D  push word ptr es:[bx + 0x20]            
  0921  push word ptr es:[bx + 0x22]            
  0925  push word ptr es:[bx + 0x20]            
  0929  push word ptr es:[bx + 0x1e]            
  092D  push word ptr es:[bx + 0x1c]            
  0931  les bx, ptr es:[bx + 8]                 
  0935  push word ptr es:[bx + 0x4a]            
  0939  push word ptr es:[bx + 0x48]            
  093D  push word ptr es:[bx + 0x18]            
  0941  push word ptr es:[bx + 0x16]            
  0945  les bx, ptr [bp + 6]                    
  0948  push word ptr es:[bx + 0x16]            
  094C  push word ptr es:[bx + 0x14]            
  0950  lcall 0, 0xffff                         ; BlitMasked
  0955  add sp, 0x18                            
  0958  pop di                                  
  0959  pop si                                  
  095A  pop ds                                  
  095B  pop bp                                  
  095C  dec bp                                  
  095D  retf                                    

;--- cCloud::Tick (seg7:095E) ------------------------------
  095E  mov ax, ss                              
  0960  nop                                     
  0961  inc bp                                  
  0962  push bp                                 
  0963  mov bp, sp                              
  0965  push ds                                 
  0966  mov ds, ax                              
  0968  push si                                 
  0969  push di                                 
  096A  les bx, ptr [bp + 6]                    
  096D  mov dx, word ptr es:[bx + 0x12]         
  0971  mov ax, word ptr es:[bx + 0x10]         
  0975  cmp dx, word ptr [bp + 0xc]             
  0978  jg 0x985                                
  097A  jl 0x981                                
  097C  cmp ax, word ptr [bp + 0xa]             
  097F  jae 0x985                               
L_0981:
  0981  xor ax, ax                              
  0983  jmp 0x99b                               
L_0985:
  0985  push word ptr [bp + 0xc]                
  0988  push word ptr [bp + 0xa]                
  098B  push word ptr [bp + 8]                  
  098E  push word ptr [bp + 6]                  
  0991  push cs                                 
  0992  call 0x711                              
  0995  add sp, 8                               
  0998  mov ax, 1                               
L_099B:
  099B  pop di                                  
  099C  pop si                                  
  099D  pop ds                                  
  099E  pop bp                                  
  099F  dec bp                                  
  09A0  retf                                    

;--- sub_7_09A1 (seg7:09A1) ------------------------------
  09A1  add al, 0                               
  09A3  nop                                     
  09A4  and byte ptr [bp + si], cl              
  09A6  add bh, bh                              ; seg7:09B4
  09A8  inc word ptr [bx + si]                  
  09AA  add byte ptr [bp + di + 0x50], ah       ; "nd C++ - Copyright 1994 Borland Intl."
  09AD  outsw dx, word ptr [si]                 
  09AE  imul bp, word ptr [bp + 0x74], 0x2a20   
  09B3  add byte ptr [bx + si], cl              
  09B5  add byte ptr [bp + di], al              
  09B7  add byte ptr [0x200], ah                
  09BB  add byte ptr [bx], dh                   
  09BE  add byte ptr cs:[bp + si], bh           
  09C1  add byte ptr [bx + si], al              
  09C3  add byte ptr [bx + si], al              
  09C5  add byte ptr [bx + si], al              
  09C7  add byte ptr [bx + si], al              
  09C9  add byte ptr [bx + si], al              
  09CB  add byte ptr [bx + si], al              
  09CD  add byte ptr [bp + si], al              
  09CF  add byte ptr [bp + si], al              
  09D1  add bh, bh                              ; cPoint::vf2
  09D3  inc word ptr [bx + si]                  
  09D5  add byte ptr [di], al                   
  09D7  add byte ptr [0x6300], bh               
  09DB  push ax                                 
  09DC  outsw dx, word ptr [si]                 
  09DD  imul bp, word ptr [bp + 0x74], 0        
  09E2  db 0xff                                 
  09E3  inc word ptr [bx + si]                  
  09E5  add byte ptr [bx + si], al              
  09E7  add byte ptr [bp + di], al              
  09E9  add byte ptr [bx + si], al              
  09EB  add byte ptr [bx + si], al              
  09ED  add byte ptr [bx + si], al              
  09EF  add byte ptr [bx + si], al              
  09F1  add byte ptr [bx + si], al              
  09F3  add byte ptr [bx + si], al              
  09F5  add byte ptr [si - 0x6f30], cl          
  09F9  inc bp                                  
  09FA  push bp                                 
  09FB  mov bp, sp                              
  09FD  push ds                                 
  09FE  mov ds, ax                              
  0A00  push si                                 
  0A01  push di                                 
  0A02  mov ax, word ptr [bp + 6]               
  0A05  or ax, word ptr [bp + 8]                
  0A08  je 0xa3e                                
  0A0A  sub word ptr ss:[0x10], 1               
  0A10  sbb word ptr ss:[0x12], 0               
  0A16  push 0                                  
  0A18  push word ptr [bp + 8]                  
  0A1B  push word ptr [bp + 6]                  
  0A1E  lcall 0, 0xffff                         ; cObject::~cObject
  0A23  add sp, 6                               
  0A26  test byte ptr [bp + 0xa], 1             
  0A2A  je 0xa3c                                
  0A2C  push word ptr [bp + 8]                  
  0A2F  push word ptr [bp + 6]                  
  0A32  lcall 0, 0xffff                         ; operator_delete
  0A37  add sp, 4                               
  0A3A  jmp 0xa40                               
L_0A3C:
  0A3C  jmp 0xa40                               
L_0A3E:
  0A3E  xor ax, ax                              
L_0A40:
  0A40  pop di                                  
  0A41  pop si                                  
  0A42  pop ds                                  
  0A43  pop bp                                  
  0A44  dec bp                                  
  0A45  retf                                    

;--- sub_7_0A46 (seg7:0A46) ------------------------------
  0A46  xor al, byte ptr [bx + si]              
  0A48  add ax, word ptr [bx + si]              
  0A4A  add byte ptr es:[bp + si], al           
  0A4D  add byte ptr [bx], dh                   
  0A50  add byte ptr cs:[bp + si], bh           
  0A53  add byte ptr [bx + si], al              
  0A55  add byte ptr [bx + si], al              
  0A57  add byte ptr [bx + si], al              
  0A59  add byte ptr [bx + si], al              
  0A5B  add byte ptr [bx + si], al              
  0A5D  add byte ptr [bx + si], al              
  0A5F  add byte ptr [bp + di], al              
  0A61  add byte ptr [bp + di], al              
  0A63  add bh, bh                              ; cCloud::~cCloud
  0A65  inc word ptr [bx + si]                  
  0A67  add byte ptr [di], al                   
  0A69  add byte ptr [0x6300], bh               
  0A6D  inc bx                                  
  0A6E  insb byte ptr es:[di], dx               
  0A6F  outsw dx, word ptr [si]                 
  0A70  jne 0xad6                               
  0A72  add byte ptr [bx + si], al              
  0A74  db 0xff                                 
  0A75  inc word ptr [bx + si]                  
  0A77  add byte ptr [bx + si], al              
  0A79  add byte ptr [bp + di], al              
  0A7B  add byte ptr [bx + si], al              
  0A7D  add byte ptr [bx + si], al              
  0A7F  add byte ptr [bx + si], al              
  0A81  add byte ptr [bx + si], al              
  0A83  add byte ptr [bx + si], al              
  0A85  add byte ptr [bx + si], al              
  0A87  add bh, bh                              ; seg7:09A1
  0A89  inc word ptr [bx + si]                  
  0A8B  add byte ptr [bx - 0x5e0], al           
  0A8F  inc word ptr [bx + si]                  
  0A91  add byte ptr [bx + si], al              
  0A93  add byte ptr [bx + si], al              
  0A95  add byte ptr [bx + si], al              
  0A97  add byte ptr [bx + si], al              
  0A99  add ah, bl                              
  0A9B  inc word ptr [bx + si]                  
  0A9D  add byte ptr [di], al                   
  0A9F  add byte ptr [bx + si], al              
  0AA1  add bh, bh                              
  0AA3  inc word ptr [0x500]                    
  0AA7  add byte ptr [bx + si], al              
  0AA9  add bh, bh                              ; seg7:0A88
  0AAB  dec word ptr [si - 0x6f30]              
  0AAF  inc bp                                  
  0AB0  push bp                                 
  0AB1  mov bp, sp                              
  0AB3  push ds                                 
  0AB4  mov ds, ax                              
  0AB6  sub sp, 0x44                            
  0AB9  push si                                 
  0ABA  push di                                 
  0ABB  mov ax, 0xffff                          ; SEG seg7:0A88
  0ABE  mov bx, 0xffff                          ; seg7:0A96
  0AC1  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0AC6  mov word ptr [bp - 0x26], 0             
  0ACB  mov word ptr [bp - 0x28], 0             
  0AD0  push ss                                 
  0AD1  lea ax, [bp - 0x46]                     
  0AD4  push ax                                 
  0AD5  lcall 0, 0xffff                         ; PushErrorFrame
  0ADA  add sp, 4                               
  0ADD  push ss                                 
  0ADE  lea ax, [bp - 0x44]                     
  0AE1  push ax                                 
  0AE2  lcall 0, 0xffff                         ; rtl_setjmp
  0AE7  or ax, ax                               
  0AE9  je 0xaee                                
  0AEB  jmp 0xca3                               
L_0AEE:
  0AEE  les bx, ptr [bp + 6]                    
  0AF1  push word ptr es:[bx + 0x16]            
  0AF5  push word ptr es:[bx + 0x14]            
  0AF9  push word ptr es:[bx + 0x24]            
  0AFD  push word ptr es:[bx + 6]               
  0B01  push word ptr es:[bx + 4]               
  0B05  lcall 0, 0xffff                         ; cArtFile::LoadImage
  0B0A  add sp, 0xa                             
  0B0D  les bx, ptr [bp + 6]                    
  0B10  push word ptr es:[bx + 0x16]            
  0B14  push word ptr es:[bx + 0x14]            
  0B18  lcall 0, 0xffff                         ; BuildMask
  0B1D  add sp, 4                               
  0B20  les bx, ptr [bp + 6]                    
  0B23  mov word ptr es:[bx + 0x2a], dx         
  0B27  mov word ptr es:[bx + 0x28], ax         
  0B2B  push 8                                  
  0B2D  lcall 0, 0xffff                         ; operator_new
  0B32  pop cx                                  
  0B33  mov word ptr [bp - 4], dx               
  0B36  mov word ptr [bp - 6], ax               
  0B39  or ax, dx                               
  0B3B  je 0xb7a                                
  0B3D  mov word ptr [bp - 0x18], 0xe           
  0B42  les bx, ptr [bp - 6]                    
  0B45  mov word ptr es:[bx + 2], 0x82c9        
  0B4B  add word ptr ss:[0x10], 1               
  0B51  adc word ptr ss:[0x12], 0               
  0B57  mov word ptr es:[bx + 2], 0x85ee        
  0B5D  add word ptr ss:[0x10], 1               
  0B63  adc word ptr ss:[0x12], 0               
  0B69  sub word ptr ss:[0x10], 2               
  0B6F  sbb word ptr ss:[0x12], 0               
  0B75  mov word ptr [bp - 0x18], 6             
L_0B7A:
  0B7A  mov dx, word ptr [bp - 4]               
  0B7D  mov ax, word ptr [bp - 6]               
  0B80  push dx                                 
  0B81  push ax                                 
  0B82  lcall 0, 0xffff                         ; ConstructObject
  0B87  add sp, 4                               
  0B8A  mov word ptr [bp - 0x26], dx            
  0B8D  mov word ptr [bp - 0x28], ax            
  0B90  push dx                                 
  0B91  push ax                                 
  0B92  les bx, ptr [bp + 6]                    
  0B95  push word ptr es:[bx + 0x2c]            
  0B99  push word ptr es:[bx + 6]               
  0B9D  push word ptr es:[bx + 4]               
  0BA1  lcall 0, 0xffff                         ; cArtFile::LoadPoint
  0BA6  add sp, 0xa                             
  0BA9  les bx, ptr [bp + 6]                    
  0BAC  push word ptr es:[bx + 0x22]            
  0BB0  push word ptr es:[bx + 0x20]            
  0BB4  push word ptr es:[bx + 0x16]            
  0BB8  push word ptr es:[bx + 0x14]            
  0BBC  lcall 0, 0xffff                         ; cImage::Rect
  0BC1  add sp, 4                               
  0BC4  push dx                                 
  0BC5  push ax                                 
  0BC6  lcall 0, 0xffff                         ; cRect::Copy
  0BCB  add sp, 8                               
  0BCE  push word ptr [bp - 0x26]               
  0BD1  push word ptr [bp - 0x28]               
  0BD4  lcall 0, 0xffff                         ; cPoint::Y
  0BD9  add sp, 4                               
  0BDC  push ax                                 
  0BDD  push word ptr [bp - 0x26]               
  0BE0  push word ptr [bp - 0x28]               
  0BE3  lcall 0, 0xffff                         ; cPoint::X
  0BE8  add sp, 4                               
  0BEB  push ax                                 
  0BEC  les bx, ptr [bp + 6]                    
  0BEF  push word ptr es:[bx + 0x22]            
  0BF3  push word ptr es:[bx + 0x20]            
  0BF7  lcall 0, 0xffff                         ; cRect::Offset
  0BFC  add sp, 8                               
  0BFF  les bx, ptr [bp + 6]                    
  0C02  push word ptr es:[bx + 0x22]            
  0C06  push word ptr es:[bx + 0x20]            
  0C0A  les bx, ptr es:[bx + 8]                 
  0C0E  push word ptr es:[bx + 0x18]            
  0C12  push word ptr es:[bx + 0x16]            
  0C16  lcall 0, 0xffff                         ; cImage::Rect
  0C1B  add sp, 4                               
  0C1E  push dx                                 
  0C1F  push ax                                 
  0C20  les bx, ptr [bp + 6]                    
  0C23  push word ptr es:[bx + 0x22]            
  0C27  push word ptr es:[bx + 0x20]            
  0C2B  lcall 0, 0xffff                         ; cRect::Intersect
  0C30  add sp, 0xc                             
  0C33  les bx, ptr [bp + 6]                    
  0C36  push word ptr es:[bx + 0x26]            
  0C3A  les bx, ptr es:[bx + 8]                 
  0C3E  push word ptr es:[bx + 0xa]             
  0C42  push word ptr es:[bx + 8]               
  0C46  lcall 0, 0xffff                         ; cColorCycleList::FindBandByEndpoint
  0C4B  add sp, 6                               
  0C4E  les bx, ptr [bp + 6]                    
  0C51  mov word ptr es:[bx + 0x1e], dx         
  0C55  mov word ptr es:[bx + 0x1c], ax         
  0C59  mov ax, word ptr es:[bx + 0x1c]         
  0C5D  or ax, word ptr es:[bx + 0x1e]          
  0C61  je 0xc77                                
  0C63  push word ptr [bp + 8]                  
  0C66  push bx                                 
  0C67  push word ptr es:[bx + 0x1e]            
  0C6B  push word ptr es:[bx + 0x1c]            
  0C6F  lcall 0, 0xffff                         ; cColorCycleInfo::AddListener
  0C74  add sp, 8                               
L_0C77:
  0C77  les bx, ptr [bp + 6]                    
  0C7A  mov word ptr es:[bx + 0x1a], 1          
  0C80  mov word ptr es:[bx + 0x18], 0          
  0C86  mov ax, word ptr [bp - 0x28]            
  0C89  or ax, word ptr [bp - 0x26]             
  0C8C  je 0xc9c                                
  0C8E  push word ptr [bp - 0x26]               
  0C91  push word ptr [bp - 0x28]               
  0C94  lcall 0, 0xffff                         ; operator_delete_far
  0C99  add sp, 4                               
L_0C9C:
  0C9C  lcall 0, 0xffff                         ; PopErrorFrame
  0CA1  jmp 0xd04                               
L_0CA3:
  0CA3  mov ax, word ptr [bp - 0x28]            
  0CA6  or ax, word ptr [bp - 0x26]             
  0CA9  je 0xcb9                                
  0CAB  push word ptr [bp - 0x26]               
  0CAE  push word ptr [bp - 0x28]               
  0CB1  lcall 0, 0xffff                         ; operator_delete_far
  0CB6  add sp, 4                               
L_0CB9:
  0CB9  les bx, ptr [bp + 6]                    
  0CBC  mov ax, word ptr es:[bx + 0x28]         
  0CC0  or ax, word ptr es:[bx + 0x2a]          
  0CC4  je 0xce5                                
  0CC6  push word ptr es:[bx + 0x2a]            
  0CCA  push word ptr es:[bx + 0x28]            
  0CCE  lcall 0, 0xffff                         ; operator_delete_far
  0CD3  add sp, 4                               
  0CD6  les bx, ptr [bp + 6]                    
  0CD9  mov word ptr es:[bx + 0x2a], 0          
  0CDF  mov word ptr es:[bx + 0x28], 0          
L_0CE5:
  0CE5  cmp byte ptr [bp - 0x45], 0             
  0CE9  je 0xd04                                
  0CEB  lcall 0, 0xffff                         ; PopErrorFrame
  0CF0  push word ptr [0x9860]                  
  0CF4  push word ptr [0x985e]                  
  0CF8  push word ptr [0x985c]                  
  0CFC  lcall 0, 0xffff                         ; rtl_throw_helper
  0D01  add sp, 6                               
L_0D04:
  0D04  mov ax, word ptr [bp - 0x24]            
  0D07  mov word ptr ss:[0x14], ax              
  0D0B  pop di                                  
  0D0C  pop si                                  
  0D0D  lea sp, [bp - 2]                        
  0D10  pop ds                                  
  0D11  pop bp                                  
  0D12  dec bp                                  
  0D13  retf                                    

;--- cCycNM::Draw (seg7:0D14) ------------------------------
  0D14  mov ax, ss                              
  0D16  nop                                     
  0D17  inc bp                                  
  0D18  push bp                                 
  0D19  mov bp, sp                              
  0D1B  push ds                                 
  0D1C  mov ds, ax                              
  0D1E  push si                                 
  0D1F  push di                                 
  0D20  les bx, ptr [bp + 6]                    
  0D23  cmp word ptr es:[bx + 0x18], 1          
  0D28  je 0xd31                                
  0D2A  cmp word ptr es:[bx + 0x18], 2          
  0D2F  jne 0xd70                               
L_0D31:
  0D31  les bx, ptr [bp + 6]                    
  0D34  push word ptr es:[bx + 0x22]            
  0D38  push word ptr es:[bx + 0x20]            
  0D3C  push word ptr es:[bx + 0x16]            
  0D40  push word ptr es:[bx + 0x14]            
  0D44  lcall 0, 0xffff                         ; cImage::Rect
  0D49  add sp, 4                               
  0D4C  push dx                                 
  0D4D  push ax                                 
  0D4E  les bx, ptr [bp + 6]                    
  0D51  les bx, ptr es:[bx + 8]                 
  0D55  push word ptr es:[bx + 0x18]            
  0D59  push word ptr es:[bx + 0x16]            
  0D5D  les bx, ptr [bp + 6]                    
  0D60  push word ptr es:[bx + 0x16]            
  0D64  push word ptr es:[bx + 0x14]            
  0D68  lcall 0, 0xffff                         ; DrawMasked
  0D6D  add sp, 0x10                            
L_0D70:
  0D70  pop di                                  
  0D71  pop si                                  
  0D72  pop ds                                  
  0D73  pop bp                                  
  0D74  dec bp                                  
  0D75  retf                                    

;--- cCycOver::Init (seg7:0D76) ------------------------------
  0D76  mov ax, ss                              
  0D78  nop                                     
  0D79  inc bp                                  
  0D7A  push bp                                 
  0D7B  mov bp, sp                              
  0D7D  push ds                                 
  0D7E  mov ds, ax                              
  0D80  push si                                 
  0D81  push di                                 
  0D82  push word ptr [bp + 8]                  
  0D85  push word ptr [bp + 6]                  
  0D88  lcall 0, 0xffff                         ; cGraphic::vf0
  0D8D  add sp, 4                               
  0D90  les bx, ptr [bp + 6]                    
  0D93  mov word ptr es:[bx + 0x16], 0          
  0D99  mov word ptr es:[bx + 0x14], 0          
  0D9F  mov word ptr es:[bx + 0x22], 0          
  0DA5  mov word ptr es:[bx + 0x20], 0          
  0DAB  mov word ptr es:[bx + 0x2a], 0          
  0DB1  mov word ptr es:[bx + 0x28], 0          
  0DB7  pop di                                  
  0DB8  pop si                                  
  0DB9  pop ds                                  
  0DBA  pop bp                                  
  0DBB  dec bp                                  
  0DBC  retf                                    

;--- sub_7_0DBD (seg7:0DBD) ------------------------------
  0DBD  db 0xff                                 
  0DBE  inc word ptr [bx + si]                  
  0DC0  add byte ptr [bx - 0x5e0], al           
  0DC4  inc word ptr [bx + si]                  
  0DC6  add byte ptr [bx + si], al              
  0DC8  add byte ptr [bx + si], al              
  0DCA  add bh, bh                              ; seg3:13C9
  0DCC  inc word ptr [bx + si]                  
  0DCE  add byte ptr [bx - 0x9e0], al           
  0DD2  inc word ptr [bx + si]                  
  0DD4  add byte ptr [bx + si], al              
  0DD6  add byte ptr [bx + si], al              
  0DD8  add byte ptr [bx + si], al              
  0DDA  add byte ptr [bx + si], al              
  0DDC  add al, bl                              
  0DDE  inc word ptr [bx + si]                  
  0DE0  add byte ptr [di], al                   
  0DE2  add byte ptr [bx + si], al              
  0DE4  add bh, bh                              
  0DE6  inc word ptr [0x500]                    
  0DEA  add byte ptr [bx + si], al              
  0DEC  add bh, bh                              ; seg7:0DBD
  0DEE  inc word ptr [bx + si]                  
  0DF0  add byte ptr [di], al                   
  0DF2  add byte ptr [bx + si], al              
  0DF4  add bh, bh                              
  0DF6  call word ptr [0x500]                   
  0DFA  add byte ptr [bx + si], al              
  0DFC  add bh, bh                              ; seg7:0DCB
  0DFE  dec word ptr [si - 0x6f30]              
  0E02  inc bp                                  
  0E03  push bp                                 
  0E04  mov bp, sp                              
  0E06  push ds                                 
  0E07  mov ds, ax                              
  0E09  sub sp, 0x26                            
  0E0C  push si                                 
  0E0D  push di                                 
  0E0E  mov ax, 0xffff                          ; SEG cCycOver::Init
  0E11  mov bx, 0xffff                          ; seg7:0DD9
  0E14  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0E19  push word ptr [bp + 8]                  
  0E1C  push word ptr [bp + 6]                  
  0E1F  lcall 0, 0xffff                         ; cObject::vf1_nop
  0E24  add sp, 4                               
  0E27  push 0x15                               
  0E29  lcall 0, 0xffff                         ; operator_new
  0E2E  pop cx                                  
  0E2F  mov word ptr [bp - 4], dx               
  0E32  mov word ptr [bp - 6], ax               
  0E35  or ax, dx                               
  0E37  je 0xe76                                
  0E39  mov word ptr [bp - 0x1c], 0xe           
  0E3E  les bx, ptr [bp - 6]                    
  0E41  mov word ptr es:[bx + 2], 0x82c9        
  0E47  add word ptr ss:[0x10], 1               
  0E4D  adc word ptr ss:[0x12], 0               
  0E53  mov word ptr es:[bx + 2], 0x82f4        
  0E59  add word ptr ss:[0x10], 1               
  0E5F  adc word ptr ss:[0x12], 0               
  0E65  sub word ptr ss:[0x10], 2               
  0E6B  sbb word ptr ss:[0x12], 0               
  0E71  mov word ptr [bp - 0x1c], 6             
L_0E76:
  0E76  mov dx, word ptr [bp - 4]               
  0E79  mov ax, word ptr [bp - 6]               
  0E7C  push dx                                 
  0E7D  push ax                                 
  0E7E  lcall 0, 0xffff                         ; ConstructObject
  0E83  add sp, 4                               
  0E86  les bx, ptr [bp + 6]                    
  0E89  mov word ptr es:[bx + 0x16], dx         
  0E8D  mov word ptr es:[bx + 0x14], ax         
  0E91  push 0xc                                
  0E93  lcall 0, 0xffff                         ; operator_new
  0E98  pop cx                                  
  0E99  mov word ptr [bp - 8], dx               
  0E9C  mov word ptr [bp - 0xa], ax             
  0E9F  or ax, dx                               
  0EA1  je 0xee0                                
  0EA3  mov word ptr [bp - 0x1c], 0x1e          
  0EA8  les bx, ptr [bp - 0xa]                  
  0EAB  mov word ptr es:[bx + 2], 0x82c9        
  0EB1  add word ptr ss:[0x10], 1               
  0EB7  adc word ptr ss:[0x12], 0               
  0EBD  mov word ptr es:[bx + 2], 0x8308        
  0EC3  add word ptr ss:[0x10], 1               
  0EC9  adc word ptr ss:[0x12], 0               
  0ECF  sub word ptr ss:[0x10], 2               
  0ED5  sbb word ptr ss:[0x12], 0               
  0EDB  mov word ptr [bp - 0x1c], 0x16          
L_0EE0:
  0EE0  mov dx, word ptr [bp - 8]               
  0EE3  mov ax, word ptr [bp - 0xa]             
  0EE6  push dx                                 
  0EE7  push ax                                 
  0EE8  lcall 0, 0xffff                         ; ConstructObject
  0EED  add sp, 4                               
  0EF0  les bx, ptr [bp + 6]                    
  0EF3  mov word ptr es:[bx + 0x22], dx         
  0EF7  mov word ptr es:[bx + 0x20], ax         
  0EFB  mov ax, word ptr [bp - 0x28]            
  0EFE  mov word ptr ss:[0x14], ax              
  0F02  pop di                                  
  0F03  pop si                                  
  0F04  lea sp, [bp - 2]                        
  0F07  pop ds                                  
  0F08  pop bp                                  
  0F09  dec bp                                  
  0F0A  retf                                    

;--- cCycOver::~cCycOver (seg7:0F0B) ------------------------------
  0F0B  mov ax, ss                              
  0F0D  nop                                     
  0F0E  inc bp                                  
  0F0F  push bp                                 
  0F10  mov bp, sp                              
  0F12  push ds                                 
  0F13  mov ds, ax                              
  0F15  push si                                 
  0F16  push di                                 
  0F17  sub word ptr ss:[0x10], 1               
  0F1D  sbb word ptr ss:[0x12], 0               
  0F23  mov ax, word ptr [bp + 6]               
  0F26  or ax, word ptr [bp + 8]                
  0F29  jne 0xf2e                               
  0F2B  jmp 0xffd                               
L_0F2E:
  0F2E  les bx, ptr [bp + 6]                    
  0F31  mov word ptr es:[bx + 2], 0x8616        
  0F37  mov ax, word ptr es:[bx + 0x1c]         
  0F3B  or ax, word ptr es:[bx + 0x1e]          
  0F3F  je 0xf55                                
  0F41  push word ptr [bp + 8]                  
  0F44  push bx                                 
  0F45  push word ptr es:[bx + 0x1e]            
  0F49  push word ptr es:[bx + 0x1c]            
  0F4D  lcall 0, 0xffff                         ; cColorCycleInfo::RemoveListener
  0F52  add sp, 8                               
L_0F55:
  0F55  les bx, ptr [bp + 6]                    
  0F58  mov ax, word ptr es:[bx + 0x14]         
  0F5C  or ax, word ptr es:[bx + 0x16]          
  0F60  je 0xf81                                
  0F62  push word ptr es:[bx + 0x16]            
  0F66  push word ptr es:[bx + 0x14]            
  0F6A  lcall 0, 0xffff                         ; operator_delete_far
  0F6F  add sp, 4                               
  0F72  les bx, ptr [bp + 6]                    
  0F75  mov word ptr es:[bx + 0x16], 0          
  0F7B  mov word ptr es:[bx + 0x14], 0          
L_0F81:
  0F81  les bx, ptr [bp + 6]                    
  0F84  mov ax, word ptr es:[bx + 0x20]         
  0F88  or ax, word ptr es:[bx + 0x22]          
  0F8C  je 0xfad                                
  0F8E  push word ptr es:[bx + 0x22]            
  0F92  push word ptr es:[bx + 0x20]            
  0F96  lcall 0, 0xffff                         ; operator_delete_far
  0F9B  add sp, 4                               
  0F9E  les bx, ptr [bp + 6]                    
  0FA1  mov word ptr es:[bx + 0x22], 0          
  0FA7  mov word ptr es:[bx + 0x20], 0          
L_0FAD:
  0FAD  les bx, ptr [bp + 6]                    
  0FB0  mov ax, word ptr es:[bx + 0x28]         
  0FB4  or ax, word ptr es:[bx + 0x2a]          
  0FB8  je 0xfd9                                
  0FBA  push word ptr es:[bx + 0x2a]            
  0FBE  push word ptr es:[bx + 0x28]            
  0FC2  lcall 0, 0xffff                         ; operator_delete_far
  0FC7  add sp, 4                               
  0FCA  les bx, ptr [bp + 6]                    
  0FCD  mov word ptr es:[bx + 0x2a], 0          
  0FD3  mov word ptr es:[bx + 0x28], 0          
L_0FD9:
  0FD9  push 0                                  
  0FDB  push word ptr [bp + 8]                  
  0FDE  push word ptr [bp + 6]                  
  0FE1  lcall 0, 0xffff                         ; cGraphic::vf2
  0FE6  add sp, 6                               
  0FE9  test byte ptr [bp + 0xa], 1             
  0FED  je 0xffd                                
  0FEF  push word ptr [bp + 8]                  
  0FF2  push word ptr [bp + 6]                  
  0FF5  lcall 0, 0xffff                         ; operator_delete
  0FFA  add sp, 4                               
L_0FFD:
  0FFD  pop di                                  
  0FFE  pop si                                  
  0FFF  pop ds                                  
  1000  pop bp                                  
  1001  dec bp                                  
  1002  retf                                    

;--- cCycOver::Load (seg7:1003) ------------------------------
  1003  mov ax, ss                              
  1005  nop                                     
  1006  inc bp                                  
  1007  push bp                                 
  1008  mov bp, sp                              
  100A  push ds                                 
  100B  mov ds, ax                              
  100D  push si                                 
  100E  push di                                 
  100F  les bx, ptr [bp + 6]                    
  1012  mov ax, word ptr [bp + 0xa]             
  1015  mov word ptr es:[bx + 0x24], ax         
  1019  mov ax, word ptr [bp + 0xc]             
  101C  mov word ptr es:[bx + 0x2c], ax         
  1020  mov ax, word ptr [bp + 0xe]             
  1023  mov word ptr es:[bx + 0x26], ax         
  1027  push word ptr [bp + 8]                  
  102A  push bx                                 
  102B  mov bx, word ptr es:[bx + 2]            
  102F  lcall [bx + 0x10]                       
  1032  add sp, 4                               
  1035  pop di                                  
  1036  pop si                                  
  1037  pop ds                                  
  1038  pop bp                                  
  1039  dec bp                                  
  103A  retf                                    

;--- sub_7_103B (seg7:103B) ------------------------------
  103B  db 0xff                                 
  103C  inc word ptr [bx + si]                  
  103E  add byte ptr [bx - 0x5e0], al           
  1042  inc word ptr [bx + si]                  
  1044  add byte ptr [bx + si], al              
  1046  add byte ptr [bx + si], al              
  1048  add byte ptr [bx + si], al              
  104A  add byte ptr [bx + si], al              
  104C  add ah, bl                              
  104E  inc word ptr [bx + si]                  
  1050  add byte ptr [di], al                   
  1052  add byte ptr [bx + si], al              
  1054  add bh, bh                              
  1056  inc word ptr [0x500]                    
  105A  add byte ptr [bx + si], al              
  105C  add bh, bh                              ; seg7:103B
  105E  dec word ptr [si - 0x6f30]              
  1062  inc bp                                  
  1063  push bp                                 
  1064  mov bp, sp                              
  1066  push ds                                 
  1067  mov ds, ax                              
  1069  sub sp, 0x44                            
  106C  push si                                 
  106D  push di                                 
  106E  mov ax, 0xffff                          ; SEG cCycOver::Init
  1071  mov bx, 0xffff                          ; seg7:1049
  1074  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1079  mov word ptr [bp - 0x26], 0             
  107E  mov word ptr [bp - 0x28], 0             
  1083  push ss                                 
  1084  lea ax, [bp - 0x46]                     
  1087  push ax                                 
  1088  lcall 0, 0xffff                         ; PushErrorFrame
  108D  add sp, 4                               
  1090  push ss                                 
  1091  lea ax, [bp - 0x44]                     
  1094  push ax                                 
  1095  lcall 0, 0xffff                         ; rtl_setjmp
  109A  or ax, ax                               
  109C  je 0x10a1                               
  109E  jmp 0x123e                              
L_10A1:
  10A1  les bx, ptr [bp + 6]                    
  10A4  push word ptr es:[bx + 0x16]            
  10A8  push word ptr es:[bx + 0x14]            
  10AC  push word ptr es:[bx + 0x24]            
  10B0  push word ptr es:[bx + 6]               
  10B4  push word ptr es:[bx + 4]               
  10B8  lcall 0, 0xffff                         ; cArtFile::LoadImage
  10BD  add sp, 0xa                             
  10C0  les bx, ptr [bp + 6]                    
  10C3  push word ptr es:[bx + 0x16]            
  10C7  push word ptr es:[bx + 0x14]            
  10CB  lcall 0, 0xffff                         ; BuildMask
  10D0  add sp, 4                               
  10D3  les bx, ptr [bp + 6]                    
  10D6  mov word ptr es:[bx + 0x2a], dx         
  10DA  mov word ptr es:[bx + 0x28], ax         
  10DE  push 8                                  
  10E0  lcall 0, 0xffff                         ; operator_new
  10E5  pop cx                                  
  10E6  mov word ptr [bp - 4], dx               
  10E9  mov word ptr [bp - 6], ax               
  10EC  or ax, dx                               
  10EE  je 0x112d                               
  10F0  mov word ptr [bp - 0x18], 0xe           
  10F5  les bx, ptr [bp - 6]                    
  10F8  mov word ptr es:[bx + 2], 0x82c9        
  10FE  add word ptr ss:[0x10], 1               
  1104  adc word ptr ss:[0x12], 0               
  110A  mov word ptr es:[bx + 2], 0x85ee        
  1110  add word ptr ss:[0x10], 1               
  1116  adc word ptr ss:[0x12], 0               
  111C  sub word ptr ss:[0x10], 2               
  1122  sbb word ptr ss:[0x12], 0               
  1128  mov word ptr [bp - 0x18], 6             
L_112D:
  112D  mov dx, word ptr [bp - 4]               
  1130  mov ax, word ptr [bp - 6]               
  1133  push dx                                 
  1134  push ax                                 
  1135  lcall 0, 0xffff                         ; ConstructObject
  113A  add sp, 4                               
  113D  mov word ptr [bp - 0x26], dx            
  1140  mov word ptr [bp - 0x28], ax            
  1143  push dx                                 
  1144  push ax                                 
  1145  les bx, ptr [bp + 6]                    
  1148  push word ptr es:[bx + 0x2c]            
  114C  push word ptr es:[bx + 6]               
  1150  push word ptr es:[bx + 4]               
  1154  lcall 0, 0xffff                         ; cArtFile::LoadPoint
  1159  add sp, 0xa                             
  115C  les bx, ptr [bp + 6]                    
  115F  push word ptr es:[bx + 0x22]            
  1163  push word ptr es:[bx + 0x20]            
  1167  push word ptr es:[bx + 0x16]            
  116B  push word ptr es:[bx + 0x14]            
  116F  lcall 0, 0xffff                         ; cImage::Rect
  1174  add sp, 4                               
  1177  push dx                                 
  1178  push ax                                 
  1179  lcall 0, 0xffff                         ; cRect::Copy
  117E  add sp, 8                               
  1181  les bx, ptr [bp + 6]                    
  1184  push word ptr es:[bx + 0x22]            
  1188  push word ptr es:[bx + 0x20]            
  118C  push word ptr [bp - 0x26]               
  118F  push word ptr [bp - 0x28]               
  1192  lcall 0, 0xffff                         ; cRect::CentreOnPoint
  1197  add sp, 8                               
  119A  les bx, ptr [bp + 6]                    
  119D  push word ptr es:[bx + 0x22]            
  11A1  push word ptr es:[bx + 0x20]            
  11A5  les bx, ptr es:[bx + 8]                 
  11A9  push word ptr es:[bx + 0x18]            
  11AD  push word ptr es:[bx + 0x16]            
  11B1  lcall 0, 0xffff                         ; cImage::Rect
  11B6  add sp, 4                               
  11B9  push dx                                 
  11BA  push ax                                 
  11BB  les bx, ptr [bp + 6]                    
  11BE  push word ptr es:[bx + 0x22]            
  11C2  push word ptr es:[bx + 0x20]            
  11C6  lcall 0, 0xffff                         ; cRect::Intersect
  11CB  add sp, 0xc                             
  11CE  les bx, ptr [bp + 6]                    
  11D1  push word ptr es:[bx + 0x26]            
  11D5  les bx, ptr es:[bx + 8]                 
  11D9  push word ptr es:[bx + 0xa]             
  11DD  push word ptr es:[bx + 8]               
  11E1  lcall 0, 0xffff                         ; cColorCycleList::FindBandByEndpoint
  11E6  add sp, 6                               
  11E9  les bx, ptr [bp + 6]                    
  11EC  mov word ptr es:[bx + 0x1e], dx         
  11F0  mov word ptr es:[bx + 0x1c], ax         
  11F4  mov ax, word ptr es:[bx + 0x1c]         
  11F8  or ax, word ptr es:[bx + 0x1e]          
  11FC  je 0x1212                               
  11FE  push word ptr [bp + 8]                  
  1201  push bx                                 
  1202  push word ptr es:[bx + 0x1e]            
  1206  push word ptr es:[bx + 0x1c]            
  120A  lcall 0, 0xffff                         ; cColorCycleInfo::AddListener
  120F  add sp, 8                               
L_1212:
  1212  les bx, ptr [bp + 6]                    
  1215  mov word ptr es:[bx + 0x1a], 1          
  121B  mov word ptr es:[bx + 0x18], 0          
  1221  mov ax, word ptr [bp - 0x28]            
  1224  or ax, word ptr [bp - 0x26]             
  1227  je 0x1237                               
  1229  push word ptr [bp - 0x26]               
  122C  push word ptr [bp - 0x28]               
  122F  lcall 0, 0xffff                         ; operator_delete_far
  1234  add sp, 4                               
L_1237:
  1237  lcall 0, 0xffff                         ; PopErrorFrame
  123C  jmp 0x129f                              
L_123E:
  123E  mov ax, word ptr [bp - 0x28]            
  1241  or ax, word ptr [bp - 0x26]             
  1244  je 0x1254                               
  1246  push word ptr [bp - 0x26]               
  1249  push word ptr [bp - 0x28]               
  124C  lcall 0, 0xffff                         ; operator_delete_far
  1251  add sp, 4                               
L_1254:
  1254  les bx, ptr [bp + 6]                    
  1257  mov ax, word ptr es:[bx + 0x28]         
  125B  or ax, word ptr es:[bx + 0x2a]          
  125F  je 0x1280                               
  1261  push word ptr es:[bx + 0x2a]            
  1265  push word ptr es:[bx + 0x28]            
  1269  lcall 0, 0xffff                         ; operator_delete_far
  126E  add sp, 4                               
  1271  les bx, ptr [bp + 6]                    
  1274  mov word ptr es:[bx + 0x2a], 0          
  127A  mov word ptr es:[bx + 0x28], 0          
L_1280:
  1280  cmp byte ptr [bp - 0x45], 0             
  1284  je 0x129f                               
  1286  lcall 0, 0xffff                         ; PopErrorFrame
  128B  push word ptr [0x9860]                  
  128F  push word ptr [0x985e]                  
  1293  push word ptr [0x985c]                  
  1297  lcall 0, 0xffff                         ; rtl_throw_helper
  129C  add sp, 6                               
L_129F:
  129F  mov ax, word ptr [bp - 0x24]            
  12A2  mov word ptr ss:[0x14], ax              
  12A6  pop di                                  
  12A7  pop si                                  
  12A8  lea sp, [bp - 2]                        
  12AB  pop ds                                  
  12AC  pop bp                                  
  12AD  dec bp                                  
  12AE  retf                                    

;--- cCycOver::Step (seg7:12AF) ------------------------------
  12AF  mov ax, ss                              
  12B1  nop                                     
  12B2  inc bp                                  
  12B3  push bp                                 
  12B4  mov bp, sp                              
  12B6  push ds                                 
  12B7  mov ds, ax                              
  12B9  push si                                 
  12BA  push di                                 
  12BB  xor dx, dx                              
  12BD  les bx, ptr [bp + 6]                    
  12C0  les bx, ptr es:[bx + 0x1c]              
  12C4  cmp word ptr es:[bx + 0xc], dx          
  12C8  jne 0x12f7                              
  12CA  les bx, ptr [bp + 6]                    
  12CD  cmp word ptr es:[bx + 0x18], 0          
  12D2  jne 0x12f7                              
  12D4  push word ptr es:[bx + 0x22]            
  12D8  push word ptr es:[bx + 0x20]            
  12DC  push word ptr es:[bx + 0xa]             
  12E0  push word ptr es:[bx + 8]               
  12E4  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  12E9  add sp, 8                               
  12EC  les bx, ptr [bp + 6]                    
  12EF  mov word ptr es:[bx + 0x18], 1          
  12F5  jmp 0x1354                              
L_12F7:
  12F7  les bx, ptr [bp + 6]                    
  12FA  cmp word ptr es:[bx + 0x18], 1          
  12FF  jne 0x1316                              
  1301  les bx, ptr es:[bx + 0x1c]              
  1305  cmp word ptr es:[bx + 0xc], dx          
  1309  je 0x1316                               
  130B  les bx, ptr [bp + 6]                    
  130E  mov word ptr es:[bx + 0x18], 2          
  1314  jmp 0x1354                              
L_1316:
  1316  les bx, ptr [bp + 6]                    
  1319  les bx, ptr es:[bx + 0x1c]              
  131D  cmp word ptr es:[bx + 0xc], dx          
  1321  jne 0x1354                              
  1323  les bx, ptr [bp + 6]                    
  1326  cmp word ptr es:[bx + 0x18], 2          
  132B  jne 0x1354                              
  132D  push word ptr es:[bx + 0x22]            
  1331  push word ptr es:[bx + 0x20]            
  1335  push word ptr es:[bx + 0xa]             
  1339  push word ptr es:[bx + 8]               
  133D  lcall 0, 0xffff                         ; cMonth::InvalidateRect
  1342  add sp, 8                               
  1345  les bx, ptr [bp + 6]                    
  1348  mov word ptr es:[bx + 0x18], 0          
  134E  mov word ptr es:[bx + 0x1a], 0          
L_1354:
  1354  les bx, ptr [bp + 6]                    
  1357  cmp word ptr es:[bx + 0x1a], 0          
  135C  je 0x1363                               
  135E  mov ax, 1                               
  1361  jmp 0x1365                              
L_1363:
  1363  xor ax, ax                              
L_1365:
  1365  pop di                                  
  1366  pop si                                  
  1367  pop ds                                  
  1368  pop bp                                  
  1369  dec bp                                  
  136A  retf                                    

;--- cCycOver::Update (seg7:136B) ------------------------------
  136B  mov ax, ss                              
  136D  nop                                     
  136E  inc bp                                  
  136F  push bp                                 
  1370  mov bp, sp                              
  1372  push ds                                 
  1373  mov ds, ax                              
  1375  push si                                 
  1376  push di                                 
  1377  les bx, ptr [bp + 6]                    
  137A  mov ax, word ptr es:[bx + 0x1c]         
  137E  or ax, word ptr es:[bx + 0x1e]          
  1382  je 0x139b                               
  1384  push word ptr [bp + 8]                  
  1387  push word ptr [bp + 6]                  
  138A  les bx, ptr [bp + 6]                    
  138D  mov bx, word ptr es:[bx + 2]            
  1391  lcall [bx + 0x14]                       
  1394  add sp, 4                               
  1397  or ax, ax                               
  1399  jne 0x139f                              
L_139B:
  139B  xor ax, ax                              
  139D  jmp 0x13a2                              
L_139F:
  139F  mov ax, 1                               
L_13A2:
  13A2  pop di                                  
  13A3  pop si                                  
  13A4  pop ds                                  
  13A5  pop bp                                  
  13A6  dec bp                                  
  13A7  retf                                    

;--- cCycOver::Draw (seg7:13A8) ------------------------------
  13A8  mov ax, ss                              
  13AA  nop                                     
  13AB  inc bp                                  
  13AC  push bp                                 
  13AD  mov bp, sp                              
  13AF  push ds                                 
  13B0  mov ds, ax                              
  13B2  push si                                 
  13B3  push di                                 
  13B4  les bx, ptr [bp + 6]                    
  13B7  cmp word ptr es:[bx + 0x18], 1          
  13BC  je 0x13c8                               
  13BE  cmp word ptr es:[bx + 0x18], 2          
  13C3  je 0x13c8                               
  13C5  jmp 0x1487                              
L_13C8:
  13C8  push 0                                  
  13CA  les bx, ptr [bp + 6]                    
  13CD  push word ptr es:[bx + 0x22]            
  13D1  push word ptr es:[bx + 0x20]            
  13D5  push word ptr es:[bx + 0x16]            
  13D9  push word ptr es:[bx + 0x14]            
  13DD  lcall 0, 0xffff                         ; cImage::Rect
  13E2  add sp, 4                               
  13E5  push dx                                 
  13E6  push ax                                 
  13E7  les bx, ptr [bp + 6]                    
  13EA  les bx, ptr es:[bx + 8]                 
  13EE  push word ptr es:[bx + 0x4a]            
  13F2  push word ptr es:[bx + 0x48]            
  13F6  les bx, ptr [bp + 6]                    
  13F9  push word ptr es:[bx + 0x2a]            
  13FD  push word ptr es:[bx + 0x28]            
  1401  lcall 0, 0xffff                         ; BlitClipped
  1406  add sp, 0x12                            
  1409  les bx, ptr [bp + 6]                    
  140C  push word ptr es:[bx + 0x22]            
  1410  push word ptr es:[bx + 0x20]            
  1414  push word ptr es:[bx + 0x22]            
  1418  push word ptr es:[bx + 0x20]            
  141C  les bx, ptr es:[bx + 8]                 
  1420  push word ptr es:[bx + 0x4a]            
  1424  push word ptr es:[bx + 0x48]            
  1428  push word ptr es:[bx + 0x46]            
  142C  push word ptr es:[bx + 0x44]            
  1430  lcall 0, 0xffff                         ; BlitBackdrop
  1435  add sp, 0x10                            
  1438  les bx, ptr [bp + 6]                    
  143B  push word ptr es:[bx + 0x22]            
  143F  push word ptr es:[bx + 0x20]            
  1443  push word ptr es:[bx + 0x22]            
  1447  push word ptr es:[bx + 0x20]            
  144B  push word ptr es:[bx + 0x16]            
  144F  push word ptr es:[bx + 0x14]            
  1453  lcall 0, 0xffff                         ; cImage::Rect
  1458  add sp, 4                               
  145B  push dx                                 
  145C  push ax                                 
  145D  les bx, ptr [bp + 6]                    
  1460  les bx, ptr es:[bx + 8]                 
  1464  push word ptr es:[bx + 0x4a]            
  1468  push word ptr es:[bx + 0x48]            
  146C  push word ptr es:[bx + 0x18]            
  1470  push word ptr es:[bx + 0x16]            
  1474  les bx, ptr [bp + 6]                    
  1477  push word ptr es:[bx + 0x16]            
  147B  push word ptr es:[bx + 0x14]            
  147F  lcall 0, 0xffff                         ; BlitMasked
  1484  add sp, 0x18                            
L_1487:
  1487  pop di                                  
  1488  pop si                                  
  1489  pop ds                                  
  148A  pop bp                                  
  148B  dec bp                                  
  148C  retf                                    

;--- cCycOver::OnCycleGone (seg7:148D) ------------------------------
  148D  mov ax, ss                              
  148F  nop                                     
  1490  inc bp                                  
  1491  push bp                                 
  1492  mov bp, sp                              
  1494  push ds                                 
  1495  mov ds, ax                              
  1497  push si                                 
  1498  push di                                 
  1499  les bx, ptr [bp + 6]                    
  149C  mov word ptr es:[bx + 0x1e], 0          
  14A2  mov word ptr es:[bx + 0x1c], 0          
  14A8  pop di                                  
  14A9  pop si                                  
  14AA  pop ds                                  
  14AB  pop bp                                  
  14AC  dec bp                                  
  14AD  retf                                    

;--- sub_7_14AE (seg7:14AE) ------------------------------
  14AE  add byte ptr cs:[bp + di], al           
  14B1  add byte ptr [0x200], ah                
  14B5  add byte ptr [bx], dh                   
  14B8  xor byte ptr [bx + si], al              
  14BA  cmp al, 0                               
  14BC  add byte ptr [bx + si], al              
  14BE  add byte ptr [bx + si], al              
  14C0  add byte ptr [bx + si], al              
  14C2  add byte ptr [bx + si], al              
  14C4  add byte ptr [bx + si], al              
  14C6  add byte ptr [bx + si], al              
  14C8  add ax, word ptr [bx + si]              
  14CA  add ax, word ptr [bx + si]              
  14CC  db 0xff                                 
  14CD  inc word ptr [bx + si]                  
  14CF  add byte ptr [di], al                   
  14D1  add byte ptr [bx + si], al              
  14D4  arpl word ptr [bp + di + 0x79], ax      
  14D7  arpl word ptr [bx + 0x76], cx           
  14DA  jb 0x14dd                               
L_14DD:
  14DD  add bh, bh                              ; seg6:152A
  14DF  inc word ptr [bx + si]                  
  14E1  add byte ptr [bx + si], al              
  14E3  add byte ptr [bp + di], al              
  14E5  add byte ptr [bx + si], al              
  14E7  add byte ptr [bx + si], al              
  14E9  add byte ptr [bx + si], al              
  14EB  add byte ptr [bx + si], al              
  14ED  add byte ptr [bx + si], al              
  14EF  add byte ptr [bx + si], al              
  14F1  db 0x00                                 
