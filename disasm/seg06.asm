; ================ SEGMENT 6 (CODE) len=0x1DC7 file=0xC200 ================

;--- cHandle::Init (seg6:0000) ------------------------------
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
  0012  lcall 0, 0xffff                         ; cStream::Init
  0017  add sp, 4                               
  001A  les bx, ptr [bp + 6]                    
  001D  mov word ptr es:[bx + 0xe], 0           
  0023  pop di                                  
  0024  pop si                                  
  0025  pop ds                                  
  0026  pop bp                                  
  0027  dec bp                                  
  0028  retf                                    

;--- cHandle::Construct (seg6:0029) ------------------------------
  0029  mov ax, ss                              
  002B  nop                                     
  002C  inc bp                                  
  002D  push bp                                 
  002E  mov bp, sp                              
  0030  push ds                                 
  0031  mov ds, ax                              
  0033  push si                                 
  0034  push di                                 
  0035  push word ptr [bp + 8]                  
  0038  push word ptr [bp + 6]                  
  003B  lcall 0, 0xffff                         ; cObject::vf1_nop
  0040  add sp, 4                               
  0043  pop di                                  
  0044  pop si                                  
  0045  pop ds                                  
  0046  pop bp                                  
  0047  dec bp                                  
  0048  retf                                    

;--- cHandle::vf2 (seg6:0049) ------------------------------
  0049  mov ax, ss                              
  004B  nop                                     
  004C  inc bp                                  
  004D  push bp                                 
  004E  mov bp, sp                              
  0050  push ds                                 
  0051  mov ds, ax                              
  0053  push si                                 
  0054  push di                                 
  0055  sub word ptr ss:[0x10], 1               
  005B  sbb word ptr ss:[0x12], 0               
  0061  mov ax, word ptr [bp + 6]               
  0064  or ax, word ptr [bp + 8]                
  0067  je 0xb2                                 
  0069  les bx, ptr [bp + 6]                    
  006C  mov word ptr es:[bx + 2], 0x8482        
  0072  cmp word ptr es:[bx + 0xe], 0           
  0077  je 0x82                                 
  0079  push word ptr es:[bx + 0xe]             
  007D  lcall 0, 0xffff                         ; KERNEL.GlobalFree
L_0082:
  0082  sub word ptr ss:[0x10], 1               
  0088  sbb word ptr ss:[0x12], 0               
  008E  push 0                                  
  0090  push word ptr [bp + 8]                  
  0093  push word ptr [bp + 6]                  
  0096  lcall 0, 0xffff                         ; cObject::~cObject
  009B  add sp, 6                               
  009E  test byte ptr [bp + 0xa], 1             
  00A2  je 0xb2                                 
  00A4  push word ptr [bp + 8]                  
  00A7  push word ptr [bp + 6]                  
  00AA  lcall 0, 0xffff                         ; operator_delete
  00AF  add sp, 4                               
L_00B2:
  00B2  pop di                                  
  00B3  pop si                                  
  00B4  pop ds                                  
  00B5  pop bp                                  
  00B6  dec bp                                  
  00B7  retf                                    

;--- cHandle::SetSize (seg6:00B8) ------------------------------
  00B8  mov ax, ss                              
  00BA  nop                                     
  00BB  inc bp                                  
  00BC  push bp                                 
  00BD  mov bp, sp                              
  00BF  push ds                                 
  00C0  mov ds, ax                              
  00C2  sub sp, 2                               
  00C5  push si                                 
  00C6  push di                                 
  00C7  mov ax, word ptr [bp + 0xa]             
  00CA  or ax, word ptr [bp + 0xc]              
  00CD  jne 0xfc                                
  00CF  les bx, ptr [bp + 6]                    
  00D2  cmp word ptr es:[bx + 0xe], 0           
  00D7  je 0xeb                                 
  00D9  push word ptr es:[bx + 0xe]             
  00DD  lcall 0, 0xffff                         ; KERNEL.GlobalFree
  00E2  les bx, ptr [bp + 6]                    
  00E5  mov word ptr es:[bx + 0xe], 0           
L_00EB:
  00EB  les bx, ptr [bp + 6]                    
  00EE  mov word ptr es:[bx + 6], 0             
  00F4  mov word ptr es:[bx + 4], 0             
  00FA  jmp 0x14e                               
L_00FC:
  00FC  les bx, ptr [bp + 6]                    
  00FF  cmp word ptr es:[bx + 0xe], 0           
  0104  jne 0x115                               
  0106  push 2                                  
  0108  push word ptr [bp + 0xc]                
  010B  push word ptr [bp + 0xa]                
  010E  lcall 0, 0xffff                         ; KERNEL.GlobalAlloc
  0113  jmp 0x128                               
L_0115:
  0115  les bx, ptr [bp + 6]                    
  0118  push word ptr es:[bx + 0xe]             
  011C  push 0                                  
  011E  push word ptr [bp + 0xa]                
  0121  push 2                                  
  0123  lcall 0, 0xffff                         ; KERNEL.GlobalReAlloc
L_0128:
  0128  mov word ptr [bp - 4], ax               
  012B  push 0                                  
  012D  push ax                                 
  012E  lcall 0, 0xffff                         ; CheckAlloc
  0133  add sp, 4                               
  0136  les bx, ptr [bp + 6]                    
  0139  mov dx, word ptr [bp + 0xc]             
  013C  mov ax, word ptr [bp + 0xa]             
  013F  mov word ptr es:[bx + 6], dx            
  0143  mov word ptr es:[bx + 4], ax            
  0147  mov ax, word ptr [bp - 4]               
  014A  mov word ptr es:[bx + 0xe], ax          
L_014E:
  014E  pop di                                  
  014F  pop si                                  
  0150  pop cx                                  
  0151  pop ds                                  
  0152  pop bp                                  
  0153  dec bp                                  
  0154  retf                                    

;--- cHandle::Handle (seg6:0155) ------------------------------
  0155  mov ax, ss                              
  0157  nop                                     
  0158  inc bp                                  
  0159  push bp                                 
  015A  mov bp, sp                              
  015C  push ds                                 
  015D  mov ds, ax                              
  015F  push si                                 
  0160  push di                                 
  0161  les bx, ptr [bp + 6]                    
  0164  mov ax, word ptr es:[bx + 0xe]          
  0168  pop di                                  
  0169  pop si                                  
  016A  pop ds                                  
  016B  pop bp                                  
  016C  dec bp                                  
  016D  retf                                    

;--- cHandle::Read (seg6:016E) ------------------------------
  016E  mov ax, ss                              
  0170  nop                                     
  0171  inc bp                                  
  0172  push bp                                 
  0173  mov bp, sp                              
  0175  push ds                                 
  0176  mov ds, ax                              
  0178  sub sp, 0xc                             
  017B  push si                                 
  017C  push di                                 
  017D  les bx, ptr [bp + 6]                    
  0180  mov dx, word ptr es:[bx + 0xa]          
  0184  mov ax, word ptr es:[bx + 8]            
  0188  add ax, word ptr [bp + 0xa]             
  018B  adc dx, word ptr [bp + 0xc]             
  018E  mov word ptr [bp - 4], dx               
  0191  mov word ptr [bp - 6], ax               
  0194  mov dx, word ptr [bp + 0x10]            
  0197  mov ax, word ptr [bp + 0xe]             
  019A  mov word ptr [bp - 8], dx               
  019D  mov word ptr [bp - 0xa], ax             
  01A0  push word ptr [bp + 8]                  
  01A3  push bx                                 
  01A4  nop                                     
  01A5  push cs                                 
  01A6  call 0x315                              
  01A9  add sp, 4                               
  01AC  les bx, ptr [bp + 6]                    
  01AF  mov si, word ptr es:[bx + 0xa]          
  01B3  mov bx, word ptr es:[bx + 8]            
  01B7  add bx, ax                              
  01B9  adc si, 0                               
  01BC  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  01BF  shl si, cl                              
  01C1  add si, dx                              
  01C3  mov word ptr [bp - 0xc], si             
  01C6  mov word ptr [bp - 0xe], bx             
  01C9  mov bx, word ptr [bp + 6]               
  01CC  mov dx, word ptr es:[bx + 6]            
  01D0  mov ax, word ptr es:[bx + 4]            
  01D4  cmp dx, word ptr [bp - 4]               
  01D7  jg 0x1e8                                
  01D9  jl 0x1e0                                
  01DB  cmp ax, word ptr [bp - 6]               
  01DE  jae 0x1e8                               
L_01E0:
  01E0  push 5                                  
  01E2  lcall 0, 0xffff                         ; ThrowCode
  01E7  pop cx                                  
L_01E8:
  01E8  cmp word ptr [bp + 0xc], 0              
  01EC  jl 0x23a                                
  01EE  jg 0x1f6                                
  01F0  cmp word ptr [bp + 0xa], 0x10           
  01F4  jbe 0x23a                               
L_01F6:
  01F6  push word ptr [bp - 8]                  
  01F9  push word ptr [bp - 0xa]                
  01FC  push word ptr [bp - 0xc]                
  01FF  push word ptr [bp - 0xe]                
  0202  push word ptr [bp + 0xc]                
  0205  push word ptr [bp + 0xa]                
  0208  lcall 0, 0xffff                         ; KERNEL.hmemcpy
  020D  jmp 0x24c                               
L_020F:
  020F  les bx, ptr [bp - 0xe]                  
  0212  mov al, byte ptr es:[bx]                
  0215  les bx, ptr [bp - 0xa]                  
  0218  mov byte ptr es:[bx], al                
  021B  xor ax, ax                              
  021D  add word ptr [bp - 0xe], 1              
  0221  adc ax, 0                               
  0224  mov cx, 0xffff                          ; KERNEL.__AHSHIFT
  0227  shl ax, cl                              
  0229  add word ptr [bp - 0xc], ax             
  022C  xor ax, ax                              
  022E  add word ptr [bp - 0xa], 1              
  0232  adc ax, 0                               
  0235  shl ax, cl                              
  0237  add word ptr [bp - 8], ax               
L_023A:
  023A  mov ax, word ptr [bp + 0xc]             
  023D  mov dx, word ptr [bp + 0xa]             
  0240  sub word ptr [bp + 0xa], 1              
  0244  sbb word ptr [bp + 0xc], 0              
  0248  or dx, ax                               
  024A  jne 0x20f                               
L_024C:
  024C  push word ptr [bp + 8]                  
  024F  push word ptr [bp + 6]                  
  0252  nop                                     
  0253  push cs                                 
  0254  call 0x34e                              
  0257  add sp, 4                               
  025A  les bx, ptr [bp + 6]                    
  025D  mov dx, word ptr [bp - 4]               
  0260  mov ax, word ptr [bp - 6]               
  0263  mov word ptr es:[bx + 0xa], dx          
  0267  mov word ptr es:[bx + 8], ax            
  026B  pop di                                  
  026C  pop si                                  
  026D  lea sp, [bp - 2]                        
  0270  pop ds                                  
  0271  pop bp                                  
  0272  dec bp                                  
  0273  retf                                    

;--- cHandle::SetPtrAt (seg6:0274) ------------------------------
  0274  mov ax, ss                              
  0276  nop                                     
  0277  inc bp                                  
  0278  push bp                                 
  0279  mov bp, sp                              
  027B  push ds                                 
  027C  mov ds, ax                              
  027E  sub sp, 4                               
  0281  push si                                 
  0282  push di                                 
  0283  les bx, ptr [bp + 6]                    
  0286  push word ptr es:[bx + 0xe]             
  028A  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  028F  mov word ptr [bp - 4], dx               
  0292  mov word ptr [bp - 6], ax               
  0295  mov ax, word ptr [bp + 0xa]             
  0298  shl ax, 2                               
  029B  les bx, ptr [bp - 6]                    
  029E  add bx, ax                              
  02A0  mov dx, word ptr [bp + 0x10]            
  02A3  mov ax, word ptr [bp + 0xe]             
  02A6  mov word ptr es:[bx + 2], dx            
  02AA  mov word ptr es:[bx], ax                
  02AD  les bx, ptr [bp + 6]                    
  02B0  push word ptr es:[bx + 0xe]             
  02B4  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  02B9  pop di                                  
  02BA  pop si                                  
  02BB  pop cx                                  
  02BC  pop cx                                  
  02BD  pop ds                                  
  02BE  pop bp                                  
  02BF  dec bp                                  
  02C0  retf                                    

;--- cHandle::GetPtrAt (seg6:02C1) ------------------------------
  02C1  mov ax, ss                              
  02C3  nop                                     
  02C4  inc bp                                  
  02C5  push bp                                 
  02C6  mov bp, sp                              
  02C8  push ds                                 
  02C9  mov ds, ax                              
  02CB  sub sp, 8                               
  02CE  push si                                 
  02CF  push di                                 
  02D0  les bx, ptr [bp + 6]                    
  02D3  push word ptr es:[bx + 0xe]             
  02D7  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  02DC  mov word ptr [bp - 4], dx               
  02DF  mov word ptr [bp - 6], ax               
  02E2  mov ax, word ptr [bp + 0xa]             
  02E5  shl ax, 2                               
  02E8  les bx, ptr [bp - 6]                    
  02EB  add bx, ax                              
  02ED  mov dx, word ptr es:[bx + 2]            
  02F1  mov ax, word ptr es:[bx]                
  02F4  mov word ptr [bp - 8], dx               
  02F7  mov word ptr [bp - 0xa], ax             
  02FA  les bx, ptr [bp + 6]                    
  02FD  push word ptr es:[bx + 0xe]             
  0301  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  0306  mov dx, word ptr [bp - 8]               
  0309  mov ax, word ptr [bp - 0xa]             
  030C  pop di                                  
  030D  pop si                                  
  030E  lea sp, [bp - 2]                        
  0311  pop ds                                  
  0312  pop bp                                  
  0313  dec bp                                  
  0314  retf                                    

;--- cHandle::Lock (seg6:0315) ------------------------------
  0315  mov ax, ss                              
  0317  nop                                     
  0318  inc bp                                  
  0319  push bp                                 
  031A  mov bp, sp                              
  031C  push ds                                 
  031D  mov ds, ax                              
  031F  sub sp, 4                               
  0322  push si                                 
  0323  push di                                 
  0324  les bx, ptr [bp + 6]                    
  0327  push word ptr es:[bx + 0xe]             
  032B  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  0330  mov word ptr [bp - 4], dx               
  0333  mov word ptr [bp - 6], ax               
  0336  push dx                                 
  0337  push ax                                 
  0338  lcall 0, 0xffff                         ; CheckAlloc
  033D  add sp, 4                               
  0340  mov dx, word ptr [bp - 4]               
  0343  mov ax, word ptr [bp - 6]               
  0346  pop di                                  
  0347  pop si                                  
  0348  pop cx                                  
  0349  pop cx                                  
  034A  pop ds                                  
  034B  pop bp                                  
  034C  dec bp                                  
  034D  retf                                    

;--- cHandle::Unlock (seg6:034E) ------------------------------
  034E  mov ax, ss                              
  0350  nop                                     
  0351  inc bp                                  
  0352  push bp                                 
  0353  mov bp, sp                              
  0355  push ds                                 
  0356  mov ds, ax                              
  0358  push si                                 
  0359  push di                                 
  035A  les bx, ptr [bp + 6]                    
  035D  push word ptr es:[bx + 0xe]             
  0361  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  0366  pop di                                  
  0367  pop si                                  
  0368  pop ds                                  
  0369  pop bp                                  
  036A  dec bp                                  
  036B  retf                                    

