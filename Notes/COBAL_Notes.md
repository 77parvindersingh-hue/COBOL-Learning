# 🟢 COBOL — Day 1

## 1. What is COBOL?

COBOL stands for **Common Business-Oriented Language**.

It is a programming language mainly used for large-scale business systems such as:

- Banking
- Payment systems
- Insurance
- Government systems
- Airline systems

COBOL is designed especially for processing large amounts of business data and transactions.

---

# 2. Basic COBOL Program Structure

A COBOL program is organized into four major divisions:

```text
IDENTIFICATION DIVISION
        ↓
ENVIRONMENT DIVISION
        ↓
DATA DIVISION
        ↓
PROCEDURE DIVISION

Those extra ``` are messing up the Markdown.

Here is the **clean, proper `COBOL_Notes.md`** version. Copy this directly into your `.md` file:

```markdown
# COBOL — Day 1 Notes

## 1. IDENTIFICATION DIVISION

Tells COBOL about the identity of the program.

Example:

```cobol
IDENTIFICATION DIVISION.
PROGRAM-ID. HELLO.
2. ENVIRONMENT DIVISION

Describes the environment and resources that the program works with.

We will learn this later.

3. DATA DIVISION

Defines the data/variables that the program uses.

4. PROCEDURE DIVISION

Contains the instructions and logic that the program actually executes.

3. First COBOL Program
       IDENTIFICATION DIVISION.
       PROGRAM-ID. HELLO.
       PROCEDURE DIVISION.
           DISPLAY "HELLO, WORLD!".
           STOP RUN.
4. Important Commands
DISPLAY

Used to display output on the screen.

DISPLAY "HELLO, WORLD!".

Python equivalent:

print("HELLO, WORLD!")

So:

Python: print()
COBOL:  DISPLAY
TOP RUN

Ends the execution of the COBOL program.

STOP RUN.

Mental model:

Start
  ↓
Execute instructions
  ↓
STOP RUN
  ↓
End
5. Period (.)

A period is used as a sentence terminator in COBOL.

Example:

DISPLAY "HELLO".

The . marks the end of the COBOL sentence.

6. DATA DIVISION

The DATA DIVISION is used to define the data/variables used by the program.

Example:

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 NAME PIC X(20).
7. WORKING-STORAGE SECTION

WORKING-STORAGE SECTION is used to define data items/variables that the program uses while it is running.

Example:

       WORKING-STORAGE SECTION.
       01 NAME PIC X(20).
8. Level Number — 01

Example:

01 NAME PIC X(20).

01 is a COBOL level number.

It is commonly used for standalone data items or group-level items.

Important:

01 does NOT mean "first variable".
02 does NOT simply mean "second variable".

Level numbers represent a hierarchy in COBOL.

We will learn this properly later.

9. PIC

PIC means PICTURE.

It describes the format/type of data that a variable can contain.

Example:

01 NAME PIC X(20).

Here:

01      → Level number
NAME    → Variable name
PIC     → PICTURE clause
X       → Alphanumeric/character data
(20)    → 20 character positions

Therefore:

01 NAME PIC X(20).

means that NAME can hold up to 20 character positions.

Examples of values:

PARVINDER
DELHI
HELLO WORLD
ABC123
10. MOVE

MOVE is used to assign/store a value in a variable.

Example:

MOVE "PARVINDER" TO NAME.

Mental model:

"PARVINDER"
      ↓
     NAME

Python equivalent:

name = "Parvinder"
11. DISPLAY Text vs Variable

These are different:

DISPLAY "PARVINDER".

This displays the exact text:

PARVINDER

While:

DISPLAY NAME.

displays whatever value is currently stored inside NAME.

Example:

MOVE "PARVINDER" TO NAME.
DISPLAY NAME.

Output:

PARVINDER
12. Example Program Using a Variable
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MYINFO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NAME PIC X(20).
       PROCEDURE DIVISION.
           MOVE "PARVINDER" TO NAME.
           DISPLAY "NAME: " NAME.
           STOP RUN.

Flow:

Define NAME
    ↓
Store "PARVINDER" in NAME
    ↓
Display NAME
    ↓
Stop program
| Python               | COBOL                       |
| -------------------- | --------------------------- |
| `print()`            | `DISPLAY`                   |
| `name = "Parvinder"` | `MOVE "PARVINDER" TO NAME.` |
| Variable             | Data item                   |
| Program logic        | `PROCEDURE DIVISION`        |
| Data definitions     | `DATA DIVISION`             |
# COBOL — Day 3 Notes

## 1. Decision Making in COBOL

Until now, our programs mainly executed instructions one after another:

```text
MOVE
  ↓
DISPLAY
  ↓
STOP RUN
```

But real programs need to **make decisions**.

For example:

```text
IF age >= 18
    → Adult
ELSE
    → Minor
```

COBOL uses the `IF` statement for decision making.

---

## 2. IF Statement

Basic syntax:

```cobol
IF condition
    statement
END-IF.
```

Example:

```cobol
IF AGE >= 18
    DISPLAY "ADULT"
END-IF.
```

The condition is evaluated as either:

```text
TRUE
or
FALSE
```

If the condition is TRUE, the statement inside the `IF` executes.

If it is FALSE, the statement is skipped.

### Mental Model

```text
           Condition
               ↓
        ┌──────┴──────┐
      TRUE           FALSE
       ↓                ↓
    Execute           Skip
       ↓
    END-IF
```

---

## 3. Comparison Operators

COBOL uses comparison operators to create conditions.

| Meaning                  | Operator |
| ------------------------ | -------- |
| Equal to                 | `=`      |
| Greater than             | `>`      |
| Less than                | `<`      |
| Greater than or equal to | `>=`     |
| Less than or equal to    | `<=`     |
| Not equal to             | `NOT =`  |

Examples:

```cobol
IF AGE = 18
    DISPLAY "AGE IS 18"
END-IF.
```

```cobol
IF AGE > 18
    DISPLAY "ABOVE 18"
END-IF.
```

```cobol
IF AGE <= 18
    DISPLAY "18 OR BELOW"
END-IF.
```

---

## 4. Numeric Data with PIC 9

Previously we used:

```cobol
01 NAME PIC X(20).
```

`X` is used for alphanumeric/character data.

For numeric data, we use `9`.

Example:

```cobol
01 AGE PIC 99.
```

Here:

```text
01      → Level number
AGE     → Data item name
PIC     → PICTURE clause
99      → Two numeric positions
```

Therefore:

```cobol
01 AGE PIC 99.
```

can store values such as:

```text
18
20
25
99
```

---

## 5. PIC 9(5)

Instead of writing:

```cobol
PIC 99999
```

we can write:

```cobol
PIC 9(5)
```

This represents **five numeric positions**.

Example:

```cobol
01 BALANCE PIC 9(5).
```

This can represent a five-digit numeric field.

---

## 6. IF + ELSE

`ELSE` allows us to specify what should happen when the condition is FALSE.

Syntax:

```cobol
IF condition
    statement-if-true
ELSE
    statement-if-false
END-IF.
```

Example:

```cobol
IF AGE >= 18
    DISPLAY "ADULT"
ELSE
    DISPLAY "MINOR"
END-IF.
```

If:

```text
AGE = 20
```

Output:

```text
ADULT
```

If:

```text
AGE = 15
```

Output:

```text
MINOR
```

---

## 7. Why END-IF?

`END-IF` tells COBOL exactly where the `IF` structure ends.

Example:

```cobol
IF AGE >= 18
    DISPLAY "ADULT"
ELSE
    DISPLAY "MINOR"
END-IF.
```

Think of it as:

```text
IF
 ↓
condition
 ↓
TRUE  → action
FALSE → another action
 ↓
END-IF
```

### Important distinction

```text
END-IF → Ends the IF structure

.      → Ends the COBOL sentence
```

So:

```cobol
END-IF.
```

contains two separate concepts:

```text
END-IF
  +
.
```

`END-IF` is especially useful in larger programs and nested conditions because it makes the boundaries of the IF structure explicit.

---

# 8. AND

`AND` combines two or more conditions.

With `AND`, **all conditions must be TRUE**.

Example:

```cobol
IF AGE >= 18 AND BALANCE >= 1000
    DISPLAY "TRUE"
ELSE
    DISPLAY "FALSE"
END-IF.
```

COBOL checks both:

```text
AGE >= 18
       AND
BALANCE >= 1000
```

For example:

```text
AGE = 20
BALANCE = 5000
```

Evaluation:

```text
20 >= 18       → TRUE
5000 >= 1000   → TRUE
                     ↓
                   TRUE
```

Output:

```text
TRUE
```

But:

```text
AGE = 20
BALANCE = 500
```

gives:

```text
20 >= 18       → TRUE
500 >= 1000    → FALSE
                     ↓
                   FALSE
```

Output:

```text
FALSE
```

---

# 9. OR

`OR` also combines conditions, but **at least one condition must be TRUE**.

Example:

```cobol
IF AGE < 18 OR AGE > 60
    DISPLAY "SPECIAL CATEGORY"
END-IF.
```

If:

```text
AGE = 15
```

then:

```text
AGE < 18 → TRUE
```

Therefore the complete condition is TRUE.

If:

```text
AGE = 70
```

then:

```text
AGE > 60 → TRUE
```

Again, the complete condition is TRUE.

---

# 10. NOT

`NOT` reverses a condition.

Example:

```cobol
IF NOT AGE = 18
    DISPLAY "AGE IS NOT 18"
END-IF.
```

Conceptually:

```text
AGE = 18
   ↓
TRUE
   ↓
NOT
   ↓
FALSE
```

---

# 11. Complete Day 3 Program

```cobol
IDENTIFICATION DIVISION.

PROGRAM-ID. DECISION03.
DATA DIVISION.
WORKING-STORAGE SECTION.
01 AGE PIC 99.
01 BALANCE PIC 9(5).
PROCEDURE DIVISION.
    MOVE 20 TO AGE.
    MOVE 5000 TO BALANCE.

    IF AGE >= 18 AND BALANCE >= 1000
        DISPLAY "TRUE"
    ELSE
        DISPLAY "FALSE"
    END-IF.

    STOP RUN.
```

### Program Flow

```text
Define AGE
    ↓
Define BALANCE
    ↓
AGE = 20
    ↓
BALANCE = 5000
    ↓
Check:
AGE >= 18
AND
BALANCE >= 1000
    ↓
Both TRUE
    ↓
DISPLAY "TRUE"
    ↓
END-IF
    ↓
STOP RUN
```

Output:

```text
TRUE
```

---

# 12. Changing the Values

### Example 1

```cobol
MOVE 20 TO AGE.
MOVE 5000 TO BALANCE.
```

Result:

```text
TRUE
```

### Example 2

```cobol
MOVE 17 TO AGE.
MOVE 5000 TO BALANCE.
```

Evaluation:

```text
17 >= 18      → FALSE
5000 >= 1000  → TRUE
                    ↓
                   FALSE
```

Result:

```text
FALSE
```

### Example 3

```cobol
MOVE 20 TO AGE.
MOVE 500 TO BALANCE.
```

Evaluation:

```text
20 >= 18      → TRUE
500 >= 1000   → FALSE
                    ↓
                   FALSE
```

Result:

```text
FALSE
```

---

# 13. Python Comparison

These concepts are similar to Python, but COBOL has its own syntax and structure.

| Python               | COBOL                    |
| -------------------- | ------------------------ |
| `print()`            | `DISPLAY`                |
| `variable = value`   | `MOVE value TO variable` |
| `if`                 | `IF`                     |
| `else`               | `ELSE`                   |
| `and`                | `AND`                    |
| `or`                 | `OR`                     |
| `not`                | `NOT`                    |
| `:` + indentation    | `END-IF`                 |
| Variable declaration | `DATA DIVISION`          |

Example:

### Python

```python
age = 20
balance = 5000

if age >= 18 and balance >= 1000:
    print("TRUE")
else:
    print("FALSE")
```

### COBOL

```cobol
MOVE 20 TO AGE.
MOVE 5000 TO BALANCE.

IF AGE >= 18 AND BALANCE >= 1000
    DISPLAY "TRUE"
ELSE
    DISPLAY "FALSE"
END-IF.
```

The **logic is similar**, but the syntax and data-definition model are different.

---

# 14. Day 3 Key Concepts

You should now understand:

* `IF`
* `ELSE`
* `END-IF`
* Conditions
* Comparison operators
* `PIC 9`
* `PIC 9(5)`
* `AND`
* `OR`
* `NOT`
* Numeric data items
* How COBOL evaluates TRUE/FALSE conditions

### Most important pattern

```cobol
IF condition
    action
ELSE
    other-action
END-IF.
```

### Most important mental model

```text
              CONDITION
                  ↓
          Is it TRUE or FALSE?
             ↙       ↘
          TRUE       FALSE
           ↓           ↓
        Action       Action
             ↘       ↙
               END-IF
                  ↓
              Continue
```

**Day 03 complete ✅**
# 🟦 COBOL — DAY 04

## Multiple Conditions & `EVALUATE`

### 1. Multiple `IF` statements

When there are multiple possible conditions, we can use nested `IF` statements.

```cobol
IF MARKS >= 90
    DISPLAY "GRADE A"
ELSE
    IF MARKS >= 80
        DISPLAY "GRADE B"
    ELSE
        IF MARKS >= 70
            DISPLAY "GRADE C"
        ELSE
            DISPLAY "GRADE D OR BELOW"
        END-IF
    END-IF
END-IF.
```

