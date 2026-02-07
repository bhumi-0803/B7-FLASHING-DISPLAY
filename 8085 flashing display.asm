   ... MAIN PROGRAM ...
   ORG F010H
   LXI sp,FEFFH
   MVI B,09H
UP PUSH B
   LXI H,F00H
   MVI B,00H
   MVI A,00H
   CALL OUTPUT
   LXI H,F004H
   MVI B,00H
   MVI A,01H
   CALL OUTPUT
   CALL DELAY
   MVI B,00H
   CALL CLEAR
   CALL DELAY
   POP B
   DCR B
   JNZ UP (F015H)
   RST 1
   
 ...DELAY SUBROUTINE...
  ORG F03DH
      LXI D,F424H
 LOOP DCX D
      MOV A,E
      ORA D
      JNZ LOOP (F040H)
	  RET
	  
   