;--- sub_6_036C (seg6:036C) ------------------------------
  036C  adc byte ptr [bx + si], al              
  036E  add ax, word ptr [bx + si]              
  0370  add byte ptr es:[bp + si], al           
  0373  add byte ptr [bx], dh                   
  0376  add byte ptr cs:[bp + si], bh           
  0379  add byte ptr [bx + si], al              
  037B  add byte ptr [bx + si], al              
  037D  add byte ptr [bx + si], al              
  037F  add byte ptr [bx + si], al              
  0381  add byte ptr [bx + si], al              
  0383  add byte ptr [bx + si], al              
  0385  add byte ptr [bp + di], al              
  0387  add byte ptr [bp + di], al              
  0389  add bh, bh                              ; cHandle::vf2
  038B  inc word ptr [bx + si]                  
  038D  add byte ptr [di], al                   
  038F  add byte ptr [0x6300], bh               
  0393  dec ax                                  
  0394  popaw                                   
  0395  outsb dx, byte ptr [si]                 
  0396  insb byte ptr es:[di], dx               
  0398  add bh, bh                              ; seg2:219F
  039B  inc word ptr [bx + si]                  
  039D  add byte ptr [bx + si], al              
  039F  add byte ptr [bp + di], al              
  03A1  add byte ptr [bx + si], al              
  03A3  add byte ptr [bx + si], al              
  03A5  add byte ptr [bx + si], al              
  03A7  add byte ptr [bx + si], al              
  03A9  add byte ptr [bx + si], al              
  03AB  add byte ptr [bx + si], al              
  03AD  add byte ptr [si - 0x6f30], cl          
  03B1  inc bp                                  
  03B2  push bp                                 
  03B3  mov bp, sp                              
  03B5  push ds                                 
  03B6  mov ds, ax                              
  03B8  push si                                 
  03B9  push di                                 
  03BA  les bx, ptr [bp + 6]                    
  03BD  mov ax, word ptr es:[bx + 0x12]         
  03C1  or ax, word ptr es:[bx + 0x14]          
  03C5  jne 0x3cf                               
  03C7  push 2                                  
  03C9  lcall 0, 0xffff                         ; ThrowCode
  03CE  pop cx                                  
L_03CF:
  03CF  les bx, ptr [bp + 6]                    
  03D2  push word ptr es:[bx + 0x14]            
  03D6  push word ptr es:[bx + 0x12]            
  03DA  push word ptr es:[bx + 0x10]            
  03DE  lcall 0, 0xffff                         ; KERNEL._lopen
  03E3  les bx, ptr [bp + 6]                    
  03E6  mov word ptr es:[bx + 0xe], ax          
  03EA  cmp word ptr es:[bx + 0xe], -1          
  03EF  jne 0x3ff                               
  03F1  mov word ptr es:[bx + 0xe], 0xffff      
  03F7  push 2                                  
  03F9  lcall 0, 0xffff                         ; ThrowCode
  03FE  pop cx                                  
L_03FF:
  03FF  pop di                                  
  0400  pop si                                  
  0401  pop ds                                  
  0402  pop bp                                  
  0403  dec bp                                  
  0404  retf                                    

;--- cFile::Create (seg6:0405) ------------------------------
  0405  mov ax, ss                              
  0407  nop                                     
  0408  inc bp                                  
  0409  push bp                                 
  040A  mov bp, sp                              
  040C  push ds                                 
  040D  mov ds, ax                              
  040F  push si                                 
  0410  push di                                 
  0411  les bx, ptr [bp + 6]                    
  0414  push word ptr es:[bx + 0x14]            
  0418  push word ptr es:[bx + 0x12]            
  041C  push 0                                  
  041E  lcall 0, 0xffff                         ; KERNEL._lcreat
  0423  les bx, ptr [bp + 6]                    
  0426  mov word ptr es:[bx + 0xe], ax          
  042A  cmp word ptr es:[bx + 0xe], -1          
  042F  jne 0x43f                               
  0431  mov word ptr es:[bx + 0xe], 0xffff      
  0437  push 3                                  
  0439  lcall 0, 0xffff                         ; ThrowCode
  043E  pop cx                                  
L_043F:
  043F  les bx, ptr [bp + 6]                    
  0442  mov word ptr es:[bx + 0x10], 2          
  0448  push word ptr [bp + 8]                  
  044B  push bx                                 
  044C  mov bx, word ptr es:[bx + 2]            
  0450  lcall [bx + 0x24]                       
  0453  add sp, 4                               
  0456  pop di                                  
  0457  pop si                                  
  0458  pop ds                                  
  0459  pop bp                                  
  045A  dec bp                                  
  045B  retf                                    

;--- cFile::Close (seg6:045C) ------------------------------
  045C  mov ax, ss                              
  045E  nop                                     
  045F  inc bp                                  
  0460  push bp                                 
  0461  mov bp, sp                              
  0463  push ds                                 
  0464  mov ds, ax                              
  0466  push si                                 
  0467  push di                                 
  0468  les bx, ptr [bp + 6]                    
  046B  cmp word ptr es:[bx + 0xe], -1          
  0470  je 0x47d                                
  0472  push word ptr es:[bx + 0xe]             
  0476  lcall 0, 0xffff                         ; KERNEL._lclose
  047B  or ax, ax                               
L_047D:
  047D  les bx, ptr [bp + 6]                    
  0480  mov word ptr es:[bx + 0xe], 0xffff      
  0486  pop di                                  
  0487  pop si                                  
  0488  pop ds                                  
  0489  pop bp                                  
  048A  dec bp                                  
  048B  retf                                    

;--- cFile::Init (seg6:048C) ------------------------------
  048C  mov ax, ss                              
  048E  nop                                     
  048F  inc bp                                  
  0490  push bp                                 
  0491  mov bp, sp                              
  0493  push ds                                 
  0494  mov ds, ax                              
  0496  push si                                 
  0497  push di                                 
  0498  push word ptr [bp + 8]                  
  049B  push word ptr [bp + 6]                  
  049E  lcall 0, 0xffff                         ; cStream::Init
  04A3  add sp, 4                               
  04A6  les bx, ptr [bp + 6]                    
  04A9  mov word ptr es:[bx + 0xe], 0xffff      
  04AF  mov word ptr es:[bx + 0x10], 0          
  04B5  mov word ptr es:[bx + 0x14], 0          
  04BB  mov word ptr es:[bx + 0x12], 0          
  04C1  pop di                                  
  04C2  pop si                                  
  04C3  pop ds                                  
  04C4  pop bp                                  
  04C5  dec bp                                  
  04C6  retf                                    

;--- cFile::Read (seg6:04C7) ------------------------------
  04C7  mov ax, ss                              
  04C9  nop                                     
  04CA  inc bp                                  
  04CB  push bp                                 
  04CC  mov bp, sp                              
  04CE  push ds                                 
  04CF  mov ds, ax                              
  04D1  sub sp, 8                               
  04D4  push si                                 
  04D5  push di                                 
  04D6  mov dx, word ptr [bp + 8]               
  04D9  mov ax, word ptr [bp + 6]               
  04DC  add ax, 0xe                             
  04DF  mov word ptr [bp - 4], dx               
  04E2  mov word ptr [bp - 6], ax               
  04E5  les bx, ptr [bp - 6]                    
  04E8  push word ptr es:[bx]                   
  04EB  push word ptr [bp + 0x10]               
  04EE  push word ptr [bp + 0xe]                
  04F1  push word ptr [bp + 0xc]                
  04F4  push word ptr [bp + 0xa]                
  04F7  lcall 0, 0xffff                         ; KERNEL._hread
  04FC  mov word ptr [bp - 8], dx               
  04FF  mov word ptr [bp - 0xa], ax             
  0502  cmp word ptr [bp - 8], -1               
  0506  jne 0x516                               
  0508  cmp word ptr [bp - 0xa], -1             
  050C  jne 0x516                               
  050E  push 7                                  
  0510  lcall 0, 0xffff                         ; ThrowCode
  0515  pop cx                                  
L_0516:
  0516  mov dx, word ptr [bp - 8]               
  0519  mov ax, word ptr [bp - 0xa]             
  051C  cmp dx, word ptr [bp + 0xc]             
  051F  jne 0x526                               
  0521  cmp ax, word ptr [bp + 0xa]             
  0524  je 0x52e                                
L_0526:
  0526  push 8                                  
  0528  lcall 0, 0xffff                         ; ThrowCode
  052D  pop cx                                  
L_052E:
  052E  les bx, ptr [bp + 6]                    
  0531  mov dx, word ptr [bp + 0xc]             
  0534  mov ax, word ptr [bp + 0xa]             
  0537  add word ptr es:[bx + 8], ax            
  053B  adc word ptr es:[bx + 0xa], dx          
  053F  pop di                                  
  0540  pop si                                  
  0541  lea sp, [bp - 2]                        
  0544  pop ds                                  
  0545  pop bp                                  
  0546  dec bp                                  
  0547  retf                                    

;--- cFile::Write (seg6:0548) ------------------------------
  0548  mov ax, ss                              
  054A  nop                                     
  054B  inc bp                                  
  054C  push bp                                 
  054D  mov bp, sp                              
  054F  push ds                                 
  0550  mov ds, ax                              
  0552  sub sp, 8                               
  0555  push si                                 
  0556  push di                                 
  0557  mov dx, word ptr [bp + 8]               
  055A  mov ax, word ptr [bp + 6]               
  055D  add ax, 0xe                             
  0560  mov word ptr [bp - 4], dx               
  0563  mov word ptr [bp - 6], ax               
  0566  les bx, ptr [bp - 6]                    
  0569  push word ptr es:[bx]                   
  056C  push word ptr [bp + 0x10]               
  056F  push word ptr [bp + 0xe]                
  0572  push word ptr [bp + 0xc]                
  0575  push word ptr [bp + 0xa]                
  0578  lcall 0, 0xffff                         ; KERNEL._hwrite
  057D  mov word ptr [bp - 8], dx               
  0580  mov word ptr [bp - 0xa], ax             
  0583  cmp word ptr [bp - 8], -1               
  0587  jne 0x597                               
  0589  cmp word ptr [bp - 0xa], -1             
  058D  jne 0x597                               
  058F  push 7                                  
  0591  lcall 0, 0xffff                         ; ThrowCode
  0596  pop cx                                  
L_0597:
  0597  mov dx, word ptr [bp - 8]               
  059A  mov ax, word ptr [bp - 0xa]             
  059D  cmp dx, word ptr [bp + 0xc]             
  05A0  jne 0x5a7                               
  05A2  cmp ax, word ptr [bp + 0xa]             
  05A5  je 0x5af                                
L_05A7:
  05A7  push 9                                  
  05A9  lcall 0, 0xffff                         ; ThrowCode
  05AE  pop cx                                  
L_05AF:
  05AF  les bx, ptr [bp + 6]                    
  05B2  mov dx, word ptr [bp + 0xc]             
  05B5  mov ax, word ptr [bp + 0xa]             
  05B8  add word ptr es:[bx + 8], ax            
  05BC  adc word ptr es:[bx + 0xa], dx          
  05C0  mov dx, word ptr es:[bx + 0xa]          
  05C4  mov ax, word ptr es:[bx + 8]            
  05C8  cmp dx, word ptr es:[bx + 6]            
  05CC  jl 0x5ef                                
  05CE  jg 0x5d6                                
  05D0  cmp ax, word ptr es:[bx + 4]            
  05D4  jbe 0x5ef                               
L_05D6:
  05D6  les bx, ptr [bp + 6]                    
  05D9  mov dx, word ptr es:[bx + 0xa]          
  05DD  mov ax, word ptr es:[bx + 8]            
  05E1  add ax, 1                               
  05E4  adc dx, 0                               
  05E7  mov word ptr es:[bx + 6], dx            
  05EB  mov word ptr es:[bx + 4], ax            
L_05EF:
  05EF  pop di                                  
  05F0  pop si                                  
  05F1  lea sp, [bp - 2]                        
  05F4  pop ds                                  
  05F5  pop bp                                  
  05F6  dec bp                                  
  05F7  retf                                    

;--- cFile::Seek (seg6:05F8) ------------------------------
  05F8  mov ax, ss                              
  05FA  nop                                     
  05FB  inc bp                                  
  05FC  push bp                                 
  05FD  mov bp, sp                              
  05FF  push ds                                 
  0600  mov ds, ax                              
  0602  sub sp, 4                               
  0605  push si                                 
  0606  push di                                 
  0607  mov dx, word ptr [bp + 8]               
  060A  mov ax, word ptr [bp + 6]               
  060D  add ax, 0xe                             
  0610  mov word ptr [bp - 4], dx               
  0613  mov word ptr [bp - 6], ax               
  0616  les bx, ptr [bp - 6]                    
  0619  push word ptr es:[bx]                   
  061C  push word ptr [bp + 0xc]                
  061F  push word ptr [bp + 0xa]                
  0622  push 0                                  
  0624  lcall 0, 0xffff                         ; KERNEL._llseek
  0629  cmp dx, -1                              
  062C  jne 0x63b                               
  062E  cmp ax, 0xffff                          
  0631  jne 0x63b                               
  0633  push 5                                  
  0635  lcall 0, 0xffff                         ; ThrowCode
  063A  pop cx                                  
L_063B:
  063B  les bx, ptr [bp + 6]                    
  063E  mov dx, word ptr [bp + 0xc]             
  0641  mov ax, word ptr [bp + 0xa]             
  0644  mov word ptr es:[bx + 0xa], dx          
  0648  mov word ptr es:[bx + 8], ax            
  064C  pop di                                  
  064D  pop si                                  
  064E  pop cx                                  
  064F  pop cx                                  
  0650  pop ds                                  
  0651  pop bp                                  
  0652  dec bp                                  
  0653  retf                                    

;--- cFile::Rewind (seg6:0654) ------------------------------
  0654  mov ax, ss                              
  0656  nop                                     
  0657  inc bp                                  
  0658  push bp                                 
  0659  mov bp, sp                              
  065B  push ds                                 
  065C  mov ds, ax                              
  065E  sub sp, 8                               
  0661  push si                                 
  0662  push di                                 
  0663  mov dx, word ptr [bp + 8]               
  0666  mov ax, word ptr [bp + 6]               
  0669  add ax, 0xe                             
  066C  mov word ptr [bp - 4], dx               
  066F  mov word ptr [bp - 6], ax               
  0672  les bx, ptr [bp - 6]                    
  0675  push word ptr es:[bx]                   
  0678  push 0                                  
  067A  push 0                                  
  067C  push 0                                  
  067E  lcall 0, 0xffff                         ; KERNEL._llseek
  0683  mov word ptr [bp - 8], dx               
  0686  mov word ptr [bp - 0xa], ax             
  0689  cmp word ptr [bp - 8], -1               
  068D  jne 0x69d                               
  068F  cmp word ptr [bp - 0xa], -1             
  0693  jne 0x69d                               
  0695  push 5                                  
  0697  lcall 0, 0xffff                         ; ThrowCode
  069C  pop cx                                  
L_069D:
  069D  les bx, ptr [bp + 6]                    
  06A0  mov dx, word ptr [bp - 8]               
  06A3  mov ax, word ptr [bp - 0xa]             
  06A6  mov word ptr es:[bx + 0xa], dx          
  06AA  mov word ptr es:[bx + 8], ax            
  06AE  pop di                                  
  06AF  pop si                                  
  06B0  lea sp, [bp - 2]                        
  06B3  pop ds                                  
  06B4  pop bp                                  
  06B5  dec bp                                  
  06B6  retf                                    

;--- cFile::SeekEnd (seg6:06B7) ------------------------------
  06B7  mov ax, ss                              
  06B9  nop                                     
  06BA  inc bp                                  
  06BB  push bp                                 
  06BC  mov bp, sp                              
  06BE  push ds                                 
  06BF  mov ds, ax                              
  06C1  sub sp, 8                               
  06C4  push si                                 
  06C5  push di                                 
  06C6  mov dx, word ptr [bp + 8]               
  06C9  mov ax, word ptr [bp + 6]               
  06CC  add ax, 0xe                             
  06CF  mov word ptr [bp - 4], dx               
  06D2  mov word ptr [bp - 6], ax               
  06D5  les bx, ptr [bp - 6]                    
  06D8  push word ptr es:[bx]                   
  06DB  push 0                                  
  06DD  push 0                                  
  06DF  push 2                                  
  06E1  lcall 0, 0xffff                         ; KERNEL._llseek
  06E6  mov word ptr [bp - 8], dx               
  06E9  mov word ptr [bp - 0xa], ax             
  06EC  cmp word ptr [bp - 8], -1               
  06F0  jne 0x700                               
  06F2  cmp word ptr [bp - 0xa], -1             
  06F6  jne 0x700                               
  06F8  push 5                                  
  06FA  lcall 0, 0xffff                         ; ThrowCode
  06FF  pop cx                                  
L_0700:
  0700  les bx, ptr [bp + 6]                    
  0703  mov dx, word ptr [bp - 8]               
  0706  mov ax, word ptr [bp - 0xa]             
  0709  mov word ptr es:[bx + 0xa], dx          
  070D  mov word ptr es:[bx + 8], ax            
  0711  pop di                                  
  0712  pop si                                  
  0713  lea sp, [bp - 2]                        
  0716  pop ds                                  
  0717  pop bp                                  
  0718  dec bp                                  
  0719  retf                                    

