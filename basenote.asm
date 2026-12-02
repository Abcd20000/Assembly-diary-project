IDEAL
MODEL small
STACK 100h
DATASEG
; --------------------------
; Your variables here
; --------------------------
days db 0
corntDays db 1
month db 1
year dw 2024
daysInMonth db 31,28,31,30,31,30,31,31,30,31,30,31
bool db ?
serchDays db 0
serchingmesge db ("write a data $")
serchMonth db 0
note db 6 dup(?)
mesgNote db ("write a note $")
serchYear dw 0
endingloop db ?
clock equ es:6ch
sound dw 1000h 
sound2 dw 2000h
message db "Press any key to exit$"
corrntnote dw 0
serchDaysarry db 5 dup (0)
serchMonthsarry db 5 dup (0)
serchYearsarry dw 5 dup (0)
loopserchalldays db 5
boolcorrectserch db 0
notearry db 24 dup(?)
printednote db 0
maxsizemessage db "max notes$"
CODESEG
; --------------------------
; Your code here
; --------------------------
proc IncDay
	;the proc takes the day the month and the 
	;the proc increase the day 
	push bx
	push ax
	mov bx, offset daysInMonth
	mov al, [month]
	xor ah,ah
	dec ax
	add bx, ax
	mov bl,[bx]
	
	cmp [days],bl
	jae Input9
	inc [days]
	jmp endOfIncDay
	
Input9:
	call incMonth
	mov [days],1
	
endOfIncDay:
	pop ax
	pop bx

	ret
endp IncDay
proc Printmonth
	;the proc takes the month
	;the proc prints the month
	push ax
	push bx
	push dx
	mov al,[month]
	xor ah,ah
	mov bl,10
	div bl
	mov bh,ah
	mov dl,al
	mov ah,2
	add dl,'0'
	int 21h
	mov dl,bh
	add dl,'0'
	mov ah,2
	int 21h
	pop dx
	pop bx
	pop ax
	ret 
endp Printmonth

proc PrintDay
	;the proc takes the day
	;the proc print the day
	push ax
	push bx
	push dx
	mov al,[days]
	xor ah,ah
	mov bl,10
	div bl
	mov bh,ah
	mov dl,al
	mov ah,2
	add dl,'0'
	int 21h
	mov dl,bh
	add dl,'0'
	mov ah,2
	int 21h
	
	pop dx
	pop bx
	pop ax
	ret 
endp PrintDay


proc PrintYear
	;the proc takes the year
	;the proc print the year
	push ax
	push bx
	push dx
	push cx
    mov ax,[year]
	mov bl,10
	div bl

	mov dh,ah
	xor ah,ah
	div bl

	mov cl,ah
	xor ah,ah
	div bl

	mov bh,ah
	mov dl,al
	mov ah,2
	add dl,'0'
	int 21h
	mov dl,bh
	add dl,'0'
	mov ah,2
	int 21h
	
	mov dl,cl
	mov ah,2
	add dl,'0'
	int 21h
	mov dl,dh
	add dl,'0'
	int 21h
	
	
	pop cx
	pop dx
	pop bx
	pop ax
	ret
endp PrintYear

proc textMode
	;Return to text mode
	push ax
	mov ah, 0
	mov al, 2
	int 10h

	pop ax
	ret
	
endp textMode
	
proc newLine
	;the proc prints newLine
	push ax
	push dx
	mov ah,2
	mov dl,13
	int 21h
	mov ah,2
	mov dl,10
	int 21h
	
	pop dx
	pop ax
	ret
	
endp newLine


proc space
	;the proc print 10 spaces	
	push cx
	push dx
	push ax
	mov cx,10
Input1:
	mov ah,2
	mov dl,20h
	int 21h
	loop Input1
	pop ax
	pop dx
	pop cx
	ret
endp space
	
proc smallspace
	;the proc print 8 spaces	
	push cx
	push dx
	push ax
	mov cx,7
spaceing:
	mov ah,2
	mov dl,20h
	int 21h
	loop spaceing
	pop ax
	pop dx
	pop cx
	ret
endp smallspace
	
	

proc line
	; prints 10 '-'
	push ax
	push dx
	push cx
	mov cx,10
Input2:
	mov ah,2
	mov dl,2Dh
	int 21h
	loop Input2
	pop cx
	pop dx
	pop ax
	ret
endp line


proc lineup
	; prints '|'
	push ax
	push dx
	mov ah,2
	mov dl,7Ch
	int 21h
	pop dx
	pop ax
	ret
endp lineup