Nested `IF` works, but with many conditions it can become harder to read.

---

## 2. `EVALUATE`

`EVALUATE` is COBOL's construct for selecting between multiple possible cases.

It can be thought of as similar to:

* `switch` in C/Java
* `match` in Python

There are two important forms:

```text
EVALUATE variable
```

and

```text
EVALUATE TRUE
```

---

# 3. `EVALUATE TRUE`

`EVALUATE TRUE` is useful when the `WHEN` clauses contain conditions.

Example:

```cobol
EVALUATE TRUE

    WHEN MARKS >= 90
        DISPLAY "GRADE A"

    WHEN MARKS >= 80
        DISPLAY "GRADE B"

    WHEN MARKS >= 70
        DISPLAY "GRADE C"

    WHEN MARKS >= 60
        DISPLAY "GRADE D"

    WHEN OTHER
        DISPLAY "FAIL"

END-EVALUATE.
```

If:

```cobol
MOVE 85 TO MARKS.
```

the conditions are checked until the first matching `WHEN` is found.

Output:

```text
GRADE B
```

### Basic structure

```cobol
EVALUATE TRUE

    WHEN condition-1
        statements

    WHEN condition-2
        statements

    WHEN condition-3
        statements

    WHEN OTHER
        statements

END-EVALUATE.
```

---

# 4. `WHEN OTHER`

```cobol
WHEN OTHER
```

means:

> None of the previous `WHEN` conditions matched.

Example:

```cobol
EVALUATE TRUE

    WHEN MARKS >= 90
        DISPLAY "A"

    WHEN MARKS >= 80
        DISPLAY "B"

    WHEN MARKS >= 70
        DISPLAY "C"

    WHEN OTHER
        DISPLAY "BELOW C"

END-EVALUATE.
```

If:

```text
MARKS = 50
```

then:

```text
MARKS >= 90  → FALSE
MARKS >= 80  → FALSE
MARKS >= 70  → FALSE
WHEN OTHER   → TRUE
```

Output:

```text
BELOW C
```

---

# 5. ⚠️ Order of conditions matters

Consider:

```cobol
EVALUATE TRUE

    WHEN MARKS >= 70
        DISPLAY "GRADE C"

    WHEN MARKS >= 90
        DISPLAY "GRADE A"

END-EVALUATE.
```

If:

```text
MARKS = 95
```

then `MARKS >= 70` is already true.

Therefore, the first matching `WHEN` is selected.

It is important to arrange overlapping conditions carefully.

For grades, use:

```cobol
WHEN MARKS >= 90
    DISPLAY "GRADE A"

WHEN MARKS >= 80
    DISPLAY "GRADE B"

WHEN MARKS >= 70
    DISPLAY "GRADE C"

WHEN MARKS >= 60
    DISPLAY "GRADE D"

WHEN OTHER
    DISPLAY "FAIL"
```

---

# 6. `EVALUATE` with a value

The second important form is:

```cobol
EVALUATE VARIABLE
```

Here, COBOL compares the value of the variable with the values specified in `WHEN`.

Example:

```cobol
01 CHOICE PIC 9.
```

Then:

```cobol
EVALUATE CHOICE

    WHEN 1
        DISPLAY "ADDITION"

    WHEN 2
        DISPLAY "SUBTRACTION"

    WHEN 3
        DISPLAY "MULTIPLICATION"

    WHEN 4
        DISPLAY "DIVISION"

    WHEN OTHER
        DISPLAY "INVALID CHOICE"

END-EVALUATE.
```

If:

```cobol
MOVE 3 TO CHOICE.
```

the output is:

```text
MULTIPLICATION
```

### Think of it as:

```text
CHOICE = 1 → ADDITION
CHOICE = 2 → SUBTRACTION
CHOICE = 3 → MULTIPLICATION
CHOICE = 4 → DIVISION
anything else → INVALID CHOICE
```

---

# 🧠 7. Difference between the two forms

### `EVALUATE VARIABLE`

```cobol
EVALUATE CHOICE

    WHEN 1
        DISPLAY "ADD"

    WHEN 2
        DISPLAY "SUBTRACT"

    WHEN OTHER
        DISPLAY "INVALID"

END-EVALUATE.
```

Think:

> **"What is the value of CHOICE?"**

Best suited to multiple specific values/options.

---

### `EVALUATE TRUE`

```cobol
EVALUATE TRUE

    WHEN MARKS >= 90
        DISPLAY "A"

    WHEN MARKS >= 80
        DISPLAY "B"

    WHEN OTHER
        DISPLAY "FAIL"

END-EVALUATE.
```

Think:

> **"Which condition is true?"**

Useful when the `WHEN` clauses contain conditions or ranges.

---

# 🐍 8. Python connection

Because I already know Python, the concepts can be mapped like this:

### Python

```python
if marks >= 90:
    print("A")
elif marks >= 80:
    print("B")
else:
    print("FAIL")
```

### COBOL

```cobol
IF MARKS >= 90
    DISPLAY "A"
ELSE IF MARKS >= 80
    DISPLAY "B"
ELSE
    DISPLAY "FAIL"
END-IF.
```

For multiple choices, COBOL's:

```cobol
EVALUATE CHOICE
```

is conceptually similar to using a `match`/switch-style structure.

**Important:** `EVALUATE` is not something you need to use everywhere. `IF / ELSE IF / ELSE` is still perfectly appropriate when it makes the logic clearer.

---

# 9. `END-EVALUATE`

Just as:

```cobol
END-IF
```

closes an `IF` structure,

```cobol
END-EVALUATE
```

closes an `EVALUATE` structure.

Example:

```cobol
EVALUATE TRUE
    WHEN MARKS >= 90
        DISPLAY "A"
    WHEN OTHER
        DISPLAY "FAIL"
END-EVALUATE.
```

The period after `END-EVALUATE` terminates the COBOL sentence.

---

# 🧪 10. Day 04 Practice Program

Create:

```text
DAY04/
└── GRADE.cob
```

Use:

```cobol
IDENTIFICATION DIVISION.
PROGRAM-ID. GRADE.

DATA DIVISION.
WORKING-STORAGE SECTION.

01 MARKS PIC 999.

PROCEDURE DIVISION.

    MOVE 76 TO MARKS.

    EVALUATE TRUE

        WHEN MARKS >= 90
            DISPLAY "GRADE A"

        WHEN MARKS >= 80
            DISPLAY "GRADE B"

        WHEN MARKS >= 70
            DISPLAY "GRADE C"

        WHEN MARKS >= 60
            DISPLAY "GRADE D"

        WHEN OTHER
            DISPLAY "FAIL"

    END-EVALUATE.

    STOP RUN.
```

Expected output:

```text
GRADE C
```

---

## 🎯 Day 04 — What I should remember

```text
EVALUATE variable
        ↓
Compare one value against multiple cases

EVALUATE TRUE
        ↓
Check multiple conditions

WHEN
        ↓
A possible matching case

WHEN OTHER
        ↓
No previous case matched

END-EVALUATE
        ↓
Closes EVALUATE

Order matters
        ↓
The first matching WHEN is selected
```

### Key syntax to remember

```cobol
EVALUATE VARIABLE
    WHEN VALUE-1
        statements
    WHEN VALUE-2
        statements
    WHEN OTHER
        statements
END-EVALUATE.
```

and:

```cobol
EVALUATE TRUE
    WHEN condition-1
        statements
    WHEN condition-2
        statements
    WHEN OTHER
        statements
END-EVALUATE.
```

**Day 04 concept = `EVALUATE` + `WHEN` + `WHEN OTHER` + `END-EVALUATE`.**
# 🟦 COBOL — DAY 05

## `PERFORM` — Loops & Repetition

In Day 05, we learn how to **repeat a block of COBOL statements** using `PERFORM`.

If you know Python, think of `PERFORM` as COBOL's way of implementing repetition/loops.

---

# 1️⃣ What is `PERFORM`?

`PERFORM` is used to execute a statement or block of statements repeatedly.

For example:

```cobol
PERFORM 5 TIMES
    DISPLAY "HELLO"
END-PERFORM.
```

Output:

```text
HELLO
HELLO
HELLO
HELLO
HELLO
```

The block between:

```cobol
PERFORM
```

and:

```cobol
END-PERFORM
```

is executed repeatedly.

---

# 2️⃣ `PERFORM n TIMES`

Use this when you know exactly how many times something should repeat.

```cobol
PERFORM 5 TIMES
    DISPLAY "HELLO"
END-PERFORM.
```

This means:

> Execute the block exactly 5 times.

### Python equivalent

```python
for i in range(5):
    print("HELLO")
```

---

# 3️⃣ Full example

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOOP01.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       PROCEDURE DIVISION.

           PERFORM 5 TIMES
               DISPLAY "HELLO"
           END-PERFORM.

           STOP RUN.
```

Output:

```text
HELLO
HELLO
HELLO
HELLO
HELLO
```

---

# 4️⃣ Using a variable with `PERFORM`

The number of repetitions can also come from a variable.

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOOP02.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 COUNT PIC 9.

       PROCEDURE DIVISION.

           MOVE 5 TO COUNT.

           PERFORM COUNT TIMES
               DISPLAY "HELLO"
           END-PERFORM.

           STOP RUN.
```

Here:

```cobol
MOVE 5 TO COUNT.
```

means:

```text
COUNT = 5
```

Then:

```cobol
PERFORM COUNT TIMES
```

means:

> Repeat the block `COUNT` times.

Therefore, the block executes 5 times.

---

# 5️⃣ Changing a variable inside a loop

We can modify a variable during each iteration.

Example:

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOOP03.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 NUM PIC 9.

       PROCEDURE DIVISION.

           MOVE 1 TO NUM.

           PERFORM 5 TIMES
               DISPLAY NUM
               ADD 1 TO NUM
           END-PERFORM.

           STOP RUN.
```

Output:

```text
1
2
3
4
5
```

### How it works

Initially:

```text
NUM = 1
```

First iteration:

```text
DISPLAY NUM  → 1
ADD 1 TO NUM → NUM becomes 2
```

Second:

```text
DISPLAY NUM  → 2
ADD 1 TO NUM → NUM becomes 3
```

And so on.

---

# 6️⃣ `ADD 1 TO`

We introduced another COBOL statement:

```cobol
ADD 1 TO NUM
```

It increases `NUM` by 1.

Conceptually:

```text
NUM = NUM + 1
```

### Python equivalent

```python
num += 1
```

So:

```cobol
ADD 1 TO NUM
```

is commonly used for incrementing a numeric data item.

---

# 7️⃣ `PERFORM UNTIL`

Sometimes we don't know the exact number of repetitions.

Instead, we want to continue until a condition becomes true.

Syntax:

```cobol
PERFORM UNTIL condition
    statements
END-PERFORM.
```

Example:

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOOP04.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 NUM PIC 99.

       PROCEDURE DIVISION.

           MOVE 1 TO NUM.

           PERFORM UNTIL NUM > 10
               DISPLAY NUM
               ADD 1 TO NUM
           END-PERFORM.

           STOP RUN.
```

Output:

```text
1
2
3
4
5
6
7
8
9
10
```

---

# 🧠 8️⃣ Understanding `UNTIL`

This:

```cobol
PERFORM UNTIL NUM > 10
```

means:

> Keep repeating until `NUM > 10` becomes TRUE.

Starting with:

```text
NUM = 1
```

the loop works conceptually like:

```text
NUM = 1  → 1 > 10? FALSE → continue
NUM = 2  → 2 > 10? FALSE → continue
NUM = 3  → 3 > 10? FALSE → continue
...
NUM = 10 → 10 > 10? FALSE → continue
NUM = 11 → 11 > 10? TRUE → stop
```

Therefore, `11` is not displayed.

---

# 9️⃣ Python connection

COBOL:

```cobol
PERFORM UNTIL NUM > 10
    DISPLAY NUM
    ADD 1 TO NUM
END-PERFORM.
```

Conceptually similar to Python:

```python
while num <= 10:
    print(num)
    num += 1
```

The logic is the same, but the COBOL syntax is different.

---

# 🔟 `PERFORM TIMES` vs `PERFORM UNTIL`

### `PERFORM TIMES`

Use when you know the number of repetitions:

```cobol
PERFORM 5 TIMES
    DISPLAY "HELLO"
END-PERFORM.
```

Think:

> **Do this exactly 5 times.**

---

### `PERFORM UNTIL`

Use when repetition depends on a condition:

```cobol
PERFORM UNTIL NUM > 10
    DISPLAY NUM
    ADD 1 TO NUM
END-PERFORM.
```

Think:

> **Keep doing this until the condition becomes TRUE.**

---

# 1️⃣1️⃣ `END-PERFORM`

Just as:

```cobol
END-IF
```

closes an `IF` block,

```cobol
END-PERFORM
```

closes a `PERFORM` block.

Example:

```cobol
PERFORM 5 TIMES
    DISPLAY "HELLO"
END-PERFORM.
```

The period after `END-PERFORM` terminates the COBOL sentence.

---

# 🧠 Day 05 Key Concepts

```text
PERFORM
   ↓
Repeat/execute a block of statements

PERFORM n TIMES
   ↓
Repeat a fixed number of times

PERFORM UNTIL condition
   ↓
Repeat until the condition becomes TRUE

ADD 1 TO NUM
   ↓
Increase NUM by 1

END-PERFORM
   ↓
Closes the PERFORM block
```

