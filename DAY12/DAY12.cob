       IDENTIFICATION DIVISION.
       PROGRAM-ID. DAY12.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 STD-NAME PIC X(20).
       01 CLG-NAME PIC X(30).
       01 MARKS PIC 999.
       PROCEDURE DIVISION.
           DISPLAY "PROGRAM STARTED"
           PERFORM INPUT-DATA
           PERFORM DISPLAY-DATA
           PERFORM RESET-DATA
           PERFORM DISPLAY-RESET
           STOP RUN.
       INPUT-DATA.
           DISPLAY "ENTER STUDENT NAME: "
           ACCEPT STD-NAME
           DISPLAY "ENTER CLG NAME: "
           ACCEPT CLG-NAME
           DISPLAY "ENTER MARKS: "
           ACCEPT MARKS.
       DISPLAY-DATA.
           DISPLAY "STUDENT NAME: " STD-NAME
           DISPLAY "CLG NAME: " CLG-NAME
           DISPLAY "MARKS: " MARKS.
       RESET-DATA.
           INITIALIZE STD-NAME
                      CLG-NAME
                      MARKS.
       DISPLAY-RESET.
           DISPLAY "STUDENT NAME:  ["STD-NAME"]"
           DISPLAY "CLG NAME: ["CLG-NAME"]" 
           DISPLAY "MARKS: " MARKS.
           

