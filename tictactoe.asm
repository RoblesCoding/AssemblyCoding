;Elias Robles Program
;This program will play tictactoe
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

			.ORIG x3000
			JSR CLEARSCREEN			;Clear the screen to black
			AND R0, R0, #0			;Mask
			ADD R0, R0, #15			;Add 30
			ADD R0, R0, #15			;
			JSR DRAWH				;Draw the rows for tictactoe
			ADD R0, R0, #15			;Add 30
			ADD R0, R0, #15			;
			JSR DRAWH				;Draw the rows for tictactoe
			AND R0, R0, #0			;Mask
			ADD R0, R0, #15			;Add 30
			ADD R0, R0, #15			;
			JSR DRAWV				;Draw the columns for tictactoe
			ADD R0, R0, #15			;Add 30
			ADD R0, R0, #15			;
			JSR DRAWV				;Draw the columns for tictactoe
TICTACTOE	JSR TURN				;Determine the turn, Starts on O; GOOD1
			LD R0, TURNCOUNT		;Branch if turncount is negative
			BRn GAMEOVER			;
RETRY		JSR GETMOV				;Get the next move for tictactoe; GOOD1
			LD R0, SAVER0			;Loops if R0 is negative
			BRn RETRY				;			
			JSR GETADDRESS			;GETS THE ADDRESS FOR THE GAME			
			JSR GAMEMEMORY			;
			JSR DRAWB				;
			BRnzp TICTACTOE 		;Repeat for next turn	
GAMEOVER	HALT					;End Program			
DRAWH		ST R7, SAVER7			;R7 store address
			ST R1, SAVER1			;
			ST R2, SAVER2			;
			ST R3, SAVER3			;
			ADD R1, R0, #0			;R1 is the beginning point
			ADD R1, R1, R1			;multiply by itself to 128
			ADD R1, R1, R1			;multiply by itself to 128
			ADD R1, R1, R1			;multiply by itself to 128
			ADD R1, R1, R1			;multiply by itself to 128
			ADD R1, R1, R1			;multiply by itself to 128
			ADD R1, R1, R1			;multiply by itself to 128
			ADD R1, R1, R1			;multiply by itself to 128
			LD R2, VRAMBEGIN		;R0 white color
			ADD R1, R1, R2			;Equation xC000+(Y*128)
			LD R2, CURRCOLORW			;
			LD R3, PIXELCOUNT		;90 pixel count
LOOP1		STR R2, R1, #0			;write pixel
			ADD R1, R1, #1			;increment to next pixel
			ADD R3, R3, #-1			;decrement counter
			BRp LOOP1				;Repeat until pixel counter is 0
			LD R3, SAVER3			;
			LD R2, SAVER2			;
			LD R1, SAVER1			;
			LD R7, SAVER7			;
			RET						;
DRAWV		ST R7, SAVER7			;
			ST R1, SAVER1			;
			ST R2, SAVER2			;
			ST R3, SAVER3			;
			ST R4, SAVER4			;
			LD R1, VRAMBEGIN		;
			ADD R1, R1, R0			;xC000+X
			LD R2, CURRCOLORW		;
			LD R3, PIXELCOUNT		;
			LD R4, STRIDE			;
LOOP2		STR R2, R1, #0			;write pixel
			ADD R1, R1, R4 			;next row
			ADD R3, R3, #-1			;decrement pixel counter
			BRp LOOP2				;
			LD R4, SAVER4			;
			LD R3, SAVER3			;
			LD R2, SAVER2			;
			LD R1, SAVER1			;
			LD R7, SAVER7			;
			RET						;RETURN	
TURN		ST R7, SAVER7			;SAVE
			LD R6, TURNCOUNT		;Load amount of turns
			ADD R6, R6, #-1			;decrement counter
			ST R6, TURNCOUNT		;Save turns
			BRn RETURNT				;No more turns after neg
			AND R5, R5, #0			;Mask
			ADD R5, R5, R6			;Temp Data
			AND R5, R5, #1			;If even 0, If odd 1
			BRz XTURN				;Proceed to X turn
			LEA R0, PROMPTO			;Load prompt
			PUTS					;Display
			BRnzp TOGGLE			;toggle