---

# 🐍 Python → COBOL Mapping

| Python                    | COBOL                                   |
| ------------------------- | --------------------------------------- |
| `for` loop                | `PERFORM ... TIMES` / `PERFORM VARYING` |
| `while` loop              | `PERFORM UNTIL`                         |
| `print()`                 | `DISPLAY`                               |
| `num += 1`                | `ADD 1 TO NUM`                          |
| Indentation defines block | `END-PERFORM` explicitly closes block   |

---

# 🧪 Day 05 Practice

Create:

```text
DAY05/
└── LOOP.cob
```

Use:

```cobol
01 NUM PIC 99.
```

Start with:

```cobol
MOVE 1 TO NUM.
```

Your program should produce:

```text
1
2
3
4
5
6
7
8
9
10
```

Use:

```cobol
PERFORM UNTIL
```

Inside the loop:

1. `DISPLAY NUM`
2. Increase `NUM` by 1 using `ADD`

The core logic should be:

```cobol
PERFORM UNTIL __________
    DISPLAY NUM
    __________
END-PERFORM.
```

### Expected result

```text
1
2
3
4
5
6
7
8
9
10
```

---

# 🎯 Day 05 Summary

The main thing to remember:

```cobol
PERFORM 5 TIMES
    ...
END-PERFORM.
```

→ **Fixed repetition**

```cobol
PERFORM UNTIL CONDITION
    ...
END-PERFORM.
```

→ **Condition-based repetition**

And:

```cobol
ADD 1 TO NUM
```

→ **Increment the variable**

**Day 05 = `PERFORM` + loops + `PERFORM TIMES` + `PERFORM UNTIL` + `ADD`.**
# 🟦 COBOL — DAY 06

## `PERFORM VARYING` — COBOL's Counting Loop

In Day 05, we learned:

```cobol
PERFORM 5 TIMES
    ...
END-PERFORM.
```

and:

```cobol
PERFORM UNTIL CONDITION
    ...
END-PERFORM.
```

Today we learn:

```cobol
PERFORM VARYING
```

This is especially useful when we want a variable to **start at a value, change by a fixed amount, and stop at a condition**.

If you know Python, this is conceptually similar to a `for` loop.

---

# 1️⃣ Basic Syntax

The general structure is:

```cobol
PERFORM VARYING variable FROM starting-value
    BY increment
    UNTIL condition

    statements

END-PERFORM.
```

For example:

```cobol
PERFORM VARYING NUM FROM 1 BY 1 UNTIL NUM > 10
    DISPLAY NUM
END-PERFORM.
```

Output:

```text
1
2
3
4
5
6
7
8
9
10
```

---

# 2️⃣ Understanding `VARYING`

Look at:

```cobol
PERFORM VARYING NUM FROM 1 BY 1 UNTIL NUM > 10
```

There are three important parts:

### `FROM`

```cobol
FROM 1
```

Where the variable starts.

```text
NUM = 1
```

### `BY`

```cobol
BY 1
```

How much the variable changes after each iteration.

```text
NUM = NUM + 1
```

### `UNTIL`

```cobol
UNTIL NUM > 10
```

The condition that determines when the loop stops.

---

# 3️⃣ Full Example

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOOP06.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 NUM PIC 99.

       PROCEDURE DIVISION.

           PERFORM VARYING NUM FROM 1 BY 1 UNTIL NUM > 10
               DISPLAY NUM
           END-PERFORM.

           STOP RUN.
```

Output:

```text
1
2
3
4
5
6
7
8
9
10
```

---

# 4️⃣ What Happens Internally?

Think of:

```cobol
PERFORM VARYING NUM FROM 1 BY 1 UNTIL NUM > 10
```

as:

```text
Start NUM at 1
       ↓
Display NUM
       ↓
Increase NUM by 1
       ↓
Check stopping condition
       ↓
Repeat
```

So:

```text
NUM = 1 → DISPLAY
NUM = 2 → DISPLAY
NUM = 3 → DISPLAY
...
NUM = 10 → DISPLAY
NUM = 11 → condition is TRUE → STOP
```

Therefore, `11` isn't displayed.

---

# 5️⃣ Python Comparison 🐍

Python:

```python
for num in range(1, 11):
    print(num)
```

COBOL:

```cobol
PERFORM VARYING NUM FROM 1 BY 1 UNTIL NUM > 10
    DISPLAY NUM
END-PERFORM.
```

The syntax is different, but the basic concept is very similar.

---

# 6️⃣ Changing the Increment

`BY` doesn't have to be `1`.

For example:

```cobol
PERFORM VARYING NUM FROM 2 BY 2 UNTIL NUM > 10
    DISPLAY NUM
END-PERFORM.
```

Output:

```text
2
4
6
8
10
```

Here:

```text
FROM 2
BY 2
```

means:

```text
2 → 4 → 6 → 8 → 10 → 12
```

At `12`:

```text
NUM > 10
```

becomes TRUE, so the loop stops.

### Python equivalent

```python
for num in range(2, 11, 2):
    print(num)
```

---

# 7️⃣ Counting Backwards

We can also use a negative value with `BY`.

```cobol
PERFORM VARYING NUM FROM 10 BY -1 UNTIL NUM < 1
    DISPLAY NUM
END-PERFORM.
```

Output:

```text
10
9
8
7
6
5
4
3
2
1
```

Conceptually:

```text
10 → 9 → 8 → 7 → ... → 1 → 0
```

At `0`:

```text
NUM < 1
```

is TRUE, so the loop stops.

---

# 8️⃣ `PERFORM UNTIL` vs `PERFORM VARYING`

### Day 05 — `PERFORM UNTIL`

```cobol
MOVE 1 TO NUM.

PERFORM UNTIL NUM > 10
    DISPLAY NUM
    ADD 1 TO NUM
END-PERFORM.
```

We manually change `NUM`:

```cobol
ADD 1 TO NUM
```

---

### Day 06 — `PERFORM VARYING`

```cobol
PERFORM VARYING NUM FROM 1 BY 1 UNTIL NUM > 10
    DISPLAY NUM
END-PERFORM.
```

The loop itself handles the changing value.

So you don't need:

```cobol
ADD 1 TO NUM
```

inside the loop.

---

# 🧠 9️⃣ The Three Keywords to Remember

```cobol
FROM
```

→ Starting value

```cobol
BY
```

→ Increment/decrement

```cobol
UNTIL
```

→ Stopping condition

Together:

```cobol
PERFORM VARYING NUM FROM 1 BY 1 UNTIL NUM > 10
```

means:

> Start `NUM` at 1, change it by 1 each iteration, and stop when `NUM > 10`.

---

# 🔟 Your Day 06 Program

Your actual Day 06 exercise was to print:

```text
5
10
15
20
25
30
```

Use:

```cobol
01 NUM PIC 99.
```

and:

```cobol
PERFORM VARYING
```

The complete program is:

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOOP06.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 NUM PIC 99.

       PROCEDURE DIVISION.

           PERFORM VARYING NUM FROM 5 BY 5 UNTIL NUM > 30
               DISPLAY NUM
           END-PERFORM.

           STOP RUN.
```

Output:

```text
5
10
15
20
25
30
```

---

# 🧠 1️⃣1️⃣ Breaking Down Our Exercise

```cobol
PERFORM VARYING NUM FROM 5 BY 5 UNTIL NUM > 30
```

### Start:

```text
NUM = 5
```

### Then increase by 5:

```text
5
10
15
20
25
30
35
```

### Stop when:

```text
NUM > 30
```

At `35`:

```text
35 > 30 → TRUE
```

so the loop stops.

---

# 🆚 Python → COBOL

| Python         | COBOL                           |
| -------------- | ------------------------------- |
| `for`          | `PERFORM VARYING`               |
| `range(1, 11)` | `FROM 1 ... UNTIL NUM > 10`     |
| Starting value | `FROM`                          |
| Step value     | `BY`                            |
| Stop condition | `UNTIL`                         |
| `print()`      | `DISPLAY`                       |
| `i += 1`       | Automatically handled by `BY 1` |

---

# ⚠️ 1️⃣2️⃣ `END-PERFORM`

Just like we learned:

```cobol
IF condition
    ...
END-IF.
```

For a `PERFORM` block:

```cobol
PERFORM VARYING ...
    ...
END-PERFORM.
```

`END-PERFORM` tells COBOL where the loop ends.

---

# 🧪 DAY 06 — PRACTICE

Try these yourself.

### Task 1

Print:

```text
1
2
3
4
5
```

using:

```cobol
PERFORM VARYING
```

---

### Task 2

Print:

```text
10
20
30
40
50
```

Hint:

```text
FROM = ?
BY = ?
UNTIL = ?
```

---

### Task 3 🔥

Print backwards:

```text
10
9
8
7
6
5
4
3
2
1
```

Use a negative `BY`.

---

# 🎯 DAY 06 SUMMARY

The main pattern to remember is:

```cobol
PERFORM VARYING variable
    FROM starting-value
    BY increment
    UNTIL condition

    statements

END-PERFORM.
```

For example:

```cobol
PERFORM VARYING NUM FROM 5 BY 5 UNTIL NUM > 30
    DISPLAY NUM
END-PERFORM.
```

### Remember:

```text
FROM → where to start
BY   → how much to change
UNTIL → when to stop
```

🔥 **Day 06 = `PERFORM VARYING` + `FROM` + `BY` + `UNTIL`.**
# 🟦 COBOL — DAY 07

## Arithmetic Operations, COMPUTE & ACCEPT

In Day 07, we learned how to perform mathematical calculations in COBOL and combine arithmetic operations with loops.

---

# 1️⃣ Arithmetic Operations in COBOL

COBOL provides specific arithmetic statements for performing calculations.

The four basic arithmetic operations are:

| Operation | COBOL Keyword |
|---|---|
| Addition | `ADD` |
| Subtraction | `SUBTRACT` |
| Multiplication | `MULTIPLY` |
| Division | `DIVIDE` |

---

# 2️⃣ ADD — Addition

`ADD` is used to add one value to another.

### Syntax

```cobol
ADD NUM1 TO NUM2
```

This means:

```text
NUM2 = NUM2 + NUM1
```

### Example

```cobol
01 NUM1 PIC 9(3) VALUE 100.
01 NUM2 PIC 9(3) VALUE 200.

ADD NUM1 TO NUM2
DISPLAY "RESULT: " NUM2
```

Output:

```text
RESULT: 300
```

### Python equivalent

```python
num2 = num2 + num1
```

---

# 3️⃣ SUBTRACT — Subtraction

`SUBTRACT` is used to subtract one value from another.

### Syntax

```cobol
SUBTRACT NUM1 FROM NUM2
```

This means:

```text
NUM2 = NUM2 - NUM1
```

### Example

If:

```text
NUM1 = 100
NUM2 = 300
```

After:

```cobol
SUBTRACT NUM1 FROM NUM2
```

The result is:

```text
NUM2 = 200
```

### Python equivalent

```python
num2 = num2 - num1
```

---

# 4️⃣ MULTIPLY — Multiplication

`MULTIPLY` is used to multiply two numeric values.

### Syntax

```cobol
MULTIPLY NUM1 BY NUM2
```

This means:

```text
NUM2 = NUM2 * NUM1
```

### Using GIVING

We can also store the result in a separate variable.

```cobol
MULTIPLY NUM1 BY NUM2 GIVING RESULT
```

This means:

```text
RESULT = NUM1 * NUM2
```

### Example

```cobol
01 NUM1 PIC 9(3) VALUE 100.
01 NUM2 PIC 9(3) VALUE 200.
01 RESULT PIC 9(5).

MULTIPLY NUM1 BY NUM2 GIVING RESULT
DISPLAY "RESULT: " RESULT
```

Output:

```text
RESULT: 20000
```

### Python equivalent

```python
result = num1 * num2
```

---

# 5️⃣ DIVIDE — Division

`DIVIDE` is used to divide numeric values.

There are two important forms.

### A. Using INTO

```cobol
DIVIDE NUM1 INTO NUM2
```

This means:

```text
NUM2 = NUM2 / NUM1
```

### B. Using BY and GIVING

```cobol
DIVIDE NUM1 BY NUM2 GIVING RESULT
```

This means:

```text
RESULT = NUM1 / NUM2
```

### Important distinction

| COBOL statement | Calculation |
|---|---|
| `DIVIDE A INTO B` | `B / A` |
| `DIVIDE A BY B GIVING C` | `A / B`, stored in C |

**Remember:** The order of operands matters in division.

---

# 6️⃣ COMPUTE — General Arithmetic Expressions

`COMPUTE` is especially useful when we want to perform multiple mathematical operations in one expression.

### Syntax

```cobol
COMPUTE RESULT = expression
```

### Example

```cobol
01 A PIC 99 VALUE 10.
01 B PIC 99 VALUE 20.
01 C PIC 99 VALUE 5.
01 RESULT PIC 999.

COMPUTE RESULT = (A + B) * C
DISPLAY "RESULT: " RESULT
```

Output:

```text
RESULT: 150
```

### Python equivalent

```python
result = (a + b) * c
```

### Important

`COMPUTE` can be used for:

- Addition
- Subtraction
- Multiplication
- Division
- Combined mathematical expressions

It is useful when a calculation involves multiple operators.

---

# 7️⃣ Remainder (MODULUS)

Remainder is the value left after division.

For example:

