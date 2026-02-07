# B7-FLASHING-DISPLAY
This program helps flash a message for n times with time interval of seconds between two flashes using necessary monitor routines

Working :-

Explanation :-
The display of the 8085 kit contains 6 seven-segment displays in all.

(First 4 displays) is the Address Field
(Last 2 displays) is the Data Field

Subroutines used:

Output Subroutine (inbuilt)
-> It is used to display the characters chosen by the user on the display.
-> It also destroys the contents of all flags.

CLEAR Subroutine (inbuilt)
-> It sends blank characters to both the address and data fields of the display.

DELAY Subroutine (user-defined)
-> It is used to create a delay in the working of the program while displaying characters.
-> This delay is used to create the effect of a flashing display.
-> The delay designed by the delay subroutine in this case is 0.5 seconds.

The message to be displayed is 'Hello'

Address   Char   Code

F000H     H       10

F001H     E       0E

F002H     L       11

F003H     L       11

F004H     O       1C

F005H     blank   15

STEPS FOR EXECUTION:-

1- Start the program & initialise the stack ptr to FEFFH.

2- The counter (reg B) is initialised to the no. of times the message is to be flashed. Here, the counter is set to 09H.

3- The contents of the counter are saved on the stack to preserve data.

4- The HL pair ptr is initialised with F000H which is the starting address of the message.

5- Counter & ACC are both initialised to 00H (ACC = 0 (address field), Reg B = 0(no dot))

6- OUTPUT subroutine is called, which displays first 4 characters (address field)

7- HL pair ptr is initialised to F004H; the starting address of data field.

8- Reg B = 00(no dot), ACC = 01(data field).

9- OUTPUT subroutine is called to display remaining characters of message.

10- DELAY subroutine is called, which contains specific instructions, that take 0.5 s to execute all together.

11- Reg B is set to 00H (no dot)

12- CLEAR subroutine is called.

13- DELAY subroutine is called.

14- The content of reg. B, 09H, is restored from the stack & decremented.

15- If ctr ≠ 0, program counter goes to step 4 otherwise, program execution ends.