XTURN		LEA R0, PROMPTX			;Load prompt			
			PUTS					;Display Turn
TOGGLE		LD  R2, TURNBOOL		;Load the bool
			ADD R2, R2, #1			;0 if even=2, 0 if odd=1
			AND R2, R2, #1			;toggle
			ST  R2, TURNBOOL		;store the bool
RETURNT		LD  R7, SAVER7			;
			RET						;RETURN			
GETMOV		ST R7, SAVER7			;SAVE
			ST R1, SAVER1			;SAVE R1 Value
			ST R2, SAVER2			;Save R2 Value
			GETC					;Input in R0
			OUT						;ECHO
			;If q is chosen, branch to qSEL	
			LD R1, NEGq				;load negative q
			ADD R2, R0, R1			;Compare
			BRz ADD9				;
			BRz NUMTEST				;Move to next tests
ADD9		ADD R0, R0, #9			;q=9
			BRnzp qSEL				;end the program branch
NUMTEST		LD R1, ASCII8			;Loads x38
			NOT R1, R1				;~R1
			ADD R1, R1, #1			;-R1
			ADD R2, R0, R1			;Compare
			BRp ILLEGAL				;Return if more than 8
			LD R1, ASCII0			;Loads x30
			NOT R1, R1				;~R1
			ADD R1, R1, #1			;-R1
			ADD R2, R0, R1			;Compare
			BRn ILLEGAL 			;Return if less than 0
			AND R0, R0, #0			;mask
			ADD R0, R0, R2			;Add value into R0
			ST R0, SAVER0			;Store R0
			BRnzp COMPLETEGM		;RETURN
ILLEGAL		AND R0, R0, #0			;mask
			ADD R0, R0, #-1			;Add value into R0
			ST R0, SAVER0			;Store R0
COMPLETEGM	LD R7, SAVER7			;Load R7
			LD R2, SAVER2			;Load R2
			LD R1, SAVER1			;Load R1
			RET						;Return to funtion	
GETADDRESS	ST R7, SAVER7			;SAVE
			LD R0, SAVER0			;Load R0
			BRn	COMPLETEGA			;RETURN if R0=-1
			LEA R1, ADDRESSTABLE	;Load base of the address table
			ADD R4, R1, R0			;Point to the address 
			LDR R4, R4, #0			;Find the correct address in the table
			ST R4, TEMPADDRESS		;Store address for DRAW B
COMPLETEGA	LD R7, SAVER7			;Restore
			RET						;Return
GAMEMEMORY	ST R7, SAVER7			;SAVE
			LD R0, SAVER0			;Load Cell
			LEA R1, CELLTABLE		;Load the cell table
			ADD R3, R1, R0			;point to the correct table in the cell
			LDR R3, R3, #0			;Store a 1 inside of the register
			LD R4, TURNBOOL			;LOAD X or O player
			ADD R4, R4, #1			;Store 1 for O, 2 for X
			STR R4, R3, #0			;Writes the player into game memory
			LD R7, SAVER7			;Load R7
			RET						;
DRAWB		ST R7, SAVER7			;SAVE
			ST R0, SAVER0			;SAVE R1
			ST R1, SAVER1			;
			ST R2, SAVER2			;
			ST R3, SAVER3			;
			ST R4, SAVER4			;
			LD R1, TURNBOOL			;Turn bool
			BRz XDRAW				;BOOL
			BRp ODRAW				;BOOL
XDRAW		LD R2, IMAGEX			;LOAD imageX
			ST R2, CURRIMAGE		;Store image into temp data
			BRnzp DRAWIMAGE			;
ODRAW		LD R2, IMAGEO			;Load imageO
			ST R2, CURRIMAGE		;Store image into temp data			
DRAWIMAGE	LD R1, TEMPADDRESS		;Load beginning of program
			LD R3, BOXCOUNTER		;20 pixels
			ST R3, ROWCOUNTER		;20 pixels from box counter
