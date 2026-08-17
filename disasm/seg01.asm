; ================ SEGMENT 1 (CODE) len=0x1CC2 file=0x800 ================

;--- rtl_startup (seg1:0000) ------------------------------
  0000  push bx                                 
  0001  push cx                                 
  0002  push es                                 
  0003  xor ax, ax                              
  0005  push ax                                 
  0006  lcall 0, 0xffff                         ; rtl_init_eh_context
  000B  pop ax                                  
  000C  pop es                                  
  000D  pop cx                                  
  000E  pop bx                                  
  000F  lcall 0, 0xffff                         ; KERNEL.InitTask
  0014  or ax, ax                               
  0016  jne 0x1b                                
  0018  jmp 0xe6                                
L_001B:
  001B  mov word ptr ss:[0x14], 0xffff          
  0022  mov word ptr [0x38], es                 
  0026  mov word ptr [0x3e], bx                 
  002A  mov word ptr [0x3c], si                 
  002E  mov word ptr [0x3a], di                 
  0032  mov word ptr [0x40], dx                 
  0036  xor ax, ax                              
  0038  push ds                                 
  0039  pop es                                  
  003A  mov di, 0x8eae                          
  003D  mov cx, 0x98ea                          
  0040  sub cx, di                              
  0042  cld                                     
  0043  rep stosb byte ptr es:[di], al          
  0045  xor ax, ax                              
  0047  push ax                                 
  0048  lcall 0, 0xffff                         ; KERNEL.WaitEvent
  004D  push word ptr [0x3a]                    
  0051  lcall 0, 0xffff                         ; USER.InitApp
  0056  or ax, ax                               
  0058  jne 0x5d                                ; "right 1994 Borland Intl."
  005A  jmp 0xe6                                
L_005D:
  005D  mov ah, 0x30                            
  005F  int 0x21                                
  0061  mov word ptr [0x42], ax                 
  0064  lcall 0, 0xffff                         ; KERNEL.GetWinFlags
  0069  test ax, 1                              
  006C  je 0x74                                 
  006E  mov word ptr [0x32], 8                  
L_0074:
  0074  test ax, 0x400                          
  0077  je 0x7f                                 
  0079  mov word ptr [0x36], 1                  
L_007F:
  007F  and ax, 0xe                             
  0082  shr ax, 1                               
  0084  test ax, 4                              
  0087  jne 0x8e                                
  0089  or ax, ax                               
  008B  je 0x8e                                 
  008D  inc ax                                  
L_008E:
  008E  mov word ptr [0x34], ax                 
  0091  mov ax, ds                              
  0093  mov es, ax                              
  0095  mov si, 0x8e8a                          
  0098  mov di, 0x8ea2                          
  009B  call 0xf5                               
  009E  push word ptr [0x3a]                    
  00A2  push word ptr [0x3c]                    
  00A6  push word ptr [0x38]                    
  00AA  push word ptr [0x3e]                    
  00AE  push word ptr [0x40]                    
  00B2  lcall 0, 0xffff                         ; WinMain
  00B7  push ax                                 
  00B8  cmp word ptr [0x49], 0                  
  00BD  jne 0xc4                                
  00BF  nop                                     
  00C0  push cs                                 
  00C1  call 0x171b                             
L_00C4:
  00C4  nop                                     
  00C5  push cs                                 
  00C6  call 0x1730                             

;--- rtl_run_exit_list (seg1:00C9) ------------------------------
  00C9  mov ax, ds                              
  00CB  mov es, ax                              
  00CD  push si                                 
  00CE  push di                                 
  00CF  mov si, 0x8ea2                          
  00D2  mov di, 0x8eae                          
  00D5  call 0x139                              
  00D8  pop di                                  
  00D9  pop si                                  
  00DA  retf                                    

;--- sub_1_00DB (seg1:00DB) ------------------------------
  00DB  retf                                    

;--- sub_1_00DC (seg1:00DC) ------------------------------
  00DC  retf                                    

;--- rtl_dos_terminate (seg1:00DD) ------------------------------
  00DD  mov bp, sp                              
  00DF  mov al, byte ptr [bp + 4]               
  00E2  mov ah, 0x4c                            ; "orland C++ - Copyright 1994 Borland Intl."
  00E4  int 0x21                                
L_00E6:
  00E6  mov al, 0xff                            
  00E8  push ax                                 
  00E9  nop                                     
  00EA  push cs                                 
  00EB  call 0x171b                             
  00EE  mov ah, 0x4c                            ; "orland C++ - Copyright 1994 Borland Intl."
  00F0  int 0x21                                

;--- rtl_get_dgroup (seg1:00F2) ------------------------------
  00F2  mov ax, ss                              
  00F4  retf                                    
L_00F5:
  00F5  mov ax, 0x100                           
  00F8  mov dx, di                              
  00FA  mov bx, si                              
L_00FC:
  00FC  cmp bx, di                              
  00FE  je 0x119                                
  0100  cmp byte ptr es:[bx], 0xff              
  0104  je 0x114                                
  0106  mov cl, byte ptr es:[bx + 1]            
  010A  xor ch, ch                              
  010C  cmp cx, ax                              
  010E  jae 0x114                               
  0110  mov ax, cx                              
  0112  mov dx, bx                              
L_0114:
  0114  add bx, 6                               
  0117  jmp 0xfc                                
L_0119:
  0119  cmp dx, di                              
  011B  je 0x138                                
  011D  mov bx, dx                              
  011F  cmp byte ptr es:[bx], 0                 
  0123  mov byte ptr es:[bx], 0xff              
  0127  push es                                 
  0128  je 0x131                                
  012A  lcall es:[bx + 2]                       
  012E  pop es                                  
  012F  jmp 0xf5                                
L_0131:
  0131  call word ptr es:[bx + 2]               
  0135  pop es                                  
  0136  jmp 0xf5                                
L_0138:
  0138  ret                                     
L_0139:
  0139  mov ah, 0                               
  013B  mov dx, di                              
  013D  mov bx, si                              
L_013F:
  013F  cmp bx, di                              
  0141  je 0x15a                                
  0143  cmp byte ptr es:[bx], 0xff              
  0147  je 0x155                                
  0149  cmp byte ptr es:[bx + 1], ah            
  014D  jb 0x155                                
  014F  mov ah, byte ptr es:[bx + 1]            
  0153  mov dx, bx                              
L_0155:
  0155  add bx, 6                               
  0158  jmp 0x13f                               
L_015A:
  015A  cmp dx, di                              
  015C  je 0x179                                
  015E  mov bx, dx                              
  0160  cmp byte ptr es:[bx], 0                 
  0164  mov byte ptr es:[bx], 0xff              
  0168  push es                                 
  0169  je 0x172                                
  016B  lcall es:[bx + 2]                       
  016F  pop es                                  
  0170  jmp 0x139                               
L_0172:
  0172  call word ptr es:[bx + 2]               
  0176  pop es                                  
  0177  jmp 0x139                               
L_0179:
  0179  ret                                     

;--- rtl_global_alloc_lock (seg1:017A) ------------------------------
  017A  inc bp                                  
  017B  push bp                                 
  017C  mov bp, sp                              
  017E  push si                                 
  017F  push di                                 
  0180  push 0x40                               
  0182  push 0                                  
  0184  push word ptr [bp + 6]                  
  0187  lcall 0, 0xffff                         ; KERNEL.GlobalAlloc
  018C  push ax                                 
  018D  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  0192  pop di                                  
  0193  pop si                                  
  0194  pop bp                                  
  0195  dec bp                                  
  0196  retf                                    

;--- rtl_alloc_instance_table (seg1:0197) ------------------------------
  0197  inc bp                                  
  0198  push bp                                 
  0199  mov bp, sp                              
  019B  sub sp, 4                               
  019E  push si                                 
  019F  push di                                 
  01A0  push 0x2040                             
  01A3  mov ax, word ptr [0x8c30]               
  01A6  imul ax, ax, 6                          
  01A9  push 0                                  
  01AB  push ax                                 
  01AC  lcall 0, 0xffff                         ; KERNEL.GlobalAlloc
  01B1  push ax                                 
  01B2  lcall 0, 0xffff                         ; KERNEL.GlobalLock
  01B7  mov word ptr [bp - 2], dx               
  01BA  mov word ptr [bp - 4], ax               
  01BD  mov dx, word ptr [bp - 2]               
  01C0  mov ax, word ptr [bp - 4]               
  01C3  pop di                                  
  01C4  pop si                                  
  01C5  leave                                   
  01C6  dec bp                                  
  01C7  retf                                    

;--- rtl_alloc_eh_instance_data (seg1:01C8) ------------------------------
  01C8  inc bp                                  
  01C9  push bp                                 
  01CA  mov bp, sp                              
  01CC  sub sp, 4                               
  01CF  push si                                 
  01D0  push di                                 
  01D1  push 0x128                              
  01D4  push cs                                 
  01D5  call 0x17a                              
  01D8  pop cx                                  
  01D9  mov word ptr [bp - 2], dx               
  01DC  mov word ptr [bp - 4], ax               
  01DF  les bx, ptr [bp - 4]                    
  01E2  mov word ptr es:[bx + 0xc], 0           ; + SEG rtl_terminate_default
  01E8  mov word ptr es:[bx + 0xa], 0xffff      ; rtl_terminate_default
  01EE  les bx, ptr [bp - 4]                    
  01F1  mov word ptr es:[bx + 0x10], 0          ; + SEG rtl_terminate_far
  01F7  mov word ptr es:[bx + 0xe], 0xffff      ; rtl_terminate_far
  01FD  mov dx, word ptr [bp - 2]               
  0200  mov ax, word ptr [bp - 4]               
  0203  pop di                                  
  0204  pop si                                  
  0205  leave                                   
  0206  dec bp                                  
  0207  retf                                    

;--- rtl_global_free_ptr (seg1:0208) ------------------------------
  0208  inc bp                                  
  0209  push bp                                 
  020A  mov bp, sp                              
  020C  sub sp, 2                               
  020F  push si                                 
  0210  push di                                 
  0211  push word ptr [bp + 8]                  
  0214  lcall 0, 0xffff                         ; KERNEL.GlobalHandle
  0219  mov word ptr [bp - 2], ax               
  021C  cmp word ptr [bp - 2], 0                
  0220  je 0x236                                
  0222  push word ptr [bp - 2]                  
  0225  lcall 0, 0xffff                         ; KERNEL.GlobalUnlock
  022A  or ax, ax                               
  022C  je 0x236                                
  022E  push word ptr [bp - 2]                  
  0231  lcall 0, 0xffff                         ; KERNEL.GlobalFree
L_0236:
  0236  pop di                                  
  0237  pop si                                  
  0238  leave                                   
  0239  dec bp                                  
  023A  retf                                    

;--- rtl_make_eh_context (seg1:023B) ------------------------------
  023B  push si                                 
  023C  push di                                 
  023D  mov word ptr [0x8c32], ss               
  0241  push 0x18                               
  0243  push cs                                 
  0244  call 0x17a                              
  0247  pop cx                                  
  0248  mov word ptr [0x8c36], dx               
  024C  mov word ptr [0x8c34], ax               
  024F  les bx, ptr [0x8c34]                    
  0253  mov word ptr es:[bx + 0x16], 0xfeed     
  0259  cmp word ptr ss:[0x1a], 0xfeed          
  0260  jne 0x28d                               
  0262  les bx, ptr [0x8c34]                    
  0266  mov word ptr es:[bx + 2], ss            
  026A  mov word ptr es:[bx], 0x10              
  026F  les bx, ptr [0x8c34]                    
  0273  mov word ptr es:[bx + 0xa], ss          
  0277  mov word ptr es:[bx + 8], 0x16          
  027D  les bx, ptr [0x8c34]                    
  0281  mov word ptr es:[bx + 6], ss            
  0285  mov word ptr es:[bx + 4], 0x14          
  028B  jmp 0x2f8                               
L_028D:
  028D  mov dx, word ptr [0x8c36]               
  0291  mov ax, word ptr [0x8c34]               
  0294  add ax, 0xc                             
  0297  les bx, ptr [0x8c34]                    
  029B  mov word ptr es:[bx + 2], dx            
  029F  mov word ptr es:[bx], ax                
  02A2  mov dx, word ptr [0x8c36]               
  02A6  mov ax, word ptr [0x8c34]               
  02A9  add ax, 0x10                            
  02AC  les bx, ptr [0x8c34]                    
  02B0  mov word ptr es:[bx + 6], dx            
  02B4  mov word ptr es:[bx + 4], ax            
  02B8  mov dx, word ptr [0x8c36]               
  02BC  mov ax, word ptr [0x8c34]               
  02BF  add ax, 0x12                            
  02C2  les bx, ptr [0x8c34]                    
  02C6  mov word ptr es:[bx + 0xa], dx          
  02CA  mov word ptr es:[bx + 8], ax            
  02CE  les bx, ptr [0x8c34]                    
  02D2  mov word ptr es:[bx + 0xe], 0           
  02D8  mov word ptr es:[bx + 0xc], 0           
  02DE  les bx, ptr [0x8c34]                    
  02E2  mov word ptr es:[bx + 0x10], 0xffff     
  02E8  push cs                                 
  02E9  call 0x1c8                              
  02EC  les bx, ptr [0x8c34]                    
  02F0  mov word ptr es:[bx + 0x14], dx         
  02F4  mov word ptr es:[bx + 0x12], ax         
L_02F8:
  02F8  mov dx, word ptr [0x8c36]               
  02FC  mov ax, word ptr [0x8c34]               
  02FF  pop di                                  
  0300  pop si                                  
  0301  retf                                    

;--- rtl_grow_instance_table (seg1:0302) ------------------------------
  0302  inc bp                                  
  0303  push bp                                 
  0304  mov bp, sp                              
  0306  sub sp, 6                               
  0309  push si                                 
  030A  push di                                 
  030B  mov ax, word ptr [0x8c30]               
  030E  mov word ptr [bp - 2], ax               
  0311  mov dx, word ptr [0x9868]               
  0315  mov ax, word ptr [0x9866]               
  0318  mov word ptr [bp - 4], dx               
  031B  mov word ptr [bp - 6], ax               
  031E  mov ax, word ptr [bp + 6]               
  0321  add word ptr [0x8c30], ax               
  0325  push cs                                 
  0326  call 0x197                              
  0329  mov word ptr [0x9868], dx               
  032D  mov word ptr [0x9866], ax               
  0330  mov ax, word ptr [0x9866]               
  0333  or ax, word ptr [0x9868]                
  0337  jne 0x33f                               
  0339  xor dx, dx                              
  033B  xor ax, ax                              
  033D  jmp 0x37a                               
L_033F:
  033F  mov ax, word ptr [bp - 2]               
  0342  imul ax, ax, 6                          
  0345  push ax                                 
  0346  push word ptr [bp - 4]                  
  0349  push word ptr [bp - 6]                  
  034C  push word ptr [0x9868]                  
  0350  push word ptr [0x9866]                  
  0354  lcall 0, 0xffff                         ; BC450RTL.#371
  0359  add sp, 0xa                             
  035C  push word ptr [bp - 4]                  
  035F  push word ptr [bp - 6]                  
  0362  push cs                                 
  0363  call 0x208                              
  0366  add sp, 4                               
  0369  mov ax, word ptr [bp - 2]               
  036C  imul ax, ax, 6                          
  036F  mov dx, word ptr [0x9868]               
  0373  push ax                                 
  0374  mov ax, word ptr [0x9866]               
  0377  pop bx                                  
  0378  add ax, bx                              
L_037A:
  037A  pop di                                  
  037B  pop si                                  
  037C  leave                                   
  037D  dec bp                                  
  037E  retf                                    

;--- rtl_bind_instance_context (seg1:037F) ------------------------------
  037F  inc bp                                  
  0380  push bp                                 
  0381  mov bp, sp                              
  0383  sub sp, 0xe                             
  0386  push si                                 
  0387  push di                                 
  0388  mov word ptr [bp - 6], 0                
  038D  mov word ptr [bp - 8], 0                
  0392  mov dx, word ptr [0x9868]               
  0396  mov ax, word ptr [0x9866]               
  0399  mov word ptr [bp - 2], dx               
  039C  mov word ptr [bp - 4], ax               
  039F  jmp 0x3d0                               
L_03A1:
  03A1  les bx, ptr [bp - 4]                    
  03A4  mov ax, word ptr es:[bx]                
  03A7  cmp ax, word ptr [bp + 6]               
  03AA  jne 0x3af                               
  03AC  jmp 0x471                               
L_03AF:
  03AF  mov ax, word ptr [bp - 8]               
  03B2  or ax, word ptr [bp - 6]                
  03B5  jne 0x3cc                               
  03B7  les bx, ptr [bp - 4]                    
  03BA  cmp word ptr es:[bx], 0                 
  03BE  jne 0x3cc                               
  03C0  mov dx, word ptr [bp - 2]               
  03C3  mov ax, word ptr [bp - 4]               
  03C6  mov word ptr [bp - 6], dx               
  03C9  mov word ptr [bp - 8], ax               
L_03CC:
  03CC  add word ptr [bp - 4], 6                
L_03D0:
  03D0  mov ax, word ptr [0x8c30]               
  03D3  imul ax, ax, 6                          
  03D6  mov dx, word ptr [0x9866]               
  03DA  add dx, ax                              
  03DC  cmp dx, word ptr [bp - 4]               
  03DF  ja 0x3a1                                
  03E1  mov ax, word ptr [bp - 8]               
  03E4  or ax, word ptr [bp - 6]                
  03E7  je 0x3f7                                
  03E9  les bx, ptr [bp - 8]                    
  03EC  mov ax, word ptr [bp + 6]               
  03EF  mov word ptr es:[bx], ax                
  03F2  les bx, ptr [bp - 8]                    
  03F5  jmp 0x474                               
