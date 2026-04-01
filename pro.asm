```data segment

org 0300h

marks db 85, 92, 76, 60, 100, 47, 73, 88, 95, 54   ; Array of student marks
count db 10                                        ; Number of marks



sum dw 0        ; To store the total sum of marks


avg dw 0        ; To store the average

highest db 0    ; To store the highest mark
lowest  db 0    ; To store the lowest mark

data ends


code segment
assume ds:data, cs:code

start:

    mov ax, data     
    mov ds, ax        ; Initialize DS to point to the data segment


    mov si, offset marks   ; SI points to the start of the marks array

    mov cl, count          ; Load number of elements into CL
   
    mov ch, 0              ; Clear CH → CX now contains count


    mov al, [si]           ; Load the first mark
  

    mov highest, al        ; Initialize highest mark
    mov lowest, al         ; Initialize lowest mark

    xor ax, ax             ; Clear AX to use it for sum
  
    mov sum, ax            ; Reset sum to 0

next_mark:
    mov al, [si]           ; Load current mark into AL

    mov ah, 0              ; Clear AH to make AX = AL (for addition)

  
    add sum, ax            ; Add current mark to the sum



    ; Check if mark is higher than current highest
    cmp al, highest
  
    jbe skip_high

    mov highest, al        ; Update highest value
   
skip_high:


    ; Check if mark is lower than current lowest
    cmp al, lowest
    jae skip_low
    mov lowest, al         ; Update lowest value
skip_low:



    inc si                 ; Move to the next mark in the array
  
    loop next_mark         ; Repeat until all marks are processed

    ; ----- Calculate Average -----
    mov ax, sum            ; Load total sum into AX
    xor dx, dx             ; Clear DX for division
  
  
    mov bl, count          ; Load number of marks
   
    div bl                 ; AX = sum / count (average)

    mov avg, ax            ; Store the average

    ; ----- Store Results in Memory -----
    mov ax, sum
    mov di, 0400h
    mov [di], ax           ; Store sum at memory address 0400h

    mov ax, avg
    mov di, 0402h
    mov [di], ax           ; Store average at 0402h

    mov al, highest
    mov di, 0404h
    mov [di], al           ; Store highest mark at 0404h

    mov al, lowest
    mov di, 0405h
    mov [di], al           ; Store lowest mark at 0405h

    int 3h                 ; Stop program execution (debug interrupt)

code ends

end start```