;--- cFile::Unsupported (seg6:071A) ------------------------------
  071A  mov ax, ss                              
  071C  nop                                     
  071D  push ds                                 
  071E  mov ds, ax                              
  0720  push si                                 
  0721  push di                                 
  0722  push 0xd                                
  0724  lcall 0, 0xffff                         ; ThrowCode
  0729  pop cx                                  
  072A  pop di                                  
  072B  pop si                                  
  072C  pop ds                                  
  072D  retf                                    

;--- cApr::Init (seg6:072E) ------------------------------
  072E  mov ax, ss                              
  0730  nop                                     
  0731  inc bp                                  
  0732  push bp                                 
  0733  mov bp, sp                              
  0735  push ds                                 
  0736  mov ds, ax                              
  0738  push si                                 
  0739  push di                                 
  073A  push word ptr [bp + 8]                  
  073D  push word ptr [bp + 6]                  
  0740  lcall 0, 0xffff                         ; cMonth::Init
  0745  add sp, 4                               
  0748  les bx, ptr [bp + 6]                    
  074B  mov word ptr es:[bx + 0x76], 0          
  0751  mov word ptr es:[bx + 0x74], 0          
  0757  mov word ptr es:[bx + 0x7a], 0          
  075D  mov word ptr es:[bx + 0x78], 0          
  0763  mov word ptr es:[bx + 0x7e], 0          
  0769  mov word ptr es:[bx + 0x7c], 0          
  076F  mov word ptr es:[bx + 0x82], 0          
  0776  mov word ptr es:[bx + 0x80], 0          
  077D  pop di                                  
  077E  pop si                                  
  077F  pop ds                                  
  0780  pop bp                                  
  0781  dec bp                                  
  0782  retf                                    

;--- sub_6_0783 (seg6:0783) ------------------------------
  0783  db 0xff                                 
  0784  inc word ptr [bx + si]                  
  0786  add byte ptr [bx - 0x5e0], al           
  078A  inc word ptr [bx + si]                  
  078C  add byte ptr [bx + si], al              
  078E  add byte ptr [bx + si], al              
  0790  add bh, bh                              ; seg6:12AA
  0792  inc word ptr [bx + si]                  
  0794  add byte ptr [bx - 0x9e0], al           
  0798  inc word ptr [bx + si]                  
  079A  add byte ptr [bx + si], al              
  079C  add byte ptr [bx + si], al              
  079E  add byte ptr [bx + si], al              
  07A0  add byte ptr [bx + si], al              
  07A2  add al, bl                              
  07A4  inc word ptr [bx + si]                  
  07A6  add byte ptr [di], al                   
  07A8  add byte ptr [bx + si], al              
  07AA  add bh, bh                              
  07AC  inc word ptr [0x500]                    
  07B0  add byte ptr [bx + si], al              
  07B2  add bh, bh                              ; seg6:0783
  07B4  inc word ptr [bx + si]                  
  07B6  add byte ptr [di], al                   
  07B8  add byte ptr [bx + si], al              
  07BA  add bh, bh                              
  07BC  call word ptr [0x500]                   
  07C0  add byte ptr [bx + si], al              
  07C2  add bh, bh                              ; seg6:0791
  07C4  dec word ptr [si - 0x6f30]              
  07C8  inc bp                                  
  07C9  push bp                                 
  07CA  mov bp, sp                              
  07CC  push ds                                 
  07CD  mov ds, ax                              
  07CF  sub sp, 0x26                            
  07D2  push si                                 
  07D3  push di                                 
  07D4  mov ax, 0xffff                          ; SEG cApr::Init
  07D7  mov bx, 0xffff                          ; seg6:079F
  07DA  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  07DF  push word ptr [bp + 8]                  
  07E2  push word ptr [bp + 6]                  
  07E5  lcall 0, 0xffff                         ; cMonth::CreateMembers
  07EA  add sp, 4                               
  07ED  les bx, ptr [bp + 6]                    
  07F0  mov word ptr es:[bx + 0xe], 0xfa0       
  07F6  push 0xc                                
  07F8  lcall 0, 0xffff                         ; operator_new
  07FD  pop cx                                  
  07FE  mov word ptr [bp - 4], dx               
  0801  mov word ptr [bp - 6], ax               
  0804  or ax, dx                               
  0806  je 0x845                                
  0808  mov word ptr [bp - 0x1c], 0xe           
  080D  les bx, ptr [bp - 6]                    
  0810  mov word ptr es:[bx + 2], 0x82c9        
  0816  add word ptr ss:[0x10], 1               
  081C  adc word ptr ss:[0x12], 0               
  0822  mov word ptr es:[bx + 2], 0x85a2        
  0828  add word ptr ss:[0x10], 1               
  082E  adc word ptr ss:[0x12], 0               
  0834  sub word ptr ss:[0x10], 2               
  083A  sbb word ptr ss:[0x12], 0               
  0840  mov word ptr [bp - 0x1c], 6             
L_0845:
  0845  mov dx, word ptr [bp - 4]               
  0848  mov ax, word ptr [bp - 6]               
  084B  push dx                                 
  084C  push ax                                 
  084D  lcall 0, 0xffff                         ; ConstructObject
  0852  add sp, 4                               
  0855  les bx, ptr [bp + 6]                    
  0858  mov word ptr es:[bx + 0x7a], dx         
  085C  mov word ptr es:[bx + 0x78], ax         
  0860  push 0xc                                
  0862  lcall 0, 0xffff                         ; operator_new
  0867  pop cx                                  
  0868  mov word ptr [bp - 8], dx               
  086B  mov word ptr [bp - 0xa], ax             
  086E  or ax, dx                               
  0870  je 0x8af                                
  0872  mov word ptr [bp - 0x1c], 0x1e          
  0877  les bx, ptr [bp - 0xa]                  
  087A  mov word ptr es:[bx + 2], 0x82c9        
  0880  add word ptr ss:[0x10], 1               
  0886  adc word ptr ss:[0x12], 0               
  088C  mov word ptr es:[bx + 2], 0x85a2        
  0892  add word ptr ss:[0x10], 1               
  0898  adc word ptr ss:[0x12], 0               
  089E  sub word ptr ss:[0x10], 2               
  08A4  sbb word ptr ss:[0x12], 0               
  08AA  mov word ptr [bp - 0x1c], 0x16          
L_08AF:
  08AF  mov dx, word ptr [bp - 8]               
  08B2  mov ax, word ptr [bp - 0xa]             
  08B5  push dx                                 
  08B6  push ax                                 
  08B7  lcall 0, 0xffff                         ; ConstructObject
  08BC  add sp, 4                               
  08BF  les bx, ptr [bp + 6]                    
  08C2  mov word ptr es:[bx + 0x7e], dx         
  08C6  mov word ptr es:[bx + 0x7c], ax         
  08CA  mov ax, word ptr [bp - 0x28]            
  08CD  mov word ptr ss:[0x14], ax              
  08D1  pop di                                  
  08D2  pop si                                  
  08D3  lea sp, [bp - 2]                        
  08D6  pop ds                                  
  08D7  pop bp                                  
  08D8  dec bp                                  
  08D9  retf                                    

;--- cApr::~cApr (seg6:08DA) ------------------------------
  08DA  mov ax, ss                              
  08DC  nop                                     
  08DD  inc bp                                  
  08DE  push bp                                 
  08DF  mov bp, sp                              
  08E1  push ds                                 
  08E2  mov ds, ax                              
  08E4  push si                                 
  08E5  push di                                 
  08E6  sub word ptr ss:[0x10], 1               
  08EC  sbb word ptr ss:[0x12], 0               
  08F2  mov ax, word ptr [bp + 6]               
  08F5  or ax, word ptr [bp + 8]                
  08F8  jne 0x8fd                               
  08FA  jmp 0x9dd                               
L_08FD:
  08FD  les bx, ptr [bp + 6]                    
  0900  mov word ptr es:[bx + 2], 0x856e        
  0906  mov ax, word ptr es:[bx + 0x74]         
  090A  or ax, word ptr es:[bx + 0x76]          
  090E  je 0x92f                                
  0910  push word ptr es:[bx + 0x76]            
  0914  push word ptr es:[bx + 0x74]            
  0918  lcall 0, 0xffff                         ; operator_delete_far
  091D  add sp, 4                               
  0920  les bx, ptr [bp + 6]                    
  0923  mov word ptr es:[bx + 0x76], 0          
  0929  mov word ptr es:[bx + 0x74], 0          
L_092F:
  092F  les bx, ptr [bp + 6]                    
  0932  mov ax, word ptr es:[bx + 0x78]         
  0936  or ax, word ptr es:[bx + 0x7a]          
  093A  je 0x95b                                
  093C  push word ptr es:[bx + 0x7a]            
  0940  push word ptr es:[bx + 0x78]            
  0944  lcall 0, 0xffff                         ; operator_delete_far
  0949  add sp, 4                               
  094C  les bx, ptr [bp + 6]                    
  094F  mov word ptr es:[bx + 0x7a], 0          
  0955  mov word ptr es:[bx + 0x78], 0          
L_095B:
  095B  les bx, ptr [bp + 6]                    
  095E  mov ax, word ptr es:[bx + 0x7c]         
  0962  or ax, word ptr es:[bx + 0x7e]          
  0966  je 0x987                                
  0968  push word ptr es:[bx + 0x7e]            
  096C  push word ptr es:[bx + 0x7c]            
  0970  lcall 0, 0xffff                         ; operator_delete_far
  0975  add sp, 4                               
  0978  les bx, ptr [bp + 6]                    
  097B  mov word ptr es:[bx + 0x7e], 0          
  0981  mov word ptr es:[bx + 0x7c], 0          
L_0987:
  0987  les bx, ptr [bp + 6]                    
  098A  mov ax, word ptr es:[bx + 0x80]         
  098F  or ax, word ptr es:[bx + 0x82]          
  0994  je 0x9b9                                
  0996  push word ptr es:[bx + 0x82]            
  099B  push word ptr es:[bx + 0x80]            
  09A0  lcall 0, 0xffff                         ; operator_delete_far
  09A5  add sp, 4                               
  09A8  les bx, ptr [bp + 6]                    
  09AB  mov word ptr es:[bx + 0x82], 0          
  09B2  mov word ptr es:[bx + 0x80], 0          
L_09B9:
  09B9  push 0                                  
  09BB  push word ptr [bp + 8]                  
  09BE  push word ptr [bp + 6]                  
  09C1  lcall 0, 0xffff                         ; cMonth::Destroy
  09C6  add sp, 6                               
  09C9  test byte ptr [bp + 0xa], 1             
  09CD  je 0x9dd                                
  09CF  push word ptr [bp + 8]                  
  09D2  push word ptr [bp + 6]                  
  09D5  lcall 0, 0xffff                         ; operator_delete
  09DA  add sp, 4                               
L_09DD:
  09DD  pop di                                  
  09DE  pop si                                  
  09DF  pop ds                                  
  09E0  pop bp                                  
  09E1  dec bp                                  
  09E2  retf                                    

;--- cApr::Load (seg6:09E3) ------------------------------
  09E3  mov ax, ss                              
  09E5  nop                                     
  09E6  inc bp                                  
  09E7  push bp                                 
  09E8  mov bp, sp                              
  09EA  push ds                                 
  09EB  mov ds, ax                              
  09ED  push si                                 
  09EE  push di                                 
  09EF  push word ptr [bp + 0xc]                
  09F2  push word ptr [bp + 0xa]                
  09F5  push word ptr [bp + 8]                  
  09F8  push word ptr [bp + 6]                  
  09FB  lcall 0, 0xffff                         ; cMonth::AttachArt
  0A00  add sp, 8                               
  0A03  les bx, ptr [bp + 6]                    
  0A06  push word ptr es:[bx + 0x2e]            
  0A0A  push word ptr es:[bx + 0x2c]            
  0A0E  push 0xfa0                              
  0A11  push word ptr es:[bx + 0x32]            
  0A15  push word ptr es:[bx + 0x30]            
  0A19  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  0A1E  add sp, 0xa                             
  0A21  les bx, ptr [bp + 6]                    
  0A24  push word ptr es:[bx + 0x3e]            
  0A28  push word ptr es:[bx + 0x3c]            
  0A2C  push 0xfa0                              
  0A2F  push word ptr es:[bx + 0x32]            
  0A33  push word ptr es:[bx + 0x30]            
  0A37  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  0A3C  add sp, 0xa                             
  0A3F  les bx, ptr [bp + 6]                    
  0A42  push word ptr es:[bx + 0x3a]            
  0A46  push word ptr es:[bx + 0x38]            
  0A4A  push 0xfa0                              
  0A4D  push word ptr es:[bx + 0x32]            
  0A51  push word ptr es:[bx + 0x30]            
  0A55  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  0A5A  add sp, 0xa                             
  0A5D  pop di                                  
  0A5E  pop si                                  
  0A5F  pop ds                                  
  0A60  pop bp                                  
  0A61  dec bp                                  
  0A62  retf                                    

;--- sub_6_0A63 (seg6:0A63) ------------------------------
  0A63  db 0xff                                 
  0A64  inc word ptr [bx + si]                  
  0A66  add byte ptr [bx - 0x5e0], al           
  0A6A  inc word ptr [bx + si]                  
  0A6C  add byte ptr [bx + si], al              
  0A6E  add byte ptr [bx + si], al              
  0A70  add bh, bh                              ; seg6:12CF
  0A72  inc word ptr [bx + si]                  
  0A74  add byte ptr [bx - 0x9e0], al           
  0A78  inc word ptr [bx + si]                  
  0A7A  add byte ptr [bx + si], al              
  0A7C  add byte ptr [bx + si], al              
  0A7E  add bh, bh                              ; seg6:12E4
  0A80  inc word ptr [bx + si]                  
  0A82  add byte ptr [bx - 0xde0], al           
  0A86  inc word ptr [bx + si]                  
  0A88  add byte ptr [bx + si], al              
  0A8A  add byte ptr [bx + si], al              
  0A8C  add bh, bh                              ; seg6:12F7
  0A8E  inc word ptr [bx + si]                  
  0A90  add byte ptr [bx - 0x11e0], al          
  0A94  inc word ptr [bx + si]                  
  0A96  add byte ptr [bx + si], al              
  0A98  add byte ptr [bx + si], al              
  0A9A  add byte ptr [bx + si], al              
  0A9C  add byte ptr [bx + si], al              
  0A9E  add al, dl                              
  0AA0  inc word ptr [bx + si]                  
  0AA2  add byte ptr [di], al                   
  0AA4  add byte ptr [bx + si], al              
  0AA6  add bh, bh                              
  0AA8  inc word ptr [0x500]                    
  0AAC  add byte ptr [bx + si], al              
  0AAE  add bh, bh                              ; seg6:0A63
  0AB0  inc word ptr [bx + si]                  
  0AB2  add byte ptr [di], al                   
  0AB4  add byte ptr [bx + si], al              
  0AB6  add bh, bh                              
  0AB8  call word ptr [0x500]                   
  0ABC  add byte ptr [bx + si], al              
  0ABE  add bh, bh                              ; seg6:0A71
  0AC0  inc word ptr [bx + si]                  
  0AC2  add byte ptr [di], al                   
  0AC4  add byte ptr [bx + si], al              
  0AC6  add bh, bh                              
  0AC8  jmp word ptr [0x500]                    
  0ACC  add byte ptr [bx + si], al              
  0ACE  add bh, bh                              ; seg6:0A7F
  0AD0  inc word ptr [bx + si]                  
  0AD2  add byte ptr [di], al                   
  0AD4  add byte ptr [bx + si], al              
  0AD6  add bh, bh                              
  0AD8  push word ptr [0x500]                   
  0ADC  add byte ptr [bx + si], al              
  0ADE  add bh, bh                              ; seg6:0A8D
  0AE0  dec word ptr [si - 0x6f30]              
  0AE4  inc bp                                  
  0AE5  push bp                                 
  0AE6  mov bp, sp                              
  0AE8  push ds                                 
  0AE9  mov ds, ax                              
  0AEB  sub sp, 0x54                            ; "++ - Copyright 1994 Borland Intl."
  0AEE  push si                                 
  0AEF  push di                                 
  0AF0  mov ax, 0xffff                          ; SEG cApr::Init
  0AF3  mov bx, 0xffff                          ; seg6:0A9B
  0AF6  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  0AFB  mov word ptr [bp - 0x32], 0             
  0B00  mov word ptr [bp - 0x34], 0             
  0B05  mov word ptr [bp - 0x36], 0             
  0B0A  mov word ptr [bp - 0x38], 0             
  0B0F  push ss                                 
  0B10  lea ax, [bp - 0x56]                     ; " - Copyright 1994 Borland Intl."
  0B13  push ax                                 
  0B14  lcall 0, 0xffff                         ; PushErrorFrame
  0B19  add sp, 4                               
  0B1C  push ss                                 
  0B1D  lea ax, [bp - 0x54]                     ; "++ - Copyright 1994 Borland Intl."
  0B20  push ax                                 
  0B21  lcall 0, 0xffff                         ; rtl_setjmp
  0B26  or ax, ax                               
  0B28  je 0xb2d                                
  0B2A  jmp 0xeb6                               