proc IncConrntDay
	;takes the cornt Day 
	;increase the cornt day 
	push bx
	push ax
	mov bx, offset daysInMonth
	mov al, [month]
	xor ah,ah
	dec ax
	add bx, ax
	mov bl,[bx]
	
	cmp [corntDays],bl
	je remin
	inc [corntDays]
remin:
	pop ax
	pop bx
	ret
endp IncConrntDay

proc decCorentDay
	;takes the cornt Day 
	;decrease the cornt day 
	cmp [corntDays],1
	je stay
	dec [corntDays]
stay:

	ret
endp decCorentDay

proc decmonth
	; takes the month
	; decrease the month
	push bx
	push ax
	
	
	cmp [month],1
	je lestyear
	dec [month]
	jmp endOfdecMonth
lestyear:
	call decYear
	mov [month],12

	
endOfdecMonth:
	pop ax
	pop bx
	ret
	endp decMonth


proc incMonth
	;takes the month 
	;increase the month
	cmp [month],12
	je nextYear
	inc [month]
	jmp endOfIncMonth
nextYear:
	call incYear
	mov [month],1

endOfIncMonth:
	ret
	endp incMonth
	
proc decYear
	;takes the year
	;decrease the year
	dec [year]
	ret 
endp decYear
 
proc incYear
	;takes the year
	;increase the year
	inc [year]
	ret 
endp incYear

proc serch
	;takes the serchDays,serchMonth,serchYear and the note from the user
	;asks the serchDays,serchMonth,serchYear and the note and put them in the right variables
	push ax
	push cx
	push dx
	push di
	cmp [corrntnote],4
	je maxsize
	jmp contine
	maxsize:
	mov dx,offset maxsizemessage
	mov ah,9
	int 21h
	push cx
	mov cx,50
shownoteforlongtime:
	mov ax,[clock]
ticksofclock:
	cmp ax,[clock]
je ticksofclock
	loop shownoteforlongtime
	pop cx
	jmp endofproc
	contine:
	mov dx,offset serchingmesge
	mov ah,9
	int 21h
	mov cl,10
	mov [serchDays],0
	mov [serchMonth],0
	mov [serchYear],0
	mov ah,2
	mov dl ,' '
	int 21h 
	mov ah,1
	int 21h
	sub al,'0'
	mul cl
	xor ah,ah
	mov [serchDays],al
	mov ah,1
	int 21h
	sub al,'0'
	add [serchDays],al
	mov di,offset serchDaysarry
	add di,[corrntnote]
	mov al,[serchDays]
	xor ah,ah
	mov [di],ax
	
	mov ah,2
	mov dl,'/'
	int 21h
	mov ah,1
	int 21h
	sub al,'0'
	mul cl
	xor ah,ah
	mov [serchMonth],al
	mov ah,1
	int 21h
	sub al,'0'
	add [serchMonth],al
	mov di,offset serchMonthsarry
	add di,[corrntnote]
	mov al,[serchMonth]
	xor ah,ah
	mov [di],ax
	mov ah,2
	mov dl,'/'
	int 21h
	mov ah,9
	
	mov ah,1
	int 21h
	sub al,'0'
	xor ah,ah
	mul cl
	mul cl
	mul cl
	mov [serchYear],ax
	mov ah,1
	int 21h
	xor ah,ah
	sub al,'0'
	mul cl
	mul cl
	add [serchYear],ax
	mov ah,1
	int 21h
	xor ah,ah
	sub al,'0'
	mul cl
	add [serchYear],ax
	mov ah,1
	int 21h
	xor ah,ah
	sub al,'0'
	add [serchYear],ax
	mov di,offset serchYearsarry
	add di,[corrntnote]
	add di,[corrntnote]
	mov ax,[serchYear]
	mov [di],ax
	xor di,di
	mov ah,2
	mov dl,' '
	int 21h
	mov dx,offset mesgNote
	mov ah,9
	int 21h
	mov cl,6
	mov ax,[corrntnote]
	mul cl
	mov di,offset notearry
	add di,ax
	mov cx,6
noteing:
	mov ah,1
	int 21h
	mov [di],al
	inc di
	loop noteing

	inc [corrntnote]
	endofproc:
	pop di
	pop dx
	pop cx
	pop ax
	ret
endp serch

proc printNote
	;takes the note
	;print the note
	push ax
	push dx
	push cx
	push di
	mov cl,6
	mov al,[loopserchalldays]
	mul cl
	mov di,offset notearry
	add di,ax
	mov cx,6
notes:
	mov ah,2
	mov dl,[di]
	int 21h
	inc di
	loop notes
	mov ah,2
	mov dl,20h
	int 21h
	pop di
	pop cx
	pop dx
	pop ax
	ret
endp printNote