L_03F7:
  03F7  mov dx, word ptr [0x9868]               
  03FB  mov ax, word ptr [0x9866]               
  03FE  mov word ptr [bp - 2], dx               
  0401  mov word ptr [bp - 4], ax               
  0404  jmp 0x446                               
L_0406:
  0406  les bx, ptr [bp - 4]                    
  0409  mov ax, word ptr es:[bx]                
  040C  cmp ax, word ptr [bp + 6]               
  040F  jne 0x442                               
  0411  les bx, ptr [bp - 4]                    
  0414  mov dx, word ptr es:[bx + 4]            
  0418  mov ax, word ptr es:[bx + 2]            
  041C  mov word ptr [bp - 0xa], dx             
  041F  mov word ptr [bp - 0xc], ax             
  0422  mov ax, word ptr [bp - 0xa]             
  0425  mov word ptr [bp - 0xe], ax             
  0428  lar ax, word ptr [bp - 0xe]             
  042C  jne 0x440                               
  042E  and ax, 0x800                           
  0431  jne 0x440                               
  0433  les bx, ptr [bp - 0xc]                  
  0436  cmp word ptr es:[bx + 0x16], 0xfeed     
  043C  jne 0x468                               
  043E  jmp 0x442                               
L_0440:
  0440  jmp 0x468                               
L_0442:
  0442  add word ptr [bp - 4], 6                
L_0446:
  0446  mov ax, word ptr [0x8c30]               
  0449  imul ax, ax, 6                          
  044C  mov dx, word ptr [0x9866]               
  0450  add dx, ax                              
  0452  cmp dx, word ptr [bp - 4]               
  0455  ja 0x406                                
  0457  push 0xa                                
  0459  push cs                                 
  045A  call 0x302                              
  045D  pop cx                                  
  045E  mov word ptr [bp - 2], dx               
  0461  mov word ptr [bp - 4], ax               
  0464  or ax, dx                               
  0466  je 0x487                                
L_0468:
  0468  les bx, ptr [bp - 4]                    
  046B  mov ax, word ptr [bp + 6]               
  046E  mov word ptr es:[bx], ax                
L_0471:
  0471  les bx, ptr [bp - 4]                    
L_0474:
  0474  mov dx, word ptr [bp + 0xa]             
  0477  mov ax, word ptr [bp + 8]               
  047A  mov word ptr es:[bx + 4], dx            
  047E  mov word ptr es:[bx + 2], ax            
  0482  mov ax, 1                               
  0485  jmp 0x489                               
L_0487:
  0487  xor ax, ax                              
L_0489:
  0489  pop di                                  
  048A  pop si                                  
  048B  leave                                   
  048C  dec bp                                  
  048D  retf                                    

;--- rtl_get_eh_context (seg1:048E) ------------------------------
  048E  inc bp                                  
  048F  push bp                                 
  0490  mov bp, sp                              
  0492  sub sp, 0xc                             
  0495  push si                                 
  0496  push di                                 
  0497  mov word ptr [bp - 8], ds               
  049A  nop                                     
  049B  push cs                                 
  049C  call 0xf2                               
  049F  mov ds, ax                              
  04A1  mov word ptr [0x8c32], ss               
  04A5  mov ax, word ptr [0x9866]               
  04A8  or ax, word ptr [0x9868]                
  04AC  jne 0x4b9                               
  04AE  push cs                                 
  04AF  call 0x197                              
  04B2  mov word ptr [0x9868], dx               
  04B6  mov word ptr [0x9866], ax               
L_04B9:
  04B9  mov dx, word ptr [0x9868]               
  04BD  mov ax, word ptr [0x9866]               
  04C0  mov word ptr [bp - 0xa], dx             
  04C3  mov word ptr [bp - 0xc], ax             
  04C6  jmp 0x540                               
L_04C8:
  04C8  les bx, ptr [bp - 0xc]                  
  04CB  mov ax, word ptr es:[bx]                
  04CE  cmp ax, word ptr [bp + 6]               
  04D1  jne 0x53c                               
  04D3  les bx, ptr [bp - 0xc]                  
  04D6  mov dx, word ptr es:[bx + 4]            
  04DA  mov ax, word ptr es:[bx + 2]            
  04DE  mov word ptr [bp - 2], dx               
  04E1  mov word ptr [bp - 4], ax               
  04E4  mov ax, word ptr [bp - 2]               
  04E7  mov word ptr [bp - 6], ax               
  04EA  lar ax, word ptr [bp - 6]               
  04EE  jne 0x50f                               
  04F0  and ax, 0x800                           
  04F3  jne 0x50f                               
  04F5  les bx, ptr [bp - 4]                    
  04F8  cmp word ptr es:[bx + 0x16], 0xfeed     
  04FE  jne 0x50f                               
  0500  mov dx, word ptr [bp - 2]               
  0503  mov ax, word ptr [bp - 4]               
  0506  mov word ptr [0x8c36], dx               
  050A  mov word ptr [0x8c34], ax               
  050D  jmp 0x57b                               
L_050F:
  050F  push cs                                 
  0510  call 0x23b                              
  0513  mov word ptr [bp - 2], dx               
  0516  mov word ptr [bp - 4], ax               
  0519  mov dx, word ptr [bp - 2]               
  051C  mov ax, word ptr [bp - 4]               
  051F  mov word ptr [0x8c36], dx               
  0523  mov word ptr [0x8c34], ax               
  0526  les bx, ptr [bp - 0xc]                  
  0529  mov dx, word ptr [bp - 2]               
  052C  mov ax, word ptr [bp - 4]               
  052F  mov word ptr es:[bx + 4], dx            
  0533  mov word ptr es:[bx + 2], ax            
  0537  mov ds, word ptr [bp - 8]               
  053A  jmp 0x57e                               
L_053C:
  053C  add word ptr [bp - 0xc], 6              
L_0540:
  0540  mov ax, word ptr [0x8c30]               
  0543  imul ax, ax, 6                          
  0546  mov dx, word ptr [0x9866]               
  054A  add dx, ax                              
  054C  cmp dx, word ptr [bp - 0xc]             
  054F  jbe 0x554                               
  0551  jmp 0x4c8                               
L_0554:
  0554  push cs                                 
  0555  call 0x23b                              
  0558  mov word ptr [bp - 2], dx               
  055B  mov word ptr [bp - 4], ax               
  055E  mov dx, word ptr [bp - 2]               
  0561  mov ax, word ptr [bp - 4]               
  0564  mov word ptr [0x8c36], dx               
  0568  mov word ptr [0x8c34], ax               
  056B  push word ptr [bp - 2]                  
  056E  push word ptr [bp - 4]                  
  0571  push word ptr [bp + 6]                  
  0574  push cs                                 
  0575  call 0x37f                              
  0578  add sp, 6                               
L_057B:
  057B  mov ds, word ptr [bp - 8]               
L_057E:
  057E  mov dx, word ptr [bp - 2]               
  0581  mov ax, word ptr [bp - 4]               
  0584  pop di                                  
  0585  pop si                                  
  0586  leave                                   
  0587  dec bp                                  
  0588  retf                                    

;--- rtl_init_stack_eh_frame (seg1:0589) ------------------------------
  0589  push si                                 
  058A  push di                                 
  058B  mov word ptr [0x8c1a], ss               
  058F  mov word ptr [0x8c18], 0x10             
  0595  mov word ptr [0x8c22], ss               
  0599  mov word ptr [0x8c20], 0x16             
  059F  mov word ptr [0x8c1e], ss               
  05A3  mov word ptr [0x8c1c], 0x14             
  05A9  les bx, ptr [0x8c18]                    
  05AD  mov word ptr es:[bx + 2], 0             
  05B3  mov word ptr es:[bx], 0                 
  05B8  les bx, ptr [0x8c20]                    
  05BC  mov word ptr es:[bx + 2], ds            
  05C0  mov word ptr es:[bx], 0x8af0            
  05C5  les bx, ptr [0x8c1c]                    
  05C9  mov word ptr es:[bx], 0xffff            
  05CE  mov word ptr ss:[0x1a], 0xfeed          
  05D5  mov dx, ds                              
  05D7  mov ax, 0x8c18                          
  05DA  pop di                                  
  05DB  pop si                                  
  05DC  retf                                    

;--- rtl_set_unwind_table (seg1:05DD) ------------------------------
  05DD  mov dx, ax                              
  05DF  lcall 0, 0xffff                         ; BC450RTL.#664
  05E4  retf                                    
  05E5  add byte ptr [bp + 0x57], dl            ; "- Copyright 1994 Borland Intl."
  05E8  pop di                                  
  05E9  pop si                                  
  05EA  ret                                     
  05EB  add byte ptr [di - 0x75], dl            
  05EE  in al, dx                               
  05EF  sub sp, 2                               
  05F2  push si                                 
  05F3  push di                                 
  05F4  mov ax, word ptr [bp + 4]               
  05F7  mov word ptr [bp - 2], ax               
  05FA  cmp word ptr [bp - 2], 0                
  05FE  jl 0x626                                
  0600  cmp word ptr [bp - 2], 0x58             ; " Copyright 1994 Borland Intl."
  0604  jle 0x60b                               
L_0606:
  0606  mov word ptr [bp - 2], 0x57             ; "- Copyright 1994 Borland Intl."
L_060B:
  060B  lcall 0, 0xffff                         ; BC450RTL.#5
  0610  mov bx, word ptr [bp - 2]               
  0613  mov es, dx                              
  0615  xchg bx, ax                             
  0616  mov word ptr es:[bx], ax                
  0619  mov bx, word ptr [bp - 2]               
  061C  mov al, byte ptr [bx - 0x73c8]          
  0620  cwde                                    
  0621  mov word ptr [bp - 2], ax               
  0624  jmp 0x646                               
L_0626:
  0626  mov ax, word ptr [bp - 2]               
  0629  neg ax                                  
  062B  mov word ptr [bp - 2], ax               
  062E  lcall 0, 0xffff                         ; BC450RTL.#3
  0633  cmp ax, word ptr [bp - 2]               
  0636  jl 0x606                                
  0638  lcall 0, 0xffff                         ; BC450RTL.#5
  063D  mov bx, ax                              
  063F  mov es, dx                              
  0641  mov word ptr es:[bx], 0xffff            
L_0646:
  0646  lcall 0, 0xffff                         ; BC450RTL.#4
  064B  mov bx, word ptr [bp - 2]               
  064E  mov es, dx                              
  0650  xchg bx, ax                             
  0651  mov word ptr es:[bx], ax                
  0654  mov ax, 0xffff                          
  0657  pop di                                  
  0658  pop si                                  
  0659  leave                                   
  065A  ret 2                                   
  065D  push bp                                 
  065E  mov bp, sp                              
  0660  push si                                 
  0661  push di                                 
  0662  push word ptr [bp + 4]                  
  0665  call 0x5ec                              
  0668  mov ax, word ptr [bp + 4]               
  066B  pop di                                  
  066C  pop si                                  
  066D  pop bp                                  
  066E  ret 2                                   
  0671  add byte ptr [di + 0x55], al            ; "+ - Copyright 1994 Borland Intl."
  0674  mov bp, sp                              
  0676  push si                                 
  0677  push di                                 
  0678  lcall 0, 0xffff                         ; BC450RTL.#11
  067D  mov bx, word ptr [bp + 6]               
  0680  add bx, bx                              
  0682  add ax, bx                              
  0684  mov bx, ax                              
  0686  mov es, dx                              
  0688  and word ptr es:[bx + 0x190], 0xfdff    
  068F  mov ah, 0x42                            
  0691  mov al, byte ptr [bp + 0xc]             
  0694  mov bx, word ptr [bp + 6]               
  0697  mov cx, word ptr [bp + 0xa]             
  069A  mov dx, word ptr [bp + 8]               
  069D  int 0x21                                
  069F  jb 0x6a3                                
  06A1  jmp 0x6a8                               
L_06A3:
  06A3  push ax                                 
  06A4  call 0x5ec                              
  06A7  cdq                                     
L_06A8:
  06A8  pop di                                  
  06A9  pop si                                  
  06AA  pop bp                                  
  06AB  dec bp                                  
  06AC  retf                                    
  06AD  add byte ptr [di - 0x75], dl            
  06B0  in al, dx                               
  06B1  sub sp, 0xc                             
  06B4  xor cx, cx                              
  06B6  mov ax, 0x43fe                          
  06B9  mov bx, 0x3bcd                          
  06BC  cmp word ptr [bp + 0x16], 0             
  06C0  jne 0x6c8                               
  06C2  mov ax, 0x407e                          
  06C5  mov bx, 0x3f6a                          
L_06C8:
  06C8  mov dx, word ptr [bp + 0x14]            
  06CB  shl dx, 1                               
  06CD  rcl cx, 1                               
  06CF  shr dx, 1                               
  06D1  cmp dx, 0x7fff                          ; "ow Creation Failed"
  06D5  je 0x746                                
  06D7  cmp dx, ax                              
  06D9  je 0x6e3                                
  06DB  jle 0x718                               
  06DD  wait                                    ; + OSFIX(5,0)
  06DE  fld qword ptr [bp + 4]                  
  06E1  jmp 0x72f                               
L_06E3:
  06E3  wait                                    ; + OSFIX(5,0)
  06E4  fnstcw word ptr [bp - 2]                
  06E7  mov ax, 0xc00                           
  06EA  nop                                     ; + OSFIX(6,0)
  06EB  wait                                    
  06EC  or ax, word ptr [bp - 2]                
  06EF  mov word ptr [bp - 4], ax               
  06F2  wait                                    ; + OSFIX(5,0)
  06F3  fldcw word ptr [bp - 4]                 
  06F6  wait                                    ; + OSFIX(5,0)
  06F7  fld xword ptr [bp + 0xc]                
  06FA  cmp word ptr [bp + 0x16], 0             
  06FE  jne 0x70a                               
  0700  wait                                    ; + OSFIX(5,0)
  0701  fstp dword ptr [bp + 4]                 
  0704  wait                                    ; + OSFIX(5,0)
  0705  fld dword ptr [bp + 4]                  
  0708  jmp 0x712                               
L_070A:
  070A  wait                                    ; + OSFIX(5,0)
  070B  fstp qword ptr [bp + 4]                 
  070E  wait                                    ; + OSFIX(5,0)
  070F  fld qword ptr [bp + 4]                  
L_0712:
  0712  wait                                    ; + OSFIX(5,0)
  0713  fldcw word ptr [bp - 2]                 
  0716  jmp 0x768                               
L_0718:
  0718  mov ax, dx                              
  071A  or ax, word ptr [bp + 0x12]             
  071D  or ax, word ptr [bp + 0x10]             
  0720  or ax, word ptr [bp + 0xe]              
  0723  or ax, word ptr [bp + 0xc]              
  0726  je 0x746                                
  0728  cmp dx, bx                              
  072A  jge 0x746                               
  072C  wait                                    ; + OSFIX(5,0)
  072D  fldz                                    
L_072F:
  072F  or cx, cx                               
  0731  je 0x736                                
  0733  wait                                    ; + OSFIX(5,0)
  0734  fchs                                    
L_0736:
  0736  lcall 0, 0xffff                         ; BC450RTL.#4
  073B  mov bx, ax                              
  073D  mov es, dx                              
  073F  mov word ptr es:[bx], 0x22              
  0744  jmp 0x768                               
L_0746:
  0746  cmp word ptr [bp + 0x16], 0             
  074A  je 0x75a                                
  074C  wait                                    ; + OSFIX(5,0)
  074D  fld xword ptr [bp + 0xc]                
  0750  wait                                    ; + OSFIX(5,0)
  0751  fstp qword ptr [bp - 0xc]               
  0754  wait                                    ; + OSFIX(5,0)
  0755  fld qword ptr [bp - 0xc]                
  0758  jmp 0x766                               
L_075A:
  075A  wait                                    ; + OSFIX(5,0)
  075B  fld xword ptr [bp + 0xc]                
  075E  wait                                    ; + OSFIX(5,0)
  075F  fstp dword ptr [bp - 0xc]               
  0762  wait                                    ; + OSFIX(5,0)
  0763  fld dword ptr [bp - 0xc]                
L_0766:
  0766  jmp 0x768                               
L_0768:
  0768  leave                                   
  0769  ret 0x14                                
L_076C:
  076C  push bp                                 
  076D  mov bp, sp                              
  076F  mov al, 0x5f                            ; "ght 1994 Borland Intl."
  0771  and al, dl                              
  0773  cmp al, 0x47                            
  0775  jne 0x785                               
L_0777:
  0777  cmp byte ptr es:[bx - 1], 0x30          
  077C  jne 0x785                               
  077E  dec bx                                  
  077F  cmp bx, cx                              
  0781  ja 0x777                                
  0783  jmp 0x78c                               
L_0785:
  0785  cmp byte ptr es:[bx - 1], ah            
  0789  jne 0x78c                               
  078B  dec bx                                  
L_078C:
  078C  jmp 0x78e                               
L_078E:
  078E  pop bp                                  
  078F  ret                                     
  0790  push bp                                 
  0791  mov bp, sp                              
  0793  sub sp, 0x36                            
  0796  push si                                 
  0797  push di                                 
  0798  lcall 0, 0xffff                         ; BC450RTL.#11
  079D  mov word ptr [bp - 8], dx               
  07A0  mov word ptr [bp - 0xa], ax             
  07A3  les bx, ptr [bp - 0xa]                  
  07A6  les bx, ptr es:[bx + 0x2a4]             
  07AB  mov al, byte ptr es:[bx]                
  07AE  mov byte ptr [bp - 5], al               
  07B1  push es                                 
  07B2  mov ax, word ptr [bp + 0xe]             
  07B5  cmp ax, 0x28                            
  07B8  jbe 0x7c0                               
  07BA  mov ax, 0x28                            
  07BD  mov word ptr [bp + 0xe], ax             
