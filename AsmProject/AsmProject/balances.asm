INCLUDE asmlib.inc

.data
	yearMsg BYTE "Year: " , 0	;output message
	colonMsg BYTE ":	$" , 0	;output message
	tenFloat dd 100.0	;output message
.code

yearlyBalance PROC USES esi	;procedure yearlyBalance, preserves esi

	push ebp	;save base pointer
	mov ebp, esp	;set base to stack pointer
	sub esp, 0	;allocate local stack spcae
	mov ecx, DWORD PTR [ebp + 16]	;get number of years from stack
	mov esi, 1	;initialize year counter

printLoop:	;loop for each year
	fld REAL4 PTR [ebp + 8]	;load balance from stack
	fmul REAL4 PTR [ebp + 12]	;multiply by interest rate
	fdiv REAL4 PTR tenFloat	;divide by 100.0
	fadd REAL4 PTR [ebp + 8]	;add interest to balance
	fstp REAL4 PTR [ebp + 8]	;store updated balance back to stack

	mov edx, OFFSET yearMsg	;load address of msg
	call writeString	;print year msg
	mov eax, esi	;move current year to eax
	call writeInt	;display current year

	mov edx, OFFSET colonMsg	;load address of msg
	call writeString	;print colon msg
	mov eax, REAL4 PTR [ebp + 8]	;load updated balance to eax
	call writeFloat	;display updated balance
	endl	;new line

	inc esi	;increment year counter
	LOOP printLoop	;decrement ecx, loop if not zero

	mov esp, ebp	;restore stack pointer
	pop ebp	;restore base pointer
	ret	;return from procedure

yearlyBalance ENDP
END