L_0B2D:
  0B2D  push word ptr [bp + 0xc]                
  0B30  push word ptr [bp + 0xa]                
  0B33  lcall 0, 0xffff                         ; cArtEvent::Kind
  0B38  add sp, 4                               
  0B3B  dec ax                                  
  0B3C  mov bx, ax                              
  0B3E  cmp bx, 3                               
  0B41  jbe 0xb46                               
  0B43  jmp 0xe98                               
L_0B46:
  0B46  add bx, bx                              
  0B48  jmp word ptr cs:[bx + 0xf6f]            
  0B4D  push 0x38                               
  0B4F  lcall 0, 0xffff                         ; operator_new
  0B54  pop cx                                  
  0B55  mov word ptr [bp - 4], dx               
  0B58  mov word ptr [bp - 6], ax               
  0B5B  or ax, dx                               
  0B5D  je 0xbae                                
  0B5F  mov word ptr [bp - 0x24], 0xe           
  0B64  les bx, ptr [bp - 6]                    
  0B67  mov word ptr es:[bx + 2], 0x82c9        
  0B6D  add word ptr ss:[0x10], 1               
  0B73  adc word ptr ss:[0x12], 0               
  0B79  mov word ptr es:[bx + 2], 0x853a        
  0B7F  add word ptr ss:[0x10], 1               
  0B85  adc word ptr ss:[0x12], 0               
  0B8B  mov word ptr es:[bx + 2], 0x854e        
  0B91  add word ptr ss:[0x10], 1               
  0B97  adc word ptr ss:[0x12], 0               
  0B9D  sub word ptr ss:[0x10], 3               
  0BA3  sbb word ptr ss:[0x12], 0               
  0BA9  mov word ptr [bp - 0x24], 6             
L_0BAE:
  0BAE  mov dx, word ptr [bp - 4]               
  0BB1  mov ax, word ptr [bp - 6]               
  0BB4  push dx                                 
  0BB5  push ax                                 
  0BB6  lcall 0, 0xffff                         ; ConstructObject
  0BBB  add sp, 4                               
  0BBE  les bx, ptr [bp + 6]                    
  0BC1  mov word ptr es:[bx + 0x76], dx         
  0BC5  mov word ptr es:[bx + 0x74], ax         
  0BC9  push word ptr [bp + 0xc]                
  0BCC  push word ptr [bp + 0xa]                
  0BCF  push word ptr es:[bx + 0x32]            
  0BD3  push word ptr es:[bx + 0x30]            
  0BD7  push word ptr [bp + 8]                  
  0BDA  push bx                                 
  0BDB  push word ptr es:[bx + 0x76]            
  0BDF  push word ptr es:[bx + 0x74]            
  0BE3  lcall 0, 0xffff                         ; cGraphic::Attach
  0BE8  add sp, 0x10                            
  0BEB  push 3                                  
  0BED  push 5                                  
  0BEF  push word ptr [bp + 0x10]               
  0BF2  push word ptr [bp + 0xe]                
  0BF5  push 0xfa1                              
  0BF8  les bx, ptr [bp + 6]                    
  0BFB  push word ptr es:[bx + 0x76]            
  0BFF  push word ptr es:[bx + 0x74]            
  0C03  lcall 0, 0xffff                         ; cTDiss::Spawn
  0C08  add sp, 0xe                             
  0C0B  push word ptr [bp + 8]                  
  0C0E  push word ptr [bp + 6]                  
  0C11  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  0C16  add sp, 4                               
  0C19  jmp 0xeae                               
  0C1C  push 0x30                               
  0C1E  lcall 0, 0xffff                         ; operator_new
  0C23  pop cx                                  
  0C24  mov word ptr [bp - 8], dx               
  0C27  mov word ptr [bp - 0xa], ax             
  0C2A  or ax, dx                               
  0C2C  je 0xc8f                                
  0C2E  mov word ptr [bp - 0x24], 0x1e          
  0C33  les bx, ptr [bp - 0xa]                  
  0C36  mov word ptr es:[bx + 2], 0x82c9        
  0C3C  add word ptr ss:[0x10], 1               
  0C42  adc word ptr ss:[0x12], 0               
  0C48  mov word ptr es:[bx + 2], 0x853a        
  0C4E  add word ptr ss:[0x10], 1               
  0C54  adc word ptr ss:[0x12], 0               
  0C5A  mov word ptr es:[bx + 2], 0x8512        
  0C60  add word ptr ss:[0x10], 1               
  0C66  adc word ptr ss:[0x12], 0               
  0C6C  mov word ptr es:[bx + 2], 0x8526        
  0C72  add word ptr ss:[0x10], 1               
  0C78  adc word ptr ss:[0x12], 0               
  0C7E  sub word ptr ss:[0x10], 4               
  0C84  sbb word ptr ss:[0x12], 0               
  0C8A  mov word ptr [bp - 0x24], 0x16          
L_0C8F:
  0C8F  mov dx, word ptr [bp - 8]               
  0C92  mov ax, word ptr [bp - 0xa]             
  0C95  push dx                                 
  0C96  push ax                                 
  0C97  lcall 0, 0xffff                         ; ConstructObject
  0C9C  add sp, 4                               
  0C9F  mov word ptr [bp - 0x32], dx            
  0CA2  mov word ptr [bp - 0x34], ax            
  0CA5  push word ptr [bp + 0xc]                
  0CA8  push word ptr [bp + 0xa]                
  0CAB  les bx, ptr [bp + 6]                    
  0CAE  push word ptr es:[bx + 0x32]            
  0CB2  push word ptr es:[bx + 0x30]            
  0CB6  push word ptr [bp + 8]                  
  0CB9  push bx                                 
  0CBA  push dx                                 
  0CBB  push ax                                 
  0CBC  lcall 0, 0xffff                         ; cGraphic::Attach
  0CC1  add sp, 0x10                            
  0CC4  push 5                                  
  0CC6  push 1                                  
  0CC8  push 1                                  
  0CCA  push 0x88                               
  0CCD  push word ptr [bp - 0x32]               
  0CD0  push word ptr [bp - 0x34]               
  0CD3  lcall 0, 0xffff                         ; cFireFly::Load
  0CD8  add sp, 0xc                             
  0CDB  push word ptr [bp - 0x32]               
  0CDE  push word ptr [bp - 0x34]               
  0CE1  les bx, ptr [bp + 6]                    
  0CE4  push word ptr es:[bx + 0x7a]            
  0CE8  push word ptr es:[bx + 0x78]            
  0CEC  lcall 0, 0xffff                         ; cList::Append
  0CF1  add sp, 8                               
  0CF4  jmp 0xeae                               
  0CF7  push 0x1c                               
  0CF9  lcall 0, 0xffff                         ; operator_new
  0CFE  pop cx                                  
  0CFF  mov word ptr [bp - 0xc], dx             
  0D02  mov word ptr [bp - 0xe], ax             
  0D05  or ax, dx                               
  0D07  je 0xd58                                
  0D09  mov word ptr [bp - 0x24], 0x2e          
  0D0E  les bx, ptr [bp - 0xe]                  
  0D11  mov word ptr es:[bx + 2], 0x82c9        
  0D17  add word ptr ss:[0x10], 1               
  0D1D  adc word ptr ss:[0x12], 0               
  0D23  mov word ptr es:[bx + 2], 0x853a        
  0D29  add word ptr ss:[0x10], 1               
  0D2F  adc word ptr ss:[0x12], 0               
  0D35  mov word ptr es:[bx + 2], 0x84f6        
  0D3B  add word ptr ss:[0x10], 1               
  0D41  adc word ptr ss:[0x12], 0               
  0D47  sub word ptr ss:[0x10], 3               
  0D4D  sbb word ptr ss:[0x12], 0               
  0D53  mov word ptr [bp - 0x24], 0x26          
L_0D58:
  0D58  mov dx, word ptr [bp - 0xc]             
  0D5B  mov ax, word ptr [bp - 0xe]             
  0D5E  push dx                                 
  0D5F  push ax                                 
  0D60  lcall 0, 0xffff                         ; ConstructObject
  0D65  add sp, 4                               
  0D68  mov word ptr [bp - 0x36], dx            
  0D6B  mov word ptr [bp - 0x38], ax            
  0D6E  push word ptr [bp + 0xc]                
  0D71  push word ptr [bp + 0xa]                
  0D74  les bx, ptr [bp + 6]                    
  0D77  push word ptr es:[bx + 0x32]            
  0D7B  push word ptr es:[bx + 0x30]            
  0D7F  push word ptr [bp + 8]                  
  0D82  push bx                                 
  0D83  push dx                                 
  0D84  push ax                                 
  0D85  lcall 0, 0xffff                         ; cGraphic::Attach
  0D8A  add sp, 0x10                            
  0D8D  push 2                                  
  0D8F  les bx, ptr [bp + 0xa]                  
  0D92  push word ptr es:[bx + 0xe]             
  0D96  push word ptr [bp - 0x36]               
  0D99  push word ptr [bp - 0x38]               
  0D9C  les bx, ptr [bp - 0x38]                 
  0D9F  mov bx, word ptr es:[bx + 2]            
  0DA3  lcall [bx + 0xc]                        
  0DA6  add sp, 8                               
  0DA9  push word ptr [bp - 0x36]               
  0DAC  push word ptr [bp - 0x38]               
  0DAF  les bx, ptr [bp + 6]                    
  0DB2  push word ptr es:[bx + 0x7e]            
  0DB6  push word ptr es:[bx + 0x7c]            
  0DBA  lcall 0, 0xffff                         ; cList::Append
  0DBF  add sp, 8                               
  0DC2  jmp 0xeae                               
  0DC5  push 0x50                               ; "nd C++ - Copyright 1994 Borland Intl."
  0DC7  lcall 0, 0xffff                         ; operator_new
  0DCC  pop cx                                  
  0DCD  mov word ptr [bp - 0x10], dx            
  0DD0  mov word ptr [bp - 0x12], ax            
  0DD3  or ax, dx                               
  0DD5  je 0xe38                                
  0DD7  mov word ptr [bp - 0x24], 0x3e          
  0DDC  les bx, ptr [bp - 0x12]                 
  0DDF  mov word ptr es:[bx + 2], 0x82c9        
  0DE5  add word ptr ss:[0x10], 1               
  0DEB  adc word ptr ss:[0x12], 0               
  0DF1  mov word ptr es:[bx + 2], 0x853a        
  0DF7  add word ptr ss:[0x10], 1               
  0DFD  adc word ptr ss:[0x12], 0               
  0E03  mov word ptr es:[bx + 2], 0x84be        
  0E09  add word ptr ss:[0x10], 1               
  0E0F  adc word ptr ss:[0x12], 0               
  0E15  mov word ptr es:[bx + 2], 0x84da        
  0E1B  add word ptr ss:[0x10], 1               
  0E21  adc word ptr ss:[0x12], 0               
  0E27  sub word ptr ss:[0x10], 4               
  0E2D  sbb word ptr ss:[0x12], 0               
  0E33  mov word ptr [bp - 0x24], 0x36          
L_0E38:
  0E38  mov dx, word ptr [bp - 0x10]            
  0E3B  mov ax, word ptr [bp - 0x12]            
  0E3E  push dx                                 
  0E3F  push ax                                 
  0E40  lcall 0, 0xffff                         ; ConstructObject
  0E45  add sp, 4                               
  0E48  les bx, ptr [bp + 6]                    
  0E4B  mov word ptr es:[bx + 0x82], dx         
  0E50  mov word ptr es:[bx + 0x80], ax         
  0E55  push word ptr [bp + 0xc]                
  0E58  push word ptr [bp + 0xa]                
  0E5B  push word ptr es:[bx + 0x32]            
  0E5F  push word ptr es:[bx + 0x30]            
  0E63  push word ptr [bp + 8]                  
  0E66  push bx                                 
  0E67  push word ptr es:[bx + 0x82]            
  0E6C  push word ptr es:[bx + 0x80]            
  0E71  lcall 0, 0xffff                         ; cGraphic::Attach
  0E76  add sp, 0x10                            
  0E79  push 7                                  
  0E7B  push word ptr [bp + 0x10]               
  0E7E  push word ptr [bp + 0xe]                
  0E81  les bx, ptr [bp + 6]                    
  0E84  push word ptr es:[bx + 0x82]            
  0E89  push word ptr es:[bx + 0x80]            
  0E8E  lcall 0, 0xffff                         ; cFairy::Spawn
  0E93  add sp, 0xa                             
  0E96  jmp 0xeae                               
L_0E98:
  0E98  mov ax, word ptr [bp + 0xa]             
  0E9B  or ax, word ptr [bp + 0xc]              
  0E9E  je 0xeae                                
  0EA0  push word ptr [bp + 0xc]                
  0EA3  push word ptr [bp + 0xa]                
  0EA6  lcall 0, 0xffff                         ; operator_delete_far
  0EAB  add sp, 4                               
L_0EAE:
  0EAE  lcall 0, 0xffff                         ; PopErrorFrame
  0EB3  jmp 0xf5f                               
L_0EB6:
  0EB6  mov ax, word ptr [bp - 0x34]            
  0EB9  or ax, word ptr [bp - 0x32]             
  0EBC  je 0xecc                                
  0EBE  push word ptr [bp - 0x32]               
  0EC1  push word ptr [bp - 0x34]               
  0EC4  lcall 0, 0xffff                         ; operator_delete_far
  0EC9  add sp, 4                               
L_0ECC:
  0ECC  mov ax, word ptr [bp - 0x38]            
  0ECF  or ax, word ptr [bp - 0x36]             
  0ED2  je 0xee2                                
  0ED4  push word ptr [bp - 0x36]               
  0ED7  push word ptr [bp - 0x38]               
  0EDA  lcall 0, 0xffff                         ; operator_delete_far
  0EDF  add sp, 4                               
L_0EE2:
  0EE2  les bx, ptr [bp + 6]                    
  0EE5  mov ax, word ptr es:[bx + 0x80]         
  0EEA  or ax, word ptr es:[bx + 0x82]          
  0EEF  je 0xf14                                
  0EF1  push word ptr es:[bx + 0x82]            
  0EF6  push word ptr es:[bx + 0x80]            
  0EFB  lcall 0, 0xffff                         ; operator_delete_far
  0F00  add sp, 4                               
  0F03  les bx, ptr [bp + 6]                    
  0F06  mov word ptr es:[bx + 0x82], 0          
  0F0D  mov word ptr es:[bx + 0x80], 0          
L_0F14:
  0F14  les bx, ptr [bp + 6]                    
  0F17  mov ax, word ptr es:[bx + 0x74]         
  0F1B  or ax, word ptr es:[bx + 0x76]          
  0F1F  je 0xf40                                
  0F21  push word ptr es:[bx + 0x76]            
  0F25  push word ptr es:[bx + 0x74]            
  0F29  lcall 0, 0xffff                         ; operator_delete_far
  0F2E  add sp, 4                               
  0F31  les bx, ptr [bp + 6]                    
  0F34  mov word ptr es:[bx + 0x76], 0          
  0F3A  mov word ptr es:[bx + 0x74], 0          
L_0F40:
  0F40  cmp byte ptr [bp - 0x55], 0             ; "+ - Copyright 1994 Borland Intl."
  0F44  je 0xf5f                                
  0F46  lcall 0, 0xffff                         ; PopErrorFrame
  0F4B  push word ptr [0x9860]                  
  0F4F  push word ptr [0x985e]                  
  0F53  push word ptr [0x985c]                  
  0F57  lcall 0, 0xffff                         ; rtl_throw_helper
  0F5C  add sp, 6                               