L_07C0:
  07C0  mov word ptr [bp - 4], ax               
  07C3  mov dl, byte ptr [bp + 8]               
  07C6  and dl, 0xdf                            
  07C9  cmp dl, 0x46                            
  07CC  jne 0x7d9                               
  07CE  neg ax                                  
  07D0  jle 0x7e2                               
  07D2  sub ax, ax                              
  07D4  mov word ptr [bp + 0xe], ax             
  07D7  jmp 0x7e2                               
L_07D9:
  07D9  or ax, ax                               
  07DB  jg 0x7e2                                
  07DD  mov ax, 1                               
  07E0  jmp 0x7eb                               
L_07E2:
  07E2  cmp dl, 0x45                            
  07E5  jne 0x7eb                               
  07E7  inc ax                                  
  07E8  inc word ptr [bp + 0xe]                 
L_07EB:
  07EB  push word ptr [bp + 0x12]               
  07EE  push word ptr [bp + 0x10]               
  07F1  push ax                                 
  07F2  push ss                                 
  07F3  lea bx, [bp - 2]                        
  07F6  push bx                                 
  07F7  push ss                                 
  07F8  lea si, [bp - 0x36]                     
  07FB  push si                                 
  07FC  mov ax, word ptr [bp + 4]               
  07FF  push ax                                 
  0800  call 0xd00                              
  0803  xchg bx, ax                             
  0804  les di, ptr [bp + 0xa]                  
  0807  cld                                     
  0808  cmp bx, 0x7fff                          ; "ow Creation Failed"
  080C  je 0x816                                
  080E  cmp bx, 0x7ffe                          ; "dow Creation Failed"
  0812  je 0x829                                
  0814  jmp 0x83b                               
L_0816:
  0816  mov ax, 0x492b                          
  0819  cmp word ptr [bp - 2], 0                
  081D  je 0x821                                
  081F  inc ax                                  
  0820  inc ax                                  
L_0821:
  0821  stosw word ptr es:[di], ax              
  0822  mov ax, 0x464e                          
  0825  stosw word ptr es:[di], ax              
  0826  jmp 0x93c                               
L_0829:
  0829  mov ax, 0x4e2b                          
  082C  cmp word ptr [bp - 2], 0                
  0830  je 0x834                                
  0832  inc ax                                  
  0833  inc ax                                  
L_0834:
  0834  stosw word ptr es:[di], ax              
  0835  mov al, 0x41                            
  0837  stosw word ptr es:[di], ax              
  0838  jmp 0x93c                               
L_083B:
  083B  cmp byte ptr [bp - 2], 0                
  083F  je 0x844                                
  0841  mov al, 0x2d                            
  0843  stosb byte ptr es:[di], al              
L_0844:
  0844  mov dl, byte ptr [bp + 8]               
  0847  and dl, 0x5f                            ; "ght 1994 Borland Intl."
  084A  cmp dl, 0x46                            
  084D  je 0x865                                
  084F  cmp dl, 0x45                            
  0852  je 0x8cd                                
  0854  cmp bx, -3                              
  0857  jl 0x8cd                                
  0859  mov ax, word ptr [bp + 0xe]             
  085C  or ax, ax                               
  085E  jne 0x861                               
  0860  inc ax                                  
L_0861:
  0861  cmp bx, ax                              
  0863  jg 0x8cd                                
L_0865:
  0865  cmp bx, 0x28                            
  0868  jg 0x8cd                                
  086A  or bx, bx                               
  086C  jg 0x87f                                
  086E  mov ah, byte ptr [bp - 5]               
  0871  mov al, 0x30                            
  0873  stosw word ptr es:[di], ax              
  0874  mov cx, 1                               
  0877  je 0x882                                
  0879  mov al, 0x30                            
L_087B:
  087B  stosb byte ptr es:[di], al              
  087C  inc bx                                  
  087D  jne 0x87b                               
L_087F:
  087F  mov cx, 0                               
L_0882:
  0882  lodsb al, byte ptr ss:[si]              
  0884  or al, al                               
  0886  je 0x893                                
  0888  stosb byte ptr es:[di], al              
  0889  dec bx                                  
  088A  jne 0x882                               
  088C  mov al, byte ptr [bp - 5]               
  088F  stosb byte ptr es:[di], al              
  0890  inc cx                                  
  0891  jmp 0x882                               
L_0893:
  0893  mov ax, word ptr [bp + 0xe]             
  0896  add cx, word ptr [bp - 4]               
  0899  cmp ax, cx                              
  089B  jbe 0x8aa                               
  089D  sub ax, cx                              
  089F  mov cx, ax                              
  08A1  add bx, ax                              
  08A3  mov al, 0x30                            
  08A5  rep stosb byte ptr es:[di], al          
  08A7  dec bx                                  
  08A8  je 0x8c3                                
L_08AA:
  08AA  dec bx                                  
  08AB  je 0x8c3                                
  08AD  cmp byte ptr [bp + 6], 0                
  08B1  jne 0x8c3                               
  08B3  mov dl, byte ptr [bp + 8]               
  08B6  mov cx, word ptr [bp + 0xa]             
  08B9  xchg di, bx                             
  08BB  mov ah, byte ptr [bp - 5]               
  08BE  call 0x76c                              
  08C1  xchg bx, di                             
L_08C3:
  08C3  cmp di, word ptr [bp + 0xa]             
  08C6  jne 0x8cb                               
  08C8  mov al, 0x30                            
  08CA  stosb byte ptr es:[di], al              
L_08CB:
  08CB  jmp 0x93c                               
L_08CD:
  08CD  lodsw ax, word ptr ss:[si]              
  08CF  stosb byte ptr es:[di], al              
  08D0  mov al, byte ptr [bp - 5]               
  08D3  or ah, ah                               
  08D5  jne 0x8e0                               
  08D7  cmp byte ptr [bp + 6], 0                
  08DB  je 0x900                                
  08DD  stosb byte ptr es:[di], al              
  08DE  jmp 0x900                               
L_08E0:
  08E0  stosb byte ptr es:[di], al              
  08E1  mov al, ah                              
L_08E3:
  08E3  stosb byte ptr es:[di], al              
  08E4  lodsb al, byte ptr ss:[si]              
  08E6  or al, al                               
  08E8  jne 0x8e3                               
  08EA  cmp byte ptr [bp + 6], 0                
  08EE  jne 0x900                               
  08F0  mov dl, byte ptr [bp + 8]               
  08F3  mov cx, word ptr [bp + 0xa]             
  08F6  xchg di, bx                             
  08F8  mov ah, byte ptr [bp - 5]               
  08FB  call 0x76c                              
  08FE  xchg bx, di                             
L_0900:
  0900  mov al, 0x20                            
  0902  and al, byte ptr [bp + 8]               
  0905  or al, 0x45                             
  0907  stosb byte ptr es:[di], al              
  0908  mov ax, 0x2d2b                          
  090B  dec bx                                  
  090C  jge 0x912                               
  090E  xchg ah, al                             
  0910  neg bx                                  
L_0912:
  0912  stosb byte ptr es:[di], al              
  0913  xchg bx, ax                             
  0914  mov cx, 0x3030                          
  0917  cmp ax, 0x63                            ; "1994 Borland Intl."
  091A  jbe 0x935                               
  091C  cmp ax, 0x3e7                           
  091F  jbe 0x92b                               
  0921  cdq                                     
  0922  mov bx, 0x3e8                           
  0925  div bx                                  
  0927  add al, cl                              
  0929  stosb byte ptr es:[di], al              
  092A  xchg dx, ax                             
L_092B:
  092B  mov bl, 0x64                            ; "994 Borland Intl."
  092D  div bl                                  
  092F  add al, cl                              
  0931  stosb byte ptr es:[di], al              
  0932  xchg ah, al                             
  0934  cwde                                    
L_0935:
  0935  mov bl, 0xa                             
  0937  div bl                                  
  0939  add ax, cx                              
  093B  stosw word ptr es:[di], ax              
L_093C:
  093C  xor al, al                              
  093E  stosb byte ptr es:[di], al              
  093F  pop es                                  
  0940  jmp 0x942                               
L_0942:
  0942  pop di                                  
  0943  pop si                                  
  0944  leave                                   
  0945  ret 0x10                                
  0948  push bp                                 
  0949  mov bp, sp                              
  094B  pop bp                                  
  094C  ret                                     
  094D  add byte ptr [di - 0x75], dl            
  0950  in al, dx                               
  0951  sub sp, 0x1e                            
  0954  push si                                 
  0955  push di                                 
  0956  mov byte ptr [bp - 5], 0                
  095A  mov byte ptr [bp - 6], 1                
  095E  mov byte ptr [bp - 7], 0                
  0962  mov byte ptr [bp - 8], 0                
  0966  mov byte ptr [bp - 9], 0                
  096A  mov word ptr [bp - 0xc], 0              
  096F  mov word ptr [bp - 0xe], 1              
  0974  wait                                    ; + OSFIX(5,0)
  0975  fldz                                    
  0977  wait                                    ; + OSFIX(5,0)
  0978  fstp xword ptr [bp - 0x18]              
  097B  nop                                     ; + OSFIX(6,0)
  097C  wait                                    
  097D  lcall 0, 0xffff                         ; BC450RTL.#11
  0982  mov word ptr [bp - 0x1c], dx            
  0985  mov word ptr [bp - 0x1e], ax            
  0988  les bx, ptr [bp - 0x1e]                 
  098B  les bx, ptr es:[bx + 0x2a4]             
  0990  mov al, byte ptr es:[bx]                
  0993  mov byte ptr [bp - 0x19], al            
  0996  mov si, 0x8000                          ; "w Creation Failed"
  0999  mov di, 0xfffe                          
L_099C:
  099C  inc word ptr [bp - 0xc]                 
  099F  push word ptr [bp + 0xa]                
  09A2  push word ptr [bp + 8]                  
  09A5  call word ptr [bp + 4]                  
  09A8  add sp, 4                               
  09AB  or ax, ax                               
  09AD  jge 0x9b2                               
  09AF  jmp 0xa35                               
L_09B2:
  09B2  cwde                                    
  09B3  xchg bx, ax                             
  09B4  test bl, 0x80                           
  09B7  jne 0x9c0                               
  09B9  test byte ptr [bx - 0x736d], 1          
  09BE  jne 0x99c                               
L_09C0:
  09C0  xchg bx, ax                             
  09C1  dec word ptr [bp + 0xc]                 
  09C4  jl 0xa30                                
  09C6  cmp al, 0x2b                            
  09C8  je 0x9d1                                
  09CA  cmp al, 0x2d                            
  09CC  jne 0xa04                               
  09CE  inc byte ptr [bp - 5]                   
L_09D1:
  09D1  inc byte ptr [bp - 7]                   
L_09D4:
  09D4  dec word ptr [bp + 0xc]                 
  09D7  jl 0xa30                                
  09D9  inc word ptr [bp - 0xc]                 
  09DC  push word ptr [bp + 0xa]                
  09DF  push word ptr [bp + 8]                  
  09E2  call word ptr [bp + 4]                  
  09E5  add sp, 4                               
  09E8  cmp byte ptr [bp - 6], 1                
  09EC  jne 0xa04                               
  09EE  cmp byte ptr [bp - 7], 0                
  09F2  je 0xa04                                
  09F4  cmp al, 0x49                            
  09F6  je 0x9fe                                
  09F8  cmp al, 0x4e                            ; "land C++ - Copyright 1994 Borland Intl."
  09FA  je 0xa01                                
  09FC  jmp 0xa04                               
L_09FE:
  09FE  jmp 0xbe3                               
L_0A01:
  0A01  jmp 0xc27                               
L_0A04:
  0A04  mov byte ptr [bp - 6], 0                
  0A08  cmp al, byte ptr [bp - 0x19]            
  0A0B  je 0xa3f                                
  0A0D  cmp al, 0x39                            
  0A0F  ja 0xa3c                                
  0A11  cmp al, 0x30                            
  0A13  jb 0xa3c                                
  0A15  sub al, 0x30                            
  0A17  cwde                                    
  0A18  inc di                                  
  0A19  jg 0xa4f                                
  0A1B  mov byte ptr [bp - 0x18], al            
  0A1E  mov di, 1                               
  0A21  or al, al                               
  0A23  jne 0x9d4                               
  0A25  neg di                                  
  0A27  cmp si, 0x8000                          ; "w Creation Failed"
  0A2B  je 0x9d4                                
  0A2D  dec si                                  
  0A2E  jmp 0x9d4                               
L_0A30:
  0A30  mov al, 0x65                            ; "94 Borland Intl."
L_0A32:
  0A32  jmp 0xac5                               
L_0A35:
  0A35  mov word ptr [bp - 0xe], 0xffff         
  0A3A  jmp 0xaa9                               
L_0A3C:
  0A3C  jmp 0xac5                               
L_0A3F:
  0A3F  cmp si, 0x8000                          ; "w Creation Failed"
  0A43  jne 0xa32                               
  0A45  sub si, si                              
  0A47  or di, di                               
  0A49  jle 0x9d4                               
  0A4B  mov si, di                              
  0A4D  jmp 0x9d4                               
L_0A4F:
  0A4F  cmp di, 5                               
  0A52  ja 0xa68                                
  0A54  xchg bx, ax                             
  0A55  mov ax, 0xa                             
  0A58  mul word ptr [bp - 0x18]                
  0A5B  add ax, bx                              
  0A5D  adc dl, dh                              
  0A5F  mov word ptr [bp - 0x18], ax            
  0A62  mov word ptr [bp - 0x16], dx            
  0A65  jmp 0x9d4                               
L_0A68:
  0A68  cmp di, 0x12                            
  0A6B  ja 0xaa1                                
  0A6D  xchg bx, ax                             
  0A6E  mov ax, 0xa                             
  0A71  mul word ptr [bp - 0x12]                
  0A74  mov word ptr [bp - 0x12], ax            
  0A77  mov ax, 0xa                             
  0A7A  mul word ptr [bp - 0x14]                
  0A7D  mov word ptr [bp - 0x14], ax            
  0A80  push dx                                 
  0A81  mov ax, 0xa                             
  0A84  mul word ptr [bp - 0x16]                
  0A87  mov word ptr [bp - 0x16], ax            
  0A8A  push dx                                 
  0A8B  mov ax, 0xa                             
  0A8E  mul word ptr [bp - 0x18]                
  0A91  add ax, bx                              
  0A93  mov word ptr [bp - 0x18], ax            
  0A96  adc word ptr [bp - 0x16], dx            
  0A99  pop dx                                  
  0A9A  adc word ptr [bp - 0x14], dx            
  0A9D  pop dx                                  
  0A9E  adc word ptr [bp - 0x12], dx            
L_0AA1:
  0AA1  jmp 0x9d4                               
L_0AA4:
  0AA4  mov word ptr [bp - 0xe], 0              
L_0AA9:
  0AA9  cmp word ptr [bp + 0xc], 0              
  0AAD  jl 0xabf                                
  0AAF  push word ptr [bp + 0xa]                
  0AB2  push word ptr [bp + 8]                  
  0AB5  push ax                                 
  0AB6  call word ptr [bp + 6]                  
  0AB9  add sp, 6                               
  0ABC  dec word ptr [bp - 0xc]                 
L_0ABF:
  0ABF  wait                                    ; + OSFIX(5,0)
  0AC0  fldz                                    
  0AC2  jmp 0xbc5                               
L_0AC5:
  0AC5  cmp di, -2                              
  0AC8  je 0xaa4                                
  0ACA  cmp si, 0x8000                          ; "w Creation Failed"
  0ACE  jne 0xad2                               
  0AD0  mov si, di                              
L_0AD2:
  0AD2  mov word ptr [bp - 4], di               
  0AD5  mov word ptr [bp - 2], si               
  0AD8  sub di, di                              
  0ADA  cmp al, 0x45                            
  0ADC  je 0xae2                                
  0ADE  cmp al, 0x65                            ; "94 Borland Intl."
  0AE0  jne 0xb36                               
L_0AE2:
  0AE2  dec word ptr [bp + 0xc]                 
  0AE5  jl 0xb46                                
  0AE7  inc word ptr [bp - 0xc]                 
  0AEA  push word ptr [bp + 0xa]                
  0AED  push word ptr [bp + 8]                  
  0AF0  call word ptr [bp + 4]                  
  0AF3  add sp, 4                               
  0AF6  cmp al, 0x2b                            
  0AF8  je 0xb01                                
  0AFA  cmp al, 0x2d                            
  0AFC  jne 0xb15                               
  0AFE  inc byte ptr [bp - 8]                   
L_0B01:
  0B01  dec word ptr [bp + 0xc]                 
  0B04  jl 0xb46                                
  0B06  inc word ptr [bp - 0xc]                 
  0B09  push word ptr [bp + 0xa]                
  0B0C  push word ptr [bp + 8]                  
  0B0F  call word ptr [bp + 4]                  
  0B12  add sp, 4                               
L_0B15:
  0B15  cmp al, 0x39                            
  0B17  ja 0xb36                                
  0B19  sub al, 0x30                            
  0B1B  jb 0xb34                                
  0B1D  cwde                                    
  0B1E  xchg di, ax                             
  0B1F  mov dx, 0xa                             
  0B22  mul dx                                  
  0B24  add di, ax                              
  0B26  cmp di, 0x1344                          
  0B2A  jle 0xb01                               
  0B2C  xor di, di                              
  0B2E  mov byte ptr [bp - 9], 1                
  0B32  jmp 0xb01                               
L_0B34:
  0B34  add al, 0x30                            
L_0B36:
  0B36  push word ptr [bp + 0xa]                
  0B39  push word ptr [bp + 8]                  
  0B3C  push ax                                 
  0B3D  call word ptr [bp + 6]                  
  0B40  add sp, 6                               
  0B43  dec word ptr [bp - 0xc]                 
L_0B46:
  0B46  test byte ptr [bp - 8], 0xff            
  0B4A  je 0xb51                                
  0B4C  neg di                                  
  0B4E  neg byte ptr [bp - 9]                   
