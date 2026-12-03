       IDENTIFICATION DIVISION.
       PROGRAM-ID. DAY13.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 STUDENT-STATUS PIC X.
          88 PASSED VALUE "P".
          88 FAILED VALUE "F".

       PROCEDURE DIVISION.

           DISPLAY "PROGRAM STARTED"

           DISPLAY "ENTER RESULT (P/F): "
           ACCEPT STUDENT-STATUS

           IF PASSED
               DISPLAY "STUDENT HAS PASSED"
           ELSE
               IF FAILED
                   DISPLAY "STUDENT HAS FAILED"
               ELSE
                   DISPLAY "INVALID RESULT"
               END-IF
           END-IF

           STOP RUN.
           