```text
17 ÷ 5 = 3 remainder 2
```

In Python, we use `%` to calculate the remainder.

### Python

```python
result = 17 % 5
print(result)
```

Output:

```text
2
```

### COBOL

In GnuCOBOL, we can use the `MOD` intrinsic function with `COMPUTE`.

```cobol
01 RESULT PIC 9.

COMPUTE RESULT = FUNCTION MOD(17, 5)
DISPLAY RESULT
```

Output:

```text
2
```

**Remember:** Python uses `%`, while COBOL can use `FUNCTION MOD()`.

---

# 8️⃣ Percentage Calculation

Percentage is commonly used in marks, financial calculations and business applications.

### Formula

```text
Percentage = (Obtained Marks / Total Marks) * 100
```

Suppose:

```text
Obtained Marks = 450
Total Marks = 500
```

### COBOL Example

```cobol
IDENTIFICATION DIVISION.
PROGRAM-ID. PERCENTAGE.

DATA DIVISION.
WORKING-STORAGE SECTION.

01 MARKS PIC 9(3) VALUE 450.
01 TOTAL-MARKS PIC 9(3) VALUE 500.
01 PERCENTAGE PIC 999V99.

PROCEDURE DIVISION.

    COMPUTE PERCENTAGE =
        (MARKS / TOTAL-MARKS) * 100

    DISPLAY "PERCENTAGE: " PERCENTAGE

    STOP RUN.
```

### Understanding V

In:

```cobol
01 PERCENTAGE PIC 999V99.
```

`V` represents an implied decimal point.

It reserves two decimal positions but does not display an actual decimal point.

To display a decimal point, we can use a numeric-edited field:

```cobol
01 DISPLAY-PERCENTAGE PIC ZZ9.99.
```

Then move the calculated percentage into that field before displaying it.

### Python equivalent

```python
percentage = (450 / 500) * 100
print(percentage)
```

Output:

```text
90.0
```

---

# 9️⃣ Combining Arithmetic with Loops

We can combine the arithmetic operations we learned today with the loops from Day 05 and Day 06.

For example, we can print a multiplication table using `PERFORM`.

### Example: Multiplication Table of 5

```cobol
IDENTIFICATION DIVISION.
PROGRAM-ID. TABLE5.

DATA DIVISION.
WORKING-STORAGE SECTION.

01 NUM PIC 99 VALUE 5.
01 I PIC 99 VALUE 1.
01 RESULT PIC 99.

PROCEDURE DIVISION.

    PERFORM 10 TIMES

        MULTIPLY NUM BY I GIVING RESULT

        DISPLAY NUM " X " I " = " RESULT

        ADD 1 TO I

    END-PERFORM.

    STOP RUN.
```

Output:

```text
05 X 01 = 05
05 X 02 = 10
05 X 03 = 15
05 X 04 = 20
05 X 05 = 25
05 X 06 = 30
05 X 07 = 35
05 X 08 = 40
05 X 09 = 45
05 X 10 = 50
```

### How it works

1. `PERFORM 10 TIMES` repeats the block ten times.
2. `MULTIPLY NUM BY I GIVING RESULT` calculates the multiplication.
3. `DISPLAY` prints the result.
4. `ADD 1 TO I` increases the counter by one.
5. `END-PERFORM` closes the loop.

---

# 🔟 Using PERFORM VARYING with Arithmetic

We can also use `PERFORM VARYING`, which we learned on Day 06.

### Example

```cobol
PERFORM VARYING I FROM 1 BY 1 UNTIL I > 10

    MULTIPLY NUM BY I GIVING RESULT

    DISPLAY NUM " X " I " = " RESULT

END-PERFORM.
```

Notice that we don't need:

```cobol
ADD 1 TO I
```

because `PERFORM VARYING` automatically changes the counter according to the `BY` value.

---

# 1️⃣1️⃣ ACCEPT — Taking Input from the User

Until now, we have mostly used hardcoded values in our programs.

For example:

```cobol
01 NUM PIC 99 VALUE 7.
```

Here, the value of `NUM` is already defined as 7.

But what if we want the user to enter a value while the program is running?

COBOL provides the `ACCEPT` statement.

### Syntax

```cobol
ACCEPT VARIABLE-NAME
```

It reads input from the user and stores it in the specified data item.

### Example

```cobol
IDENTIFICATION DIVISION.
PROGRAM-ID. INPUT01.

DATA DIVISION.
WORKING-STORAGE SECTION.

01 NUM PIC 99.

PROCEDURE DIVISION.

    DISPLAY "ENTER A NUMBER: "

    ACCEPT NUM

    DISPLAY "YOU ENTERED: " NUM

    STOP RUN.
```

If the user enters:

```text
12
```

Output:

```text
ENTER A NUMBER:
12
YOU ENTERED: 12
```

### Python equivalent

```python
num = input("ENTER A NUMBER: ")
print("YOU ENTERED:", num)
```

**Important:** The receiving variable must be declared with an appropriate `PIC` clause to hold the input.

---

# 1️⃣2️⃣ ACCEPT with Interactive Terminal

When using VS Code, the Code Runner Output panel may not allow interactive input.

The `ACCEPT` statement needs an interactive input source.

Therefore, run the compiled program in the VS Code Integrated Terminal.

Example:

```powershell
cobc -x input01.cob -o input01.exe
```

Then:

```powershell
.\input01.exe
```

### Remember

- Code Runner Output panel → May not support interactive input.
- Integrated Terminal → Supports interactive input.

---

# 1️⃣3️⃣ PIC Size Matters

Today, we also encountered an important issue with numeric variable sizes.

For example:

```cobol
01 I PIC 9.
```

`PIC 9` can hold only one numeric digit.

It cannot represent the value 10.

If a loop counter needs to reach 10, use:

```cobol
01 I PIC 99 VALUE 1.
```

### Quick Reference

| PIC declaration | Numeric positions |
|---|---:|
| `PIC 9` | 1 |
| `PIC 99` | 2 |
| `PIC 9(3)` | 3 |
| `PIC 9(5)` | 5 |

Always make sure the receiving variable has enough positions to store the largest expected value.

For example, the multiplication table of 12 reaches 120, so a two-digit result field is not sufficient.

---

# 1️⃣4️⃣ Python vs COBOL — Arithmetic Comparison

| Python | COBOL |
|---|---|
| `a + b` | `ADD A TO B` |
| `a - b` | `SUBTRACT A FROM B` |
| `a * b` | `MULTIPLY A BY B` |
| `a / b` | `DIVIDE` |
| `a % b` | `FUNCTION MOD(A, B)` |
| `result = expression` | `COMPUTE RESULT = expression` |
| `input()` | `ACCEPT` |
| `print()` | `DISPLAY` |
| `i += 1` | `ADD 1 TO I` |

The mathematical concepts are similar, but COBOL uses its own statements and syntax.

---

# 🧪 1️⃣5️⃣ Day 07 Practice

### Task 1 — Arithmetic Operations

Create a program that uses:

- `ADD`
- `SUBTRACT`
- `MULTIPLY`
- `DIVIDE`

Display the result of each operation.

**Completed:** Practised all four arithmetic operations.

### Task 2 — Multiplication Table

Write a program that prints the multiplication table of 7 from 1 to 10.

Use:

- `PERFORM 10 TIMES`
- `MULTIPLY`
- `DISPLAY`
- `ADD 1 TO I`

**Completed:** Successfully wrote and executed the program.

### Task 3 — User Input Challenge

Modify the multiplication-table program so that the user can enter the number whose table should be printed.

For example, if the user enters 12:

```text
12 X 1 = 12
12 X 2 = 24
12 X 3 = 36
...
12 X 10 = 120
```

Hint:

```cobol
ACCEPT NUM
```

**Status:** `ACCEPT` introduced. Full input-based multiplication-table challenge still pending.

---

# 🎯 DAY 07 SUMMARY

Today's important concepts:

```text
ADD
  ↓
Addition

SUBTRACT
  ↓
Subtraction

MULTIPLY
  ↓
Multiplication

DIVIDE
  ↓
Division

COMPUTE
  ↓
Mathematical expressions

FUNCTION MOD
  ↓
Remainder calculation

ACCEPT
  ↓
Take input from the user

PERFORM
  ↓
Repeat calculations using loops
```

### Most Important Syntax to Remember

```cobol
ADD A TO B

SUBTRACT A FROM B

MULTIPLY A BY B GIVING RESULT

DIVIDE A BY B GIVING RESULT

COMPUTE RESULT = (A + B) * C

COMPUTE RESULT = FUNCTION MOD(A, B)

ACCEPT VARIABLE-NAME
```

### What I Learned Today

- Arithmetic operations in COBOL.
- How to use `COMPUTE` for mathematical expressions.
- How to calculate remainders using `FUNCTION MOD`.
- How to calculate percentages.
- How to combine multiplication with loops.
- How to take user input using `ACCEPT`.
- Why numeric variable size matters when working with loops and calculations.

**🔥 Day 07 = Arithmetic Operations + COMPUTE + MOD + ACCEPT + Loops.**
# Day 08 — Paragraphs and Modular Programming in COBOL

## 1. What is a Paragraph?

A paragraph is a named block of instructions inside the `PROCEDURE DIVISION` of a COBOL program.

Paragraphs help organize a program into smaller parts, making the code easier to read and maintain.

Example:

```cobol
       PROCEDURE DIVISION.
           DISPLAY "HELLO"
           PERFORM GREETING
           STOP RUN.

       GREETING.
           DISPLAY "WELCOME TO COBOL".
```

- `GREETING.` defines a paragraph.
- `PERFORM GREETING` calls and executes that paragraph.
- After the paragraph finishes, execution returns to the statement after the `PERFORM`.

## 2. Calling a Paragraph Using PERFORM

`PERFORM paragraph-name` runs the instructions in the named paragraph.

Example:

```cobol
           PERFORM INPUT-NUMBER
           PERFORM CALCULATE
           PERFORM DISPLAY-RESULT
```

These statements call each paragraph in sequence. Once each paragraph finishes, execution continues with the next statement in the main flow.

## 3. Organizing a Program into Paragraphs

Instead of writing all instructions in one long block, we can separate tasks into paragraphs.

For example:

- `INPUT-NUMBER` — takes input from the user.
- `CALCULATE` — performs calculations.
- `DISPLAY-RESULT` — displays the output.

This makes the program easier to understand and organize.

## 4. Example: Calculate the Square and Cube of a Number

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TEST08.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NUM PIC 9999.
       01 SQUARE PIC 99999999.
       01 CUBE PIC 999999999.

       PROCEDURE DIVISION.
           DISPLAY "PROGRAM STARTED"
           PERFORM INPUT-NUMBER
           PERFORM CALCULATE
           PERFORM DISPLAY-RESULT
           STOP RUN.

       INPUT-NUMBER.
           DISPLAY "ENTER A NUMBER: "
           ACCEPT NUM
           DISPLAY "YOU ENTERED: " NUM.

       CALCULATE.
           MULTIPLY NUM BY NUM GIVING SQUARE
           MULTIPLY SQUARE BY NUM GIVING CUBE.

       DISPLAY-RESULT.
           DISPLAY "SQUARE: " SQUARE
           DISPLAY "CUBE: " CUBE
           DISPLAY "PROGRAM FINISHED".
```

### Sample Output (input: 5)

```text
PROGRAM STARTED
ENTER A NUMBER:
5
YOU ENTERED: 0005
SQUARE: 00000025
CUBE: 000000125
PROGRAM FINISHED
```

## 5. Understanding the Program

### INPUT-NUMBER

```cobol
       INPUT-NUMBER.
           DISPLAY "ENTER A NUMBER: "
           ACCEPT NUM
           DISPLAY "YOU ENTERED: " NUM.
```

This paragraph asks the user for a number, stores the input in `NUM`, and displays it.

### CALCULATE

```cobol
       CALCULATE.
           MULTIPLY NUM BY NUM GIVING SQUARE
           MULTIPLY SQUARE BY NUM GIVING CUBE.
```

- The first multiplication calculates the square: `NUM × NUM`.
- The second multiplication calculates the cube: `SQUARE × NUM`.
- Separate variables are used so the original value of `NUM` is not overwritten.

### DISPLAY-RESULT

```cobol
       DISPLAY-RESULT.
           DISPLAY "SQUARE: " SQUARE
           DISPLAY "CUBE: " CUBE
           DISPLAY "PROGRAM FINISHED".