L_0B51:
  0B51  mov bx, word ptr [bp - 4]               
  0B54  or bx, bx                               
  0B56  jge 0xb5d                               
  0B58  wait                                    ; + OSFIX(5,0)
  0B59  fldz                                    
  0B5B  jmp 0xbc5                               
L_0B5D:
  0B5D  mov cx, word ptr [bp - 2]               
  0B60  mov ax, cx                              
  0B62  add ax, di                              
  0B64  cmp byte ptr [bp - 9], 1                
  0B68  je 0xb75                                
  0B6A  cmp byte ptr [bp - 9], 0xff             
  0B6E  jne 0xb94                               
  0B70  wait                                    ; + OSFIX(5,0)
  0B71  fldz                                    
  0B73  jmp 0xb8d                               
L_0B75:
  0B75  mov ax, 0xffff                          
  0B78  mov word ptr [bp - 0x18], ax            
  0B7B  mov word ptr [bp - 0x16], ax            
  0B7E  mov word ptr [bp - 0x14], ax            
  0B81  mov word ptr [bp - 0x12], ax            
  0B84  mov word ptr [bp - 0x10], 0x7ffe        ; "dow Creation Failed"
  0B89  wait                                    ; + OSFIX(5,0)
  0B8A  fld xword ptr [bp - 0x18]               
L_0B8D:
  0B8D  mov word ptr [bp - 0xe], 2              
  0B92  jmp 0xbc5                               
L_0B94:
  0B94  mov ax, bx                              
  0B96  cmp bx, 0x12                            
  0B99  jbe 0xb9e                               
  0B9B  mov bx, 0x12                            
L_0B9E:
  0B9E  add ax, cx                              
  0BA0  sub cx, bx                              
  0BA2  add di, cx                              
  0BA4  wait                                    ; + OSFIX(5,0)
  0BA5  fild qword ptr [bp - 0x18]              
  0BA8  mov ax, di                              
  0BAA  or ax, ax                               
  0BAC  je 0xbc5                                
  0BAE  jge 0xbb2                               
  0BB0  neg ax                                  
L_0BB2:
  0BB2  push ax                                 
  0BB3  lcall 0, 0xffff                         ; BC450RTL.#605
  0BB8  pop ax                                  
  0BB9  or di, di                               
  0BBB  jge 0xbc2                               
  0BBD  wait                                    ; + OSFIX(5,0)
  0BBE  fdivp st(1)                             
  0BC0  jmp 0xbc5                               
L_0BC2:
  0BC2  wait                                    ; + OSFIX(5,0)
  0BC3  fmulp st(1)                             
L_0BC5:
  0BC5  cmp byte ptr [bp - 5], 0                
  0BC9  je 0xbce                                
  0BCB  wait                                    ; + OSFIX(5,0)
  0BCC  fchs                                    
L_0BCE:
  0BCE  les di, ptr [bp + 0xe]                  
  0BD1  mov bx, word ptr [bp - 0xc]             
  0BD4  add word ptr es:[di], bx                
  0BD7  les di, ptr [bp + 0x12]                 
  0BDA  mov bx, word ptr [bp - 0xe]             
  0BDD  mov word ptr es:[di], bx                
  0BE0  jmp 0xc74                               
L_0BE3:
  0BE3  inc word ptr [bp - 0xc]                 
  0BE6  push word ptr [bp + 0xa]                
  0BE9  push word ptr [bp + 8]                  
  0BEC  call word ptr [bp + 4]                  
  0BEF  add sp, 4                               
  0BF2  dec word ptr [bp + 0xc]                 
  0BF5  jl 0xc6c                                
  0BF7  cmp al, 0x4e                            ; "land C++ - Copyright 1994 Borland Intl."
  0BF9  jne 0xc6c                               
  0BFB  inc word ptr [bp - 0xc]                 
  0BFE  push word ptr [bp + 0xa]                
  0C01  push word ptr [bp + 8]                  
  0C04  call word ptr [bp + 4]                  
  0C07  add sp, 4                               
  0C0A  dec word ptr [bp + 0xc]                 
  0C0D  jl 0xc6c                                
  0C0F  cmp al, 0x46                            
  0C11  jne 0xc6c                               
  0C13  cmp byte ptr [bp - 5], 0                
  0C17  je 0xc20                                
  0C19  wait                                    ; + OSFIX(5,0)
  0C1A  fld dword ptr [0x8dbc]                  
  0C1E  jmp 0xc25                               
L_0C20:
  0C20  wait                                    ; + OSFIX(5,0)
  0C21  fld dword ptr [0x8db8]                  
L_0C25:
  0C25  jmp 0xbce                               
L_0C27:
  0C27  inc word ptr [bp - 0xc]                 
  0C2A  push word ptr [bp + 0xa]                
  0C2D  push word ptr [bp + 8]                  
  0C30  call word ptr [bp + 4]                  
  0C33  add sp, 4                               
  0C36  dec word ptr [bp + 0xc]                 
  0C39  jl 0xc6c                                
  0C3B  cmp al, 0x41                            
  0C3D  jne 0xc6c                               
  0C3F  inc word ptr [bp - 0xc]                 
  0C42  push word ptr [bp + 0xa]                
  0C45  push word ptr [bp + 8]                  
  0C48  call word ptr [bp + 4]                  
  0C4B  add sp, 4                               
  0C4E  dec word ptr [bp + 0xc]                 
  0C51  jl 0xc6c                                
  0C53  cmp al, 0x4e                            ; "land C++ - Copyright 1994 Borland Intl."
  0C55  jne 0xc6c                               
  0C57  cmp byte ptr [bp - 5], 0                
  0C5B  je 0xc64                                
  0C5D  wait                                    ; + OSFIX(5,0)
  0C5E  fld dword ptr [0x8dc4]                  
  0C62  jmp 0xc69                               
L_0C64:
  0C64  wait                                    ; + OSFIX(5,0)
  0C65  fld dword ptr [0x8dc0]                  
L_0C69:
  0C69  jmp 0xbce                               
L_0C6C:
  0C6C  mov word ptr [bp - 0xe], 0              
  0C71  jmp 0xaa4                               
L_0C74:
  0C74  pop di                                  
  0C75  pop si                                  
  0C76  leave                                   
  0C77  ret                                     
  0C78  push bp                                 
  0C79  mov bp, sp                              
  0C7B  wait                                    ; + OSFIX(5,0)
  0C7C  fstp st(0)                              
  0C7E  pop bp                                  
  0C7F  ret                                     
  0C80  push bp                                 
  0C81  mov bp, sp                              
  0C83  sub sp, 0xa                             
  0C86  push si                                 
  0C87  mov si, word ptr [bp + 8]               
  0C8A  wait                                    ; + OSFIX(5,0)
  0C8B  fstp xword ptr [bp - 0xa]               
  0C8E  test si, 4                              
  0C92  je 0xcbb                                
  0C94  push 1                                  
  0C96  wait                                    ; + OSFIX(5,0)
  0C97  fld xword ptr [bp - 0xa]                
  0C9A  sub sp, 0xa                             
  0C9D  wait                                    ; + OSFIX(5,0)
  0C9E  fstp xword ptr [bp - 0x18]              
  0CA1  wait                                    ; + OSFIX(5,0)
  0CA2  fld qword ptr [0x8d98]                  
  0CA6  sub sp, 8                               
  0CA9  wait                                    ; + OSFIX(5,0)
  0CAA  fstp qword ptr [bp - 0x20]              
  0CAD  nop                                     ; + OSFIX(6,0)
  0CAE  wait                                    
  0CAF  call 0x6ae                              
  0CB2  les bx, ptr [bp + 4]                    
  0CB5  wait                                    ; + OSFIX(4,0)
  0CB6  fstp qword ptr es:[bx]                  
  0CB9  jmp 0xcf3                               
L_0CBB:
  0CBB  test si, 8                              
  0CBF  je 0xcce                                
  0CC1  les bx, ptr [bp + 4]                    
  0CC4  wait                                    ; + OSFIX(5,0)
  0CC5  fld xword ptr [bp - 0xa]                
  0CC8  wait                                    ; + OSFIX(4,0)
  0CC9  fstp xword ptr es:[bx]                  
  0CCC  jmp 0xcf3                               
L_0CCE:
  0CCE  push 0                                  
  0CD0  wait                                    ; + OSFIX(5,0)
  0CD1  fld xword ptr [bp - 0xa]                
  0CD4  sub sp, 0xa                             
  0CD7  wait                                    ; + OSFIX(5,0)
  0CD8  fstp xword ptr [bp - 0x18]              
  0CDB  wait                                    ; + OSFIX(5,0)
  0CDC  fld qword ptr [0x8dc8]                  
  0CE0  sub sp, 8                               
  0CE3  wait                                    ; + OSFIX(5,0)
  0CE4  fstp qword ptr [bp - 0x20]              
  0CE7  nop                                     ; + OSFIX(6,0)
  0CE8  wait                                    
  0CE9  call 0x6ae                              
  0CEC  les bx, ptr [bp + 4]                    
  0CEF  wait                                    ; + OSFIX(4,0)
  0CF0  fstp dword ptr es:[bx]                  
L_0CF3:
  0CF3  nop                                     ; + OSFIX(6,0)
  0CF4  wait                                    
  0CF5  pop si                                  
  0CF6  leave                                   
  0CF7  ret                                     
  0CF8  inc bp                                  
  0CF9  push bp                                 
  0CFA  mov bp, sp                              
  0CFC  pop bp                                  
  0CFD  dec bp                                  
  0CFE  retf                                    
  0CFF  add byte ptr [di - 0x75], dl            
  0D02  in al, dx                               
  0D03  sub sp, 0x10                            
  0D06  push si                                 
  0D07  push di                                 
  0D08  mov word ptr [bp - 2], 0x8000           ; "w Creation Failed"
  0D0D  mov word ptr [bp - 4], 0xa              
  0D12  push es                                 
  0D13  les di, ptr [bp + 0x10]                 
  0D16  mov ax, 0x7fff                          ; "ow Creation Failed"
  0D19  mov bx, word ptr [bp + 4]               
  0D1C  mov cx, word ptr es:[bx + di]           
  0D1F  and word ptr [bp - 2], cx               
  0D22  and word ptr es:[bx + di], ax           
  0D25  shr bx, 1                               
  0D27  shr bx, 1                               
  0D29  shl bx, 1                               
  0D2B  jmp word ptr cs:[bx + 0xd30]            
  0D30  or ax, 0xd3c                            
  0D34  inc dx                                  
  0D35  or ax, 0x269b                           ; + OSFIX(4,0)
  0D38  fld dword ptr [di]                      
  0D3A  jmp 0xd53                               
  0D3C  wait                                    ; + OSFIX(4,0)
  0D3D  fld qword ptr es:[di]                   
  0D40  jmp 0xd53                               
  0D42  and ax, word ptr es:[di + 8]            
  0D46  cmp ax, 0x7fff                          ; "ow Creation Failed"
  0D49  je 0xd4f                                
  0D4B  and byte ptr es:[di], 0xf0              
L_0D4F:
  0D4F  wait                                    ; + OSFIX(4,0)
  0D50  fld xword ptr es:[di]                   
L_0D53:
  0D53  xor bx, bx                              
  0D55  shl cx, 1                               
  0D57  rcl bx, 1                               
  0D59  les di, ptr [bp + 0xa]                  
  0D5C  mov word ptr es:[di], bx                
  0D5F  wait                                    ; + OSFIX(5,0)
  0D60  fxam                                    
  0D62  wait                                    ; + OSFIX(5,0)
  0D63  fnstsw word ptr [bp - 6]                
  0D66  nop                                     ; + OSFIX(6,0)
  0D67  wait                                    
  0D68  mov ax, word ptr [bp - 6]               
  0D6B  and ah, 0x47                            
  0D6E  cmp ah, 0x40                            
  0D71  je 0xd89                                
  0D73  cmp ah, 5                               
  0D76  je 0xd84                                
  0D78  cmp ah, 1                               
  0D7B  je 0xd7f                                
  0D7D  jmp 0xdb7                               
L_0D7F:
  0D7F  mov dx, 0x7ffe                          ; "dow Creation Failed"
  0D82  jmp 0xdb1                               
L_0D84:
  0D84  mov dx, 0x7fff                          ; "ow Creation Failed"
  0D87  jmp 0xdb1                               
L_0D89:
  0D89  mov dx, 1                               
  0D8C  mov al, 0x30                            
  0D8E  les di, ptr [bp + 0xa]                  
  0D91  mov word ptr es:[di], 0                 
  0D96  mov cx, word ptr [bp + 0xe]             
  0D99  or cx, cx                               
  0D9B  jg 0xda0                                
  0D9D  neg cx                                  
  0D9F  inc cx                                  
L_0DA0:
  0DA0  cmp cx, 0x28                            
  0DA3  jbe 0xda8                               
  0DA5  mov cx, 0x28                            
L_0DA8:
  0DA8  cld                                     
  0DA9  les di, ptr [bp + 6]                    
  0DAC  rep stosb byte ptr es:[di], al          
  0DAE  xor al, al                              
  0DB0  stosb byte ptr es:[di], al              
L_0DB1:
  0DB1  wait                                    ; + OSFIX(5,0)
  0DB2  fstp st(0)                              
  0DB4  jmp 0xf06                               
L_0DB7:
  0DB7  wait                                    ; + OSFIX(5,0)
  0DB8  fld st(0)                               
  0DBA  wait                                    ; + OSFIX(5,0)
  0DBB  fstp xword ptr [bp - 0x10]              
  0DBE  nop                                     ; + OSFIX(6,0)
  0DBF  wait                                    
  0DC0  mov ax, word ptr [bp - 8]               
  0DC3  sub ax, 0x3fff                          
  0DC6  mov dx, 0x4d10                          
  0DC9  imul dx                                 
  0DCB  xchg bx, ax                             
  0DCC  mov ah, 0x4d                            ; "rland C++ - Copyright 1994 Borland Intl."
  0DCE  mov al, byte ptr [bp - 9]               
  0DD1  shl al, 1                               
  0DD3  mul ah                                  
  0DD5  add ax, bx                              
  0DD7  adc dx, 0                               
  0DDA  neg ax                                  
  0DDC  adc dx, 0                               
  0DDF  mov ax, word ptr [bp + 0xe]             
  0DE2  or ax, ax                               
  0DE4  jg 0xdec                                
  0DE6  neg ax                                  
  0DE8  add ax, dx                              
  0DEA  jl 0xd89                                
L_0DEC:
  0DEC  cmp ax, 0x12                            
  0DEF  jle 0xdf4                               
  0DF1  mov ax, 0x12                            
L_0DF4:
  0DF4  mov bx, ax                              
  0DF6  sub ax, dx                              
L_0DF8:
  0DF8  je 0xe22                                
  0DFA  mov si, ax                              
  0DFC  jge 0xe00                               
  0DFE  neg ax                                  
L_0E00:
  0E00  cmp ax, 0x1344                          
  0E03  jle 0xe08                               
  0E05  mov ax, 0x1344                          
L_0E08:
  0E08  push ax                                 
  0E09  lcall 0, 0xffff                         ; BC450RTL.#605
  0E0E  pop ax                                  
  0E0F  or si, si                               
  0E11  jg 0xe1a                                
  0E13  wait                                    ; + OSFIX(5,0)
  0E14  fdivp st(1)                             
  0E16  add ax, si                              
  0E18  jmp 0xdf8                               
L_0E1A:
  0E1A  wait                                    ; + OSFIX(5,0)
  0E1B  fmulp st(1)                             
  0E1D  xchg si, ax                             
  0E1E  sub ax, si                              
  0E20  jmp 0xdf8                               
L_0E22:
  0E22  push bx                                 
  0E23  lcall 0, 0xffff                         ; BC450RTL.#605
  0E28  pop ax                                  
  0E29  wait                                    ; + OSFIX(5,0)
  0E2A  fcomp st(1)                             
  0E2C  wait                                    ; + OSFIX(5,0)
  0E2D  fnstsw word ptr [bp - 6]                
  0E30  nop                                     ; + OSFIX(6,0)
  0E31  wait                                    
  0E32  test byte ptr [bp - 5], 0x45            
  0E36  je 0xe4c                                
  0E38  inc dx                                  
  0E39  inc bx                                  
  0E3A  cmp bx, 0x12                            
  0E3D  ja 0xe45                                
  0E3F  cmp word ptr [bp + 0xe], 0              
  0E43  jle 0xe72                               
L_0E45:
  0E45  wait                                    ; + OSFIX(5,0)
  0E46  fidiv word ptr [bp - 4]                 
  0E49  dec bx                                  
  0E4A  jmp 0xe72                               
L_0E4C:
  0E4C  mov ax, bx                              
  0E4E  dec ax                                  
  0E4F  push ax                                 
  0E50  lcall 0, 0xffff                         ; BC450RTL.#605
  0E55  pop ax                                  
  0E56  wait                                    ; + OSFIX(5,0)
  0E57  fcomp st(1)                             
  0E59  wait                                    ; + OSFIX(5,0)
  0E5A  fnstsw word ptr [bp - 6]                
  0E5D  nop                                     ; + OSFIX(6,0)
  0E5E  wait                                    
  0E5F  test byte ptr [bp - 5], 0x41            
  0E63  jne 0xe72                               
  0E65  dec dx                                  
  0E66  dec bx                                  
  0E67  cmp word ptr [bp + 0xe], 0              
  0E6B  jle 0xe72                               
  0E6D  wait                                    ; + OSFIX(5,0)
  0E6E  fimul word ptr [bp - 4]                 
  0E71  inc bx                                  
