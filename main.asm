bits 64
default rel

extern MessageBoxA
extern Sleep
extern ExitProcess

section .data
    msg_title db "System Error", 0
    msg_text  db "Your computer has run out of memory.", 13, 10, \
                 "Windows must terminate processes to free up resources.", 0

section .text
    global asm_main

asm_main:
    sub rsp, 40

.loop_start:

.retry_rand:
    rdrand eax                  
    jnc .retry_rand             
    
    xor edx, edx                
    mov ecx, 250000
    div ecx                     
    add edx, 10000

    mov ecx, edx                
    call Sleep                  

    xor rcx, rcx                
    lea rdx, [msg_text]         
    lea r8,  [msg_title]        
    mov r9d, 0x11010            
    call MessageBoxA            

    inc dword [popup_count]     
    jmp .loop_start             

.exit_program:
    xor rcx, rcx                
    call ExitProcess
    add rsp, 40
    ret