```

This paragraph displays the results and a finishing message.

## 6. Important Things Learned

| Concept | Meaning |
|---|---|
| Paragraph | A named block of instructions inside `PROCEDURE DIVISION` |
| `paragraph-name.` | Defines a paragraph; the name is followed by a period |
| `PERFORM paragraph-name` | Executes a named paragraph |
| Multiple `PERFORM` calls | Allows different tasks to be executed in sequence |
| Separate paragraphs | Organize a program into smaller, understandable parts |
| Separate result variables | Preserve the original input when storing calculations |

## 7. Common Mistakes to Avoid

- **Missing variable declarations:** Every variable used in the program must be declared in `WORKING-STORAGE SECTION` (or another appropriate data section).
- **Typographical errors in variable names:** For example, writing `CUB` instead of `CUBE` can cause an error if `CUB` is not declared.
- **Overwriting the original input:** Storing a calculation back into the input variable can change the original number. Use separate variables when you need to retain the original input.
- **Paragraph names and periods:** Define paragraph names with a period, such as `CALCULATE.`; call them without a period, such as `PERFORM CALCULATE`.

## 8. Compiling and Running in the VS Code Integrated Terminal

Navigate to the program folder:

```powershell
cd "C:\Users\ASUS\Desktop\COBAL\DAY08"
```

Compile:

```powershell
cobc -x TEST08.cob -o TEST08.exe
```

Run:

```powershell
.\TEST08.exe
```

Programs that use `ACCEPT` for keyboard input should be run in an interactive terminal.

---

## Day 08 Practice

Write a program with three paragraphs:

1. `INPUT-NUMBER` — accept a number from the user.
2. `CALCULATE` — calculate its square and cube.
3. `DISPLAY-RESULT` — display both results.

Call each paragraph from the main `PROCEDURE DIVISION` using `PERFORM`.
# Day 09 — Alphanumeric Data and STRING in COBOL

## 1. What is `PIC X`?

Until now, we mostly used `PIC 9` for numeric data.

COBOL also provides `PIC X`, which is used to store alphanumeric data such as letters, text, numbers treated as text, and symbols.

| Declaration | Purpose | Example |
|---|---|---|
| `PIC 9` | Numeric digit | `7` |
| `PIC 999` | 3 numeric digits | `125` |
| `PIC X` | 1 character | `A` |
| `PIC X(10)` | Up to 10 characters | `COBOL` |

Example:

```cobol
       01 NAME PIC X(20).
```

This creates a variable capable of storing 20 character positions.

- `X` represents alphanumeric data.
- `(20)` specifies the number of character positions allocated.

---

## 2. Understanding `PIC X(n)`

When we declare:

```cobol
       01 FIRST-NAME PIC X(20).
```

We allocate 20 character positions to `FIRST-NAME`.

If we enter `PARVINDER`, the remaining positions are padded with spaces.

This is because COBOL uses fixed-length fields for such declarations.

---

## 3. What is `STRING`?

`STRING` is a COBOL statement used to combine multiple pieces of data into a single destination field.

For example, we can combine a first name and last name into one variable.

```cobol
       STRING FIRST-NAME DELIMITED BY SIZE
              LAST-NAME DELIMITED BY SIZE
              INTO FULL-NAME
       END-STRING
```

This combines the contents of `FIRST-NAME` and `LAST-NAME` and stores the result in `FULL-NAME`.

---

## 4. Understanding the STRING Statement

| Part | Meaning |
|---|---|
| `STRING` | Begins the string-combination operation |
| `FIRST-NAME` | First piece of data |
| `DELIMITED BY SIZE` | Uses the entire declared field size |
| `LAST-NAME` | Second piece of data |
| `INTO FULL-NAME` | Stores the combined data in the destination field |
| `END-STRING` | Ends the STRING operation |

### What does `DELIMITED BY SIZE` mean?

`DELIMITED BY SIZE` tells COBOL to use the entire declared size of the field.

For example, if `FIRST-NAME` is declared as `PIC X(20)`, all 20 character positions are used, including trailing spaces.

Therefore, combining two fields with `DELIMITED BY SIZE` may result in extra spaces between the names.

---

## 5. Example Program — Combining First and Last Name

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TEST09.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 FIRST-NAME PIC X(20).
       01 LAST-NAME PIC X(20).
       01 FULL-NAME PIC X(40).

       PROCEDURE DIVISION.

           DISPLAY "PROGRAM STARTED"
           PERFORM INPUT-NAME
           PERFORM COMBINE-NAME
           PERFORM DISPLAY-NAME
           DISPLAY "PROGRAM FINISHED"
           STOP RUN.

       INPUT-NAME.
           DISPLAY "ENTER FIRST NAME: "
           ACCEPT FIRST-NAME
           DISPLAY "ENTER LAST NAME: "
           ACCEPT LAST-NAME.

       COMBINE-NAME.
           STRING FIRST-NAME DELIMITED BY SIZE
                  LAST-NAME DELIMITED BY SIZE
                  INTO FULL-NAME
           END-STRING.

       DISPLAY-NAME.
           DISPLAY "FULL NAME: " FULL-NAME.
```

---

## 6. Understanding the Program

### INPUT-NAME

```cobol
       INPUT-NAME.
           DISPLAY "ENTER FIRST NAME: "
           ACCEPT FIRST-NAME
           DISPLAY "ENTER LAST NAME: "
           ACCEPT LAST-NAME.
```

This paragraph:

- Asks the user for the first name.
- Stores the input in `FIRST-NAME`.
- Asks the user for the last name.
- Stores the input in `LAST-NAME`.

### COMBINE-NAME

```cobol
       COMBINE-NAME.
           STRING FIRST-NAME DELIMITED BY SIZE
                  LAST-NAME DELIMITED BY SIZE
                  INTO FULL-NAME
           END-STRING.
```

This paragraph combines the first name and last name into `FULL-NAME`.

### DISPLAY-NAME

```cobol
       DISPLAY-NAME.
           DISPLAY "FULL NAME: " FULL-NAME.
```

This paragraph displays the combined name.

---

## 7. Important Things Learned

| Concept | Meaning |
|---|---|
| `PIC X` | Stores alphanumeric data |
| `PIC X(n)` | Allocates n character positions |
| `STRING` | Combines multiple data fields |
| `DELIMITED BY SIZE` | Uses the entire declared field size |
| `INTO` | Specifies the destination field |
| `END-STRING` | Terminates the STRING operation |
| `PERFORM paragraph-name` | Executes a paragraph |

---

## 8. Common Mistakes to Avoid

- **Incorrect field sizes:** Ensure the destination variable is large enough to hold the combined data.
- **Extra spaces:** `DELIMITED BY SIZE` uses the entire declared size, including trailing spaces.
- **Missing `END-STRING`:** The STRING operation must be terminated.
- **Variable name spelling:** Ensure variable names are consistently spelled.
- **Incorrect paragraph calls:** Define paragraphs correctly and call them using `PERFORM`.

---

## 9. Day 09 Practice

Build a Student Full Name Program.

Create three paragraphs:

1. `INPUT-NAME` — accept first name and last name.
2. `COMBINE-NAME` — use `STRING` to combine both names.
3. `DISPLAY-NAME` — display the full name.

### Requirements

- Use `PIC X` for name variables.
- Use `STRING`.
- Use `DELIMITED BY SIZE`.
- Use `INTO`.
- Use `END-STRING`.
- Call all three paragraphs using `PERFORM`.

# Day 10 – UNSTRING Statement in COBOL

## 1. Introduction to UNSTRING

The `UNSTRING` statement is used to split a single character field into multiple smaller fields based on a specified delimiter.

For example:

```text
FULL-NAME = "PARVINDER BAGGA"
```

Using `UNSTRING`, we can separate it into:

```text
FIRST-NAME = "PARVINDER"
LAST-NAME  = "BAGGA"
```

**Remember:**
- `STRING` combines multiple fields into one.
- `UNSTRING` separates one field into multiple fields.

## 2. Syntax of UNSTRING

```cobol
       UNSTRING SOURCE-VARIABLE
           DELIMITED BY SPACE
           INTO VARIABLE-1
                VARIABLE-2
       END-UNSTRING.
```

### Explanation

| Keyword | Purpose |
|---|---|
| `UNSTRING` | Starts the splitting operation |
| `SOURCE-VARIABLE` | Contains the original text |
| `DELIMITED BY SPACE` | Splits text wherever a space occurs |
| `INTO` | Specifies the destination variables |
| `END-UNSTRING` | Ends the UNSTRING statement |

**Important:** Do not put a period before `END-UNSTRING`. Put it after the statement is complete.

## 3. PIC X – Alphanumeric Variables

`PIC X` is used to store character data, including letters, numbers and special characters.

Examples:

```cobol
       01 FULL-NAME PIC X(40).
       01 FIRST-NAME PIC X(20).
       01 LAST-NAME PIC X(20).
```

- `FULL-NAME` can store up to 40 characters.
- `FIRST-NAME` can store up to 20 characters.
- `LAST-NAME` can store up to 20 characters.

## 4. Complete Program – Username Splitter

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. DAY10.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 FULL-NAME PIC X(40).
       01 FIRST-NAME PIC X(20).
       01 LAST-NAME PIC X(20).

       PROCEDURE DIVISION.

           DISPLAY "PROGRAM STARTED"
           PERFORM INPUT-NAME
           PERFORM SPLIT-NAME
           PERFORM DISPLAY-NAME
           DISPLAY "PROGRAM ENDED"

           STOP RUN.

       INPUT-NAME.
           DISPLAY "ENTER FULL NAME (FIRST LAST): "
           ACCEPT FULL-NAME.

       SPLIT-NAME.
           UNSTRING FULL-NAME
               DELIMITED BY SPACE
               INTO FIRST-NAME LAST-NAME
           END-UNSTRING.

       DISPLAY-NAME.
           DISPLAY "FIRST NAME: " FIRST-NAME
           DISPLAY "LAST NAME: " LAST-NAME.
```

## 5. Sample Input and Output

**Input:**

```text
ENTER FULL NAME (FIRST LAST):
PARVINDER BAGGA
```

**Output:**

```text
PROGRAM STARTED
FIRST NAME: PARVINDER
LAST NAME: BAGGA
PROGRAM ENDED
```

## 6. Paragraphs and PERFORM

The program uses three paragraphs:

| Paragraph | Responsibility |
|---|---|
| `INPUT-NAME` | Accepts the complete name |
| `SPLIT-NAME` | Separates the first and last names |
| `DISPLAY-NAME` | Displays both names |

The `PERFORM` statement executes the specified paragraph.

This makes the program modular and easier to understand.

## 7. Important Points to Remember

1. `UNSTRING` separates a character field into multiple fields.
2. `DELIMITED BY SPACE` uses a space as the separator.
3. `INTO` specifies where the separated values should be stored.
4. `END-UNSTRING` closes the UNSTRING statement.
5. `PIC X(n)` defines an alphanumeric field with a fixed length of `n` characters.
6. Paragraphs help divide a program into smaller logical sections.

## 8. Day 10 Learning Summary

Concepts covered:

- `UNSTRING`
- `DELIMITED BY SPACE`
- `INTO`
- `END-UNSTRING`
- `PIC X`
- `ACCEPT`
- `DISPLAY`
- Paragraphs
- `PERFORM`

**Day 10 Status: COMPLETED**

**Next:** Day 11 – Practical STRING and UNSTRING practice.
# Day 11 – Practical STRING and UNSTRING Operations

## 1. Introduction

Today we practised combining and splitting text fields using two important COBOL statements:

- `STRING` – combines multiple fields into one field.
- `UNSTRING` – separates one field into multiple fields.

These statements are useful when working with names, usernames, student information and other text data.

## 2. STRING Statement

The `STRING` statement combines multiple character fields into a single destination field.

### Syntax

```cobol
       STRING VARIABLE-1 DELIMITED BY SIZE
              VARIABLE-2 DELIMITED BY SIZE
              INTO DESTINATION-VARIABLE
       END-STRING.
```

### Example

```cobol
       01 FIRST-NAME PIC X(10).
       01 LAST-NAME PIC X(10).
       01 FULL-NAME PIC X(25).
```

```cobol
       STRING FIRST-NAME DELIMITED BY SPACE
              " " DELIMITED BY SIZE
              LAST-NAME DELIMITED BY SPACE
              INTO FULL-NAME
       END-STRING.
```

If the input is:

```text
FIRST-NAME = PARVINDER
LAST-NAME  = BAGGA
```

The result is:

```text
FULL-NAME = PARVINDER BAGGA
```

## 3. DELIMITED BY SPACE

`DELIMITED BY SPACE` tells COBOL to stop reading a source field when it encounters a space.

It is useful when combining fixed-length character fields because it avoids copying unnecessary trailing spaces.

Example:

```cobol
       STRING FIRST-NAME DELIMITED BY SPACE
              LAST-NAME DELIMITED BY SPACE
              INTO FULL-NAME
       END-STRING.
```

If `FIRST-NAME` contains `JOHN` in a field of `PIC X(10)`, only `JOHN` is included before moving to the next source field.

## 4. DELIMITED BY SIZE

`DELIMITED BY SIZE` tells COBOL to use the entire declared length of the source field.

Example:

```cobol
       STRING FIRST-NAME DELIMITED BY SIZE
              LAST-NAME DELIMITED BY SIZE
              INTO FULL-NAME
       END-STRING.
```

If `FIRST-NAME` is `PIC X(10)` and contains `JOHN`, all 10 character positions are included, including trailing spaces.

### Difference

| DELIMITED BY SPACE | DELIMITED BY SIZE |
|---|---|
| Stops at the first space | Uses the entire field |
| Useful for combining words without trailing spaces | Useful when the complete fixed-length field is required |

## 5. UNSTRING Statement

The `UNSTRING` statement separates a single character field into multiple destination fields.

### Syntax

```cobol
       UNSTRING SOURCE-VARIABLE
           DELIMITED BY SPACE
           INTO VARIABLE-1
                VARIABLE-2
       END-UNSTRING.
```

### Example

```cobol
       UNSTRING FULL-NAME
           DELIMITED BY SPACE
           INTO FIRST-NAME
                LAST-NAME
       END-UNSTRING.