L_0E72:
  0E72  or bx, bx                               
  0E74  jl 0xea5                                
  0E76  wait                                    ; + OSFIX(5,0)
  0E77  frndint                                 
  0E79  mov di, ss                              
  0E7B  mov es, di                              
  0E7D  lea di, [bp - 0x10]                     
  0E80  push bx                                 
  0E81  push dx                                 
  0E82  call 0xf3c                              
  0E85  pop dx                                  
  0E86  pop bx                                  
  0E87  les di, ptr [bp + 6]                    
  0E8A  add di, bx                              
  0E8C  push di                                 
  0E8D  xor al, al                              
  0E8F  std                                     
  0E90  stosb byte ptr es:[di], al              
  0E91  lea si, [bp - 0x10]                     
  0E94  mov cx, 4                               
  0E97  nop                                     ; + OSFIX(6,0)
  0E98  wait                                    
  0E99  or bx, bx                               
  0E9B  jne 0xeac                               
  0E9D  mov ch, byte ptr ss:[si]                
  0EA0  xor ch, 1                               
  0EA3  je 0xec7                                
L_0EA5:
  0EA5  wait                                    ; + OSFIX(5,0)
  0EA6  fldz                                    
  0EA8  pop di                                  
  0EA9  jmp 0xd89                               
L_0EAC:
  0EAC  mov al, byte ptr ss:[si]                
  0EAF  inc si                                  
  0EB0  mov ah, al                              
  0EB2  shr ah, cl                              
  0EB4  and al, 0xf                             
  0EB6  add ax, 0x3030                          
  0EB9  stosb byte ptr es:[di], al              
  0EBA  or ch, al                               
  0EBC  dec bx                                  
  0EBD  je 0xec7                                
  0EBF  mov al, ah                              
  0EC1  stosb byte ptr es:[di], al              
  0EC2  or ch, al                               
  0EC4  dec bx                                  
  0EC5  jne 0xeac                               
L_0EC7:
  0EC7  pop bx                                  
  0EC8  and ch, 0xf                             
  0ECB  jne 0xede                               
  0ECD  inc dx                                  
  0ECE  cmp word ptr [bp + 0xe], 0              
  0ED2  jg 0xed8                                
  0ED4  mov byte ptr es:[bx], 0x30              
L_0ED8:
  0ED8  inc bx                                  
  0ED9  mov byte ptr es:[di + 1], 0x31          
L_0EDE:
  0EDE  mov cx, word ptr [bp + 0xe]             
  0EE1  or cx, cx                               
  0EE3  jg 0xee9                                
  0EE5  neg cx                                  
  0EE7  add cx, dx                              
L_0EE9:
  0EE9  cmp cx, 0x28                            
  0EEC  jbe 0xef1                               
  0EEE  mov cx, 0x28                            
L_0EF1:
  0EF1  mov byte ptr es:[bx], 0                 
  0EF5  mov ax, bx                              
  0EF7  sub ax, word ptr [bp + 6]               
  0EFA  sub cx, ax                              
  0EFC  jbe 0xf06                               
L_0EFE:
  0EFE  mov word ptr es:[bx], 0x30              
  0F03  inc bx                                  
  0F04  loop 0xefe                              
L_0F06:
  0F06  cld                                     
  0F07  les di, ptr [bp + 0x10]                 
  0F0A  mov bx, word ptr [bp + 4]               
  0F0D  mov cx, word ptr [bp - 2]               
  0F10  or word ptr es:[bx + di], cx            
  0F13  pop es                                  
  0F14  mov ax, dx                              
  0F16  jmp 0xf18                               
L_0F18:
  0F18  pop di                                  
  0F19  pop si                                  
  0F1A  leave                                   
  0F1B  ret 0x10                                
L_0F1E:
  0F1E  push ax                                 
  0F1F  push cx                                 
  0F20  mov al, 0x64                            ; "994 Borland Intl."
  0F22  mov cl, 4                               
  0F24  xchg dx, ax                             
  0F25  div dl                                  
  0F27  mov dl, ah                              
  0F29  aam 0xa                                 
  0F2B  shl ah, cl                              
  0F2D  or ah, al                               
  0F2F  xchg dx, ax                             
  0F30  aam 0xa                                 
  0F32  shl ah, cl                              
  0F34  or al, ah                               
  0F36  mov ah, dh                              
  0F38  stosw word ptr es:[di], ax              
  0F39  pop cx                                  
  0F3A  pop ax                                  
  0F3B  ret                                     
L_0F3C:
  0F3C  push bp                                 
  0F3D  mov bp, sp                              
  0F3F  push si                                 
  0F40  push di                                 
  0F41  cld                                     
  0F42  wait                                    ; + OSFIX(4,0)
  0F43  fstp xword ptr es:[di]                  
  0F46  nop                                     ; + OSFIX(6,0)
  0F47  wait                                    
  0F48  mov ax, word ptr es:[di + 8]            
  0F4C  and ax, 0x7fff                          ; "ow Creation Failed"
  0F4F  sub ax, 0x3ffe                          
  0F52  mov bx, word ptr es:[di]                
  0F55  mov cx, word ptr es:[di + 2]            
  0F59  mov dx, word ptr es:[di + 6]            
  0F5D  mov si, word ptr es:[di + 4]            
  0F61  cmp ax, 0                               
  0F64  jl 0xf9e                                
  0F66  sub ax, 0x3c                            
  0F69  jl 0xf8a                                
  0F6B  jg 0xfa0                                
  0F6D  cmp dx, 0xde0b                          
  0F71  jb 0xf8a                                
  0F73  ja 0xfa0                                
  0F75  cmp si, 0x6b3a                          
  0F79  jb 0xf8a                                
  0F7B  ja 0xfa0                                
  0F7D  cmp cx, 0x763f                          
  0F81  jb 0xf8a                                
  0F83  ja 0xfa0                                
  0F85  cmp bx, -0x10                           
  0F88  ja 0xfa0                                
L_0F8A:
  0F8A  mov ah, 0                               
  0F8C  sub al, 4                               
L_0F8E:
  0F8E  add al, 0x10                            
  0F90  jg 0xfa2                                
  0F92  mov ah, bh                              
  0F94  mov bx, cx                              
  0F96  mov cx, si                              
  0F98  mov si, dx                              
  0F9A  sub dx, dx                              
  0F9C  jmp 0xf8e                               
L_0F9E:
  0F9E  jmp 0x1008                              
L_0FA0:
  0FA0  jmp 0x1011                              
L_0FA2:
  0FA2  sub al, 0x10                            
  0FA4  jge 0xfb4                               
L_0FA6:
  0FA6  shr dx, 1                               
  0FA8  rcr si, 1                               
  0FAA  rcr cx, 1                               
  0FAC  rcr bx, 1                               
  0FAE  rcr ah, 1                               
  0FB0  inc al                                  
  0FB2  jl 0xfa6                                
L_0FB4:
  0FB4  add ah, ah                              
  0FB6  adc bx, 0                               
  0FB9  adc cx, 0                               
  0FBC  adc si, 0                               
  0FBF  adc dx, 0                               
  0FC2  xchg si, ax                             
  0FC3  mov si, 0x2710                          
  0FC6  div si                                  
  0FC8  xchg cx, ax                             
  0FC9  div si                                  
  0FCB  xchg bx, ax                             
  0FCC  div si                                  
  0FCE  call 0xf1e                              
  0FD1  sub dx, dx                              
  0FD3  xchg cx, ax                             
  0FD4  div si                                  
  0FD6  xchg bx, ax                             
  0FD7  div si                                  
  0FD9  xchg cx, ax                             
  0FDA  div si                                  
  0FDC  call 0xf1e                              
  0FDF  mov dx, bx                              
  0FE1  xchg cx, ax                             
  0FE2  div si                                  
  0FE4  xchg cx, ax                             
  0FE5  div si                                  
  0FE7  call 0xf1e                              
  0FEA  mov dx, cx                              
  0FEC  div si                                  
  0FEE  call 0xf1e                              
  0FF1  aam 0xa                                 
  0FF3  mov cl, 4                               
  0FF5  shl ah, cl                              
  0FF7  or al, ah                               
  0FF9  stosb byte ptr es:[di], al              
L_0FFA:
  0FFA  mov si, word ptr [bp - 4]               
  0FFD  mov al, byte ptr es:[si + 9]            
  1001  and al, 0x80                            
  1003  stosb byte ptr es:[di], al              
  1004  pop di                                  
  1005  pop si                                  
  1006  pop bp                                  
  1007  ret                                     
L_1008:
  1008  mov al, 0                               
L_100A:
  100A  mov cx, 9                               
  100D  rep stosb byte ptr es:[di], al          
  100F  jmp 0xffa                               
L_1011:
  1011  mov al, 0x99                            
  1013  jmp 0x100a                              

;--- rtl_ftol (seg1:1015) ------------------------------
  1015  push bp                                 
  1016  mov bp, sp                              
  1018  sub sp, 0xa                             
  101B  wait                                    ; + OSFIX(5,0)
  101C  fnstcw word ptr [bp - 2]                
  101F  nop                                     ; + OSFIX(6,0)
  1020  wait                                    
  1021  mov al, byte ptr [bp - 1]               
  1024  or byte ptr [bp - 1], 0xc               
  1028  wait                                    ; + OSFIX(5,0)
  1029  fldcw word ptr [bp - 2]                 
  102C  wait                                    ; + OSFIX(5,0)
  102D  fistp qword ptr [bp - 0xa]              
  1030  mov byte ptr [bp - 1], al               
  1033  wait                                    ; + OSFIX(5,0)
  1034  fldcw word ptr [bp - 2]                 
  1037  mov ax, word ptr [bp - 0xa]             
  103A  mov dx, word ptr [bp - 8]               
  103D  mov sp, bp                              
  103F  pop bp                                  
  1040  retf                                    

;--- rtl_lmul (seg1:1041) ------------------------------
  1041  push si                                 
  1042  xchg si, ax                             
  1043  xchg dx, ax                             
  1044  test ax, ax                             
  1046  je 0x104a                               
  1048  mul bx                                  
L_104A:
  104A  jcxz 0x1051                             
  104C  xchg cx, ax                             
  104D  mul si                                  
  104F  add ax, cx                              
L_1051:
  1051  xchg si, ax                             
  1052  mul bx                                  
  1054  add dx, si                              
  1056  pop si                                  
  1057  retf                                    
  1058  pop cx                                  
  1059  push cs                                 
  105A  push cx                                 

;--- rtl_ldiv (seg1:105B) ------------------------------
  105B  xor cx, cx                              
  105D  jmp 0x1075                              
  105F  pop cx                                  
  1060  push cs                                 
  1061  push cx                                 

;--- rtl_uldiv (seg1:1062) ------------------------------
  1062  mov cx, 1                               
  1065  jmp 0x1075                              
  1067  pop cx                                  
  1068  push cs                                 
  1069  push cx                                 

;--- rtl_lmod (seg1:106A) ------------------------------
  106A  mov cx, 2                               
  106D  jmp 0x1075                              
  106F  pop cx                                  
  1070  push cs                                 
  1071  push cx                                 
  1072  mov cx, 3                               
L_1075:
  1075  push bp                                 
  1076  push si                                 
  1077  push di                                 
  1078  mov bp, sp                              
  107A  mov di, cx                              
  107C  mov ax, word ptr [bp + 0xa]             
  107F  mov dx, word ptr [bp + 0xc]             
  1082  mov bx, word ptr [bp + 0xe]             
  1085  mov cx, word ptr [bp + 0x10]            
  1088  or cx, cx                               
  108A  jne 0x1094                              
  108C  or dx, dx                               
  108E  je 0x10f9                               
  1090  or bx, bx                               
  1092  je 0x10f9                               
L_1094:
  1094  test di, 1                              
  1098  jne 0x10b6                              
  109A  or dx, dx                               
  109C  jns 0x10a8                              
  109E  neg dx                                  
  10A0  neg ax                                  
  10A2  sbb dx, 0                               
  10A5  or di, 0xc                              
L_10A8:
  10A8  or cx, cx                               
  10AA  jns 0x10b6                              
  10AC  neg cx                                  
  10AE  neg bx                                  
  10B0  sbb cx, 0                               
  10B3  xor di, 4                               
L_10B6:
  10B6  mov bp, cx                              
  10B8  mov cx, 0x20                            
  10BB  push di                                 
  10BC  xor di, di                              
  10BE  xor si, si                              
L_10C0:
  10C0  shl ax, 1                               
  10C2  rcl dx, 1                               
  10C4  rcl si, 1                               
  10C6  rcl di, 1                               
  10C8  cmp di, bp                              
  10CA  jb 0x10d7                               
  10CC  ja 0x10d2                               
  10CE  cmp si, bx                              
  10D0  jb 0x10d7                               
L_10D2:
  10D2  sub si, bx                              
  10D4  sbb di, bp                              
  10D6  inc ax                                  
L_10D7:
  10D7  loop 0x10c0                             
  10D9  pop bx                                  
  10DA  test bx, 2                              
  10DE  je 0x10e6                               
  10E0  mov ax, si                              
  10E2  mov dx, di                              
  10E4  shr bx, 1                               
L_10E6:
  10E6  test bx, 4                              
  10EA  je 0x10f3                               
  10EC  neg dx                                  
  10EE  neg ax                                  
  10F0  sbb dx, 0                               
L_10F3:
  10F3  pop di                                  
  10F4  pop si                                  
  10F5  pop bp                                  
  10F6  retf 8                                  
L_10F9:
  10F9  div bx                                  
  10FB  test di, 2                              
  10FF  je 0x1102                               
  1101  xchg dx, ax                             
L_1102:
  1102  xor dx, dx                              
  1104  jmp 0x10f3                              
  1106  pop bx                                  
  1107  push cs                                 
  1108  push bx                                 

;--- rtl_llshift (seg1:1109) ------------------------------
  1109  cmp cl, 0x10                            
  110C  jae 0x111e                              
  110E  mov bx, ax                              
  1110  shl ax, cl                              
  1112  shl dx, cl                              
  1114  neg cl                                  
  1116  add cl, 0x10                            
  1119  shr bx, cl                              
  111B  or dx, bx                               
  111D  retf                                    
L_111E:
  111E  sub cl, 0x10                            
  1121  xchg dx, ax                             
  1122  xor ax, ax                              
  1124  shl dx, cl                              
  1126  retf                                    
  1127  pop bx                                  
  1128  push cs                                 
  1129  push bx                                 

;--- rtl_larshift (seg1:112A) ------------------------------
  112A  cmp cl, 0x10                            
  112D  jae 0x113f                              
  112F  mov bx, dx                              
  1131  shr ax, cl                              
  1133  sar dx, cl                              
  1135  neg cl                                  
  1137  add cl, 0x10                            
  113A  shl bx, cl                              
  113C  or ax, bx                               
  113E  retf                                    
L_113F:
  113F  sub cl, 0x10                            
  1142  xchg dx, ax                             
  1143  cdq                                     
  1144  sar ax, cl                              
  1146  retf                                    
  1147  pop bx                                  
  1148  push cs                                 
  1149  push bx                                 

;--- rtl_lurshift (seg1:114A) ------------------------------
  114A  cmp cl, 0x10                            
  114D  jae 0x115f                              
  114F  mov bx, dx                              
  1151  shr ax, cl                              
  1153  shr dx, cl                              
  1155  neg cl                                  
  1157  add cl, 0x10                            
  115A  shl bx, cl                              
  115C  or ax, bx                               
  115E  retf                                    
L_115F:
  115F  sub cl, 0x10                            
  1162  xchg dx, ax                             
  1163  xor dx, dx                              
  1165  shr ax, cl                              
  1167  retf                                    
L_1168:
  1168  push si                                 
  1169  xchg si, ax                             
  116A  xchg dx, ax                             
  116B  test ax, ax                             
  116D  je 0x1171                               
  116F  mul bx                                  
L_1171:
  1171  jcxz 0x1178                             
  1173  xchg cx, ax                             
  1174  mul si                                  
  1176  add ax, cx                              
L_1178:
  1178  xchg si, ax                             
  1179  mul bx                                  
  117B  add dx, si                              
  117D  pop si                                  
  117E  ret                                     
  117F  add byte ptr [di + 0x55], al            ; "+ - Copyright 1994 Borland Intl."
  1182  mov bp, sp                              
  1184  push si                                 
  1185  push di                                 
  1186  mov ax, word ptr [bp + 6]               
  1189  mov word ptr [0x8dd2], 0                
  118F  mov word ptr [0x8dd0], ax               
  1192  pop di                                  
  1193  pop si                                  
  1194  pop bp                                  
  1195  dec bp                                  
  1196  retf                                    

;--- rtl_rand (seg1:1197) ------------------------------
  1197  push si                                 
  1198  push di                                 
  1199  mov cx, word ptr [0x8dd2]               
  119D  mov bx, word ptr [0x8dd0]               
  11A1  mov dx, 0x15a                           
  11A4  mov ax, 0x4e35                          
  11A7  call 0x1168                             
  11AA  add ax, 1                               
  11AD  adc dx, 0                               
  11B0  mov word ptr [0x8dd2], dx               
  11B4  mov word ptr [0x8dd0], ax               
  11B7  mov ax, word ptr [0x8dd2]               
  11BA  and ax, 0x7fff                          ; "ow Creation Failed"
  11BD  pop di                                  
  11BE  pop si                                  
  11BF  retf                                    

;--- rtl_fp_exception_callback (seg1:11C0) ------------------------------
  11C0  push ds                                 
  11C1  push ax                                 
  11C2  nop                                     
  11C3  push cs                                 
  11C4  call 0xf2                               
  11C7  mov ds, ax                              
  11C9  lcall 0, 0xffff                         ; BC450RTL.#658
  11CE  pop ax                                  
  11CF  pop ds                                  
  11D0  retf                                    
  11D1  mov bx, 1                               
  11D4  lcall 0, 0xffff                         ; WIN87EM.#1
  11D9  retf                                    
  11DA  mov bx, 2                               
  11DD  lcall 0, 0xffff                         ; WIN87EM.#1
  11E2  ret                                     
  11E3  cmp word ptr [0x47], 0                  
  11E8  je 0x11f4                               
  11EA  push ds                                 
  11EB  mov ax, 0x8dd4                          ; "WIN87EM"
  11EE  push ax                                 
  11EF  lcall 0, 0xffff                         ; KERNEL.LoadLibrary