L_0F5F:
  0F5F  mov ax, word ptr [bp - 0x30]            
  0F62  mov word ptr ss:[0x14], ax              
  0F66  pop di                                  
  0F67  pop si                                  
  0F68  lea sp, [bp - 2]                        
  0F6B  pop ds                                  
  0F6C  pop bp                                  
  0F6D  dec bp                                  
  0F6E  retf                                    
  0F6F  sbb al, 0xc                             
  0F71  test word ptr [si], 0xdc5               
  0F75  dec bp                                  
  0F76  or cx, word ptr [si - 0x6f30]           
  0F7A  inc bp                                  
  0F7B  push bp                                 
  0F7C  mov bp, sp                              
  0F7E  push ds                                 
  0F7F  mov ds, ax                              
  0F81  sub sp, 8                               
  0F84  push si                                 
  0F85  push di                                 
  0F86  les bx, ptr [bp + 6]                    
  0F89  mov ax, word ptr es:[bx + 0x74]         
  0F8D  or ax, word ptr es:[bx + 0x76]          
  0F91  je 0xfa9                                
  0F93  push word ptr es:[bx + 0x76]            
  0F97  push word ptr es:[bx + 0x74]            
  0F9B  les bx, ptr es:[bx + 0x74]              
  0F9F  mov bx, word ptr es:[bx + 2]            
  0FA3  lcall [bx + 0x10]                       
  0FA6  add sp, 4                               
L_0FA9:
  0FA9  les bx, ptr [bp + 6]                    
  0FAC  push word ptr es:[bx + 0x7e]            
  0FB0  push word ptr es:[bx + 0x7c]            
  0FB4  lcall 0, 0xffff                         ; cList::Count
  0FB9  add sp, 4                               
  0FBC  mov word ptr [bp - 4], ax               
  0FBF  mov word ptr [bp - 6], 0                
  0FC4  jmp 0xffa                               
L_0FC6:
  0FC6  push word ptr [bp - 6]                  
  0FC9  les bx, ptr [bp + 6]                    
  0FCC  push word ptr es:[bx + 0x7e]            
  0FD0  push word ptr es:[bx + 0x7c]            
  0FD4  les bx, ptr es:[bx + 0x7c]              
  0FD8  mov bx, word ptr es:[bx + 2]            
  0FDC  lcall [bx + 0xc]                        
  0FDF  add sp, 6                               
  0FE2  mov word ptr [bp - 8], dx               
  0FE5  mov word ptr [bp - 0xa], ax             
  0FE8  push dx                                 
  0FE9  push ax                                 
  0FEA  les bx, ptr [bp - 0xa]                  
  0FED  mov bx, word ptr es:[bx + 2]            
  0FF1  lcall [bx + 0x10]                       
  0FF4  add sp, 4                               
  0FF7  inc word ptr [bp - 6]                   
L_0FFA:
  0FFA  mov ax, word ptr [bp - 6]               
  0FFD  cmp ax, word ptr [bp - 4]               
  1000  jl 0xfc6                                
  1002  les bx, ptr [bp + 6]                    
  1005  mov ax, word ptr es:[bx + 0x80]         
  100A  or ax, word ptr es:[bx + 0x82]          
  100F  je 0x1023                               
  1011  push word ptr es:[bx + 0x82]            
  1016  push word ptr es:[bx + 0x80]            
  101B  lcall 0, 0xffff                         ; cMovImag::Draw
  1020  add sp, 4                               
L_1023:
  1023  les bx, ptr [bp + 6]                    
  1026  mov ax, word ptr es:[bx + 0x74]         
  102A  or ax, word ptr es:[bx + 0x76]          
  102E  je 0x1046                               
  1030  push word ptr es:[bx + 0x76]            
  1034  push word ptr es:[bx + 0x74]            
  1038  les bx, ptr es:[bx + 0x74]              
  103C  mov bx, word ptr es:[bx + 2]            
  1040  lcall [bx + 0x14]                       
  1043  add sp, 4                               
L_1046:
  1046  pop di                                  
  1047  pop si                                  
  1048  lea sp, [bp - 2]                        
  104B  pop ds                                  
  104C  pop bp                                  
  104D  dec bp                                  
  104E  retf                                    

;--- cApr::Reset (seg6:104F) ------------------------------
  104F  mov ax, ss                              
  1051  nop                                     
  1052  inc bp                                  
  1053  push bp                                 
  1054  mov bp, sp                              
  1056  push ds                                 
  1057  mov ds, ax                              
  1059  push si                                 
  105A  push di                                 
  105B  les bx, ptr [bp + 6]                    
  105E  mov ax, word ptr es:[bx + 0x74]         
  1062  or ax, word ptr es:[bx + 0x76]          
  1066  je 0x1087                               
  1068  push word ptr es:[bx + 0x76]            
  106C  push word ptr es:[bx + 0x74]            
  1070  lcall 0, 0xffff                         ; operator_delete_far
  1075  add sp, 4                               
  1078  les bx, ptr [bp + 6]                    
  107B  mov word ptr es:[bx + 0x76], 0          
  1081  mov word ptr es:[bx + 0x74], 0          
L_1087:
  1087  les bx, ptr [bp + 6]                    
  108A  push word ptr es:[bx + 0x7a]            
  108E  push word ptr es:[bx + 0x78]            
  1092  lcall 0, 0xffff                         ; cList::Clear
  1097  add sp, 4                               
  109A  les bx, ptr [bp + 6]                    
  109D  push word ptr es:[bx + 0x7e]            
  10A1  push word ptr es:[bx + 0x7c]            
  10A5  lcall 0, 0xffff                         ; cList::Clear
  10AA  add sp, 4                               
  10AD  les bx, ptr [bp + 6]                    
  10B0  mov ax, word ptr es:[bx + 0x80]         
  10B5  or ax, word ptr es:[bx + 0x82]          
  10BA  je 0x10df                               
  10BC  push word ptr es:[bx + 0x82]            
  10C1  push word ptr es:[bx + 0x80]            
  10C6  lcall 0, 0xffff                         ; operator_delete_far
  10CB  add sp, 4                               
  10CE  les bx, ptr [bp + 6]                    
  10D1  mov word ptr es:[bx + 0x82], 0          
  10D8  mov word ptr es:[bx + 0x80], 0          
L_10DF:
  10DF  push word ptr [bp + 8]                  
  10E2  push word ptr [bp + 6]                  
  10E5  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  10EA  add sp, 4                               
  10ED  pop di                                  
  10EE  pop si                                  
  10EF  pop ds                                  
  10F0  pop bp                                  
  10F1  dec bp                                  
  10F2  retf                                    

;--- cApr::Update (seg6:10F3) ------------------------------
  10F3  mov ax, ss                              
  10F5  nop                                     
  10F6  inc bp                                  
  10F7  push bp                                 
  10F8  mov bp, sp                              
  10FA  push ds                                 
  10FB  mov ds, ax                              
  10FD  sub sp, 4                               
  1100  push si                                 
  1101  push di                                 
  1102  les bx, ptr [bp + 6]                    
  1105  mov ax, word ptr es:[bx + 0x74]         
  1109  or ax, word ptr es:[bx + 0x76]          
  110D  je 0x1163                               
  110F  push word ptr [bp + 0xc]                
  1112  push word ptr [bp + 0xa]                
  1115  push word ptr es:[bx + 0x76]            
  1119  push word ptr es:[bx + 0x74]            
  111D  lcall 0, 0xffff                         ; cTDiss::Update
  1122  add sp, 8                               
  1125  or ax, ax                               
  1127  jne 0x1163                              
  1129  les bx, ptr [bp + 6]                    
  112C  mov ax, word ptr es:[bx + 0x74]         
  1130  or ax, word ptr es:[bx + 0x76]          
  1134  je 0x1155                               
  1136  push word ptr es:[bx + 0x76]            
  113A  push word ptr es:[bx + 0x74]            
  113E  lcall 0, 0xffff                         ; operator_delete_far
  1143  add sp, 4                               
  1146  les bx, ptr [bp + 6]                    
  1149  mov word ptr es:[bx + 0x76], 0          
  114F  mov word ptr es:[bx + 0x74], 0          
L_1155:
  1155  push word ptr [bp + 8]                  
  1158  push word ptr [bp + 6]                  
  115B  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1160  add sp, 4                               
L_1163:
  1163  les bx, ptr [bp + 6]                    
  1166  push word ptr es:[bx + 0x7a]            
  116A  push word ptr es:[bx + 0x78]            
  116E  lcall 0, 0xffff                         ; cList::Count
  1173  add sp, 4                               
  1176  mov word ptr [bp - 6], ax               
  1179  mov word ptr [bp - 4], 0                
  117E  jmp 0x11c9                              
L_1180:
  1180  push word ptr [bp - 4]                  
  1183  les bx, ptr [bp + 6]                    
  1186  push word ptr es:[bx + 0x7a]            
  118A  push word ptr es:[bx + 0x78]            
  118E  les bx, ptr es:[bx + 0x78]              
  1192  mov bx, word ptr es:[bx + 2]            
  1196  lcall [bx + 0xc]                        
  1199  add sp, 6                               
  119C  push dx                                 
  119D  push ax                                 
  119E  lcall 0, 0xffff                         ; cFireFly::Update
  11A3  add sp, 4                               
  11A6  or ax, ax                               
  11A8  jne 0x11c6                              
  11AA  push word ptr [bp - 4]                  
  11AD  les bx, ptr [bp + 6]                    
  11B0  push word ptr es:[bx + 0x7a]            
  11B4  push word ptr es:[bx + 0x78]            
  11B8  lcall 0, 0xffff                         ; cList::RemoveAt
  11BD  add sp, 6                               
  11C0  dec word ptr [bp - 4]                   
  11C3  dec word ptr [bp - 6]                   
L_11C6:
  11C6  inc word ptr [bp - 4]                   
L_11C9:
  11C9  mov ax, word ptr [bp - 4]               
  11CC  cmp ax, word ptr [bp - 6]               
  11CF  jl 0x1180                               
  11D1  les bx, ptr [bp + 6]                    
  11D4  push word ptr es:[bx + 0x7e]            
  11D8  push word ptr es:[bx + 0x7c]            
  11DC  lcall 0, 0xffff                         ; cList::Count
  11E1  add sp, 4                               
  11E4  mov word ptr [bp - 6], ax               
  11E7  mov word ptr [bp - 4], 0                
  11EC  jmp 0x123d                              
L_11EE:
  11EE  push word ptr [bp + 0xc]                
  11F1  push word ptr [bp + 0xa]                
  11F4  push word ptr [bp - 4]                  
  11F7  les bx, ptr [bp + 6]                    
  11FA  push word ptr es:[bx + 0x7e]            
  11FE  push word ptr es:[bx + 0x7c]            
  1202  les bx, ptr es:[bx + 0x7c]              
  1206  mov bx, word ptr es:[bx + 2]            
  120A  lcall [bx + 0xc]                        
  120D  add sp, 6                               
  1210  push dx                                 
  1211  push ax                                 
  1212  lcall 0, 0xffff                         ; cTOver::Update
  1217  add sp, 8                               
  121A  or ax, ax                               
  121C  jne 0x123a                              
  121E  push word ptr [bp - 4]                  
  1221  les bx, ptr [bp + 6]                    
  1224  push word ptr es:[bx + 0x7e]            
  1228  push word ptr es:[bx + 0x7c]            
  122C  lcall 0, 0xffff                         ; cList::RemoveAt
  1231  add sp, 6                               
  1234  dec word ptr [bp - 4]                   
  1237  dec word ptr [bp - 6]                   
L_123A:
  123A  inc word ptr [bp - 4]                   
L_123D:
  123D  mov ax, word ptr [bp - 4]               
  1240  cmp ax, word ptr [bp - 6]               
  1243  jl 0x11ee                               
  1245  les bx, ptr [bp + 6]                    
  1248  mov ax, word ptr es:[bx + 0x80]         
  124D  or ax, word ptr es:[bx + 0x82]          
  1252  je 0x12a2                               
  1254  push word ptr [bp + 0xc]                
  1257  push word ptr [bp + 0xa]                
  125A  push word ptr es:[bx + 0x82]            
  125F  push word ptr es:[bx + 0x80]            
  1264  lcall 0, 0xffff                         ; cMovImag::Tick
  1269  add sp, 8                               
  126C  or ax, ax                               
  126E  jne 0x12a2                              
  1270  les bx, ptr [bp + 6]                    
  1273  mov ax, word ptr es:[bx + 0x80]         
  1278  or ax, word ptr es:[bx + 0x82]          
  127D  je 0x12a2                               
  127F  push word ptr es:[bx + 0x82]            
  1284  push word ptr es:[bx + 0x80]            
  1289  lcall 0, 0xffff                         ; operator_delete_far
  128E  add sp, 4                               
  1291  les bx, ptr [bp + 6]                    
  1294  mov word ptr es:[bx + 0x82], 0          
  129B  mov word ptr es:[bx + 0x80], 0          
L_12A2:
  12A2  pop di                                  
  12A3  pop si                                  
  12A4  pop cx                                  
  12A5  pop cx                                  
  12A6  pop ds                                  
  12A7  pop bp                                  
  12A8  dec bp                                  
  12A9  retf                                    

;--- sub_6_12AA (seg6:12AA) ------------------------------
  12AA  add al, 0                               
  12AC  nop                                     
  12AD  and byte ptr [bp + si], cl              
  12AF  add bh, bh                              ; seg6:1414
  12B1  inc word ptr [bx + si]                  
  12B3  add byte ptr [bp + di + 0x4c], ah       ; "orland C++ - Copyright 1994 Borland Intl."
  12B6  imul si, word ptr [bp + di + 0x74], 0x2a20
  12BB  add byte ptr [si], al                   
  12BD  add byte ptr [bx + si + 0xa20], dl      
  12C1  add bh, bh                              ; seg6:13D2
  12C3  inc word ptr [bx + si]                  
  12C5  add byte ptr [bp + di + 0x54], ah       ; "++ - Copyright 1994 Borland Intl."
  12C8  inc sp                                  
  12C9  imul si, word ptr [bp + di + 0x73], 0x2a20
  12CE  add byte ptr [si], al                   
  12D0  add byte ptr [bx + si + 0xa20], dl      
  12D4  add bh, bh                              ; seg6:138E
  12D6  inc word ptr [bx + si]                  
  12D8  add byte ptr [bp + di + 0x46], ah       
  12DB  imul si, word ptr [bp + si + 0x65], 0x6c46; "94 Borland Intl."
  12E0  jns 0x1302                              
  12E2  sub al, byte ptr [bx + si]              

;--- sub_6_12E4 (seg6:12E4) ------------------------------
  12E4  add al, 0                               
  12E6  nop                                     
  12E7  and byte ptr [bp + si], cl              
  12E9  add bh, bh                              ; seg6:134C
  12EB  inc word ptr [bx + si]                  
  12ED  add byte ptr [bp + di + 0x54], ah       ; "++ - Copyright 1994 Borland Intl."
  12F0  dec di                                  
  12F1  jbe 0x1358                              
  12F3  jb 0x1315                               
  12F5  sub al, byte ptr [bx + si]              