```

If `FULL-NAME` contains:

```text
PARVINDER BAGGA
```

The result is:

```text
FIRST-NAME = PARVINDER
LAST-NAME  = BAGGA
```

## 6. Complete Program – Student Information Formatter

This program accepts a student's first name, last name and college name. It combines the names using `STRING`, separates them again using `UNSTRING`, and displays the information.

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. DAY11.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 FIRST-NAME PIC X(10).
       01 LAST-NAME PIC X(10).
       01 FULL-NAME PIC X(25).
       01 COLLEGE-NAME PIC X(30).
       01 NEW-FIRST PIC X(10).
       01 NEW-LAST PIC X(10).

       PROCEDURE DIVISION.

           DISPLAY "PROGRAM STARTED"

           PERFORM INPUT-DATA
           PERFORM COMBINE-NAME
           PERFORM SPLIT-NAME
           PERFORM DISPLAY-DATA

           STOP RUN.

       INPUT-DATA.
           DISPLAY "ENTER FIRST NAME: "
           ACCEPT FIRST-NAME
           DISPLAY "ENTER LAST NAME: "
           ACCEPT LAST-NAME
           DISPLAY "ENTER COLLEGE NAME: "
           ACCEPT COLLEGE-NAME.

       COMBINE-NAME.
           STRING FIRST-NAME DELIMITED BY SPACE
                  " " DELIMITED BY SIZE
                  LAST-NAME DELIMITED BY SPACE
                  INTO FULL-NAME
           END-STRING.

       SPLIT-NAME.
           UNSTRING FULL-NAME
               DELIMITED BY SPACE
               INTO NEW-FIRST NEW-LAST
           END-UNSTRING.

       DISPLAY-DATA.
           DISPLAY "FULL NAME: " FULL-NAME
           DISPLAY "FIRST NAME: " NEW-FIRST
           DISPLAY "LAST NAME: " NEW-LAST
           DISPLAY "COLLEGE NAME: " COLLEGE-NAME.
```

## 7. Sample Input and Output

**Input:**

```text
ENTER FIRST NAME: PARVINDER
ENTER LAST NAME: BAGGA
ENTER COLLEGE NAME: GTBIT
```

**Output:**

```text
PROGRAM STARTED
FULL NAME: PARVINDER BAGGA
FIRST NAME: PARVINDER
LAST NAME: BAGGA
COLLEGE NAME: GTBIT
```

## 8. Paragraphs and PERFORM

The program uses four paragraphs:

| Paragraph | Purpose |
|---|---|
| `INPUT-DATA` | Accepts student information |
| `COMBINE-NAME` | Combines first and last names |
| `SPLIT-NAME` | Separates the combined name |
| `DISPLAY-DATA` | Displays the final information |

`PERFORM` executes each paragraph in the required order.

## 9. Important Points to Remember

1. `STRING` combines multiple text fields.
2. `UNSTRING` separates a text field into multiple fields.
3. `DELIMITED BY SPACE` stops at a space.
4. `DELIMITED BY SIZE` uses the complete declared field length.
5. `INTO` specifies the destination variable.
6. `END-STRING` closes the STRING statement.
7. `END-UNSTRING` closes the UNSTRING statement.
8. `PIC X(n)` declares an alphanumeric field of fixed length.
9. Paragraphs and `PERFORM` help organise programs into smaller sections.

## 10. Day 11 Learning Summary

Concepts practised:

- `STRING`
- `UNSTRING`
- `DELIMITED BY SPACE`
- `DELIMITED BY SIZE`
- `INTO`
- `END-STRING`
- `END-UNSTRING`
- `PIC X`
- `ACCEPT`
- `DISPLAY`
- Paragraphs
- `PERFORM`

**Day 11 Status: COMPLETED**

**Next: Day 12 – INITIALIZE and Data Handling**
# Day 12 – INITIALIZE Statement and Data Handling

## 1. Introduction to INITIALIZE

The `INITIALIZE` statement in COBOL is used to reset variables to their default initial values.

It is particularly useful when processing multiple records and preparing variables for fresh data.

### Syntax

```cobol
       INITIALIZE VARIABLE-NAME.
```

Multiple variables can also be initialized together:

```cobol
       INITIALIZE STUDENT-NAME
                  COLLEGE-NAME
                  MARKS.
```

## 2. Default Values of INITIALIZE

The default value depends on the variable's data type.

| Variable type | Example | Initial value |
|---|---|---|
| Alphanumeric | `PIC X(20)` | Spaces |
| Numeric | `PIC 999` | Zeroes |

Example:

```cobol
       01 STUDENT-NAME PIC X(20).
       01 MARKS PIC 999.

       INITIALIZE STUDENT-NAME MARKS.
```

After initialization:

- `STUDENT-NAME` contains spaces.
- `MARKS` contains `000`.

## 3. Why Do We Need INITIALIZE?

Imagine a student registration program that processes multiple students.

After processing the first student, the variables still contain the first student's information.

Before entering another student's details, we can reset the variables using `INITIALIZE`.

This helps prevent old data from remaining in fields that are not completely overwritten by new input.

**Example:**

First student:

```text
NAME: PARVINDER
COLLEGE: GTBIT
MARKS: 085
```

After initialization:

```text
NAME: [                    ]
COLLEGE: [                              ]
MARKS: 000
```

Second student:

```text
NAME: RAHUL SHARMA
COLLEGE: ABC COLLEGE
MARKS: 092
```

## 4. INITIALIZE vs MOVE

Both statements can assign values to variables, but their purposes are different.

| INITIALIZE | MOVE |
|---|---|
| Resets variables to default values | Assigns a specified value |
| Numeric fields become zero | You specify the numeric value |
| Alphanumeric fields become spaces | You specify the character value |
| Can reset multiple variables together | Can assign values to multiple destinations |

Examples:

```cobol
       INITIALIZE STUDENT-NAME MARKS.
```

Equivalent for these simple fields:

```cobol
       MOVE SPACES TO STUDENT-NAME
       MOVE ZERO TO MARKS.
```

## 5. Complete Program – Student Record Reset

This program accepts student information, displays it, resets the variables and accepts another student's information.

```cobol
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

           PERFORM INPUT-DATA
           PERFORM DISPLAY-DATA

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
           DISPLAY "STUDENT NAME: [" STD-NAME "]"
           DISPLAY "CLG NAME: [" CLG-NAME "]"
           DISPLAY "MARKS: " MARKS.
```

## 6. Understanding the Program Flow

The program follows this sequence:

1. Accept the first student's information.
2. Display the first student's information.
3. Initialize all variables.
4. Display the reset values.
5. Accept the second student's information.
6. Display the second student's information.
7. Stop the program.

The same variables and paragraphs are reused for both students.

## 7. Sample Input and Output

**First student input:**

```text
ENTER STUDENT NAME:
PARVINDER

ENTER CLG NAME:
GTBIT

ENTER MARKS:
85
```

**After displaying and resetting:**

```text
STUDENT NAME: PARVINDER
CLG NAME: GTBIT
MARKS: 085

STUDENT NAME: [                    ]
CLG NAME: [                              ]
MARKS: 000
```

**Second student input:**

```text
ENTER STUDENT NAME:
RAHUL SHARMA

ENTER CLG NAME:
ABC COLLEGE

ENTER MARKS:
92
```

**Second student output:**

```text
STUDENT NAME: RAHUL SHARMA
CLG NAME: ABC COLLEGE
MARKS: 092
```

## 8. Important Points to Remember

1. `INITIALIZE` resets variables to their default initial values.
2. `PIC X` fields are initialized with spaces.
3. Numeric `PIC 9` fields are initialized with zeroes.
4. `INITIALIZE` does not delete information from a file or database.
5. It resets the specified variables in the program's working memory.
6. The same variables can be reused after initialization.
7. Paragraphs and `PERFORM` help organise repeated operations.

## 9. Day 12 Learning Summary

Concepts covered:

- `INITIALIZE`
- `PIC X`
- `PIC 9`
- `MOVE SPACES`
- `MOVE ZERO`
- `ACCEPT`
- `DISPLAY`
- Paragraphs
- `PERFORM`
- Reusing variables
- Basic student record processing

**Day 12 Status: COMPLETED**

**Next: Day 13 – 88-Level Condition Names**
## Day 13 – 88-Level Condition Names

### 1. What is an 88-Level Condition Name?

An 88-level condition name is used to give a meaningful name to a particular value or range of values associated with an existing variable.

It makes conditions easier to read, understand, and reuse.

**Example:**

```cobol
       01 STUDENT-STATUS PIC X.
          88 PASSED VALUE "P".
          88 FAILED VALUE "F".
```

- `STUDENT-STATUS` is the actual variable.
- `PASSED` is a condition name that becomes TRUE when the variable contains `"P"`.
- `FAILED` becomes TRUE when the variable contains `"F"`.

### 2. Using 88-Level Conditions with IF

Instead of repeatedly writing comparisons, we can directly use the condition name.

**Without 88-level:**

```cobol
       IF STUDENT-STATUS = "P"
           DISPLAY "STUDENT PASSED"
       END-IF
```

**With 88-level:**

```cobol
       IF PASSED
           DISPLAY "STUDENT PASSED"
       END-IF
```

### 3. Multiple Condition Names

We can define multiple 88-level condition names for one variable.

```cobol
       01 STUDENT-STATUS PIC X.
          88 PASSED VALUE "P".
          88 FAILED VALUE "F".
          88 PENDING VALUE "N".
```

Each condition name represents a different possible value of the parent variable.

### 4. Using THRU for a Range of Values

`THRU` is used to define a range of values for a condition name.

**Example:**

```cobol
       01 MARKS PIC 999.
          88 EXCELLENT VALUE 90 THRU 100.
          88 GOOD VALUE 75 THRU 89.
          88 AVERAGE VALUE 50 THRU 74.
          88 NEED-IMPROVEMENT VALUE 0 THRU 49.
```

Now we can check a student's grade using:

```cobol
       IF EXCELLENT
           DISPLAY "EXCELLENT"
       ELSE
           IF GOOD
               DISPLAY "GOOD"
           END-IF
       END-IF
```

### 5. Why Do We Need 88-Level Conditions?

- Makes programs more readable.
- Avoids repeatedly writing the same comparisons.
- Gives meaningful names to conditions.
- Makes code easier to maintain.
- Allows the same condition to be reused in different parts of a program.

**Important:** IF and ELSE control program decisions, whereas 88-level condition names give meaningful names to conditions.

### 6. Is an 88-Level Condition Name a Variable?

No. An 88-level condition name does not create separate storage.

It is associated with an existing data item and checks whether that item's value matches the condition.

### 7. COBOL Level Numbers

| Level | Purpose |
|---|---|
| 01 | Main data record or group |
| 02–49 | Data fields and group structures |
| 66 | RENAMES clause |
| 77 | Independent elementary data item |
| 78 | Constant |
| 88 | Condition name |

**Remember:** 88 is a special level number reserved for condition names. It cannot be replaced with an arbitrary level number.

### 8. Day 13 Practical Program – Student Grade Checker

The program accepts student marks and identifies the grade using 88-level condition names.

Concepts used:
- WORKING-STORAGE SECTION
- PIC 999
- 88-level condition names
- VALUE and THRU
- ACCEPT and DISPLAY
- IF, ELSE and END-IF
- Nested IF statements

### Key Takeaways

1. 88-level condition names make conditions readable.
2. They do not create independent variables.
3. They are associated with an existing data item.
4. THRU defines a range of values.
5. The same condition name can be reused wherever needed in the program.
## Day 14 – Numeric Editing and Edited PIC Fields

### 1. What is Numeric Editing?

Numeric editing is used to format numeric values for presentation.

In COBOL, we distinguish between:
- **Numeric fields:** Store actual numeric values.
- **Edited PIC fields:** Format numeric values for display.

Example:

```cobol
       01 STUDENT-MARKS PIC 999V99.
       01 DISPLAY-MARKS PIC ZZ9.99.
```

### 2. Difference Between V and .

| Symbol | Meaning |
|---|---|
| `V` | Implied decimal point; not displayed |
| `.` | Actual decimal point displayed in an edited field |

Example:

```cobol
       01 PRICE PIC 999V99.
       01 DISPLAY-PRICE PIC ZZ9.99.
```

`PRICE` stores the numeric value, while `DISPLAY-PRICE` formats it with a visible decimal point.

### 3. Numeric Editing Symbols

| Symbol | Purpose |
|---|---|
| `9` | Displays a digit, including zero |
| `Z` | Suppresses leading zeroes by replacing them with spaces |
| `.` | Displays a decimal point |
| `,` | Displays a comma separator |

Example:

```cobol
       01 FIELD-1 PIC 999.
       01 FIELD-2 PIC ZZ9.
```

For the value 45:

- `999` displays `045`.
- `ZZ9` displays ` 45`.

### 4. MOVE Numeric Value into an Edited Field

To format a numeric value, MOVE it into an edited PIC field.

```cobol
       MOVE STUDENT-MARKS TO DISPLAY-MARKS
       DISPLAY DISPLAY-MARKS
```

The MOVE statement transfers the value and applies the edited field's formatting.

### 5. Storage Precision vs Display Precision

Storage precision determines how many decimal places a numeric field can hold.

Display precision determines how many decimal places an edited field can show.

Example:

```cobol
       01 BANK-BALANCE PIC 99999V999.
       01 DISPLAY-BALANCE PIC ZZ999.99.
```

If the input is `1234.567`, the display in the GnuCOBOL exercise was:

```text
1234.56
```

The edited field has only two decimal positions, so the third decimal digit is not displayed. In this example, it is truncated rather than rounded.