L_11F4:
  11F4  mov word ptr [0x8e7e], 0xffff           ; WIN87EM.#1
  11FA  mov word ptr [0x8e80], 0xffff           ; SEG WIN87EM.#1
  1200  xor bx, bx                              
  1202  lcall 0, 0xffff                         ; WIN87EM.#1
  1207  mov bx, 3                               
  120A  mov dx, 0                               ; + SEG rtl_fp_exception_callback
  120D  mov ax, 0xffff                          ; rtl_fp_exception_callback
  1210  lcall 0, 0xffff                         ; WIN87EM.#1
  1215  ret                                     

;--- operator_delete (seg1:1216) ------------------------------
  1216  inc bp                                  
  1217  push bp                                 
  1218  mov bp, sp                              
  121A  push si                                 
  121B  push di                                 
  121C  push word ptr [bp + 8]                  
  121F  push word ptr [bp + 6]                  
  1222  nop                                     
  1223  push cs                                 
  1224  call 0x159b                             
  1227  add sp, 4                               
  122A  pop di                                  
  122B  pop si                                  
  122C  pop bp                                  
  122D  dec bp                                  
  122E  retf                                    
  122F  add bh, bh                              ; seg1:1412
  1231  inc word ptr [bx + si]                  
  1233  add byte ptr [si], al                   
  1235  add dl, bh                              
  1237  inc word ptr [bx + si]                  
  1239  add byte ptr [bx + si], al              
  123B  add byte ptr [bx + si], al              
  123D  add byte ptr [bx + si], al              
  123F  add byte ptr [bx + si], al              
  1241  add ah, bl                              
  1243  inc word ptr [bx + si]                  
  1245  add byte ptr [di], al                   
  1247  add byte ptr [bx + si], al              
  1249  add bh, bh                              ; operator_new
  124B  inc word ptr [di + 0x55]                ; "+ - Copyright 1994 Borland Intl."
  124E  mov bp, sp                              
  1250  sub sp, 0x24                            
  1253  push si                                 
  1254  push di                                 
  1255  mov ax, 0xffff                          ; SEG operator_new
  1258  mov bx, 0xffff                          ; seg1:123E
  125B  nop                                     
  125C  push cs                                 
  125D  call 0x5dd                              
  1260  push 0                                  
  1262  push 0                                  
  1264  push 0                                  
  1266  push 0                                  
  1268  push 5                                  
  126A  push 0                                  ; + SEG rtl_xalloc_copy_ctor
  126D  push 0xffff                             ; rtl_xalloc_copy_ctor
  1270  push 0                                  
  1272  push 0                                  
  1274  push ds                                 
  1275  push 0x8ddc                             
  1278  push ss                                 
  1279  lea ax, [bp - 6]                        
  127C  push ax                                 
  127D  lcall 0, 0xffff                         ; BC450RTL.#232
  1282  add sp, 8                               
  1285  mov ax, word ptr [0x8de0]               
  1288  mov word ptr [bp - 2], ax               
  128B  lcall 0, 0xffff                         ; BC450RTL.#662
  1290  mov bx, ax                              
  1292  mov es, dx                              
  1294  add word ptr es:[bx], 1                 
  1298  adc word ptr es:[bx + 2], 0             
  129D  lea ax, [bp - 6]                        
  12A0  push ss                                 
  12A1  push ax                                 
  12A2  push 0                                  ; + SEG seg1:1412
  12A5  push 0x1412                             
  12A8  lcall 0, 0xffff                         ; BC450RTL.#238
  12AD  add sp, 0x1a                            
  12B0  pop di                                  
  12B1  pop si                                  
  12B2  leave                                   
  12B3  dec bp                                  
  12B4  retf                                    
  12B5  inc bp                                  
  12B6  push bp                                 
  12B7  mov bp, sp                              
  12B9  sub sp, 4                               
  12BC  push si                                 
  12BD  push di                                 
  12BE  mov dx, word ptr [0x8de4]               
  12C2  mov ax, word ptr [0x8de2]               
  12C5  mov word ptr [bp - 2], dx               
  12C8  mov word ptr [bp - 4], ax               
  12CB  mov dx, word ptr [bp + 8]               
  12CE  mov ax, word ptr [bp + 6]               
  12D1  mov word ptr [0x8de4], dx               
  12D5  mov word ptr [0x8de2], ax               
  12D8  mov dx, word ptr [bp - 2]               
  12DB  mov ax, word ptr [bp - 4]               
  12DE  pop di                                  
  12DF  pop si                                  
  12E0  leave                                   
  12E1  dec bp                                  
  12E2  retf                                    

;--- operator_new (seg1:12E3) ------------------------------
  12E3  inc bp                                  
  12E4  push bp                                 
  12E5  mov bp, sp                              
  12E7  sub sp, 4                               
  12EA  push si                                 
  12EB  push di                                 
  12EC  mov word ptr [bp - 2], 0                
  12F1  mov word ptr [bp - 4], 0                
  12F6  cmp word ptr [bp + 6], 0                
  12FA  je 0x1301                               
  12FC  mov ax, word ptr [bp + 6]               
  12FF  jmp 0x1304                              
L_1301:
  1301  mov ax, 1                               
L_1304:
  1304  mov word ptr [bp + 6], ax               
  1307  jmp 0x130d                              
L_1309:
  1309  lcall [0x8de2]                          
L_130D:
  130D  push word ptr [bp + 6]                  
  1310  nop                                     
  1311  push cs                                 
  1312  call 0x153c                             
  1315  pop cx                                  
  1316  mov word ptr [bp - 2], dx               
  1319  mov word ptr [bp - 4], ax               
  131C  or ax, dx                               
  131E  jne 0x1329                              
  1320  mov ax, word ptr [0x8de2]               
  1323  or ax, word ptr [0x8de4]                
  1327  jne 0x1309                              
L_1329:
  1329  mov dx, word ptr [bp - 2]               
  132C  mov ax, word ptr [bp - 4]               
  132F  pop di                                  
  1330  pop si                                  
  1331  leave                                   
  1332  dec bp                                  
  1333  retf                                    

;--- sub_1_1334 (seg1:1334) ------------------------------
  1334  db 0xff                                 
  1335  inc word ptr [bx + si]                  
  1337  add byte ptr [bx + si], al              
  1339  add bh, bh                              ; seg26:8DDC
  133B  inc word ptr [bx + si]                  
  133D  add bh, bh                              ; seg1:13D8
  133F  inc word ptr [bx + si]                  
  1341  add byte ptr [si], al                   
  1343  add ah, bh                              
  1345  inc word ptr [bx + si]                  
  1347  add byte ptr [bx + si], al              
  1349  add byte ptr [bx + si], al              
  134B  add byte ptr [bx + si], al              
  134D  add byte ptr [bx + si], al              
  134F  add dh, bl                              
  1351  inc word ptr [bx + si]                  
  1353  add byte ptr [di], al                   
  1355  add byte ptr [bx + si], al              
  1357  add bh, bh                              ; seg1:1334
  1359  inc word ptr [di + 0x55]                ; "+ - Copyright 1994 Borland Intl."
  135C  mov bp, sp                              
  135E  sub sp, 0x22                            
  1361  push si                                 
  1362  push di                                 
  1363  mov ax, 0xffff                          ; SEG operator_new
  1366  mov bx, 0xffff                          ; seg1:134C
  1369  nop                                     
  136A  push cs                                 
  136B  call 0x5dd                              
  136E  mov word ptr [bp - 0x16], 6             
  1373  push 0                                  
  1375  push ds                                 
  1376  push 0x8de6                             ; "Out of memory"
  1379  push ss                                 
  137A  lea ax, [bp - 4]                        
  137D  push ax                                 
  137E  lcall 0, 0xffff                         ; BC450RTL.#279
  1383  add sp, 8                               
  1386  lea ax, [bp - 4]                        
  1389  push ss                                 
  138A  push ax                                 
  138B  push ds                                 
  138C  push 0x8ddc                             
  138F  lcall 0, 0xffff                         ; BC450RTL.#227
  1394  add sp, 0xa                             
  1397  push 2                                  
  1399  push ss                                 
  139A  lea ax, [bp - 4]                        
  139D  push ax                                 
  139E  lcall 0, 0xffff                         ; BC450RTL.#336
  13A3  add sp, 6                               
  13A6  push word ptr [bp - 0x22]               
  13A9  lcall 0, 0xffff                         ; BC450RTL.#661
  13AE  pop di                                  
  13AF  pop si                                  
  13B0  leave                                   
  13B1  dec bp                                  
  13B2  retf                                    

;--- rtl_destroy_static_xalloc (seg1:13B3) ------------------------------
  13B3  push si                                 
  13B4  push di                                 
  13B5  lcall 0, 0xffff                         ; BC450RTL.#662
  13BA  mov bx, ax                              
  13BC  mov es, dx                              
  13BE  sub word ptr es:[bx], 1                 
  13C2  sbb word ptr es:[bx + 2], 0             
  13C7  push 0                                  
  13C9  push ds                                 
  13CA  push 0x8ddc                             
  13CD  lcall 0, 0xffff                         ; BC450RTL.#233
  13D2  add sp, 6                               
  13D5  pop di                                  
  13D6  pop si                                  
  13D7  retf                                    

;--- sub_1_13D8 (seg1:13D8) ------------------------------
  13D8  add al, 0                               
  13DA  add ax, word ptr [bx + si]              
  13DC  add bh, bh                              
  13DF  inc word ptr [bp + di]                  
  13E1  add byte ptr [0x3200], ch               
  13E5  add byte ptr [bx + si], al              
  13E7  add byte ptr [bx + si], al              
  13E9  add byte ptr [bx + si], al              
  13EB  add byte ptr [bx + si], al              
  13ED  add byte ptr [bx + si], al              
  13EF  add byte ptr [bx + si], al              
  13F1  add byte ptr [bx + di], al              
  13F3  add byte ptr [bx + di], al              
  13F5  add bh, bh                              ; BC450RTL.#336
  13F7  inc word ptr [bx + si]                  
  13F9  add byte ptr [di], al                   
  13FB  add byte ptr [0x7300], dh               
  13FF  je 0x1473                               
  1401  imul bp, word ptr [bp + 0x67], 0        ; " Borland Intl."
  1406  add byte ptr [bx + si], al              
  1408  add byte ptr [bx + si], al              
  140A  add byte ptr [bx + si], al              
  140C  add byte ptr [bx + si], al              
  140E  add byte ptr [bx + si], al              
  1410  add byte ptr [bx + si], al              

;--- sub_1_1412 (seg1:1412) ------------------------------
  1412  push es                                 
  1413  add byte ptr [bp + di], al              
  1415  add byte ptr [0xff00], ah               
  1419  inc word ptr [bx]                       
  141B  add byte ptr [0x3a00], ch               
  141F  add byte ptr [bx + si], al              
  1421  add byte ptr [bx + si], al              
  1423  add byte ptr [bx + si], al              
  1425  add byte ptr [bx + si], al              
  1427  add byte ptr [bx + si], al              
  1429  add byte ptr [bx + si], al              
  142B  add byte ptr [bp + si], al              
  142D  add byte ptr [bp + si], al              
  142F  add bh, bh                              ; rtl_xalloc_dtor
  1431  inc word ptr [bx + si]                  
  1433  add byte ptr [di], al                   
  1435  add byte ptr [0x7800], bh               
  1439  popaw                                   
  143A  insb byte ptr es:[di], dx               
  143B  insb byte ptr es:[di], dx               
  143C  outsw dx, word ptr [si]                 
  143D  arpl word ptr [bx + si], ax             
  143F  add bh, bh                              ; seg1:14EF
  1441  inc word ptr [bx + si]                  
  1443  add byte ptr [bx + si], al              
  1445  add byte ptr [bp + di], al              
  1447  add byte ptr [bx + si], al              
  1449  add byte ptr [bx + si], al              
  144B  add byte ptr [bx + si], al              
  144D  add byte ptr [bx + si], al              
  144F  add byte ptr [bx + si], al              
  1451  add byte ptr [bx + si], al              
  1453  add byte ptr [di + 0x55], al            ; "+ - Copyright 1994 Borland Intl."
  1456  mov bp, sp                              
  1458  push si                                 
  1459  push di                                 
  145A  push word ptr [bp + 0xc]                
  145D  push word ptr [bp + 0xa]                
  1460  push word ptr [bp + 8]                  
  1463  push word ptr [bp + 6]                  
  1466  lcall 0, 0xffff                         ; BC450RTL.#232
  146B  add sp, 8                               
  146E  les bx, ptr [bp + 0xa]                  
  1471  mov ax, word ptr es:[bx + 4]            
  1475  les bx, ptr [bp + 6]                    
  1478  mov word ptr es:[bx + 4], ax            
  147C  lcall 0, 0xffff                         ; BC450RTL.#662
  1481  mov bx, ax                              
  1483  mov es, dx                              
  1485  add word ptr es:[bx], 1                 
  1489  adc word ptr es:[bx + 2], 0             
  148E  mov dx, word ptr [bp + 8]               
  1491  mov ax, word ptr [bp + 6]               
  1494  pop di                                  
  1495  pop si                                  
  1496  pop bp                                  
  1497  dec bp                                  
  1498  retf                                    

;--- rtl_xalloc_dtor (seg1:1499) ------------------------------
  1499  mov ax, 0xffff                          ; SEG seg26:8DDC
  149C  inc bp                                  
  149D  push bp                                 
  149E  mov bp, sp                              
  14A0  push ds                                 
  14A1  mov ds, ax                              
  14A3  push si                                 
  14A4  push di                                 
  14A5  mov ax, word ptr [bp + 6]               
  14A8  or ax, word ptr [bp + 8]                
  14AB  je 0x14e7                               
  14AD  lcall 0, 0xffff                         ; BC450RTL.#662
  14B2  mov bx, ax                              
  14B4  mov es, dx                              
  14B6  sub word ptr es:[bx], 1                 
  14BA  sbb word ptr es:[bx + 2], 0             
  14BF  push 0                                  
  14C1  push word ptr [bp + 8]                  
  14C4  push word ptr [bp + 6]                  
  14C7  lcall 0, 0xffff                         ; BC450RTL.#233
  14CC  add sp, 6                               
  14CF  test byte ptr [bp + 0xa], 1             
  14D3  je 0x14e5                               
  14D5  push word ptr [bp + 8]                  
  14D8  push word ptr [bp + 6]                  
  14DB  nop                                     
  14DC  push cs                                 
  14DD  call 0x1216                             
  14E0  add sp, 4                               
  14E3  jmp 0x14e9                              
L_14E5:
  14E5  jmp 0x14e9                              
L_14E7:
  14E7  xor ax, ax                              
L_14E9:
  14E9  pop di                                  
  14EA  pop si                                  
  14EB  pop ds                                  
  14EC  pop bp                                  
  14ED  dec bp                                  
  14EE  retf                                    

;--- sub_1_14EF (seg1:14EF) ------------------------------
  14EF  add al, 0                               
  14F1  add ax, word ptr [bx + si]              
  14F3  add bh, bh                              
  14F6  inc word ptr [bp + di]                  
  14F8  add byte ptr [si], ch                   
  14FA  add byte ptr [bx + si], dh              
  14FC  add byte ptr [bx + si], al              
  14FE  add byte ptr [bx + si], al              
  1500  add byte ptr [bx + si], al              
  1502  add byte ptr [bx + si], al              
  1504  add byte ptr [bx + si], al              
  1506  add byte ptr [bx + si], al              
  1508  add byte ptr [bx + di], al              
  150A  add byte ptr [bx + di], al              
  150C  add bh, bh                              ; BC450RTL.#233
  150E  inc word ptr [bx + si]                  
  1510  add byte ptr [di], al                   
  1512  add byte ptr [si], dh                   
  1514  add byte ptr [bx + si + 0x6d], bh       ; "nd Intl."
  1517  jae 0x1580                              
  1519  add byte ptr [bx + si], al              
  151B  add byte ptr [bx + si], al              
  151D  add byte ptr [bx + si], al              
  151F  add byte ptr [bx + si], al              
  1521  add byte ptr [bx + si], al              
  1523  add byte ptr [bx + si], al              
  1525  add byte ptr [bx + si], al              
  1527  add byte ptr [di + 0x55], al            ; "+ - Copyright 1994 Borland Intl."
  152A  mov bp, sp                              
  152C  push si                                 
  152D  push di                                 
  152E  push word ptr [bp + 6]                  
  1531  nop                                     
  1532  push cs                                 
  1533  call 0x12e3                             
  1536  pop cx                                  
  1537  pop di                                  
  1538  pop si                                  
  1539  pop bp                                  
  153A  dec bp                                  
  153B  retf                                    

;--- rtl_farmalloc (seg1:153C) ------------------------------
  153C  inc bp                                  
  153D  push bp                                 
  153E  mov bp, sp                              
  1540  push si                                 
  1541  push di                                 
  1542  push word ptr [0x45]                    
  1546  push 0                                  
  1548  push word ptr [bp + 6]                  
  154B  lcall 0, 0xffff                         ; BC450RTL.#652
  1550  add sp, 6                               
  1553  pop di                                  
  1554  pop si                                  
  1555  pop bp                                  
  1556  dec bp                                  
  1557  retf                                    
  1558  inc bp                                  
  1559  push bp                                 
  155A  mov bp, sp                              
  155C  push si                                 
  155D  push di                                 
  155E  push word ptr [0x45]                    
  1562  push 0                                  
  1564  push word ptr [bp + 0xa]                
  1567  push word ptr [bp + 8]                  
  156A  push word ptr [bp + 6]                  
  156D  lcall 0, 0xffff                         ; BC450RTL.#655
  1572  add sp, 0xa                             
  1575  pop di                                  
  1576  pop si                                  
  1577  pop bp                                  
  1578  dec bp                                  
  1579  retf                                    
  157A  inc bp                                  
  157B  push bp                                 
  157C  mov bp, sp                              
  157E  push si                                 
  157F  push di                                 
