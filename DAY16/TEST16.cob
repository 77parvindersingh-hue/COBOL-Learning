       IDENTIFICATION DIVISION.
       PROGRAM-ID. TEST16.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 BANK-TABLE.
           05 BANK-NAME PIC X(20) OCCURS 5 TIMES.
       01 I PIC 9.
       PROCEDURE DIVISION.
           PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5
               DISPLAY "ENTER BANK NAME " I
               ACCEPT BANK-NAME(I)
           END-PERFORM.
           DISPLAY "----BANK NAMES----"
           PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5
               DISPLAY "BANK " I ": " BANK-NAME(I)
           END-PERFORM.
           DISPLAY "BANK 2: " BANK-NAME(2)

           STOP RUN.
           