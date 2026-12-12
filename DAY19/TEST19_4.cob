
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TEST19-4.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT MY-FILE ASSIGN TO "STD_RESULT.TXT"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD MY-FILE.
       01 FILE-RECORD PIC 999.

       WORKING-STORAGE SECTION.
       01 STD-GRADES PIC 999.
          88 EXCELLENT VALUE 90 THRU 100.
          88 GOOD VALUE 75 THRU 89.
          88 AVERAGE VALUE 50 THRU 74.
          88 NEED-IMPROVEMENT VALUE 0 THRU 49.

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
                        
                       MOVE FILE-RECORD TO STD-GRADES
                       DISPLAY "FILE VALUE: " FILE-RECORD
                       DISPLAY "GRADE VALUE: " STD-GRADES
                       IF EXCELLENT
                           DISPLAY "EXCELLENT"
                       ELSE
                           IF GOOD
                               DISPLAY "GOOD"
                           ELSE
                               IF AVERAGE
                                   DISPLAY "AVERAGE"
                               ELSE
                                   IF NEED-IMPROVEMENT
                                       DISPLAY "NEEDS IMPROVEMENT"
                                   ELSE
                                       DISPLAY "INVALID MARKS"
                                   END-IF
                               END-IF
                           END-IF
                       END-IF

                       DISPLAY "MARKS: " STD-GRADES
               END-READ

           END-PERFORM

           CLOSE MY-FILE

           DISPLAY "TOTAL STUDENTS: " COUNTER

           STOP RUN.
           