DROWS    	LD R3, BOXCOUNTER		;restore counter for the box
DCOLS    	LDR R0, R2, #0			;Load pixel
			STR R0, R1, #0			;write pixel
			ADD R1, R1, #1			;next pixel
			ADD R2, R2, #1			;next sprite pixel
			ADD R3, R3, #-1			;decrement counter
			BRp DCOLS				;repeat
			ST R2, SAVESPRITE		;store in sprite
			LD R2, ROWOFFSET		;this is the stride for the box
			ADD R1, R1, R2			;Start of a new row
			LD R2, SAVESPRITE		;Restore sprite counter
			LD R3, ROWCOUNTER		;remaining rows
			ADD R3, R3, #-1			;decrement counter
			ST R3, ROWCOUNTER		;store updated counter
			BRp DROWS				;
			LD R3, SAVER3			;
			LD R2, SAVER2			;
			LD R1, SAVER1			;
			LD R0, SAVER0			;
			LD R7, SAVER7			;
			RET						;
CLEARSCREEN	ST R7, SAVER7			;Store address
			AND R1, R1, #0			;mask R1
			LD R2, VRAMBEGIN		;videoRAM beginning
			LD R3, VRAMEND			;videoRAM ending
			NOT R4, R3				;NOT R3
			ADD R4, R4, #1			;limit for image
LOOPCLEAR	STR R1, R2, #0			;clear pixel
			ADD R2, R2, #1			;load next pixel
			ADD R5, R2, R4			;compare to find zero
			BRnz LOOPCLEAR			;LOOP CLEAR
			LD R7, SAVER7			;
			RET						;return
qSEL		LEA R0, PROMPTQUIT		;loads the quit message
			PUTS					;print message "thanks for playing"
			HALT					;halt program			
			;DATA
CURRCOLORW	.FILL x7FFF				;White pixel
CURRIMAGE	.BLKW 1					;Address for the image
PIXELCOUNT  .FILL x005A				;90 pixels in a row or column
TURNCOUNT	.FILL #9				;Turn Counter
TURNBOOL	.FILL x0000				;Toggle between 0 and 1, X is 0, O is 1
PROMPTX		.STRINGZ "\nX move: "		;O move
PROMPTO		.STRINGZ "\nO move: "		;X move
PROMPTQUIT	.STRINGZ "\nQUIT"			;Quit
IMAGEX		.FILL xA000				;Address of X image
IMAGEO		.FILL xA200				;Address of O image
SAVESPRITE	.BLKW 1					;word for sprite
VRAMBEGIN	.FILL xC000				;Start address of image
VRAMEND		.FILL xFDFF				;End address of image
TEMPADDRESS	.FILL x0000				;Temp data for address
SAVER0		.BLKW 1					;Save R0
SAVER1		.BLKW 1					;Save R1
SAVER2		.BLKW 1					;Save R2
SAVER3		.BLKW 1					;Save R3
SAVER4		.BLKW 1					;Save R4
SAVER7		.BLKW 1					;SAVE R7 address
NEGq		.FILL xFF8F 			;negative q
ASCII0		.FILL x0030				;ASCII 0
ASCII8		.FILL x0038				;ASCII 9
STRIDE		.FILL #128			   ;Convert to HEX later
ROWOFFSET	.FILL #108				;Row offset for the boxes
BOXCOUNTER	.FILL #20				;Counter for drawing the box
ROWCOUNTER	.BLKW 1					;word for row counter
ADDRESSTABLE						;This is the address table for the code
	.FILL xC285						;Top Left
	.FILL xC2A3						;Top Center
	.FILL xC2C1						;Top Right
	.FILL xD185						;Center Left
	.FILL xD1A3						;Center
	.FILL xD1C1						;Center Right
	.FILL xE085						;Bottom Left
	.FILL xE0A3						;Bottom Center
	.FILL xE0C1						;Bottom Right

CELLTABLE							;This is the address table for the cells, Use LDI and STI
	.FILL x4010						;
	.FILL x4011						;
	.FILL x4012						;
	.FILL x4013						;
	.FILL x4014						;
	.FILL x4015						;
	.FILL x4016						;
	.FILL x4017						;
	.FILL x4018						;
			.END					;End Program