       IDENTIFICATION DIVISION.
       PROGRAM-ID. DAY13.
       DATA DIVISION.
         WORKING-STORAGE SECTION.
         01 STD-GRADES PIC 999.
         88 EXCELLENT VALUE 90 THRU 100.
         88 GOOD VALUE 75 THRU 89.
         88 AVERAGE VALUE 50 THRU 74. 
         88 NEED-IMPROVEMENT VALUE 0 THRU 49.
       PROCEDURE DIVISION.
           DISPLAY "PROGRAM STARTED"
           DISPLAY "ENTER STD MARKS: "
           ACCEPT STD-GRADES 
            IF EXCELLENT
                  DISPLAY "STUDENT GRADE IS EXCELLENT"
            ELSE
                  IF GOOD
                     DISPLAY "STUDENT GRADE IS GOOD"
                  ELSE
                     IF AVERAGE
                        DISPLAY "STUDENT GRADE IS AVERAGE"
                     ELSE
                        IF NEED-IMPROVEMENT
                              DISPLAY "STUDENT NEEDS IMPROVEMENT"
                        ELSE
                              DISPLAY "INVALID MARKS"
                        END-IF
                     END-IF
                  END-IF
             END-IF
             STOP RUN.
             