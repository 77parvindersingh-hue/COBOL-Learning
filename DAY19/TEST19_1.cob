       IDENTIFICATION DIVISION.
       PROGRAM-ID. DAY19.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT MY-FILE ASSIGN TO "STD_NAME.TXT"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD MY-FILE.
       01 FILE-RECORD PIC X(50).

       WORKING-STORAGE SECTION.
       01 COUNTER PIC 99.

       PROCEDURE DIVISION.

           MOVE 0 TO COUNTER

           OPEN INPUT MY-FILE

           PERFORM UNTIL 1 = 2

               READ MY-FILE
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       ADD 1 TO COUNTER
                       DISPLAY FILE-RECORD
               END-READ

           END-PERFORM

           CLOSE MY-FILE

           DISPLAY "TOTAL RECORDS: " COUNTER

           STOP RUN.
           