**Important:** Rounding and truncation are different operations.

### 6. Practical Program – Bank Balance Formatter

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TEST14.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 BANK-BALANCE PIC 99999V99.
       01 DISPLAY-BALANCE PIC ZZ999.99.
       PROCEDURE DIVISION.
           DISPLAY "ENTER BANK BALANCE: "
           ACCEPT BANK-BALANCE
           MOVE BANK-BALANCE TO DISPLAY-BALANCE
           DISPLAY "BANK BALANCE: " DISPLAY-BALANCE
           STOP RUN.
```

The program:
1. Accepts a bank balance.
2. Stores it in a numeric field.
3. Moves it into an edited PIC field.
4. Displays the formatted balance.

### 7. Key Takeaways

1. Numeric fields store values; edited fields format values for presentation.
2. `V` represents an implied decimal point.
3. `.` displays an actual decimal point.
4. `Z` suppresses unnecessary leading zeroes.
5. `9` displays digits, including zeroes.
6. `,` is used for comma formatting.
7. Storage precision and display precision are not necessarily the same.
8. Moving a value into a smaller edited field can lose precision; it does not automatically mean rounding.

**Day 14 completed – Numeric Editing and Edited PIC Fields.**
## Day 15 – Advanced Numeric Editing in COBOL

### 1. Currency Symbol ($)

COBOL supports the `$` currency editing symbol for displaying monetary values.

Example:

```cobol
       01 BANK-AMOUNT PIC 9(5)V99.
       01 DISPLAY-AMOUNT PIC $$,$$9.99.
```

The edited field formats the amount with a currency symbol and comma separator.

Example:

```text
1250.50  →  $1,250.50
```

### 2. Comma Insertion (,)

The comma symbol is used to separate groups of digits and improve readability.

Examples:

| Numeric value | Formatted output |
|---:|---:|
| 1500.00 | 1,500.00 |
| 25000.00 | 25,000.00 |
| 125000.00 | 125,000.00 |

Example PIC:

```cobol
       01 DISPLAY-AMOUNT PIC ZZ,ZZ9.99.
```

### 3. Sign Control (+ and -)

COBOL provides editing symbols to display positive and negative signs.

**Using +:**

```cobol
       01 DISPLAY-AMOUNT PIC +ZZ9.99.
```

- Positive values display a plus sign.
- Negative values display a minus sign.

**Using -:**

```cobol
       01 DISPLAY-AMOUNT PIC -ZZ9.99.
```

- Positive values display a space in the sign position.
- Negative values display a minus sign.

### 4. Signed Numeric Fields

To store both positive and negative numbers, use `S` in the numeric PIC definition.

Example:

```cobol
       01 TRANSACTION-AMOUNT PIC S9(5)V99.
```

- `S` represents a sign.
- `9(5)` allows five integer digits.
- `V99` represents two implied decimal places.

An unsigned field such as `PIC 9(5)V99` is intended for non-negative values.

### 5. Asterisk Protection (*)

The `*` editing symbol replaces leading zero positions with asterisks.

Example:

```cobol
       01 DISPLAY-AMOUNT PIC **999.99.
```

For a value of 45.50, the formatted result is:

```text
**45.50
```

This is also known as asterisk fill or check protection.

### 6. Currency Symbols Beyond $

Other currency symbols include:

| Currency | Symbol |
|---|---|
| Indian Rupee | ₹ |
| US Dollar | $ |
| Euro | € |
| British Pound | £ |
| Japanese Yen | ¥ |

The `$` is a COBOL currency editing symbol. Other symbols can be included as literal characters when the compiler, source encoding and runtime support them.

An alternative is to display the currency separately:

```cobol
       DISPLAY "BALANCE (INR): " DISPLAY-AMOUNT
```

### 7. Practical Program – Transaction Formatter

```cobol
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TEST15.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 TRANSACTION-AMOUNT PIC 9(5)V99.
       01 DISPLAY-AMOUNT PIC $$,$$9.99.
       PROCEDURE DIVISION.
           DISPLAY "ENTER AMOUNT: "
           ACCEPT TRANSACTION-AMOUNT
           MOVE TRANSACTION-AMOUNT TO DISPLAY-AMOUNT
           DISPLAY "AMOUNT: " DISPLAY-AMOUNT
           STOP RUN.
```

**Program working:**

1. Accepts a transaction amount.
2. Stores it in a numeric field.
3. Moves the value into an edited PIC field.
4. Displays the formatted amount with a currency symbol and comma.

### 8. Key Takeaways

1. `$` is used for currency editing.
2. `,` improves the readability of large numbers.
3. `+` and `-` control sign presentation.
4. `S` allows a numeric field to store signed values.
5. `*` replaces leading zero positions with asterisks.
6. Currency symbols other than `$` may require literal-character and encoding support.
7. Numeric storage and edited display fields serve different purposes.

**Day 15 completed – Advanced Numeric Editing in COBOL.**
# Day 16 – OCCURS Clause and Basic Tables in COBOL

## 1. What is OCCURS?

The `OCCURS` clause is used to create a table (similar to an array in Python) that stores multiple values under one data item.

Instead of declaring multiple variables separately, we can declare one variable that occurs multiple times.

**Without OCCURS:**
```cobol
01 MARKS-1 PIC 999.
01 MARKS-2 PIC 999.
01 MARKS-3 PIC 999.
```

**With OCCURS:**
```cobol
01 STUDENT-TABLE.
   05 STUDENT-MARKS PIC 999 OCCURS 5 TIMES.
```

This creates five occurrences of `STUDENT-MARKS`.

## 2. Accessing Table Elements Using Subscripts

A subscript specifies which occurrence of a table we want to access.

```cobol
STUDENT-MARKS(1)
STUDENT-MARKS(2)
STUDENT-MARKS(3)
STUDENT-MARKS(4)
STUDENT-MARKS(5)
```

**Important:** COBOL table subscripts start from 1, unlike Python lists, which start from 0.

| COBOL | Python |
|---|---|
| STUDENT-MARKS(1) | marks[0] |
| STUDENT-MARKS(2) | marks[1] |
| STUDENT-MARKS(3) | marks[2] |

## 3. Using OCCURS with PERFORM VARYING

We can use `PERFORM VARYING` to access every occurrence of a table automatically.

**Example: Accepting and displaying marks for five students**

```cobol
IDENTIFICATION DIVISION.
PROGRAM-ID. DAY16.

DATA DIVISION.
WORKING-STORAGE SECTION.

01 STUDENT-TABLE.
   05 STUDENT-MARKS PIC 999 OCCURS 5 TIMES.

01 I PIC 9.

PROCEDURE DIVISION.

    PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5
        DISPLAY "ENTER MARKS FOR STUDENT " I
        ACCEPT STUDENT-MARKS(I)
    END-PERFORM

    DISPLAY "----- STUDENT MARKS -----"

    PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5
        DISPLAY "STUDENT " I ": "
                STUDENT-MARKS(I)
    END-PERFORM

    STOP RUN.
```

### Explanation

- `I` is the subscript used to access table elements.
- `FROM 1` starts at the first occurrence.
- `BY 1` increments the subscript by one.
- `UNTIL I > 5` stops after all five occurrences have been processed.
- `ACCEPT STUDENT-MARKS(I)` stores input in the corresponding occurrence.
- `DISPLAY STUDENT-MARKS(I)` retrieves and displays the stored value.

## 4. OCCURS with Different Data Types

OCCURS can be used with numeric as well as alphanumeric data.

**Numeric table:**
```cobol
01 MARKS-TABLE.
   05 MARKS PIC 999 OCCURS 5 TIMES.
```

**Alphanumeric table:**
```cobol
01 BANK-TABLE.
   05 BANK-NAME PIC X(20) OCCURS 5 TIMES.
```

For example:
```cobol
ACCEPT BANK-NAME(1)
ACCEPT BANK-NAME(2)
DISPLAY BANK-NAME(2)
```

This stores and retrieves bank names from the table.

## 5. Important Points to Remember

1. `OCCURS` creates multiple occurrences of a data item.
2. A table is similar to an array in other programming languages.
3. COBOL subscripts start from 1, not 0.
4. Use parentheses to access a particular occurrence, e.g. `BANK-NAME(2)`.
5. `PERFORM VARYING` makes it easier to process all table elements.
6. The PIC clause determines the type and size of data stored in each occurrence.
7. A table can contain numeric or alphanumeric data.

## 6. Day 16 Summary

| Concept | Purpose |
|---|---|
| OCCURS | Creates multiple occurrences of a data item |
| Subscript | Accesses a particular occurrence |
| PERFORM VARYING | Processes table elements using a loop |
| PIC 999 OCCURS 5 TIMES | Creates five numeric entries |
| PIC X(20) OCCURS 5 TIMES | Creates five alphanumeric entries |

**Day 16 Learning Outcome:** Learned how to create basic COBOL tables using OCCURS, access individual elements using subscripts, and accept and display multiple values using PERFORM VARYING.
# Day 17 – Processing Tables, Accumulators and Banking Transactions

## 1. Revisiting OCCURS

The `OCCURS` clause creates multiple occurrences of a data item under one variable.

Example:

```cobol
01 BANK-TABLE.
   05 BANK-TRANSACTION PIC 9(6)V99 OCCURS 5 TIMES.
```

This creates five transaction entries.

Each entry can be accessed using a subscript:

```cobol
BANK-TRANSACTION(1)
BANK-TRANSACTION(2)
BANK-TRANSACTION(3)
BANK-TRANSACTION(4)
BANK-TRANSACTION(5)
```

COBOL table subscripts start from 1.

## 2. What is an Accumulator?

An accumulator is a variable that maintains a running result while a program executes.

For example, to calculate a total:

```cobol
01 TOTAL-AMOUNT PIC 9(7)V99.

MOVE ZERO TO TOTAL-AMOUNT

ADD TRANSACTION-AMOUNT(I) TO TOTAL-AMOUNT
```

To calculate a remaining bank balance, we can initialize the accumulator with the starting balance and subtract transactions.

## 3. Calculating Remaining Bank Balance

Suppose a customer has an initial bank balance of ₹1,00,000 and makes five withdrawals.

| Transaction | Withdrawal | Remaining Balance |
|---|---:|---:|
| 1 | ₹10,000 | ₹90,000 |
| 2 | ₹5,000 | ₹85,000 |
| 3 | ₹15,000 | ₹70,000 |
| 4 | ₹20,000 | ₹50,000 |
| 5 | ₹10,000 | ₹40,000 |

The remaining balance is calculated by subtracting each transaction from the starting balance.

### COBOL code

```cobol
MOVE 100000 TO TOTAL-TRANSACTION

PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5
    SUBTRACT BANK-TRANSACTION(I)
        FROM TOTAL-TRANSACTION
END-PERFORM
```

Here:
- `MOVE 100000` sets the starting balance.
- `SUBTRACT` deducts each transaction.
- `TOTAL-TRANSACTION` maintains the updated remaining balance.

**Important:** This example assumes every transaction is a withdrawal.

## 4. ADD and SUBTRACT with Tables

COBOL can perform arithmetic directly using individual table occurrences.

**ADD:**

```cobol
ADD BANK-TRANSACTION(I) TO TOTAL-AMOUNT
```

Adds the current transaction to the accumulator.

**SUBTRACT:**

```cobol
SUBTRACT BANK-TRANSACTION(I)
    FROM TOTAL-AMOUNT
```

Subtracts the current transaction from the accumulator.

The choice depends on the problem:
- Use `ADD` to calculate a total.
- Use `SUBTRACT` to calculate a remaining balance after deductions.

## 5. Numeric Editing Using Z

Numeric editing is used to display stored numeric values in a more readable format.

The `Z` symbol suppresses unnecessary leading zeroes by replacing them with spaces.

Example:

```cobol
01 AMOUNT PIC 9(6)V99.
01 DISPLAY-AMOUNT PIC ZZZ,ZZ9.99.
```

After moving the numeric amount:

```cobol
MOVE AMOUNT TO DISPLAY-AMOUNT
DISPLAY DISPLAY-AMOUNT
```

Example output:

| Stored Amount | Edited Output |
|---:|---:|
| 45.00 | 45.00 |
| 850.25 | 850.25 |
| 1250.50 | 1,250.50 |
| 100000.00 | 100,000.00 |

## 6. Currency Editing Using $

The `$` symbol inserts a currency sign into the displayed amount.

Example:

```cobol
01 DISPLAY-AMOUNT PIC $$,$$$,$$9.99.
```

Example outputs:

| Stored Amount | Edited Output |
|---:|---:|
| 45.00 | $45.00 |
| 850.25 | $850.25 |
| 1250.50 | $1,250.50 |
| 100000.00 | $100,000.00 |

Floating `$` insertion moves the currency symbol next to the significant amount.

**Note:** `Z` and `$` are numeric editing symbols. The `V` in a numeric storage field represents an implied decimal point, whereas the actual `.` in an edited PIC displays a decimal point.

## 7. Other Numeric Editing Symbols

| Symbol | Purpose |
|---|---|
| `9` | Displays a digit, including zero |
| `Z` | Suppresses leading zeroes |
| `$` | Currency symbol |
| `,` | Comma separator |
| `.` | Actual decimal point in edited PIC |
| `+` | Displays a positive or negative sign |
| `-` | Sign editing |
| `*` | Asterisk protection |

## 8. Important Concepts Learned

1. Processing multiple table entries using `OCCURS`.
2. Accessing individual transactions using subscripts.
3. Using `PERFORM VARYING` to process all transactions.
4. Understanding accumulators and running calculations.
5. Using `ADD` and `SUBTRACT` with table elements.
6. Calculating a remaining bank balance.
7. Using `Z` for leading-zero suppression.
8. Using `$` for currency formatting.
9. Separating stored numeric values from their displayed format.

## 9. Day 17 Summary

| Concept | Purpose |
|---|---|
| OCCURS | Stores multiple transactions |
| Subscript | Accesses an individual transaction |
| Accumulator | Maintains a running calculation |
| ADD | Adds transaction amounts |
| SUBTRACT | Deducts transaction amounts |
| Z | Suppresses unnecessary leading zeroes |
| $ | Displays a currency symbol |
| Numeric editing | Formats amounts for readable output |

**Day 17 Learning Outcome:** Learned how to process multiple banking transactions using COBOL tables, calculate a customer's remaining balance using an accumulator, and format financial values using numeric editing symbols.
# Day 18 – Introduction to File Handling in COBOL

## 1. What is File Handling?

File handling allows a COBOL program to store information permanently in external files instead of keeping it only in temporary working memory.

For example:
- Saving bank transaction details.
- Storing student records.
- Saving employee information.
- Reading previously saved records.

## 2. Important File Handling Statements

| Statement | Purpose |
|---|---|
| `OPEN` | Opens a file |
| `READ` | Reads data from a file |
| `WRITE` | Writes data into a file |
| `CLOSE` | Closes a file |

## 3. File Handling Structure

COBOL uses additional sections and declarations for file handling.

### A. ENVIRONMENT DIVISION

```cobol
ENVIRONMENT DIVISION.
INPUT-OUTPUT SECTION.
FILE-CONTROL.
    SELECT MY-FILE ASSIGN TO "BANK.TXT"
        ORGANIZATION IS LINE SEQUENTIAL.
