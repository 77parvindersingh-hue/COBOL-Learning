       IDENTIFICATION DIVISION.
       PROGRAM-ID. accept.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NUM PIC 99.
       PROCEDURE DIVISION.

           DISPLAY "ENTER A NUMBER: "
           ACCEPT NUM
           DISPLAY "YOU ENTERED: " NUM

           STOP RUN.
           