L_1580:
  1580  push word ptr [0x45]                    
  1584  push 0                                  
  1586  push word ptr [bp + 8]                  
  1589  push 0                                  
  158B  push word ptr [bp + 6]                  
  158E  lcall 0, 0xffff                         ; BC450RTL.#653
  1593  add sp, 0xa                             
  1596  pop di                                  
  1597  pop si                                  
  1598  pop bp                                  
  1599  dec bp                                  
  159A  retf                                    

;--- farfree (seg1:159B) ------------------------------
  159B  inc bp                                  
  159C  push bp                                 
  159D  mov bp, sp                              
  159F  push si                                 
  15A0  push di                                 
  15A1  push word ptr [0x45]                    
  15A5  push word ptr [bp + 8]                  
  15A8  push word ptr [bp + 6]                  
  15AB  lcall 0, 0xffff                         ; BC450RTL.#654
  15B0  add sp, 6                               
  15B3  pop di                                  
  15B4  pop si                                  
  15B5  pop bp                                  
  15B6  dec bp                                  
  15B7  retf                                    

;--- rtl_memcpy (seg1:15B8) ------------------------------
  15B8  push bp                                 
  15B9  mov bp, sp                              
  15BB  push si                                 
  15BC  push di                                 
  15BD  push ds                                 
  15BE  lds si, ptr [bp + 6]                    
  15C1  les di, ptr [bp + 0xa]                  
  15C4  cld                                     
  15C5  shr cx, 1                               
  15C7  rep movsw word ptr es:[di], word ptr [si]
  15C9  adc cx, cx                              
  15CB  rep movsb byte ptr es:[di], byte ptr [si]
  15CD  pop ds                                  
  15CE  pop di                                  
  15CF  pop si                                  
  15D0  pop bp                                  
  15D1  retf 8                                  
  15D4  pop bx                                  
  15D5  sub sp, cx                              
  15D7  push cs                                 
  15D8  jmp 0x15df                              

;--- rtl_push_struct_arg (seg1:15DA) ------------------------------
  15DA  pop bx                                  
  15DB  pop es                                  
  15DC  sub sp, cx                              
  15DE  push es                                 
L_15DF:
  15DF  push bx                                 
  15E0  push di                                 
  15E1  push ds                                 
  15E2  mov di, sp                              
  15E4  add di, 8                               
  15E7  mov bx, ss                              
  15E9  mov es, bx                              
  15EB  mov ds, dx                              
  15ED  xchg si, ax                             
  15EE  cld                                     
  15EF  shr cx, 1                               
  15F1  rep movsw word ptr es:[di], word ptr [si]
  15F3  adc cx, cx                              
  15F5  rep movsb byte ptr es:[di], byte ptr [si]
  15F7  xchg si, ax                             
  15F8  pop ds                                  
  15F9  pop di                                  
  15FA  retf                                    
  15FB  add byte ptr [di + 0x55], al            ; "+ - Copyright 1994 Borland Intl."
  15FE  mov bp, sp                              
  1600  push si                                 
  1601  push di                                 
  1602  push word ptr [bp + 8]                  
  1605  push word ptr [bp + 6]                  
  1608  nop                                     
  1609  push cs                                 
  160A  call 0x184c                             
  160D  add sp, 4                               
  1610  pop di                                  
  1611  pop si                                  
  1612  pop bp                                  
  1613  dec bp                                  
  1614  retf                                    
  1615  add byte ptr [bp + 0x57], dl            ; "- Copyright 1994 Borland Intl."
  1618  nop                                     
  1619  push cs                                 
  161A  call 0xf2                               
  161D  mov ds, ax                              
  161F  push ds                                 
  1620  push 0x8df4                             ; "Pure virtual function called"
  1623  nop                                     
  1624  push cs                                 
  1625  call 0x15fc                             
  1628  add sp, 4                               
  162B  push 1                                  
  162D  nop                                     
  162E  push cs                                 
  162F  call 0x171b                             
  1632  pop cx                                  
  1633  pop di                                  
  1634  pop si                                  
  1635  ret                                     

;--- rtl_pure_virtual_called (seg1:1636) ------------------------------
  1636  push si                                 
  1637  push di                                 
  1638  nop                                     
  1639  push cs                                 
  163A  call 0xf2                               
  163D  mov ds, ax                              
  163F  push ds                                 
  1640  push 0x8e11                             ; "Pure virtual function called"
  1643  nop                                     
  1644  push cs                                 
  1645  call 0x15fc                             
  1648  add sp, 4                               
  164B  push 1                                  
  164D  nop                                     
  164E  push cs                                 
  164F  call 0x171b                             
  1652  pop cx                                  
  1653  pop di                                  
  1654  pop si                                  
  1655  retf                                    

;--- rtl_abort (seg1:1656) ------------------------------
  1656  push si                                 
  1657  push di                                 
  1658  push 0x16                               
  165A  lcall 0, 0xffff                         ; BC450RTL.#656
  165F  pop cx                                  
  1660  nop                                     
  1661  push cs                                 
  1662  call 0x1762                             
  1665  pop di                                  
  1666  pop si                                  
  1667  retf                                    
  1668  inc bp                                  
  1669  push bp                                 
  166A  mov bp, sp                              
  166C  push si                                 
  166D  push di                                 
  166E  cmp word ptr [0x8e2e], 0x20             
  1673  jne 0x167a                              
  1675  mov ax, 1                               
  1678  jmp 0x1695                              
L_167A:
  167A  mov bx, word ptr [0x8e2e]               
  167E  shl bx, 2                               
  1681  mov dx, word ptr [bp + 8]               
  1684  mov ax, word ptr [bp + 6]               
  1687  mov word ptr [bx - 0x6794], dx          
  168B  mov word ptr [bx - 0x6796], ax          
  168F  inc word ptr [0x8e2e]                   
  1693  xor ax, ax                              
L_1695:
  1695  pop di                                  
  1696  pop si                                  
  1697  pop bp                                  
  1698  dec bp                                  
  1699  retf                                    

;--- rtl_exit_core (seg1:169A) ------------------------------
  169A  push si                                 
  169B  push di                                 
  169C  pop di                                  
  169D  pop si                                  
  169E  retf                                    
L_169F:
  169F  push bp                                 
  16A0  mov bp, sp                              
  16A2  push si                                 
  16A3  push di                                 
  16A4  cmp word ptr [bp + 8], 0                
  16A8  jne 0x16ee                              
  16AA  mov ax, ds                              
  16AC  mov dx, ss                              
  16AE  cmp ax, dx                              
  16B0  je 0x16c7                               
  16B2  push word ptr [0x3a]                    
  16B6  lcall 0, 0xffff                         ; KERNEL.GetModuleUsage
  16BB  cmp ax, 1                               
  16BE  jg 0x16ee                               
  16C0  cmp word ptr [0x8e3c], 0                
  16C5  jne 0x16ee                              
L_16C7:
  16C7  mov word ptr [0x8e3c], 1                
  16CD  jmp 0x16de                              
L_16CF:
  16CF  dec word ptr [0x8e2e]                   
  16D3  mov bx, word ptr [0x8e2e]               
  16D7  shl bx, 2                               
  16DA  lcall [bx - 0x6796]                     
L_16DE:
  16DE  cmp word ptr [0x8e2e], 0                
  16E3  jne 0x16cf                              
  16E5  nop                                     
  16E6  push cs                                 
  16E7  call 0xc9                               
  16EA  lcall [0x8e30]                          
L_16EE:
  16EE  nop                                     
  16EF  push cs                                 
  16F0  call 0xdc                               
  16F3  nop                                     
  16F4  push cs                                 
  16F5  call 0xdb                               
  16F8  cmp word ptr [bp + 6], 0                
  16FC  jne 0x1715                              
  16FE  cmp word ptr [bp + 8], 0                
  1702  jne 0x170c                              
  1704  lcall [0x8e34]                          
  1708  lcall [0x8e38]                          
L_170C:
  170C  push word ptr [bp + 4]                  
  170F  nop                                     
  1710  push cs                                 
  1711  call 0xdd                               
  1714  pop cx                                  
L_1715:
  1715  pop di                                  
  1716  pop si                                  
  1717  pop bp                                  
  1718  ret 6                                   

;--- rtl_exit (seg1:171B) ------------------------------
  171B  inc bp                                  
  171C  push bp                                 
  171D  mov bp, sp                              
  171F  push si                                 
  1720  push di                                 
  1721  push 0                                  
  1723  push 0                                  
  1725  push word ptr [bp + 6]                  
  1728  call 0x169f                             
  172B  pop di                                  
  172C  pop si                                  
  172D  pop bp                                  
  172E  dec bp                                  
  172F  retf                                    

;--- rtl__exit (seg1:1730) ------------------------------
  1730  inc bp                                  
  1731  push bp                                 
  1732  mov bp, sp                              
  1734  push si                                 
  1735  push di                                 
  1736  push 1                                  
  1738  push 0                                  
  173A  push word ptr [bp + 6]                  
  173D  call 0x169f                             
  1740  pop di                                  
  1741  pop si                                  
  1742  pop bp                                  
  1743  dec bp                                  
  1744  retf                                    
  1745  push si                                 
  1746  push di                                 
  1747  push 0                                  
  1749  push 1                                  
  174B  push 0                                  
  174D  call 0x169f                             
  1750  pop di                                  
  1751  pop si                                  
  1752  retf                                    
  1753  push si                                 
  1754  push di                                 
  1755  push 1                                  
  1757  push 1                                  
  1759  push 0                                  
  175B  call 0x169f                             
  175E  pop di                                  
  175F  pop si                                  
  1760  retf                                    
  1761  add byte ptr [bp + 0x57], dl            ; "- Copyright 1994 Borland Intl."
  1764  push ds                                 
  1765  push 0x8e3e                             ; "Abnormal program termination\r\n"
  1768  nop                                     
  1769  push cs                                 
  176A  call 0x15fc                             
  176D  add sp, 4                               
  1770  push 3                                  
  1772  nop                                     
  1773  push cs                                 
  1774  call 0x1730                             
  1777  pop cx                                  
  1778  pop di                                  
  1779  pop si                                  
  177A  retf                                    

;--- rtl_setjmp (seg1:177B) ------------------------------
  177B  mov bx, sp                              
  177D  push di                                 
  177E  les di, ptr ss:[bx + 4]                 
  1782  mov ax, word ptr ss:[0x14]              
  1786  mov word ptr es:[di + 0x14], ax         
  178A  push es                                 
  178B  push ax                                 
  178C  lcall 0, 0xffff                         ; BC450RTL.#246
  1791  pop cx                                  
  1792  pop es                                  
  1793  mov word ptr es:[di + 0x16], 0          
  1799  pop di                                  
  179A  ljmp 0:0xffff                           ; KERNEL.Catch

;--- rtl_longjmp (seg1:179F) ------------------------------
  179F  push bp                                 
  17A0  mov bp, sp                              
  17A2  les di, ptr [bp + 8]                    
  17A5  mov ax, word ptr es:[di + 0x14]         
  17A9  cmp word ptr ss:[0x14], ax              
  17AE  je 0x17cc                               
  17B0  push es                                 
  17B1  push ax                                 
  17B2  push bp                                 
  17B3  mov bp, sp                              
  17B5  mov word ptr [bp + 2], 0                
  17BA  pop bp                                  
  17BB  push ax                                 
  17BC  lcall 0, 0xffff                         ; BC450RTL.#245
  17C1  pop cx                                  
  17C2  pop cx                                  
  17C3  pop es                                  
  17C4  mov ax, word ptr es:[di + 0x14]         
  17C8  mov word ptr ss:[0x14], ax              
L_17CC:
  17CC  push es                                 
  17CD  push ax                                 
  17CE  lcall 0, 0xffff                         ; BC450RTL.#246
  17D3  pop cx                                  
  17D4  pop es                                  
  17D5  cmp ax, 0xffff                          
  17D8  je 0x17ec                               
  17DA  cmp ax, word ptr es:[di + 0x16]         
  17DE  je 0x17ec                               
  17E0  push word ptr es:[di + 0x16]            
  17E4  push es                                 
  17E5  lcall 0, 0xffff                         ; BC450RTL.#241
  17EA  pop cx                                  
  17EB  pop es                                  
L_17EC:
  17EC  pushf                                   
  17ED  cmp word ptr [bp + 6], 1                
  17F1  adc word ptr [bp + 6], 0                
  17F5  popf                                    
  17F6  mov sp, bp                              
  17F8  pop bp                                  
  17F9  ljmp 0:0xffff                           ; KERNEL.Throw

;--- rtl_enum_task_window_cb (seg1:17FE) ------------------------------
  17FE  inc bp                                  
  17FF  push bp                                 
  1800  mov bp, sp                              
  1802  push si                                 
  1803  push di                                 
  1804  les bx, ptr [bp + 6]                    
  1807  mov word ptr es:[bx], 1                 
  180C  xor ax, ax                              
  180E  pop di                                  
  180F  pop si                                  
  1810  pop bp                                  
  1811  dec bp                                  
  1812  retf 6                                  

;--- rtl_message_box_style (seg1:1815) ------------------------------
  1815  inc bp                                  
  1816  push bp                                 
  1817  mov bp, sp                              
  1819  sub sp, 2                               
  181C  push si                                 
  181D  push di                                 
  181E  mov word ptr [bp - 2], 0                
  1823  lcall 0, 0xffff                         ; KERNEL.GetCurrentTask
  1828  push ax                                 
  1829  push 0xffff                             ; SEG rtl_enum_task_window_cb
  182C  push 0xffff                             ; rtl_enum_task_window_cb
  182F  lea ax, [bp - 2]                        
  1832  push ss                                 
  1833  push ax                                 
  1834  lcall 0, 0xffff                         ; USER.EnumTaskWindows
  1839  cmp word ptr [bp - 2], 0                
  183D  je 0x1844                               
  183F  mov ax, 0x2000                          
  1842  jmp 0x1847                              
L_1844:
  1844  mov ax, 0x1000                          
L_1847:
  1847  pop di                                  
  1848  pop si                                  
  1849  leave                                   
  184A  dec bp                                  
  184B  retf                                    

;--- rtl_message_box (seg1:184C) ------------------------------
  184C  inc bp                                  
  184D  push bp                                 
  184E  mov bp, sp                              
  1850  sub sp, 4                               
  1853  push si                                 
  1854  push di                                 
  1855  push 0x5c                               ; "yright 1994 Borland Intl."
  1857  push word ptr [0x8e60]                  
  185B  push word ptr [0x8e5e]                  
  185F  lcall 0, 0xffff                         ; BC450RTL.#201
  1864  add sp, 6                               
  1867  mov word ptr [bp - 2], dx               
  186A  mov word ptr [bp - 4], ax               
  186D  or ax, word ptr [bp - 2]                
  1870  jne 0x1881                              
  1872  mov dx, word ptr [0x8e60]               
  1876  mov ax, word ptr [0x8e5e]               
  1879  mov word ptr [bp - 2], dx               
  187C  mov word ptr [bp - 4], ax               
  187F  jmp 0x1884                              
L_1881:
  1881  inc word ptr [bp - 4]                   
L_1884:
  1884  push 0                                  
  1886  push word ptr [bp + 8]                  
  1889  push word ptr [bp + 6]                  
  188C  push word ptr [bp - 2]                  
  188F  push word ptr [bp - 4]                  
  1892  push cs                                 
  1893  call 0x1815                             
  1896  or ax, 0x10                             
  1899  push ax                                 
  189A  lcall 0, 0xffff                         ; USER.MessageBox
  189F  pop di                                  
  18A0  pop si                                  
  18A1  leave                                   
  18A2  dec bp                                  
  18A3  retf                                    

;--- rtl_fatal_message_box (seg1:18A4) ------------------------------
  18A4  inc bp                                  
  18A5  push bp                                 
  18A6  mov bp, sp                              
  18A8  push si                                 
  18A9  push di                                 
  18AA  push word ptr [bp + 8]                  
  18AD  push word ptr [bp + 6]                  
  18B0  push cs                                 
  18B1  call 0x184c                             
  18B4  add sp, 4                               
  18B7  push word ptr [bp + 0xa]                
  18BA  nop                                     
  18BB  push cs                                 
  18BC  call 0x1730                             
  18BF  pop cx                                  
  18C0  pop di                                  
  18C1  pop si                                  
  18C2  pop bp                                  
  18C3  dec bp                                  
  18C4  retf                                    
  18C5  add byte ptr [bp + 0x57], dl            ; "- Copyright 1994 Borland Intl."
  18C8  push 0x51                               ; "d C++ - Copyright 1994 Borland Intl."
  18CA  nop                                     
  18CB  push cs                                 
  18CC  call 0x153c                             
  18CF  pop cx                                  
  18D0  mov word ptr [0x8e60], dx               
  18D4  mov word ptr [0x8e5e], ax               
  18D7  or ax, word ptr [0x8e60]                
  18DB  jne 0x18eb                              
  18DD  push 3                                  
  18DF  push ds                                 
  18E0  push 0x8e62                             ; "Out of memory in _setargv0"
  18E3  nop                                     
  18E4  push cs                                 
  18E5  call 0x18a4                             
  18E8  add sp, 6                               
