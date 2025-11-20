INCLUDE asmlib.inc	

yearlyBalance PROTO	;declare the yearlyBalance procedure

.data		
	balancePrompt BYTE "Enter your balance" , 0	;prompt msg for balance
	ratePrompt BYTE "Enter the interest rate (like 5.0)" , 0	;prompt for interest
	yearsPrompt BYTE "Enter the number of years" , 0	;prompt for number of years
	yearMsg BYTE "Year: " , 0	;output message
	colonMsg BYTE ":	$" , 0	;output message
	tenFloat dd 100.0	;floating point value
	balance REAL4 ?	;variable to store balance
	rate REAL4 ?	;to store interest
	years DWORD ?	;to store number of years
		
.code

main PROC	

	mov edx, OFFSET balancePrompt	;load address of balance
	call writeLine	;print balance prompt
	lea eax, balance	;load address of variable
	push eax	;push address onto stack for readFloat
	call readFloat	;read input into balance
	add esp, 4	;clean stack
	

	mov edx, OFFSET ratePrompt	;load address of prompt
	call writeLine	;print rate prompt
	lea eax, rate	;load address of variable
	push eax	;push address onto stack
	call readFloat	;read input into rate
	add esp, 4	;clean stack

	mov edx, OFFSET yearsPrompt	;load address of prompt
	call writeLine	;print years prompt
	lea eax, years	;load address of variable
	push eax	;push address onto stack
	call readInt	;read input into years
	add esp,4	;clean stack

	push DWORD PTR years	;push value of years onto stack
	push DWORD PTR rate	;push value of rate onto stack
	push DWORD PTR balance	;push value of balance onto stack
	call yearlyBalance	;call yearlyBalance procedure
	add esp, 12	;clean stack

	exit 
main ENDP

END main