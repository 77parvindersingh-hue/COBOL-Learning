       IDENTIFICATION DIVISION.
       PROGRAM-ID. TEST01.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NUM PIC 99 VALUE 7.
       01 I PIC 99 .
       01 RESULT PIC 99.
       PROCEDURE DIVISION.
           DISPLAY "ENTER A NUMBER: "
           ACCEPT I
           MULTIPLY NUM BY I GIVING RESULT
           DISPLAY NUM "X" I "=" RESULT
           
           STOP RUN.
           