;--- sub_6_12F7 (seg6:12F7) ------------------------------
  12F7  add al, 0                               
  12F9  nop                                     
  12FA  and byte ptr [bp + si], cl              
  12FC  add bh, bh                              ; seg6:130A
  12FE  inc word ptr [bx + si]                  
  1300  add byte ptr [bp + di + 0x46], ah       
  1303  popaw                                   
  1304  imul si, word ptr [bp + si + 0x79], 0x2a20
  1309  add byte ptr [bx + si], dl              
  130C  add ax, word ptr [bx + si]              
  130E  add byte ptr es:[bp + si], al           
  1311  add byte ptr [bx], dh                   
  1314  add byte ptr cs:[bp + si], bh           
  1317  add byte ptr [bx + si], al              
  1319  add byte ptr [bx + si], al              
  131B  add byte ptr [bx + si], al              
  131D  add byte ptr [bx + si], al              
  131F  add byte ptr [bx + si], al              
  1321  add byte ptr [bx + si], al              
  1323  add byte ptr [si], al                   
  1325  add byte ptr [si], al                   
  1327  add bh, bh                              ; cFairy::Destroy
  1329  inc word ptr [bx + si]                  
  132B  add byte ptr [di], al                   
  132D  add byte ptr [0x6300], bh               
  1331  inc si                                  
  1332  popaw                                   
  1333  imul si, word ptr [bp + si + 0x79], 0   
  1338  db 0xff                                 
  1339  inc word ptr [bx + si]                  
  133B  add byte ptr [bx + si], al              
  133D  add byte ptr [bp + di], al              
  133F  add byte ptr [bx + si], al              
  1341  add byte ptr [bx + si], al              
  1343  add byte ptr [bx + si], al              
  1345  add byte ptr [bx + si], al              
  1347  add byte ptr [bx + si], al              
  1349  add byte ptr [bx + si], al              
  134B  add byte ptr [si], bl                   
  134D  add byte ptr [bp + di], al              
  134F  add byte ptr [0x200], ah                
  1353  add byte ptr [bx], dh                   
  1356  add byte ptr cs:[bp + si], bh           
  1359  add byte ptr [bx + si], al              
  135B  add byte ptr [bx + si], al              
  135D  add byte ptr [bx + si], al              
  135F  add byte ptr [bx + si], al              
  1361  add byte ptr [bx + si], al              
  1363  add byte ptr [bx + si], al              
  1365  add byte ptr [bp + di], al              
  1367  add byte ptr [bp + di], al              
  1369  add bh, bh                              ; cTOver::vf2
  136B  inc word ptr [bx + si]                  
  136D  add byte ptr [di], al                   
  136F  add byte ptr [0x6300], bh               
  1373  push sp                                 
  1374  dec di                                  
  1375  jbe 0x13dc                              
  1377  jb 0x1379                               
L_1379:
  1379  add bh, bh                              ; seg6:152A
  137B  inc word ptr [bx + si]                  
  137D  add byte ptr [bx + si], al              
  137F  add byte ptr [bp + di], al              
  1381  add byte ptr [bx + si], al              
  1383  add byte ptr [bx + si], al              
  1385  add byte ptr [bx + si], al              
  1387  add byte ptr [bx + si], al              
  1389  add byte ptr [bx + si], al              
  138B  add byte ptr [bx + si], al              
  138D  add byte ptr [bx + si], dh              
  138F  add byte ptr [bp + di], al              
  1391  add byte ptr [0x200], ah                
  1395  add byte ptr [bx], dh                   
  1398  xor byte ptr [bx + si], al              
  139A  cmp al, 0                               
  139C  add byte ptr [bx + si], al              
  139E  add byte ptr [bx + si], al              
  13A0  add byte ptr [bx + si], al              
  13A2  add byte ptr [bx + si], al              
  13A4  add byte ptr [bx + si], al              
  13A6  add byte ptr [bx + si], al              
  13A8  add al, 0                               
  13AA  add al, 0                               
  13AC  db 0xff                                 
  13AD  inc word ptr [bx + si]                  
  13AF  add byte ptr [di], al                   
  13B1  add byte ptr [bx + si], al              
  13B4  arpl word ptr [bp + 0x69], ax           ; "orland Intl."
  13B7  jb 0x141e                               
  13B9  inc si                                  
  13BA  insb byte ptr es:[di], dx               
  13BB  jns 0x13bd                              
L_13BD:
  13BD  add bh, bh                              ; seg6:14E8
  13BF  inc word ptr [bx + si]                  
  13C1  add byte ptr [bx + si], al              
  13C3  add byte ptr [bp + di], al              
  13C5  add byte ptr [bx + si], al              
  13C7  add byte ptr [bx + si], al              
  13C9  add byte ptr [bx + si], al              
  13CB  add byte ptr [bx + si], al              
  13CD  add byte ptr [bx + si], al              
  13CF  add byte ptr [bx + si], al              
  13D1  add byte ptr [bx + si], bh              
  13D3  add byte ptr [bp + di], al              
  13D5  add byte ptr [0x200], ah                
  13D9  add byte ptr [bx], dh                   
L_13DC:
  13DC  add byte ptr cs:[bp + si], bh           
  13DF  add byte ptr [bx + si], al              
  13E1  add byte ptr [bx + si], al              
  13E3  add byte ptr [bx + si], al              
  13E5  add byte ptr [bx + si], al              
  13E7  add byte ptr [bx + si], al              
  13E9  add byte ptr [bx + si], al              
  13EB  add byte ptr [bp + di], al              
  13ED  add byte ptr [bp + di], al              
  13EF  add bh, bh                              ; cTDiss::~cTDiss
  13F1  inc word ptr [bx + si]                  
  13F3  add byte ptr [di], al                   
  13F5  add byte ptr [0x6300], bh               
  13F9  push sp                                 
  13FA  inc sp                                  
  13FB  imul si, word ptr [bp + di + 0x73], 0   
  1400  db 0xff                                 
  1401  inc word ptr [bx + si]                  
  1403  add byte ptr [bx + si], al              
  1405  add byte ptr [bp + di], al              
  1407  add byte ptr [bx + si], al              
  1409  add byte ptr [bx + si], al              
  140B  add byte ptr [bx + si], al              
  140D  add byte ptr [bx + si], al              
  140F  add byte ptr [bx + si], al              
  1411  add byte ptr [bx + si], al              
  1413  add byte ptr [si], cl                   
  1415  add byte ptr [bp + di], al              
  1417  add byte ptr [0x200], ah                
  141B  add byte ptr [bx], dh                   
L_141E:
  141E  sub al, 0                               
  1420  cmp byte ptr [bx + si], al              
  1422  add byte ptr [bx + si], al              
  1424  add byte ptr [bx + si], al              
  1426  add byte ptr [bx + si], al              
  1428  add byte ptr [bx + si], al              
  142A  add byte ptr [bx + si], al              
  142C  add byte ptr [bx + si], al              
  142E  add al, byte ptr [bx + si]              
  1430  add al, byte ptr [bx + si]              
  1432  db 0xff                                 
  1433  inc word ptr [bx + si]                  
  1435  add byte ptr [di], al                   
  1437  add byte ptr [si], bh                   
  1439  add byte ptr [bp + di + 0x4c], ah       ; "orland C++ - Copyright 1994 Borland Intl."
  143C  imul si, word ptr [bp + di + 0x74], 0xff00; seg2:22DD
  1441  inc word ptr [bx + si]                  
  1443  add byte ptr [bx + si], al              
  1445  add byte ptr [bp + di], al              
  1447  add byte ptr [bx + si], al              
  1449  add byte ptr [bx + si], al              
  144B  add byte ptr [bx + si], al              
  144D  add byte ptr [bx + si], al              
  144F  add byte ptr [bx + si], al              
  1451  add byte ptr [bx + si], al              
  1453  add byte ptr [bx + si], cl              
  1456  add ax, word ptr [bx + si]              
  1458  add byte ptr es:[bp + si], al           
  145B  add byte ptr [bx], dh                   
  145E  xor byte ptr [bx + si], al              
  1460  cmp al, 0                               
  1462  add byte ptr [bx + si], al              
  1464  add byte ptr [bx + si], al              
  1466  add byte ptr [bx + si], al              
  1468  add byte ptr [bx + si], al              
  146A  add byte ptr [bx + si], al              
  146C  add byte ptr [bx + si], al              
  146E  add ax, word ptr [bx + si]              
  1470  add ax, word ptr [bx + si]              
  1472  db 0xff                                 
  1473  inc word ptr [bx + si]                  
  1475  add byte ptr [di], al                   
  1477  add byte ptr [bx + si], al              
  147A  arpl word ptr [di + 0x6f], cx           ; " Intl."
  147D  jbe 0x14c8                              
  147F  insw word ptr es:[di], dx               
  1480  popaw                                   
  1481  add byte ptr [eax], al                  
  1484  db 0xff                                 
  1485  inc word ptr [bx + si]                  
  1487  add byte ptr [bx + si], al              
  1489  add byte ptr [bp + di], al              
  148B  add byte ptr [bx + si], al              
  148D  add byte ptr [bx + si], al              
  148F  add byte ptr [bx + si], al              
  1491  add byte ptr [bx + si], al              
  1493  add byte ptr [bx + si], al              
  1495  add byte ptr [bx + si], al              
  1497  add byte ptr [si - 0x6f30], cl          
  149B  inc bp                                  
  149C  push bp                                 
  149D  mov bp, sp                              
  149F  push ds                                 
  14A0  mov ds, ax                              
  14A2  push si                                 
  14A3  push di                                 
  14A4  mov ax, word ptr [bp + 6]               
  14A7  or ax, word ptr [bp + 8]                
  14AA  je 0x14e0                               
  14AC  sub word ptr ss:[0x10], 1               
  14B2  sbb word ptr ss:[0x12], 0               
  14B8  push 0                                  
  14BA  push word ptr [bp + 8]                  
  14BD  push word ptr [bp + 6]                  
  14C0  lcall 0, 0xffff                         ; cMovImag::~cMovImag
  14C5  add sp, 6                               
L_14C8:
  14C8  test byte ptr [bp + 0xa], 1             
  14CC  je 0x14de                               
  14CE  push word ptr [bp + 8]                  
  14D1  push word ptr [bp + 6]                  
  14D4  lcall 0, 0xffff                         ; operator_delete
  14D9  add sp, 4                               
  14DC  jmp 0x14e2                              
L_14DE:
  14DE  jmp 0x14e2                              
L_14E0:
  14E0  xor ax, ax                              
L_14E2:
  14E2  pop di                                  
  14E3  pop si                                  
  14E4  pop ds                                  
  14E5  pop bp                                  
  14E6  dec bp                                  
  14E7  retf                                    

;--- sub_6_14E8 (seg6:14E8) ------------------------------
  14E8  push ds                                 
  14E9  add byte ptr [bp + di], al              
  14EB  add byte ptr [0x200], ah                
  14EF  add byte ptr [bx], dh                   
  14F2  add byte ptr cs:[bp + si], bh           
  14F5  add byte ptr [bx + si], al              
  14F7  add byte ptr [bx + si], al              
  14F9  add byte ptr [bx + si], al              
  14FB  add byte ptr [bx + si], al              
  14FD  add byte ptr [bx + si], al              
  14FF  add byte ptr [bx + si], al              
  1501  add byte ptr [bp + di], al              
  1503  add byte ptr [bp + di], al              
  1505  add bh, bh                              ; cSprite::Destroy
  1507  inc word ptr [bx + si]                  
  1509  add byte ptr [di], al                   
  150B  add byte ptr [0x6300], bh               
  150F  push bx                                 
  1510  jo 0x1584                               
  1512  imul si, word ptr [si + 0x65], 0xff00   ; seg6:152A
  1517  inc word ptr [bx + si]                  
  1519  add byte ptr [bx + si], al              
  151B  add byte ptr [bp + di], al              
  151D  add byte ptr [bx + si], al              
  151F  add byte ptr [bx + si], al              
  1521  add byte ptr [bx + si], al              
  1523  add byte ptr [bx + si], al              
  1525  add byte ptr [bx + si], al              
  1527  add byte ptr [bx + si], al              
  1529  add byte ptr [si], dl                   
  152B  add byte ptr [bp + di], al              
  152D  add byte ptr [0x200], ah                
  1531  add byte ptr [bx], dh                   
  1534  xor byte ptr [bx + si], al              
  1536  cmp al, 0                               
  1538  add byte ptr [bx + si], al              
  153A  add byte ptr [bx + si], al              
  153C  add byte ptr [bx + si], al              
  153E  add byte ptr [bx + si], al              
  1540  add byte ptr [bx + si], al              
  1542  add byte ptr [bx + si], al              
  1544  add al, byte ptr [bx + si]              
  1546  add al, byte ptr [bx + si]              
  1548  db 0xff                                 
  1549  inc word ptr [bx + si]                  
  154B  add byte ptr [di], al                   
  154D  add byte ptr [bx + si], al              
  1550  arpl word ptr [bx + 0x72], ax           ; "tl."
  1553  popaw                                   
  1554  jo 0x15be                               
  1556  imul sp, word ptr [bp + di], 0xff00     ; seg2:22DD
  155B  inc word ptr [bx + si]                  
  155D  add byte ptr [bx + si], al              
  155F  add byte ptr [bp + di], al              
  1561  add byte ptr [bx + si], al              
  1563  add byte ptr [bx + si], al              
  1565  add byte ptr [bx + si], al              
  1567  add byte ptr [bx + si], al              
  1569  add byte ptr [bx + si], al              
  156B  add byte ptr [bx + si], al              
  156D  add byte ptr [si + 0x300], al           
  1571  add byte ptr [0x200], ah                
  1575  add byte ptr [bx], dh                   
  1578  sub al, 0                               
  157A  cmp byte ptr [bx + si], al              
  157C  add byte ptr [bx + si], al              
  157E  add byte ptr [bx + si], al              
  1580  add byte ptr [bx + si], al              
  1582  add byte ptr [bx + si], al              
L_1584:
  1584  add byte ptr [bx + si], al              
  1586  add byte ptr [bx + si], al              
  1588  add ax, word ptr [bx + si]              
  158A  add ax, word ptr [bx + si]              
  158C  db 0xff                                 
  158D  inc word ptr [bx + si]                  
  158F  add byte ptr [di], al                   
  1591  add byte ptr [si], bh                   
  1593  add byte ptr [bp + di + 0x41], ah       
  1596  jo 0x160a                               
  1598  add byte ptr [bx + si], al              
  159A  db 0xff                                 
  159B  inc word ptr [bx + si]                  
  159D  add byte ptr [bx + si], al              
  159F  add byte ptr [bp + di], al              
  15A1  add byte ptr [bx + si], al              
  15A3  add byte ptr [bx + si], al              
  15A5  add byte ptr [bx + si], al              
  15A7  add byte ptr [bx + si], al              
  15A9  add byte ptr [bx + si], al              
  15AB  add byte ptr [bx + si], al              
  15AD  add byte ptr [si], dh                   
  15B0  add ax, word ptr [bx + si]              
  15B2  add byte ptr es:[bp + si], al           
  15B5  add byte ptr [bx], dh                   
  15B8  add byte ptr cs:[bp + si], bh           
  15BB  add byte ptr [bx + si], al              
  15BD  add byte ptr [bx + si], al              
  15BF  add byte ptr [bx + si], al              
  15C1  add byte ptr [bx + si], al              
  15C3  add byte ptr [bx + si], al              
  15C5  add byte ptr [bx + si], al              
  15C7  add byte ptr [bp + si], al              
  15C9  add byte ptr [bp + si], al              
  15CB  add bh, bh                              ; cMonth::Destroy
  15CD  inc word ptr [bx + si]                  
  15CF  add byte ptr [di], al                   
  15D1  add byte ptr [0x6300], bh               
  15D5  dec bp                                  
  15D6  outsw dx, word ptr [si]                 
  15D7  outsb dx, byte ptr [si]                 
  15D8  je 0x1642                               
  15DA  add byte ptr [bx + si], al              
  15DC  db 0xff                                 
  15DD  inc word ptr [bx + si]                  
  15DF  add byte ptr [bx + si], al              
  15E1  add byte ptr [bp + di], al              
  15E3  add byte ptr [bx + si], al              
  15E5  add byte ptr [bx + si], al              
  15E7  add byte ptr [bx + si], al              
  15E9  add byte ptr [bx + si], al              
  15EB  add byte ptr [bx + si], al              
  15ED  add byte ptr [bx + si], al              
  15EF  add byte ptr [si - 0x6f30], cl          
  15F3  inc bp                                  
  15F4  push bp                                 
  15F5  mov bp, sp                              
  15F7  push ds                                 
  15F8  mov ds, ax                              
  15FA  push si                                 
  15FB  push di                                 
  15FC  push word ptr [bp + 8]                  
  15FF  push word ptr [bp + 6]                  
  1602  lcall 0, 0xffff                         ; cMonth::Init
  1607  add sp, 4                               
L_160A:
  160A  les bx, ptr [bp + 6]                    
  160D  mov word ptr es:[bx + 0x76], 0          
  1613  mov word ptr es:[bx + 0x74], 0          
  1619  mov word ptr es:[bx + 0x7a], 0          
  161F  mov word ptr es:[bx + 0x78], 0          
  1625  pop di                                  
  1626  pop si                                  
  1627  pop ds                                  
  1628  pop bp                                  
  1629  dec bp                                  
  162A  retf                                    