start:
	mov ax,@data
	mov ds,ax
	mov ax,40h
	mov es,ax
	call textMode
	call Printmonth
	mov ah,2
	mov dl,'/'
	int 21h
	call PrintYear
	call newLine
	mov [days],0
	mov cx,7
	mov [endingloop],5
	mov bl,[month]
Input4:
	mov [bool],1
	call line
	call lineup
	loop Input4
	call newLine
	mov dh,2
	mov cx,7
Input5:
	mov [boolcorrectserch],0
	cmp [bool],1
	jne shortjmp
	jmp chart
	shortjmp:
	call IncDay
	mov bh,[month]
	cmp bl,bh
	je shortjmper
	jmp chart
	shortjmper:
	mov [loopserchalldays],0
	serchalldays:

	mov di,offset serchDaysarry
	mov al,[loopserchalldays]
	xor ah,ah
	add di,ax
	mov ax,[di]
	xor ah,ah
	mov bh,al
	mov al,[days]
	cmp bh,al
	jne nextserch

	mov di,offset serchMonthsarry
	mov al,[loopserchalldays]
	xor ah,ah
	add di,ax
	mov ax, [di]
	xor ah,ah
	mov bh,al
	mov al,[month]
	cmp bh,al ;goto
	jne nextserch

	mov di,offset serchYearsarry
	mov al,[loopserchalldays]
	xor ah,ah
	add ax,ax
	add di,ax
	mov ax,[di]
	cmp ax,[year]
	jne nextserch
	call printNote
	mov [boolcorrectserch],1
	mov al,[days]
	cmp [corntDays],al
	jne nextserch
	jmp correctserch
	nextserch:
	inc [loopserchalldays]
	cmp [loopserchalldays],5
	jne serchalldays
	jmp skipnote
	; open speaker
correctserch:

in al, 61h
or al, 00000011b
out 61h, al
; send control word to change frequency
mov al, 0B6h
out 43h, al
; play frequency 131Hz

song:
mov ax, [sound]
out 42h, al ; Sending lower byte
mov al, ah
out 42h, al ; Sending upper byte
;clock
push cx
mov cx,18
delayLoop:
mov ax,[clock]
tick:
cmp ax,[clock]
je tick
loop delayLoop
pop cx
mov ax, [sound2]
out 42h, al ; Sending lower byte
mov al, ah
out 42h, al ; Sending upper byte
call newLine
mov ah,9
mov dx,offset message
int 21h
mov ah,1
int 21h
; close the speaker
in al, 61h
and al, 11111100b
out 61h, al

	mov di,offset serchDaysarry
	mov al,[loopserchalldays]
	xor ah,ah
	add di,ax
	mov ax,[di]
	xor ah,ah
	call IncConrntDay
	cmp [corntDays],al
	je gotoStart
	jmp start
gotoStart:
	call decCorentDay
	jmp start

skipnote:
	call PrintDay
	mov al,[corntDays]
	mov dl,' '	
	cmp [days],al
	jne showday
	mov dl,'*'
showday:
	mov ah,2
	int 21h
	cmp [boolcorrectserch],1
	je chart2
normal:
	call smallspace
chart:
	cmp [bool],0
	je chart2
	call space
chart2:
	call lineup
	dec cx
	cmp cx,0
	je skip
	jmp Input5
	skip:
	dec dh
	call newLine
	mov cx,7
	mov [bool],0
	cmp dh,0
	je next
	jmp Input5
next:
	call newLine
	mov cx,7
	dec [endingloop]
	cmp [endingloop],0
	je jumping
	jmp Input4
jumping:



WaitForData :
	mov ah, 1
	Int 16h
	jz WaitForData
	mov ah, 0
	int 16h
	cmp al,'x'
	je exit
	cmp al,'e'
	je incDayPress
	cmp al,'q'
	je decDayPress
	cmp al,'w'
	je incYearPress
	cmp al,'s'
	je decYearPress
	cmp al,'d'
	je incMonthPress
	cmp al,'a'
	je decMonthPress
	cmp al,' '
	je noteOnDay
	cmp ah, 1h
	jne WaitForData
decMonthPress:
	call decmonth
	mov [corntDays],1
	call decmonth
	jmp start
incMonthPress:
	mov [corntDays],1
	jmp start

incYearPress:
	call incYear
	call decmonth
	mov [corntDays],1
	jmp start
noteOnDay:
	call serch
	call decMonth

	mov [corntDays],1
	jmp start
decYearPress:
	call decYear
	call decmonth
	mov [corntDays],1
	jmp start
incDayPress:
	call decmonth
	call IncConrntDay
	jmp start
decDayPress:
	call decmonth
	call decCorentDay
	jmp start
exit:
	mov ax, 4c00h
	int 21h
END start