```

- `SELECT` assigns a logical name to the file.
- `ASSIGN TO` specifies the actual file name.
- `ORGANIZATION IS LINE SEQUENTIAL` stores records as separate text lines.

### B. FILE SECTION

```cobol
DATA DIVISION.
FILE SECTION.
FD MY-FILE.
01 FILE-RECORD PIC X(50).
```

- `FD` describes the file.
- `FILE-RECORD` represents the record written to or read from the file.
- `PIC X(50)` allows up to 50 characters.

### C. WORKING-STORAGE SECTION

```cobol
WORKING-STORAGE SECTION.
01 MESSAGE-TEXT PIC X(50).
```

Working-storage variables hold temporary program data.

## 4. Writing Data into a File

Example:

```cobol
OPEN OUTPUT MY-FILE

MOVE "WELCOME TO COBOL BANKING SYSTEM"
    TO FILE-RECORD

WRITE FILE-RECORD

CLOSE MY-FILE

DISPLAY "DATA SAVED SUCCESSFULLY"
```

### Execution flow

1. `OPEN OUTPUT` opens the file for writing.
2. `MOVE` places text into the file record.
3. `WRITE` writes the record into the file.
4. `CLOSE` closes the file.
5. `DISPLAY` prints a confirmation in the terminal.

**Important:** `OPEN OUTPUT` creates a file if it does not exist. If it already exists, its previous contents are replaced.

## 5. Terminal Output vs File Output

These are two different destinations.

- `DISPLAY` shows information in the terminal.
- `WRITE` saves information into the external file.

For example:

```cobol
WRITE FILE-RECORD
DISPLAY FILE-RECORD
```

The first statement saves the record; the second displays it in the terminal.

## 6. File Handling with User Input

We can accept information from the keyboard and save it into a file.

```cobol
ACCEPT FILE-RECORD
WRITE FILE-RECORD
```

This allows users to enter their own data instead of writing fixed text into the program.

## 7. File Handling with OCCURS and PERFORM VARYING

We can combine previously learned concepts with file handling.

For example:
- Accept five bank names.
- Store them in a table using `OCCURS`.
- Use `PERFORM VARYING` to process each name.
- Use `WRITE` to save each record.

This combines table processing with permanent data storage.

## 8. Important Concepts Revised in Day 18

- `ACCEPT` – takes keyboard input.
- `DISPLAY` – displays information.
- `MOVE` – transfers values between fields.
- `PIC X` – stores alphanumeric data.
- `OCCURS` – creates repeated table entries.
- `PERFORM VARYING` – processes table entries using a loop.
- `OPEN`, `WRITE`, `CLOSE` – basic file operations.

## 9. Day 18 Knowledge Test

**Score: 7/8**

Topics tested:
- Arithmetic statements.
- Table subscripts.
- 88-level condition names.
- Bank balance calculations.
- Numeric editing.
- PERFORM VARYING.
- STRING.
- Implied decimal positions.

Revision needed: An 88-level condition name does not have independent storage. It is associated with its parent data item.

## 10. Day 18 Summary

Today I learned how COBOL programs interact with external text files and how to save information permanently.

I also revised concepts from Days 1–17 through programming exercises and a knowledge test.

**Next: Day 19 – Reading Files and Processing Stored Records.**
# COBOL — Day 19: File Reading & Record Processing

## 1. Introduction

On Day 18, we learned how to write data into files.

On Day 19, we learned how to:
- Read existing files.
- Process records one by one.
- Detect the end of a file.
- Count records.
- Perform calculations using file data.
- Apply conditions to records read from a file.

**Main concept:** Reading and processing external data using COBOL.

---

## 2. OPEN INPUT

`OPEN INPUT` opens an existing file for reading.

Syntax:

```cobol
           OPEN INPUT MY-FILE
```

Example:

```cobol
           OPEN INPUT MY-FILE
```

Important:
- `OPEN INPUT` is used for reading.
- The file must already exist.
- It does not create a new file.

---

## 3. READ Statement

The `READ` statement reads a record from the file.

Syntax:

```cobol
           READ MY-FILE
```

Example:

```cobol
           READ MY-FILE
               AT END
                   DISPLAY "END OF FILE"
               NOT AT END
                   DISPLAY FILE-RECORD
           END-READ
```

### AT END

Executes when COBOL reaches the end of the file and there are no more records to read.

### NOT AT END

Executes when a record is successfully read.

| Statement | Purpose |
|---|---|
| `READ` | Reads a record |
| `AT END` | Handles end of file |
| `NOT AT END` | Processes a successfully read record |
| `END-READ` | Ends the READ statement |

---

## 4. EXIT PERFORM

`EXIT PERFORM` immediately exits the current `PERFORM` loop.

Example:

```cobol
           PERFORM UNTIL 1 = 2

               READ MY-FILE
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       DISPLAY FILE-RECORD
               END-READ

           END-PERFORM
```

### How does this work?

1. The loop starts.
2. COBOL reads a record.
3. If a record exists, it is displayed.
4. The loop repeats.
5. When the file ends, `AT END` executes.
6. `EXIT PERFORM` terminates the loop.

**Important:** `PERFORM UNTIL 1 = 2` creates a loop whose condition never becomes true. We therefore use `EXIT PERFORM` to leave it when the file ends.

---

## 5. CLOSE Statement

After completing file operations, close the file.

```cobol
           CLOSE MY-FILE
```

Why?
- Releases the file resource.
- Completes the file operation.
- Is part of proper file handling.

---

## 6. Complete File Reading Structure

```cobol
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT MY-FILE ASSIGN TO "STUDENT.TXT"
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
```

---

## 7. Counting Records

We can count how many records are successfully read.

```cobol
                       ADD 1 TO COUNTER
```

The counter increases only when a record is successfully read.

Example:

If a file contains:

```text
AMAN
RAHUL
PRIYA
KARAN
SIMRAN
```

Output:

```text
AMAN
RAHUL
PRIYA
KARAN
SIMRAN
TOTAL RECORDS: 05
```

We can also display record numbers:

```cobol
                       ADD 1 TO COUNTER
                       DISPLAY "EMPLOYEE "
                           COUNTER ": " FILE-RECORD
```

---

## 8. Reading Numeric Records

When a file contains numeric values, we can define the file record as numeric.

Example:

```cobol
       FD MY-FILE.
       01 FILE-RECORD PIC 9(6).
```

Suppose `BANK_TRANSACTION.TXT` contains:

```text
10000
15000
20000
5000
10000
```

Each record represents a withdrawal amount.

We can use these values directly in arithmetic operations.

---

## 9. Processing Financial Records

We can combine file reading with arithmetic operations.

Example:

Initial bank balance = ₹2,00,000.

We need to calculate:
- Total withdrawals.
- Remaining balance.
- Number of transactions.

Variables:

```cobol
       01 COUNTER PIC 99.
       01 STARTING-BALANCE PIC 9(7).
       01 REMAINING-BALANCE PIC 9(7).
       01 TOTAL-WITHDRAWALS PIC 9(7).
```

Initialization:

```cobol
           MOVE 200000 TO STARTING-BALANCE
           MOVE STARTING-BALANCE TO REMAINING-BALANCE
           MOVE 0 TO TOTAL-WITHDRAWALS
           MOVE 0 TO COUNTER
```

Processing:

```cobol
                       ADD 1 TO COUNTER

                       ADD FILE-RECORD
                           TO TOTAL-WITHDRAWALS

                       SUBTRACT FILE-RECORD
                           FROM REMAINING-BALANCE
```

### Difference between the two variables

**TOTAL-WITHDRAWALS**

Accumulates all withdrawal amounts.

**REMAINING-BALANCE**

Tracks the balance left after each withdrawal.

Example:

| Description | Amount |
|---|---:|
| Starting balance | ₹2,00,000 |
| Total withdrawals | ₹60,000 |
| Remaining balance | ₹1,40,000 |

---

## 10. Applying 88-Level Conditions to File Records

We can combine file reading with 88-level condition names.

Example declarations:

```cobol
       01 STD-GRADES PIC 999.
          88 EXCELLENT VALUE 90 THRU 100.
          88 GOOD VALUE 75 THRU 89.
          88 AVERAGE VALUE 50 THRU 74.
          88 NEED-IMPROVEMENT VALUE 0 THRU 49.
```

Suppose the file contains:

```text
095
078
045
088
032
```

Inside `NOT AT END`:

```cobol
                       MOVE FILE-RECORD TO STD-GRADES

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
                                       DISPLAY
                                           "NEEDS IMPROVEMENT"
                                   ELSE
                                       DISPLAY "INVALID MARKS"
                                   END-IF
                               END-IF
                           END-IF
                       END-IF

                       DISPLAY "MARKS: " STD-GRADES
```

### Why is MOVE necessary?

```cobol
MOVE FILE-RECORD TO STD-GRADES
```

- `FILE-RECORD` receives the data from the file.
- `STD-GRADES` stores the current student's marks.
- The 88-level conditions evaluate `STD-GRADES`.

The `MOVE` must happen before the `IF` conditions.

Without it, the conditions would not evaluate the current record's marks.

---

## 11. Important Difference: DISPLAY vs WRITE

| DISPLAY | WRITE |
|---|---|
| Displays information in the terminal | Writes a record into a file |
| Used for terminal output | Used for file output |
| Does not save data into a file | Saves data into the opened output file |

Similarly:

| OPEN INPUT | OPEN OUTPUT |
|---|---|
| Opens a file for reading | Opens a file for writing |
| Reads existing records | Creates or replaces the output file |

**Remember:** `OPEN OUTPUT` replaces existing file contents; it does not append to the file.

---

## 12. Day 19 Important Commands — Quick Revision

| Command | Purpose |
|---|---|
| `OPEN INPUT` | Open file for reading |
| `READ` | Read a record |
| `AT END` | Handle end of file |
| `NOT AT END` | Process successfully read record |
| `EXIT PERFORM` | Exit current loop |
| `END-READ` | End READ statement |
| `CLOSE` | Close file |
| `ADD 1 TO COUNTER` | Count records |
| `MOVE` | Transfer record data into another variable |

---

## 13. Common Mistakes to Avoid

1. Using `OPEN OUTPUT` instead of `OPEN INPUT` when reading.
2. Forgetting to close the file.
3. Forgetting `EXIT PERFORM` when using an intentional indefinite loop.
4. Placing record-processing logic outside `NOT AT END`.
5. Forgetting to initialize counters and accumulators.
6. Checking 88-level conditions before moving the current file record into their parent variable.
7. Using an incorrect PIC declaration for the file record.
8. Keeping the input file in a different working directory from the program's runtime location.

---

## 14. Day 19 Practical Work Completed

- **Task 1:** Read student names from `STD_NAME.TXT`.
- **Task 2:** Read employee names from `EMP.TXT`, display employee numbers and count records.
- **Task 3:** Read bank withdrawals from `BANK_TRANSACTION.TXT`, calculate total withdrawals and remaining balance.
- **Task 4:** Read student marks from `STD_RESULT.TXT` and classify grades using 88-level conditions.

---

## 15. What I Learned Today

Day 19 introduced the practical side of COBOL file processing.

I learned that a COBOL program can read external records, process each record individually, perform calculations and apply conditions to the data.

I also learned how file handling can be combined with concepts from previous days, including:
- Variables and PIC clauses.
- IF/ELSE conditions.
- PERFORM loops.
- Counters and accumulators.
- Arithmetic statements.
- 88-level condition names.

**Day 19 takeaway:** COBOL can process business data directly from external files, one record at a time.