;--- sub_6_162B (seg6:162B) ------------------------------
  162B  db 0xff                                 
  162C  inc word ptr [bx + si]                  
  162E  add byte ptr [bx - 0x5e0], al           
  1632  inc word ptr [bx + si]                  
  1634  add byte ptr [bx + si], al              
  1636  add byte ptr [bx + si], al              
  1638  add bh, bh                              ; seg6:12AA
  163A  inc word ptr [bx + si]                  
  163C  add byte ptr [bx - 0x9e0], al           
  1640  inc word ptr [bx + si]                  
L_1642:
  1642  add byte ptr [bx + si], al              
  1644  add byte ptr [bx + si], al              
  1646  add byte ptr [bx + si], al              
  1648  add byte ptr [bx + si], al              
  164A  add al, bl                              
  164C  inc word ptr [bx + si]                  
  164E  add byte ptr [di], al                   
  1650  add byte ptr [bx + si], al              
  1652  add bh, bh                              
  1654  inc word ptr [0x500]                    
  1658  add byte ptr [bx + si], al              
  165A  add bh, bh                              ; seg6:162B
  165C  inc word ptr [bx + si]                  
  165E  add byte ptr [di], al                   
  1660  add byte ptr [bx + si], al              
  1662  add bh, bh                              
  1664  call word ptr [0x500]                   
  1668  add byte ptr [bx + si], al              
  166A  add bh, bh                              ; seg6:1639
  166C  dec word ptr [si - 0x6f30]              
  1670  inc bp                                  
  1671  push bp                                 
  1672  mov bp, sp                              
  1674  push ds                                 
  1675  mov ds, ax                              
  1677  sub sp, 0x26                            
  167A  push si                                 
  167B  push di                                 
  167C  mov ax, 0xffff                          ; SEG cAug::vf0
  167F  mov bx, 0xffff                          ; seg6:1647
  1682  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1687  push word ptr [bp + 8]                  
  168A  push word ptr [bp + 6]                  
  168D  lcall 0, 0xffff                         ; cMonth::CreateMembers
  1692  add sp, 4                               
  1695  les bx, ptr [bp + 6]                    
  1698  mov word ptr es:[bx + 0xe], 0x1f40      
  169E  push 0xc                                
  16A0  lcall 0, 0xffff                         ; operator_new
  16A5  pop cx                                  
  16A6  mov word ptr [bp - 4], dx               
  16A9  mov word ptr [bp - 6], ax               
  16AC  or ax, dx                               
  16AE  je 0x16ed                               
  16B0  mov word ptr [bp - 0x1c], 0xe           
  16B5  les bx, ptr [bp - 6]                    
  16B8  mov word ptr es:[bx + 2], 0x82c9        
  16BE  add word ptr ss:[0x10], 1               
  16C4  adc word ptr ss:[0x12], 0               
  16CA  mov word ptr es:[bx + 2], 0x85a2        
  16D0  add word ptr ss:[0x10], 1               
  16D6  adc word ptr ss:[0x12], 0               
  16DC  sub word ptr ss:[0x10], 2               
  16E2  sbb word ptr ss:[0x12], 0               
  16E8  mov word ptr [bp - 0x1c], 6             
L_16ED:
  16ED  mov dx, word ptr [bp - 4]               
  16F0  mov ax, word ptr [bp - 6]               
  16F3  push dx                                 
  16F4  push ax                                 
  16F5  lcall 0, 0xffff                         ; ConstructObject
  16FA  add sp, 4                               
  16FD  les bx, ptr [bp + 6]                    
  1700  mov word ptr es:[bx + 0x76], dx         
  1704  mov word ptr es:[bx + 0x74], ax         
  1708  push 0xc                                
  170A  lcall 0, 0xffff                         ; operator_new
  170F  pop cx                                  
  1710  mov word ptr [bp - 8], dx               
  1713  mov word ptr [bp - 0xa], ax             
  1716  or ax, dx                               
  1718  je 0x1757                               
  171A  mov word ptr [bp - 0x1c], 0x1e          
  171F  les bx, ptr [bp - 0xa]                  
  1722  mov word ptr es:[bx + 2], 0x82c9        
  1728  add word ptr ss:[0x10], 1               
  172E  adc word ptr ss:[0x12], 0               
  1734  mov word ptr es:[bx + 2], 0x85a2        
  173A  add word ptr ss:[0x10], 1               
  1740  adc word ptr ss:[0x12], 0               
  1746  sub word ptr ss:[0x10], 2               
  174C  sbb word ptr ss:[0x12], 0               
  1752  mov word ptr [bp - 0x1c], 0x16          
L_1757:
  1757  mov dx, word ptr [bp - 8]               
  175A  mov ax, word ptr [bp - 0xa]             
  175D  push dx                                 
  175E  push ax                                 
  175F  lcall 0, 0xffff                         ; ConstructObject
  1764  add sp, 4                               
  1767  les bx, ptr [bp + 6]                    
  176A  mov word ptr es:[bx + 0x7a], dx         
  176E  mov word ptr es:[bx + 0x78], ax         
  1772  mov ax, word ptr [bp - 0x28]            
  1775  mov word ptr ss:[0x14], ax              
  1779  pop di                                  
  177A  pop si                                  
  177B  lea sp, [bp - 2]                        
  177E  pop ds                                  
  177F  pop bp                                  
  1780  dec bp                                  
  1781  retf                                    

;--- cAug::vf7 (seg6:1782) ------------------------------
  1782  mov ax, ss                              
  1784  nop                                     
  1785  inc bp                                  
  1786  push bp                                 
  1787  mov bp, sp                              
  1789  push ds                                 
  178A  mov ds, ax                              
  178C  push si                                 
  178D  push di                                 
  178E  push word ptr [bp + 0xc]                
  1791  push word ptr [bp + 0xa]                
  1794  push word ptr [bp + 8]                  
  1797  push word ptr [bp + 6]                  
  179A  lcall 0, 0xffff                         ; cMonth::AttachArt
  179F  add sp, 8                               
  17A2  les bx, ptr [bp + 6]                    
  17A5  push word ptr es:[bx + 0x2e]            
  17A9  push word ptr es:[bx + 0x2c]            
  17AD  push 0x1f40                             
  17B0  push word ptr es:[bx + 0x32]            
  17B4  push word ptr es:[bx + 0x30]            
  17B8  lcall 0, 0xffff                         ; cArtFile::LoadColorList
  17BD  add sp, 0xa                             
  17C0  les bx, ptr [bp + 6]                    
  17C3  push word ptr es:[bx + 0x3e]            
  17C7  push word ptr es:[bx + 0x3c]            
  17CB  push 0x1f40                             
  17CE  push word ptr es:[bx + 0x32]            
  17D2  push word ptr es:[bx + 0x30]            
  17D6  lcall 0, 0xffff                         ; cArtFile::LoadCycleEvents
  17DB  add sp, 0xa                             
  17DE  les bx, ptr [bp + 6]                    
  17E1  push word ptr es:[bx + 0x3a]            
  17E5  push word ptr es:[bx + 0x38]            
  17E9  push 0x1f40                             
  17EC  push word ptr es:[bx + 0x32]            
  17F0  push word ptr es:[bx + 0x30]            
  17F4  lcall 0, 0xffff                         ; cArtFile::LoadEventList
  17F9  add sp, 0xa                             
  17FC  les bx, ptr [bp + 6]                    
  17FF  push word ptr es:[bx + 0x46]            
  1803  push word ptr es:[bx + 0x44]            
  1807  push 0x1f42                             
  180A  push word ptr es:[bx + 0x32]            
  180E  push word ptr es:[bx + 0x30]            
  1812  lcall 0, 0xffff                         ; cArtFile::LoadImage
  1817  add sp, 0xa                             
  181A  pop di                                  
  181B  pop si                                  
  181C  pop ds                                  
  181D  pop bp                                  
  181E  dec bp                                  
  181F  retf                                    

;--- cAug::vf2 (seg6:1820) ------------------------------
  1820  mov ax, ss                              
  1822  nop                                     
  1823  inc bp                                  
  1824  push bp                                 
  1825  mov bp, sp                              
  1827  push ds                                 
  1828  mov ds, ax                              
  182A  push si                                 
  182B  push di                                 
  182C  sub word ptr ss:[0x10], 1               
  1832  sbb word ptr ss:[0x12], 0               
  1838  mov ax, word ptr [bp + 6]               
  183B  or ax, word ptr [bp + 8]                
  183E  jne 0x1843                              
  1840  jmp 0x18c5                              
L_1843:
  1843  les bx, ptr [bp + 6]                    
  1846  mov word ptr es:[bx + 2], 0x85ba        
  184C  mov ax, word ptr es:[bx + 0x74]         
  1850  or ax, word ptr es:[bx + 0x76]          
  1854  je 0x1875                               
  1856  push word ptr es:[bx + 0x76]            
  185A  push word ptr es:[bx + 0x74]            
  185E  lcall 0, 0xffff                         ; operator_delete_far
  1863  add sp, 4                               
  1866  les bx, ptr [bp + 6]                    
  1869  mov word ptr es:[bx + 0x76], 0          
  186F  mov word ptr es:[bx + 0x74], 0          
L_1875:
  1875  les bx, ptr [bp + 6]                    
  1878  mov ax, word ptr es:[bx + 0x78]         
  187C  or ax, word ptr es:[bx + 0x7a]          
  1880  je 0x18a1                               
  1882  push word ptr es:[bx + 0x7a]            
  1886  push word ptr es:[bx + 0x78]            
  188A  lcall 0, 0xffff                         ; operator_delete_far
  188F  add sp, 4                               
  1892  les bx, ptr [bp + 6]                    
  1895  mov word ptr es:[bx + 0x7a], 0          
  189B  mov word ptr es:[bx + 0x78], 0          
L_18A1:
  18A1  push 0                                  
  18A3  push word ptr [bp + 8]                  
  18A6  push word ptr [bp + 6]                  
  18A9  lcall 0, 0xffff                         ; cMonth::Destroy
  18AE  add sp, 6                               
  18B1  test byte ptr [bp + 0xa], 1             
  18B5  je 0x18c5                               
  18B7  push word ptr [bp + 8]                  
  18BA  push word ptr [bp + 6]                  
  18BD  lcall 0, 0xffff                         ; operator_delete
  18C2  add sp, 4                               
L_18C5:
  18C5  pop di                                  
  18C6  pop si                                  
  18C7  pop ds                                  
  18C8  pop bp                                  
  18C9  dec bp                                  
  18CA  retf                                    

;--- sub_6_18CB (seg6:18CB) ------------------------------
  18CB  db 0xff                                 
  18CC  inc word ptr [bx + si]                  
  18CE  add byte ptr [bx - 0x5e0], al           
  18D2  inc word ptr [bx + si]                  
  18D4  add byte ptr [bx + si], al              
  18D6  add byte ptr [bx + si], al              
  18D8  add bh, bh                              ; seg6:1D72
  18DA  inc word ptr [bx + si]                  
  18DC  add byte ptr [bx - 0x9e0], al           
  18E0  inc word ptr [bx + si]                  
  18E2  add byte ptr [bx + si], al              
  18E4  add byte ptr [bx + si], al              
  18E6  add byte ptr [bx + si], al              
  18E8  add byte ptr [bx + si], al              
  18EA  add al, bl                              
  18EC  inc word ptr [bx + si]                  
  18EE  add byte ptr [di], al                   
  18F0  add byte ptr [bx + si], al              
  18F2  add bh, bh                              
  18F4  inc word ptr [0x500]                    
  18F8  add byte ptr [bx + si], al              
  18FA  add bh, bh                              ; seg6:18CB
  18FC  inc word ptr [bx + si]                  
  18FE  add byte ptr [di], al                   
  1900  add byte ptr [bx + si], al              
  1902  add bh, bh                              
  1904  call word ptr [0x500]                   
  1908  add byte ptr [bx + si], al              
  190A  add bh, bh                              ; seg6:18D9
  190C  dec word ptr [si - 0x6f30]              
  1910  inc bp                                  
  1911  push bp                                 
  1912  mov bp, sp                              
  1914  push ds                                 
  1915  mov ds, ax                              
  1917  sub sp, 0x4c                            ; "orland C++ - Copyright 1994 Borland Intl."
  191A  push si                                 
  191B  push di                                 
  191C  mov ax, 0xffff                          ; SEG cAug::vf0
  191F  mov bx, 0xffff                          ; seg6:18E7
  1922  lcall 0, 0xffff                         ; rtl_push_unwind_frame
  1927  mov word ptr [bp - 0x2a], 0             
  192C  mov word ptr [bp - 0x2c], 0             
  1931  mov word ptr [bp - 0x2e], 0             
  1936  mov word ptr [bp - 0x30], 0             
  193B  push ss                                 
  193C  lea ax, [bp - 0x4e]                     ; "land C++ - Copyright 1994 Borland Intl."
  193F  push ax                                 
  1940  lcall 0, 0xffff                         ; PushErrorFrame
  1945  add sp, 4                               
  1948  push ss                                 
  1949  lea ax, [bp - 0x4c]                     ; "orland C++ - Copyright 1994 Borland Intl."
  194C  push ax                                 
  194D  lcall 0, 0xffff                         ; rtl_setjmp
  1952  or ax, ax                               
  1954  je 0x1959                               
  1956  jmp 0x1b1f                              
L_1959:
  1959  push word ptr [bp + 0xc]                
  195C  push word ptr [bp + 0xa]                
  195F  lcall 0, 0xffff                         ; cArtEvent::Kind
  1964  add sp, 4                               
  1967  cmp ax, 0x19                            
  196A  jne 0x196f                              
  196C  jmp 0x1a3d                              
L_196F:
  196F  cmp ax, 0x1a                            
  1972  je 0x1977                               
  1974  jmp 0x1b02                              
L_1977:
  1977  push 0x48                               
  1979  lcall 0, 0xffff                         ; operator_new
  197E  pop cx                                  
  197F  mov word ptr [bp - 4], dx               
  1982  mov word ptr [bp - 6], ax               
  1985  or ax, dx                               
  1987  je 0x19d8                               
  1989  mov word ptr [bp - 0x1c], 0xe           
  198E  les bx, ptr [bp - 6]                    
  1991  mov word ptr es:[bx + 2], 0x82c9        
  1997  add word ptr ss:[0x10], 1               
  199D  adc word ptr ss:[0x12], 0               
  19A3  mov word ptr es:[bx + 2], 0x853a        
  19A9  add word ptr ss:[0x10], 1               
  19AF  adc word ptr ss:[0x12], 0               
  19B5  mov word ptr es:[bx + 2], 0x84be        
  19BB  add word ptr ss:[0x10], 1               
  19C1  adc word ptr ss:[0x12], 0               
  19C7  sub word ptr ss:[0x10], 3               
  19CD  sbb word ptr ss:[0x12], 0               
  19D3  mov word ptr [bp - 0x1c], 6             
L_19D8:
  19D8  mov dx, word ptr [bp - 4]               
  19DB  mov ax, word ptr [bp - 6]               
  19DE  push dx                                 
  19DF  push ax                                 
  19E0  lcall 0, 0xffff                         ; ConstructObject
  19E5  add sp, 4                               
  19E8  mov word ptr [bp - 0x2a], dx            
  19EB  mov word ptr [bp - 0x2c], ax            
  19EE  push word ptr [bp + 0xc]                
  19F1  push word ptr [bp + 0xa]                
  19F4  les bx, ptr [bp + 6]                    
  19F7  push word ptr es:[bx + 0x32]            
  19FB  push word ptr es:[bx + 0x30]            
  19FF  push word ptr [bp + 8]                  
  1A02  push bx                                 
  1A03  push dx                                 
  1A04  push ax                                 
  1A05  lcall 0, 0xffff                         ; cGraphic::Attach
  1A0A  add sp, 0x10                            
  1A0D  push word ptr [bp + 0x10]               
  1A10  push word ptr [bp + 0xe]                
  1A13  push word ptr [bp - 0x2a]               
  1A16  push word ptr [bp - 0x2c]               
  1A19  lcall 0, 0xffff                         ; cMovImag::Spawn
  1A1E  add sp, 8                               
  1A21  push word ptr [bp - 0x2a]               
  1A24  push word ptr [bp - 0x2c]               
  1A27  les bx, ptr [bp + 6]                    
  1A2A  push word ptr es:[bx + 0x76]            
  1A2E  push word ptr es:[bx + 0x74]            
  1A32  lcall 0, 0xffff                         ; cList::Append
  1A37  add sp, 8                               
  1A3A  jmp 0x1b18                              