L_18EB:
  18EB  push word ptr [0x3a]                    
  18EF  push word ptr [0x8e60]                  
  18F3  push word ptr [0x8e5e]                  
  18F7  push 0x50                               ; "nd C++ - Copyright 1994 Borland Intl."
  18F9  lcall 0, 0xffff                         ; KERNEL.GetModuleFileName
  18FE  pop di                                  
  18FF  pop si                                  
  1900  retf                                    
  1901  add byte ptr [di + 0x55], al            ; "+ - Copyright 1994 Borland Intl."
  1904  mov bp, sp                              
  1906  push si                                 
  1907  push di                                 
  1908  mov ah, 0x2a                            
  190A  int 0x21                                
  190C  les bx, ptr [bp + 6]                    
  190F  mov word ptr es:[bx], cx                
  1912  mov word ptr es:[bx + 2], dx            
  1916  pop di                                  
  1917  pop si                                  
  1918  pop bp                                  
  1919  dec bp                                  
  191A  retf                                    

;--- rtl_dos_gettime (seg1:191B) ------------------------------
  191B  inc bp                                  
  191C  push bp                                 
  191D  mov bp, sp                              
  191F  push si                                 
  1920  push di                                 
  1921  mov ah, 0x2c                            
  1923  int 0x21                                
  1925  les bx, ptr [bp + 6]                    
  1928  mov word ptr es:[bx], cx                
  192B  mov word ptr es:[bx + 2], dx            
  192F  pop di                                  
  1930  pop si                                  
  1931  pop bp                                  
  1932  dec bp                                  
  1933  retf                                    
  1934  inc bp                                  
  1935  push bp                                 
  1936  mov bp, sp                              
  1938  sub sp, 8                               
  193B  push si                                 
  193C  push di                                 
  193D  push ss                                 
  193E  lea ax, [bp - 8]                        
  1941  push ax                                 
  1942  push ss                                 
  1943  lea ax, [bp - 4]                        
  1946  push ax                                 
  1947  les bx, ptr [bp + 6]                    
  194A  push word ptr es:[bx + 2]               
  194E  push word ptr es:[bx]                   
  1951  lcall 0, 0xffff                         ; BC450RTL.#213
  1956  add sp, 0xc                             
  1959  push ss                                 
  195A  lea ax, [bp - 4]                        
  195D  push ax                                 
  195E  nop                                     
  195F  push cs                                 
  1960  call 0x19d6                             
  1963  add sp, 4                               
  1966  push ss                                 
  1967  lea ax, [bp - 8]                        
  196A  push ax                                 
  196B  nop                                     
  196C  push cs                                 
  196D  call 0x19ef                             
  1970  add sp, 4                               
  1973  xor ax, ax                              
  1975  pop di                                  
  1976  pop si                                  
  1977  leave                                   
  1978  dec bp                                  
  1979  retf                                    

;--- rtl_time (seg1:197A) ------------------------------
  197A  inc bp                                  
  197B  push bp                                 
  197C  mov bp, sp                              
  197E  sub sp, 0xc                             
  1981  push si                                 
  1982  push di                                 
  1983  push ss                                 
  1984  lea ax, [bp - 4]                        
  1987  push ax                                 
  1988  nop                                     
  1989  push cs                                 
  198A  call 0x1902                             
  198D  add sp, 4                               
  1990  push ss                                 
  1991  lea ax, [bp - 8]                        
  1994  push ax                                 
  1995  nop                                     
  1996  push cs                                 
  1997  call 0x191b                             
  199A  add sp, 4                               
  199D  push ss                                 
  199E  lea ax, [bp - 8]                        
  19A1  push ax                                 
  19A2  push ss                                 
  19A3  lea ax, [bp - 4]                        
  19A6  push ax                                 
  19A7  lcall 0, 0xffff                         ; BC450RTL.#212
  19AC  add sp, 8                               
  19AF  mov word ptr [bp - 0xa], dx             
  19B2  mov word ptr [bp - 0xc], ax             
  19B5  mov ax, word ptr [bp + 6]               
  19B8  or ax, word ptr [bp + 8]                
  19BB  je 0x19ca                               
  19BD  les bx, ptr [bp + 6]                    
  19C0  mov ax, word ptr [bp - 0xc]             
  19C3  mov word ptr es:[bx + 2], dx            
  19C7  mov word ptr es:[bx], ax                
L_19CA:
  19CA  mov dx, word ptr [bp - 0xa]             
  19CD  mov ax, word ptr [bp - 0xc]             
  19D0  pop di                                  
  19D1  pop si                                  
  19D2  leave                                   
  19D3  dec bp                                  
  19D4  retf                                    
  19D5  add byte ptr [di + 0x55], al            ; "+ - Copyright 1994 Borland Intl."
  19D8  mov bp, sp                              
  19DA  push si                                 
  19DB  push di                                 
  19DC  mov ah, 0x2b                            
  19DE  les si, ptr [bp + 6]                    
  19E1  mov cx, word ptr es:[si]                
  19E4  mov dx, word ptr es:[si + 2]            
  19E8  int 0x21                                
  19EA  pop di                                  
  19EB  pop si                                  
  19EC  pop bp                                  
  19ED  dec bp                                  
  19EE  retf                                    

;--- rtl_dos_settime (seg1:19EF) ------------------------------
  19EF  inc bp                                  
  19F0  push bp                                 
  19F1  mov bp, sp                              
  19F3  push si                                 
  19F4  push di                                 
  19F5  mov ah, 0x2d                            
  19F7  les si, ptr [bp + 6]                    
  19FA  mov cx, word ptr es:[si]                
  19FD  mov dx, word ptr es:[si + 2]            
  1A01  int 0x21                                
  1A03  pop di                                  
  1A04  pop si                                  
  1A05  pop bp                                  
  1A06  dec bp                                  
  1A07  retf                                    
  1A08  ljmp 0:0xffff                           ; BC450RTL.#182

;--- rtl_strchr (seg1:1A0D) ------------------------------
  1A0D  ljmp 0:0xffff                           ; BC450RTL.#182

;--- AboutArtDlgProc (seg1:1A12) ------------------------------
  1A12  mov ax, ss                              
  1A14  nop                                     
  1A15  inc bp                                  
  1A16  push bp                                 
  1A17  mov bp, sp                              
  1A19  push ds                                 
  1A1A  mov ds, ax                              
  1A1C  sub sp, 0x20                            
  1A1F  push si                                 
  1A20  push di                                 
  1A21  push ss                                 
  1A22  lea ax, [bp - 0x22]                     
  1A25  push ax                                 
  1A26  lcall 0, 0xffff                         ; PushErrorFrame
  1A2B  add sp, 4                               
  1A2E  push ss                                 
  1A2F  lea ax, [bp - 0x20]                     
  1A32  push ax                                 
  1A33  nop                                     
  1A34  push cs                                 
  1A35  call 0x177b                             
  1A38  or ax, ax                               
  1A3A  jne 0x1a80                              
  1A3C  mov ax, word ptr [bp + 0xc]             
  1A3F  cmp ax, 0x110                           
  1A42  je 0x1a6d                               
  1A44  cmp ax, 0x111                           
  1A47  jne 0x1a74                              
  1A49  mov ax, word ptr [bp + 0xa]             
  1A4C  cmp ax, 1                               
  1A4F  jne 0x1a6d                              
  1A51  mov word ptr [0x84], 1                  
  1A57  lcall 0, 0xffff                         ; ParkCursorOffScreen
  1A5C  push word ptr [bp + 0xe]                
  1A5F  push 0                                  
  1A61  lcall 0, 0xffff                         ; USER.EndDialog
  1A66  push 1                                  
  1A68  lcall 0, 0xffff                         ; USER.ShowCursor
L_1A6D:
  1A6D  mov word ptr [bp - 4], 1                
  1A72  jmp 0x1a79                              
L_1A74:
  1A74  mov word ptr [bp - 4], 0                
L_1A79:
  1A79  lcall 0, 0xffff                         ; PopErrorFrame
  1A7E  jmp 0x1aa8                              
L_1A80:
  1A80  mov byte ptr [bp - 0x21], 0             
  1A84  mov word ptr [bp - 4], 0                
  1A89  cmp byte ptr [bp - 0x21], 0             
  1A8D  je 0x1aa8                               
  1A8F  lcall 0, 0xffff                         ; PopErrorFrame
  1A94  push word ptr [0x9860]                  
  1A98  push word ptr [0x985e]                  
  1A9C  push word ptr [0x985c]                  
  1AA0  lcall 0, 0xffff                         ; rtl_throw_helper
  1AA5  add sp, 6                               
L_1AA8:
  1AA8  mov ax, word ptr [bp - 4]               
  1AAB  pop di                                  
  1AAC  pop si                                  
  1AAD  lea sp, [bp - 2]                        
  1AB0  pop ds                                  
  1AB1  pop bp                                  
  1AB2  dec bp                                  
  1AB3  retf 0xa                                

;--- AboutImgDlgProc (seg1:1AB6) ------------------------------
  1AB6  mov ax, ss                              
  1AB8  nop                                     
  1AB9  inc bp                                  
  1ABA  push bp                                 
  1ABB  mov bp, sp                              
  1ABD  push ds                                 
  1ABE  mov ds, ax                              
  1AC0  sub sp, 0x2c                            
  1AC3  push si                                 
  1AC4  push di                                 
  1AC5  mov dx, word ptr [bp + 8]               
  1AC8  mov ax, word ptr [bp + 6]               
  1ACB  mov word ptr [bp - 4], dx               
  1ACE  mov word ptr [bp - 6], ax               
  1AD1  push ss                                 
  1AD2  lea ax, [bp - 0x2e]                     
  1AD5  push ax                                 
  1AD6  lcall 0, 0xffff                         ; PushErrorFrame
  1ADB  add sp, 4                               
  1ADE  push ss                                 
  1ADF  lea ax, [bp - 0x2c]                     
  1AE2  push ax                                 
  1AE3  nop                                     
  1AE4  push cs                                 
  1AE5  call 0x177b                             
  1AE8  or ax, ax                               
  1AEA  je 0x1aef                               
  1AEC  jmp 0x1bb5                              
L_1AEF:
  1AEF  mov ax, word ptr [bp + 0xc]             
  1AF2  cmp ax, 0x110                           
  1AF5  je 0x1aff                               
  1AF7  cmp ax, 0x111                           
  1AFA  je 0x1b6c                               
  1AFC  jmp 0x1ba9                              
L_1AFF:
  1AFF  push word ptr [bp - 4]                  
  1B02  push word ptr [bp - 6]                  
  1B05  lcall 0, 0xffff                         ; cArt::AlmanacText
  1B0A  add sp, 4                               
  1B0D  mov word ptr [bp - 8], dx               
  1B10  mov word ptr [bp - 0xa], ax             
  1B13  push dx                                 
  1B14  push ax                                 
  1B15  lcall 0, 0xffff                         ; CheckAlloc
  1B1A  add sp, 4                               
  1B1D  push word ptr [bp - 8]                  
  1B20  push word ptr [bp - 0xa]                
  1B23  lcall 0, 0xffff                         ; cHandle::Lock
  1B28  add sp, 4                               
  1B2B  mov word ptr [bp - 0xc], dx             
  1B2E  mov word ptr [bp - 0xe], ax             
  1B31  push word ptr [bp + 0xe]                
  1B34  push 0x12d                              
  1B37  lcall 0, 0xffff                         ; USER.GetDlgItem
  1B3C  push ax                                 
  1B3D  push word ptr [bp - 0xc]                
  1B40  push word ptr [bp - 0xe]                
  1B43  lcall 0, 0xffff                         ; USER.SetWindowText
  1B48  push word ptr [bp - 8]                  
  1B4B  push word ptr [bp - 0xa]                
  1B4E  lcall 0, 0xffff                         ; cHandle::Unlock
  1B53  add sp, 4                               
  1B56  mov ax, word ptr [bp - 0xa]             
  1B59  or ax, word ptr [bp - 8]                
  1B5C  je 0x1b6c                               
  1B5E  push word ptr [bp - 8]                  
  1B61  push word ptr [bp - 0xa]                
  1B64  lcall 0, 0xffff                         ; operator_delete_far
  1B69  add sp, 4                               
L_1B6C:
  1B6C  mov ax, word ptr [bp + 0xa]             
  1B6F  cmp ax, 1                               
  1B72  je 0x1b85                               
  1B74  cmp ax, 2                               
  1B77  je 0x1b98                               
  1B79  cmp ax, 0x12d                           
  1B7C  jne 0x1ba2                              
  1B7E  cmp word ptr [bp + 8], 0x500            
  1B83  jne 0x1ba2                              
L_1B85:
  1B85  push word ptr [bp + 0xe]                
  1B88  push 0                                  
  1B8A  lcall 0, 0xffff                         ; USER.EndDialog
  1B8F  push 1                                  
  1B91  lcall 0, 0xffff                         ; USER.ShowCursor
  1B96  jmp 0x1ba2                              
L_1B98:
  1B98  push word ptr [bp + 0xe]                
  1B9B  push 0                                  
  1B9D  lcall 0, 0xffff                         ; USER.EndDialog
L_1BA2:
  1BA2  mov word ptr [bp - 0x10], 1             
  1BA7  jmp 0x1bae                              
L_1BA9:
  1BA9  mov word ptr [bp - 0x10], 0             
L_1BAE:
  1BAE  lcall 0, 0xffff                         ; PopErrorFrame
  1BB3  jmp 0x1bdd                              
L_1BB5:
  1BB5  mov byte ptr [bp - 0x2d], 0             
  1BB9  mov word ptr [bp - 0x10], 0             
  1BBE  cmp byte ptr [bp - 0x2d], 0             
  1BC2  je 0x1bdd                               
  1BC4  lcall 0, 0xffff                         ; PopErrorFrame
  1BC9  push word ptr [0x9860]                  
  1BCD  push word ptr [0x985e]                  
  1BD1  push word ptr [0x985c]                  
  1BD5  lcall 0, 0xffff                         ; rtl_throw_helper
  1BDA  add sp, 6                               
L_1BDD:
  1BDD  mov ax, word ptr [bp - 0x10]            
  1BE0  pop di                                  
  1BE1  pop si                                  
  1BE2  lea sp, [bp - 2]                        
  1BE5  pop ds                                  
  1BE6  pop bp                                  
  1BE7  dec bp                                  
  1BE8  retf 0xa                                

;--- AboutHelpDlgProc (seg1:1BEB) ------------------------------
  1BEB  mov ax, ss                              
  1BED  nop                                     
  1BEE  inc bp                                  
  1BEF  push bp                                 
  1BF0  mov bp, sp                              
  1BF2  push ds                                 
  1BF3  mov ds, ax                              
  1BF5  sub sp, 0x24                            
  1BF8  push si                                 
  1BF9  push di                                 
  1BFA  push ss                                 
  1BFB  lea ax, [bp - 0x26]                     
  1BFE  push ax                                 
  1BFF  lcall 0, 0xffff                         ; PushErrorFrame
  1C04  add sp, 4                               
  1C07  push ss                                 
  1C08  lea ax, [bp - 0x24]                     
  1C0B  push ax                                 
  1C0C  nop                                     
  1C0D  push cs                                 
  1C0E  call 0x177b                             
  1C11  or ax, ax                               
  1C13  jne 0x1c8c                              
  1C15  mov ax, word ptr [bp + 0xc]             
  1C18  cmp ax, 0x110                           
  1C1B  je 0x1c24                               
  1C1D  cmp ax, 0x111                           
  1C20  je 0x1c43                               
  1C22  jmp 0x1c80                              
L_1C24:
  1C24  mov word ptr [bp - 4], ds               
  1C27  mov word ptr [bp - 6], 0x9c             
  1C2C  push word ptr [bp + 0xe]                
  1C2F  push 0x12e                              
  1C32  lcall 0, 0xffff                         ; USER.GetDlgItem
  1C37  push ax                                 
  1C38  push word ptr [bp - 4]                  
  1C3B  push word ptr [bp - 6]                  
  1C3E  lcall 0, 0xffff                         ; USER.SetWindowText
L_1C43:
  1C43  mov ax, word ptr [bp + 0xa]             
  1C46  cmp ax, 1                               
  1C49  je 0x1c5c                               
  1C4B  cmp ax, 2                               
  1C4E  je 0x1c6f                               
  1C50  cmp ax, 0x12e                           
  1C53  jne 0x1c79                              
  1C55  cmp word ptr [bp + 8], 0x500            
  1C5A  jne 0x1c79                              
L_1C5C:
  1C5C  push word ptr [bp + 0xe]                
  1C5F  push 0                                  
  1C61  lcall 0, 0xffff                         ; USER.EndDialog
  1C66  push 1                                  
  1C68  lcall 0, 0xffff                         ; USER.ShowCursor
  1C6D  jmp 0x1c79                              
L_1C6F:
  1C6F  push word ptr [bp + 0xe]                
  1C72  push 0                                  
  1C74  lcall 0, 0xffff                         ; USER.EndDialog
L_1C79:
  1C79  mov word ptr [bp - 8], 1                
  1C7E  jmp 0x1c85                              
L_1C80:
  1C80  mov word ptr [bp - 8], 0                
L_1C85:
  1C85  lcall 0, 0xffff                         ; PopErrorFrame
  1C8A  jmp 0x1cb4                              
L_1C8C:
  1C8C  mov byte ptr [bp - 0x25], 0             
  1C90  mov word ptr [bp - 8], 0                
  1C95  cmp byte ptr [bp - 0x25], 0             
  1C99  je 0x1cb4                               
  1C9B  lcall 0, 0xffff                         ; PopErrorFrame
  1CA0  push word ptr [0x9860]                  
  1CA4  push word ptr [0x985e]                  
  1CA8  push word ptr [0x985c]                  
  1CAC  lcall 0, 0xffff                         ; rtl_throw_helper
  1CB1  add sp, 6                               
L_1CB4:
  1CB4  mov ax, word ptr [bp - 8]               
  1CB7  pop di                                  
  1CB8  pop si                                  
  1CB9  lea sp, [bp - 2]                        
  1CBC  pop ds                                  
  1CBD  pop bp                                  
  1CBE  dec bp                                  
  1CBF  retf 0xa                                