L_1A3D:
  1A3D  push 0x48                               
  1A3F  lcall 0, 0xffff                         ; operator_new
  1A44  pop cx                                  
  1A45  mov word ptr [bp - 8], dx               
  1A48  mov word ptr [bp - 0xa], ax             
  1A4B  or ax, dx                               
  1A4D  je 0x1a9e                               
  1A4F  mov word ptr [bp - 0x1c], 0x1e          
  1A54  les bx, ptr [bp - 0xa]                  
  1A57  mov word ptr es:[bx + 2], 0x82c9        
  1A5D  add word ptr ss:[0x10], 1               
  1A63  adc word ptr ss:[0x12], 0               
  1A69  mov word ptr es:[bx + 2], 0x853a        
  1A6F  add word ptr ss:[0x10], 1               
  1A75  adc word ptr ss:[0x12], 0               
  1A7B  mov word ptr es:[bx + 2], 0x84be        
  1A81  add word ptr ss:[0x10], 1               
  1A87  adc word ptr ss:[0x12], 0               
  1A8D  sub word ptr ss:[0x10], 3               
  1A93  sbb word ptr ss:[0x12], 0               
  1A99  mov word ptr [bp - 0x1c], 0x16          
L_1A9E:
  1A9E  mov dx, word ptr [bp - 8]               
  1AA1  mov ax, word ptr [bp - 0xa]             
  1AA4  push dx                                 
  1AA5  push ax                                 
  1AA6  lcall 0, 0xffff                         ; ConstructObject
  1AAB  add sp, 4                               
  1AAE  mov word ptr [bp - 0x2e], dx            
  1AB1  mov word ptr [bp - 0x30], ax            
  1AB4  push word ptr [bp + 0xc]                
  1AB7  push word ptr [bp + 0xa]                
  1ABA  les bx, ptr [bp + 6]                    
  1ABD  push word ptr es:[bx + 0x32]            
  1AC1  push word ptr es:[bx + 0x30]            
  1AC5  push word ptr [bp + 8]                  
  1AC8  push bx                                 
  1AC9  push dx                                 
  1ACA  push ax                                 
  1ACB  lcall 0, 0xffff                         ; cGraphic::Attach
  1AD0  add sp, 0x10                            
  1AD3  push word ptr [bp + 0x10]               
  1AD6  push word ptr [bp + 0xe]                
  1AD9  push word ptr [bp - 0x2e]               
  1ADC  push word ptr [bp - 0x30]               
  1ADF  lcall 0, 0xffff                         ; cMovImag::Spawn
  1AE4  add sp, 8                               
  1AE7  push word ptr [bp - 0x2e]               
  1AEA  push word ptr [bp - 0x30]               
  1AED  les bx, ptr [bp + 6]                    
  1AF0  push word ptr es:[bx + 0x7a]            
  1AF4  push word ptr es:[bx + 0x78]            
  1AF8  lcall 0, 0xffff                         ; cList::Append
  1AFD  add sp, 8                               
  1B00  jmp 0x1b18                              
L_1B02:
  1B02  mov ax, word ptr [bp + 0xa]             
  1B05  or ax, word ptr [bp + 0xc]              
  1B08  je 0x1b18                               
  1B0A  push word ptr [bp + 0xc]                
  1B0D  push word ptr [bp + 0xa]                
  1B10  lcall 0, 0xffff                         ; operator_delete_far
  1B15  add sp, 4                               
L_1B18:
  1B18  lcall 0, 0xffff                         ; PopErrorFrame
  1B1D  jmp 0x1b6a                              
L_1B1F:
  1B1F  mov ax, word ptr [bp - 0x2c]            
  1B22  or ax, word ptr [bp - 0x2a]             
  1B25  je 0x1b35                               
  1B27  push word ptr [bp - 0x2a]               
  1B2A  push word ptr [bp - 0x2c]               
  1B2D  lcall 0, 0xffff                         ; operator_delete_far
  1B32  add sp, 4                               
L_1B35:
  1B35  mov ax, word ptr [bp - 0x30]            
  1B38  or ax, word ptr [bp - 0x2e]             
  1B3B  je 0x1b4b                               
  1B3D  push word ptr [bp - 0x2e]               
  1B40  push word ptr [bp - 0x30]               
  1B43  lcall 0, 0xffff                         ; operator_delete_far
  1B48  add sp, 4                               
L_1B4B:
  1B4B  cmp byte ptr [bp - 0x4d], 0             ; "rland C++ - Copyright 1994 Borland Intl."
  1B4F  je 0x1b6a                               
  1B51  lcall 0, 0xffff                         ; PopErrorFrame
  1B56  push word ptr [0x9860]                  
  1B5A  push word ptr [0x985e]                  
  1B5E  push word ptr [0x985c]                  
  1B62  lcall 0, 0xffff                         ; rtl_throw_helper
  1B67  add sp, 6                               
L_1B6A:
  1B6A  mov ax, word ptr [bp - 0x28]            
  1B6D  mov word ptr ss:[0x14], ax              
  1B71  pop di                                  
  1B72  pop si                                  
  1B73  lea sp, [bp - 2]                        
  1B76  pop ds                                  
  1B77  pop bp                                  
  1B78  dec bp                                  
  1B79  retf                                    

;--- cAug::vf6 (seg6:1B7A) ------------------------------
  1B7A  mov ax, ss                              
  1B7C  nop                                     
  1B7D  inc bp                                  
  1B7E  push bp                                 
  1B7F  mov bp, sp                              
  1B81  push ds                                 
  1B82  mov ds, ax                              
  1B84  sub sp, 4                               
  1B87  push si                                 
  1B88  push di                                 
  1B89  les bx, ptr [bp + 6]                    
  1B8C  push word ptr es:[bx + 0x76]            
  1B90  push word ptr es:[bx + 0x74]            
  1B94  lcall 0, 0xffff                         ; cList::Count
  1B99  add sp, 4                               
  1B9C  mov word ptr [bp - 4], ax               
  1B9F  mov word ptr [bp - 6], 0                
  1BA4  jmp 0x1bcf                              
L_1BA6:
  1BA6  push word ptr [bp - 6]                  
  1BA9  les bx, ptr [bp + 6]                    
  1BAC  push word ptr es:[bx + 0x76]            
  1BB0  push word ptr es:[bx + 0x74]            
  1BB4  les bx, ptr es:[bx + 0x74]              
  1BB8  mov bx, word ptr es:[bx + 2]            
  1BBC  lcall [bx + 0xc]                        
  1BBF  add sp, 6                               
  1BC2  push dx                                 
  1BC3  push ax                                 
  1BC4  lcall 0, 0xffff                         ; cMovImag::Draw
  1BC9  add sp, 4                               
  1BCC  inc word ptr [bp - 6]                   
L_1BCF:
  1BCF  mov ax, word ptr [bp - 6]               
  1BD2  cmp ax, word ptr [bp - 4]               
  1BD5  jl 0x1ba6                               
  1BD7  les bx, ptr [bp + 6]                    
  1BDA  push word ptr es:[bx + 0x7a]            
  1BDE  push word ptr es:[bx + 0x78]            
  1BE2  lcall 0, 0xffff                         ; cList::Count
  1BE7  add sp, 4                               
  1BEA  mov word ptr [bp - 4], ax               
  1BED  mov word ptr [bp - 6], 0                
  1BF2  jmp 0x1c1d                              
L_1BF4:
  1BF4  push word ptr [bp - 6]                  
  1BF7  les bx, ptr [bp + 6]                    
  1BFA  push word ptr es:[bx + 0x7a]            
  1BFE  push word ptr es:[bx + 0x78]            
  1C02  les bx, ptr es:[bx + 0x78]              
  1C06  mov bx, word ptr es:[bx + 2]            
  1C0A  lcall [bx + 0xc]                        
  1C0D  add sp, 6                               
  1C10  push dx                                 
  1C11  push ax                                 
  1C12  lcall 0, 0xffff                         ; cMovImag::Draw
  1C17  add sp, 4                               
  1C1A  inc word ptr [bp - 6]                   
L_1C1D:
  1C1D  mov ax, word ptr [bp - 6]               
  1C20  cmp ax, word ptr [bp - 4]               
  1C23  jl 0x1bf4                               
  1C25  pop di                                  
  1C26  pop si                                  
  1C27  pop cx                                  
  1C28  pop cx                                  
  1C29  pop ds                                  
  1C2A  pop bp                                  
  1C2B  dec bp                                  
  1C2C  retf                                    

;--- cAug::vf9 (seg6:1C2D) ------------------------------
  1C2D  mov ax, ss                              
  1C2F  nop                                     
  1C30  inc bp                                  
  1C31  push bp                                 
  1C32  mov bp, sp                              
  1C34  push ds                                 
  1C35  mov ds, ax                              
  1C37  push si                                 
  1C38  push di                                 
  1C39  les bx, ptr [bp + 6]                    
  1C3C  push word ptr es:[bx + 0x76]            
  1C40  push word ptr es:[bx + 0x74]            
  1C44  lcall 0, 0xffff                         ; cList::Clear
  1C49  add sp, 4                               
  1C4C  les bx, ptr [bp + 6]                    
  1C4F  push word ptr es:[bx + 0x7a]            
  1C53  push word ptr es:[bx + 0x78]            
  1C57  lcall 0, 0xffff                         ; cList::Clear
  1C5C  add sp, 4                               
  1C5F  push word ptr [bp + 8]                  
  1C62  push word ptr [bp + 6]                  
  1C65  lcall 0, 0xffff                         ; cMonth::InvalidateScene
  1C6A  add sp, 4                               
  1C6D  pop di                                  
  1C6E  pop si                                  
  1C6F  pop ds                                  
  1C70  pop bp                                  
  1C71  dec bp                                  
  1C72  retf                                    

;--- cAug::vf10 (seg6:1C73) ------------------------------
  1C73  mov ax, ss                              
  1C75  nop                                     
  1C76  inc bp                                  
  1C77  push bp                                 
  1C78  mov bp, sp                              
  1C7A  push ds                                 
  1C7B  mov ds, ax                              
  1C7D  sub sp, 4                               
  1C80  push si                                 
  1C81  push di                                 
  1C82  les bx, ptr [bp + 6]                    
  1C85  push word ptr es:[bx + 0x76]            
  1C89  push word ptr es:[bx + 0x74]            
  1C8D  lcall 0, 0xffff                         ; cList::Count
  1C92  add sp, 4                               
  1C95  mov word ptr [bp - 6], ax               
  1C98  mov word ptr [bp - 4], 0                
  1C9D  jmp 0x1cee                              
L_1C9F:
  1C9F  push word ptr [bp + 0xc]                
  1CA2  push word ptr [bp + 0xa]                
  1CA5  push word ptr [bp - 4]                  
  1CA8  les bx, ptr [bp + 6]                    
  1CAB  push word ptr es:[bx + 0x76]            
  1CAF  push word ptr es:[bx + 0x74]            
  1CB3  les bx, ptr es:[bx + 0x74]              
  1CB7  mov bx, word ptr es:[bx + 2]            
  1CBB  lcall [bx + 0xc]                        
  1CBE  add sp, 6                               
  1CC1  push dx                                 
  1CC2  push ax                                 
  1CC3  lcall 0, 0xffff                         ; cMovImag::Tick
  1CC8  add sp, 8                               
  1CCB  or ax, ax                               
  1CCD  jne 0x1ceb                              
  1CCF  push word ptr [bp - 4]                  
  1CD2  les bx, ptr [bp + 6]                    
  1CD5  push word ptr es:[bx + 0x76]            
  1CD9  push word ptr es:[bx + 0x74]            
  1CDD  lcall 0, 0xffff                         ; cList::RemoveAt
  1CE2  add sp, 6                               
  1CE5  dec word ptr [bp - 4]                   
  1CE8  dec word ptr [bp - 6]                   
L_1CEB:
  1CEB  inc word ptr [bp - 4]                   
L_1CEE:
  1CEE  mov ax, word ptr [bp - 4]               
  1CF1  cmp ax, word ptr [bp - 6]               
  1CF4  jl 0x1c9f                               
  1CF6  les bx, ptr [bp + 6]                    
  1CF9  push word ptr es:[bx + 0x7a]            
  1CFD  push word ptr es:[bx + 0x78]            
  1D01  lcall 0, 0xffff                         ; cList::Count
  1D06  add sp, 4                               
  1D09  mov word ptr [bp - 6], ax               
  1D0C  mov word ptr [bp - 4], 0                
  1D11  jmp 0x1d62                              
L_1D13:
  1D13  push word ptr [bp + 0xc]                
  1D16  push word ptr [bp + 0xa]                
  1D19  push word ptr [bp - 4]                  
  1D1C  les bx, ptr [bp + 6]                    
  1D1F  push word ptr es:[bx + 0x7a]            
  1D23  push word ptr es:[bx + 0x78]            
  1D27  les bx, ptr es:[bx + 0x78]              
  1D2B  mov bx, word ptr es:[bx + 2]            
  1D2F  lcall [bx + 0xc]                        
  1D32  add sp, 6                               
  1D35  push dx                                 
  1D36  push ax                                 
  1D37  lcall 0, 0xffff                         ; cMovImag::Tick
  1D3C  add sp, 8                               
  1D3F  or ax, ax                               
  1D41  jne 0x1d5f                              
  1D43  push word ptr [bp - 4]                  
  1D46  les bx, ptr [bp + 6]                    
  1D49  push word ptr es:[bx + 0x7a]            
  1D4D  push word ptr es:[bx + 0x78]            
  1D51  lcall 0, 0xffff                         ; cList::RemoveAt
  1D56  add sp, 6                               
  1D59  dec word ptr [bp - 4]                   
  1D5C  dec word ptr [bp - 6]                   
L_1D5F:
  1D5F  inc word ptr [bp - 4]                   
L_1D62:
  1D62  mov ax, word ptr [bp - 4]               
  1D65  cmp ax, word ptr [bp - 6]               
  1D68  jl 0x1d13                               
  1D6A  pop di                                  
  1D6B  pop si                                  
  1D6C  pop cx                                  
  1D6D  pop cx                                  
  1D6E  pop ds                                  
  1D6F  pop bp                                  
  1D70  dec bp                                  
  1D71  retf                                    

;--- sub_6_1D72 (seg6:1D72) ------------------------------
  1D72  add al, 0                               
  1D74  nop                                     
  1D75  and byte ptr [bp + si], cl              
  1D77  add bh, bh                              ; seg6:1454
  1D79  inc word ptr [bx + si]                  
  1D7B  add byte ptr [bp + di + 0x4d], ah       ; "rland C++ - Copyright 1994 Borland Intl."
  1D7E  outsw dx, word ptr [si]                 
  1D7F  jbe 0x1dca                              
  1D81  insw word ptr es:[di], dx               
  1D82  popaw                                   
  1D83  and byte ptr [edx], ch                  
  1D86  add byte ptr [si], bh                   
  1D89  add ax, word ptr [bx + si]              
  1D8B  add byte ptr es:[bp + si], al           
  1D8E  add byte ptr [bx], dh                   
  1D91  sub al, 0                               
  1D93  cmp byte ptr [bx + si], al              
  1D95  add byte ptr [bx + si], al              
  1D97  add byte ptr [bx + si], al              
  1D99  add byte ptr [bx + si], al              
  1D9B  add byte ptr [bx + si], al              
  1D9D  add byte ptr [bx + si], al              
  1D9F  add byte ptr [bx + si], al              
  1DA1  add ax, word ptr [bx + si]              
  1DA3  add ax, word ptr [bx + si]              
  1DA5  db 0xff                                 
  1DA6  inc word ptr [bx + si]                  
  1DA8  add byte ptr [di], al                   
  1DAA  add byte ptr [si], bh                   
  1DAC  add byte ptr [bp + di + 0x41], ah       
  1DAF  jne 0x1e18                              
  1DB1  add byte ptr [bx + si], al              
  1DB3  db 0xff                                 
  1DB4  inc word ptr [bx + si]                  
  1DB6  add byte ptr [bx + si], al              
  1DB8  add byte ptr [bp + di], al              
  1DBA  add byte ptr [bx + si], al              
  1DBC  add byte ptr [bx + si], al              
  1DBE  add byte ptr [bx + si], al              
  1DC0  add byte ptr [bx + si], al              
  1DC2  add byte ptr [bx + si], al              
  1DC4  add byte ptr [bx + si], al              
  1DC6  db 0x00                                 
