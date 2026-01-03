.MODEL SMALL
.STACK 64
.DATA
    WELCOME                DB 214, 22 DUP (196), 183, 13, 10, 186, "    Welcome to the    ", 186, 13, 10, 186, "   Food Ingredient    ", 186, 13, 10, 186, "  Restocking System!  ", 186, 13, 10, 211, 22 DUP (196), 189, "$"
    NEW_USERNAME_TEXT      DB 13, 10, "Enter new username: $"
    NEW_PASSWORD_TEXT      DB 13, 10, "Enter new password: $"
    CONFIRM_PASSWORD_TEXT  DB 13, 10, "Confirm password  : $" 
    STORED_USERNAME        DB 10, 0, 10 DUP ('0')
    STORED_PASSWORD        DB 10, 0, 10 DUP ('1')
    PASSWORD_FOR_CONFIRM   DB 10, 0, 10 DUP ('2')
    NEW_USERNAME_LENGTH    DB 13, 10, "Username should be 8 characters long!$"
    NEW_PASSWORD_LENGTH    DB 13, 10, "Password should be 8 characters long!$"
    PASSWORD_MISMATCH_TEXT DB 13, 10, "Passwords do not match!", 13, 10, "Press [1] to re-register or [2] to quit system$" 
    ENTER_YOUR_SELECTION   DB 13, 10, "Enter your selection: $"
    USERNAME_TEXT          DB 214, 15 DUP (196), 183, 13, 10, 186, "     LOGIN     ", 186, 13, 10, 211, 15 DUP (196), 189, 13, 10, "Enter username: $"
    PASSWORD_TEXT          DB 13, 10, "Enter password: $"
    INPUT_USERNAME         DB 10, 0, 10 DUP ('2')
    INPUT_PASSWORD         DB 10, 0, 10 DUP ('1')
    LOGIN_FAILURE          DB 13, 10, "Login failure!", 13, 10, "Remaining tries: $"
    LOGIN_RETRY            DB 13, 10, "Press anyting to retry...$"
    ONLY_1_OR_2            DB 13, 10, "Please enter only 1 or 2$"
    MENU_TEXT_1            DB 201, 33 DUP (205), 187, 13, 10, 186, 12 DUP (' '), "MAIN MENU", 12 DUP (' '), 186, 13, 10, 199, 33 DUP (196), 182, 13, 10, 186, "Press [1] to view inventory      ", 186, 13, 10, 186, "$"
    MENU_TEXT_2            DB "Press [2] to purchase ingredients", 186, 13, 10, 186, "Press [3] to perform payment     ", 186, 13, 10, 186, "Press [4] to quit", 16 DUP (' '), 186, 13, 10, 200, 33 DUP (205), 188, 13, 10, "Welcome, $"
    MENU_PROMPT            DB "Enter your selection: $"
    MENU_ERROR             DB 13, 10, "Please enter only 1, 2, 3, or 4", 13, 10, "$"
    INVENTORY              DB 9 DUP ('0')
    INGREDIENT_1_TEXT      DB 201, 33 DUP (205), 187, 13, 10, 186, 12 DUP (' '), "INVENTORY", 12 DUP (' '), 186, 13, 10, 199, 16 DUP (196), 194, 16 DUP (196), 182, 13, 10, 186, "   Cucumbers:   ", 179, "      $"
    INGREDIENT_2_TEXT      DB 186, 13, 10, 186, "   Carrots  :   ", 179, "      $"
    INGREDIENT_3_TEXT      DB 186, 13, 10, 186, "   Ginger   :   ", 179, "      $"
    INVENTORY_MENU_LINE    DB 186, 13, 10, 200, 16 DUP (205), 207, 16 DUP (205), 188, "$"
    EXIT                   DB 13, 10, "Press anything to return...$"
    PRICE_LIST_1           DB 201, 34 DUP (205), 203, 17 DUP (205), 209, 16 DUP (205), 187, 13, 10, 186, 34 DUP (' '), 186, "  (1) Cucumbers: ", 179, "    RM 1.00     ", 186, 13, 10, 186, "       INGREDIENT PURCHASE        ", 186, "$"
    PRICE_LIST_2           DB "  (2) Carrots  : ", 179, "    RM 1.50     ", 186, 13, 10, 186, 34 DUP (' '), 186, "  (3) Ginger   : ", 179, "    RM 1.80     ", 186, 13, 10, 204, 34 DUP (205), 202, 17 DUP (205), 207, 16 DUP (205), 185, "$"
    INSTRUCTIONS           DB 13, 10, 186, "Three sets of data will be requested", 33 DUP (' '), 186, 13, 10, 186, "Enter 00 into Quantity or 0 into Ingredient Choice to stop calulation", 186, 13, 10, 200, 69 DUP (205), 188, 13, 10, "$"
    QUANTITY_TEXT          DB 13, 10, "Quantity (10 - 50)       : $"
    QUANTITY               DB 2 DUP ('$')
    REAL_QUANTITY          DW 0
    WRONG_QUANTITY         DB 13, 10, "Only values between 10 and 50 are allowed", 13, 10, "$"
    INGREDIENT_TEXT        DB 13, 10, "Ingredient choice (1 - 3): $"
    INGREDIENT_COUNT_1     DW 0
    INGREDIENT_COUNT_2     DW 0
    INGREDIENT_COUNT_3     DW 0
    INGREDIENT_COST        DB 2 DUP ('0')
    WRONG_INGREDIENT       DB 13, 10, "Only values 1, 2, and 3 are allowed", 13, 10, "$"
    SUBTOTAL               DB 9 DUP ('0')
    SUBTOTAL_TEXT          DB 13, 10, "Sub-total                : RM $"
    TOTAL                  DB 4 DUP ('0')
    REAL_TOTAL             DW 0
    TOTAL_TEXT             DB 13, 10, "Total                    : RM $"
    REAL_DUE               DW 0
    DUE                    DB 5 DUP ('0')
    DUE_TEXT               DB 201, 23 DUP (205), 209, 23 DUP (205), 187, 13, 10, 186, "     Current due:      ", 179, "      RM $"
    PAYMENT_INSTRUCTIONS_1 DB 186, 13, 10, 199, 23 DUP (196), 193, 23 DUP (196), 182, 13, 10, 186, "Enter payment in the following format: 1234.50 ", 186, 13, 10, 186, 'The "." & final 0 will be entered automatically', 186, "$"
    PAYMENT_INSTRUCTIONS_2 DB 13, 10, 186, "Enter five 0s to return to menu without paying ", 186, 13, 10, 200, 47 DUP (205), 188, "$"
    PAYMENT_TEXT           DB 13, 10, "Enter payment (RM): $"
    PAYMENT                DW 5 DUP ('0')
    INVALID_PAYMENT_TEXT   DB 13, 10, "Please enter only digits!$"
    OVERPAY_TEXT           DB 13, 10, "Overpaying is not allowed!$"
    FINAL_EXIT             DB 214, 18 DUP (196), 183, 13, 10, 186, "   =THANK YOU=    ", 186, 13, 10, 186, "  for using the   ", 186, 13, 10, 186, " Food Ingredient  ", 186, 13, 10, 186, "Restocking System!", 186, 13, 10, 211, 18 DUP (196), 189, "$"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ;------------------------------->clear screen, then prompt & request new username, new password, & password confirmation, with the former two having length validation
    REGISTRATION:
    MOV AX, 0600H
    MOV BH, 07H
    MOV CX, 0000H
    MOV DX, 184FH
    INT 10H
    MOV AH, 02H
    MOV BH, 00H
    MOV DH, 00H
    MOV DL, 00H
    INT 10H
    MOV AH, 09H
    LEA DX, WELCOME
    INT 21H
    NEW_USERNAME_ENTRY:
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0514H
        MOV DX, 054FH
        INT 10H
        MOV CX, 0800H
        MOV DX, 184FH
        INT 10H
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 04H
        MOV DL, 00H
        INT 10H
        MOV AH, 09H
        LEA DX, NEW_USERNAME_TEXT
        INT 21H
        MOV AH, 0AH
        LEA DX, STORED_USERNAME
        INT 21H
        CMP [STORED_USERNAME + 1], 8
        JA JMP_NEW_USERNAME_ERROR
        CMP [STORED_USERNAME + 1], 8
        JB JMP_NEW_USERNAME_ERROR
    NEW_PASSWORD_ENTRY:
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0614H
        MOV DX, 064FH
        INT 10H
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 05H
        MOV DL, 00H
        INT 10H
        MOV AH, 09H
        LEA DX, NEW_PASSWORD_TEXT
        INT 21H
        MOV AH, 0AH
        LEA DX, STORED_PASSWORD
        INT 21H
        CMP [STORED_PASSWORD + 1], 8
        JA NEW_PASSWORD_ERROR
        CMP [STORED_PASSWORD + 1], 8
        JB NEW_PASSWORD_ERROR
    MOV AX, 0600H
    MOV BH, 07H
    MOV CX, 0714H
    MOV DX, 074FH
    INT 10H
    MOV AH, 02H
    MOV BH, 00H
    MOV DH, 06H
    MOV DL, 00H
    INT 10H
    MOV AH, 09H
    LEA DX, CONFIRM_PASSWORD_TEXT
    INT 21H
    MOV AH, 0AH
    LEA DX, PASSWORD_FOR_CONFIRM
    INT 21H

    ;--------------------------->check whether new password & confirmation password are the same
    MOV CX, 10
    LEA SI, STORED_PASSWORD
    LEA DI, PASSWORD_FOR_CONFIRM
    PASSWORD_CONFIRMATION:
        MOV AL, [SI]
        MOV BH, [DI]
        XOR AL, BH
        CMP AL, 0
        JNE PASSWORD_MISMATCH
        INC SI
        INC DI
    LOOP PASSWORD_CONFIRMATION
    JMP LOGIN

    JMP_NEW_USERNAME_ERROR:
            JMP NEW_USERNAME_ERROR

    ;--------------------------------->error messages for registration failures
    NEW_USERNAME_ERROR:
        MOV AH, 09H
        LEA DX, NEW_USERNAME_LENGTH
        INT 21H
    JMP NEW_USERNAME_ENTRY
    NEW_PASSWORD_ERROR:
        MOV AH, 09H
        LEA DX, NEW_PASSWORD_LENGTH
        INT 21H
    JMP NEW_PASSWORD_ENTRY
    PASSWORD_MISMATCH:
        MOV AH, 09H
        LEA DX, PASSWORD_MISMATCH_TEXT
        INT 21H
        PASSWORD_MISMATCH_REPRINT:
            MOV AH, 09H
            LEA DX, ENTER_YOUR_SELECTION
            INT 21H
            MOV AH, 01H
            INT 21H
            CMP AL, 31H
            JE JMP_NEW_USERNAME_ENTRY
            CMP AL, 32H
            JE JMP_FINISH_2
            MOV AH, 02H
            MOV BH, 00H
            MOV DH, 0AH
            MOV DL, 16H
            INT 10H
            MOV AH, 02H
            MOV DL, AL
            INT 21H
            MOV AH, 09H
            LEA DX, ONLY_1_OR_2
            INT 21H
            MOV AX, 0600H
            MOV BH, 07H
            MOV CX, 0C16H
            MOV DX, 0C4FH
            INT 10H
    JMP PASSWORD_MISMATCH_REPRINT

    JMP_NEW_USERNAME_ENTRY:
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0614H
        MOV DX, 074FH
        INT 10H
        JMP NEW_USERNAME_ENTRY

    JMP_FINISH_2:
            JMP FINISH

    LOGIN:
        ;--------------------->clear screen, then prompt & request username & password
        MOV BL, 2
        LOGIN_INPUT:
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0000H
        MOV DX, 184FH
        INT 10H
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 00H
        MOV DL, 00H
        INT 10H
        MOV AH, 09H
        LEA DX, USERNAME_TEXT
        INT 21H
        MOV AH, 0AH
        LEA DX, INPUT_USERNAME
        INT 21H
        MOV AH, 09H
        LEA DX, PASSWORD_TEXT
        INT 21H
        MOV AH, 0AH
        LEA DX, INPUT_PASSWORD
        INT 21H

        ;---------------------->validate username & password
        MOV AH, 0
        MOV CX, 10
        LEA SI, STORED_USERNAME
        LEA DI, INPUT_USERNAME
        VALIDATION:
            MOV AL, [SI]
            MOV BH, [DI]
            XOR AL, BH
            CMP AL, 0
            JNE WRONG_LOGIN
            INC SI
            INC DI
        LOOP VALIDATION
        CMP AH, 1
        JE MENU
        INC AH
        MOV CX, 10
        LEA SI, STORED_PASSWORD
        LEA DI, INPUT_PASSWORD
        JMP VALIDATION

        ;-------------------------------->if login failure, loop login function; if login failure occurs thrice, quit system
        WRONG_LOGIN:
            CMP BL, 0
            JE JMP_FINISH
            MOV AH, 09H
            LEA DX, LOGIN_FAILURE
            INT 21H
            MOV AL, BL
            ADD AL, 30H
            MOV AH, 02H
            MOV DL, AL
            INT 21H
            MOV AH, 09H
            LEA DX, LOGIN_RETRY
            INT 21H
            MOV AH, 07H
            INT 21H
            DEC BL
        JMP LOGIN_INPUT
    
    JMP_FINISH:
            JMP FINISH

    JMP_REGISTRATION:
        JMP REGISTRATION

    MENU:
    ;------------------>clear whole screen, then print selection menu & username
    MOV AX, 0600H
    MOV BH, 07H
    MOV CX, 0000H
    MOV DX, 184FH
    INT 10H
    MOV AH, 02H
    MOV BH, 00H
    MOV DH, 00H
    MOV DL, 00H
    INT 10H
    MOV AH, 09H
    LEA DX, MENU_TEXT_1
    INT 21H
    LEA DX, MENU_TEXT_2
    INT 21H
    MOV CX, 8
    MOV SI, 2
    L1:
        MOV AH, 02H
        MOV DL, [STORED_USERNAME + SI]
        INT 21H
        INC SI
    LOOP L1
    MOV DL, "."
    INT 21H
    MOV DL, 0AH
    INT 21H

    MENU_LOOP:
        ;------------------------->print menu entry prompt, request input, validate input
        MOV AH, 09H
        LEA DX, MENU_PROMPT
        INT 21H
        MOV AH, 01H
        INT 21H
        MOV BL, AL
        CMP AL, 31H
        JE INVENTORY_CHECKLIST
        CMP AL, 32H
        JE JMP_INGREDIENT_PURCHASE
        CMP AL, 33H
        JE JMP_PAY_DUE
        CMP AL, 34H
        JE JMP_FINISH

        ;------------>clear screen
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0A00H
        MOV DX, 184FH
        INT 10H
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 09H
        MOV DL, 16H
        INT 10H

        ;----------------->reprint input & print "Please enter only 1, 2, 3, or 4" 
        MOV DL, BL
        INT 21H
        MOV AH, 09H
        LEA DX, MENU_ERROR
        INT 21H 
    LOOP MENU_LOOP

    JMP_INGREDIENT_PURCHASE:
        JMP INGREDIENT_PURCHASE

    JMP_PAY_DUE:
        JMP PAY_DUE

    INVENTORY_CHECKLIST:
        ;------------>clear screen
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0000H
        MOV DX, 184FH
        INT 10H
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 00H
        MOV DL, 00H
        INT 10H

        ;------------------------------------>print inventory using nested looping
        MOV SI, 0
        MOV DI, 3
        MOV AH, 09H
        LEA DX, INGREDIENT_1_TEXT
        INT 21H
        MOV CX, 3
        JMP INVENTORY_LOOP
        INVENTORY_RESUME_1:
        MOV AH, 09H
        LEA DX, INGREDIENT_2_TEXT
        INT 21H
        MOV CX, 3
        JMP INVENTORY_LOOP
        INVENTORY_RESUME_2:
        MOV AH, 09H
        LEA DX, INGREDIENT_3_TEXT
        INT 21H
        MOV CX, 3
        INVENTORY_LOOP:
            CMP CL, 3
            JNE INVENTORY_RESUME_3
                CMP [INVENTORY + SI], 30H
                JNE INVENTORY_RESUME_3
                    INC SI
                    DEC CX
                    CMP [INVENTORY + SI], 30H
                    JNE INVENTORY_RESUME_3
                        INC SI
                        DEC CX
            INVENTORY_RESUME_3:
            MOV AH, 02H
            MOV DL, [INVENTORY + SI]
            INT 21H
            INC SI
        LOOP INVENTORY_LOOP
        CMP DI, 3
        JNE INVENTORY_RESUME_4
            MOV DX, 0322H
        JMP INVENTORY_RESUME_6
        INVENTORY_RESUME_4:
            CMP DI, 2
            JNE INVENTORY_RESUME_5
                MOV DX, 0422H
            JMP INVENTORY_RESUME_6
        INVENTORY_RESUME_5:
            MOV DX, 0522H
        INVENTORY_RESUME_6:
            DEC DI
            MOV AH, 02H
            MOV BH, 00H
            INT 10H
        CMP SI, 3
        JE INVENTORY_RESUME_1
        CMP SI, 6
        JE INVENTORY_RESUME_2
        MOV AH, 09H
        LEA DX, INVENTORY_MENU_LINE
        INT 21H

        ;----------->print "Press anything to return..." & request input
        LEA DX, EXIT
        INT 21H
        MOV AH, 07H
        INT 21H
        JMP MENU

    INGREDIENT_PURCHASE:
        ;------------>clear full screen
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0000H
        MOV DX, 184FH
        INT 10H
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 00H
        MOV DL, 00H
        INT 10H

        ;------------------->prepare loop counter & print price list & instructions
        MOV DI, 3
        MOV SI, 0
        MOV AH, 09H
        LEA DX, PRICE_LIST_1
        INT 21H
        LEA DX, PRICE_LIST_2
        INT 21H
        LEA DX, INSTRUCTIONS
        INT 21H

        QUANTITY_LOOP:
            ;------------------>clear screen in specific error cases, for example if ENTER is the 2nd digit input
            CMP BL, 2
            JNE QUANTITY_PROMPT
            MOV AX, DI
            CMP AX, 3
            JE LEFTOVER_CLS_3
            CMP AX, 2
            JE LEFTOVER_CLS_2
            CMP AX, 1
            JE LEFTOVER_CLS_1
            LEFTOVER_CLS_3:
                MOV AX, 0600H
                MOV BH, 07H
                MOV CX, 091CH
                MOV DX, 094FH
                INT 10H
            JMP QUANTITY_PROMPT
            LEFTOVER_CLS_2:
                MOV AX, 0600H
                MOV BH, 07H
                MOV CX, 0D1CH
                MOV DX, 0D4FH
                INT 10H
            JMP QUANTITY_PROMPT
            LEFTOVER_CLS_1:
                MOV AX, 0600H
                MOV BH, 07H
                MOV CX, 111CH
                MOV DX, 114FH
                INT 10H

            ;------------------------------>print "Quantity (10 - 50): ", request 2-digit input, & perform digit validation
            QUANTITY_PROMPT:
            MOV BL, 0
            MOV AH, 09H
            LEA DX, QUANTITY_TEXT
            INT 21H
            MOV AH, 01H
            INT 21H
            CMP AL, 30H
            JB NONDIGIT1
            CMP AL, 39H
            JA NONDIGIT1
            RESUME_QUANTITY_1:
            SUB AL, 30H
            MOV BYTE PTR [QUANTITY + 0], AL
            MOV AH, 01H
            INT 21H
            CMP AL, 30H
            JB NONDIGIT2
            CMP AL, 39H
            JA NONDIGIT2
            RESUME_QUANTITY_2:
            SUB AL, 30H
            MOV BYTE PTR [QUANTITY + 1], AL
            JMP QUANTITY_CLS

            ;-------------------->set non-digit error flags
            NONDIGIT1:
                MOV BL, 1
                MOV AL, 0
            JMP RESUME_QUANTITY_1
            NONDIGIT2:
                MOV BL, 2
            JMP RESUME_QUANTITY_2

            ;------------------->clear text, with range based on loop count
            QUANTITY_CLS:
            MOV AX, DI
            CMP AX, 3
            JE QUANTITY_CLS_3
            CMP AX, 2
            JE QUANTITY_CLS_2
            CMP AX, 1
            JE QUANTITY_CLS_1
            QUANTITY_CLS_3:
                MOV AX, 0600H
                MOV BH, 07H
                MOV CX, 0A00H
                MOV DX, 184FH
                INT 10H
                MOV AH, 02H
                MOV BH, 00H
                MOV DH, 09H
                MOV DL, 1BH
                INT 10H
            JMP QUANTITY_REPRINT
            QUANTITY_CLS_2:
                MOV AX, 0600H
                MOV BH, 07H
                MOV CX, 0E00H
                MOV DX, 184FH
                INT 10H
                MOV AH, 02H
                MOV BH, 00H
                MOV DH, 0DH
                MOV DL, 1BH
                INT 10H
            JMP QUANTITY_REPRINT
            QUANTITY_CLS_1:
                MOV AX, 0600H
                MOV BH, 07H
                MOV CX, 1200H
                MOV DX, 184FH
                INT 10H
                MOV AH, 02H
                MOV BH, 00H
                MOV DH, 11H
                MOV DL, 1BH
                INT 10H
            JMP QUANTITY_REPRINT

            JMP_INVALID_QUANTITY:
                JMP INVALID_QUANTITY

            QUANTITY_REPRINT:
            ;--------------------->reprint input to showcase error
            MOV AL, [QUANTITY + 0]
            ADD AL, 30H
            MOV DL, AL
            INT 21H
            MOV AL, [QUANTITY + 1]
            ADD AL, 30H
            MOV DL, AL
            INT 21H

            ;------------------------->store quantity away for later calculations and perform validation
            CMP BL, 1
            JE INVALID_QUANTITY
            CMP BL, 2
            JE INVALID_QUANTITY
            MOV AL, [QUANTITY + 0]
            MOV BL, 10
            MUL BL
            ADD AL, [QUANTITY + 1]
            CMP AL, 0
            JE JMP_TOTAL_CALCULATION
            CMP AL, 10
            JB INVALID_QUANTITY
            CMP AL, 50
            JA INVALID_QUANTITY
            MOV AH, 0
            MOV REAL_QUANTITY, AX
            JMP INGREDIENT_LOOP
            INVALID_QUANTITY:
                MOV AH, 09H
                LEA DX, WRONG_QUANTITY
                INT 21H
        JMP LOOP_JMP_QUANTITY_LOOP

        JMP_TOTAL_CALCULATION:
            JMP TOTAL_CALCULATION

        INGREDIENT_LOOP:
            ;---------------------->print "Enter ingredient choice (1 - 3): " & request 1-digit input
            MOV AH, 09H
            LEA DX, INGREDIENT_TEXT
            INT 21H
            MOV AH, 01H
            INT 21H
            MOV BL, AL

            ;--------------------->clear text, with range based on loop count
            MOV AX, DI
            CMP AX, 3
            JE INGREDIENT_CLS_3
            CMP AX, 2
            JE INGREDIENT_CLS_2
            CMP AX, 1
            JE INGREDIENT_CLS_1
            INGREDIENT_CLS_3:
                MOV AX, 0600H
                MOV BH, 07H
                MOV CX, 0B00H
                MOV DX, 184FH
                INT 10H
                MOV AH, 02H
                MOV BH, 00H
                MOV DH, 0AH
                MOV DL, 1BH
                INT 10H
            JMP INGREDIENT_REPRINT
            INGREDIENT_CLS_2:
                MOV AX, 0600H
                MOV BH, 07H
                MOV CX, 0F00H
                MOV DX, 184FH
                INT 10H
                MOV AH, 02H
                MOV BH, 00H
                MOV DH, 0EH
                MOV DL, 1BH
                INT 10H
            JMP INGREDIENT_REPRINT
            INGREDIENT_CLS_1:
                MOV AX, 0600H
                MOV BH, 07H
                MOV CX, 1300H
                MOV DX, 184FH
                INT 10H
                MOV AH, 02H
                MOV BH, 00H
                MOV DH, 12H
                MOV DL, 1BH
                INT 10H
            JMP INGREDIENT_REPRINT

            JMP_INGREDIENT_LOOP:
                JMP INGREDIENT_LOOP

            INGREDIENT_REPRINT:
            ;----------------------->reprint input to showcase error, then perform validation
            MOV AL, BL
            MOV DL, AL
            INT 21H
            MOV AH, 0
            MOV BL, 10
            CMP AL, 30H
            JE JMP_TOTAL_CALCULATION
            CMP AL, 31H
            JE INGREDIENT1
            CMP AL, 32H
            JE INGREDIENT2
            CMP AL, 33H
            JE INGREDIENT3
            MOV AH, 09H
            LEA DX, WRONG_INGREDIENT
            INT 21H
        LOOP JMP_INGREDIENT_LOOP

        ;----------------------------------->determine price based on ingredient choice
        INGREDIENT1:
            MOV AX, INGREDIENT_COUNT_1
            ADD AX, REAL_QUANTITY
            MOV INGREDIENT_COUNT_1, AX
            MOV [INGREDIENT_COST + 1], 0
            MOV [INGREDIENT_COST + 0], 1
            DIV BL
            ADD AH, 30H
            MOV BYTE PTR [INVENTORY + 2], AH
            MOV AH, 0
            DIV BL
            ADD AL, 30H
            MOV BYTE PTR [INVENTORY + 0], AL
            ADD AH, 30H
            MOV BYTE PTR [INVENTORY + 1], AH
        JMP CALCULATION
        INGREDIENT2:
            MOV AX, INGREDIENT_COUNT_2
            ADD AX, REAL_QUANTITY
            MOV INGREDIENT_COUNT_2, AX
            MOV [INGREDIENT_COST + 1], 5
            MOV [INGREDIENT_COST + 0], 1
            DIV BL
            ADD AH, 30H
            MOV BYTE PTR [INVENTORY + 5], AH
            MOV AH, 0
            DIV BL
            ADD AL, 30H
            MOV BYTE PTR [INVENTORY + 3], AL
            ADD AH, 30H
            MOV BYTE PTR [INVENTORY + 4], AH
        JMP CALCULATION
        INGREDIENT3:
            MOV AX, INGREDIENT_COUNT_3
            ADD AX, REAL_QUANTITY
            MOV INGREDIENT_COUNT_3, AX
            MOV [INGREDIENT_COST + 1], 8
            MOV [INGREDIENT_COST + 0], 1
            DIV BL
            ADD AH, 30H
            MOV BYTE PTR [INVENTORY + 8], AH
            MOV AH, 0
            DIV BL
            ADD AL, 30H
            MOV BYTE PTR [INVENTORY + 6], AL
            ADD AH, 30H
            MOV BYTE PTR [INVENTORY + 7], AH
        JMP CALCULATION

        JMP_QUANTITY_LOOP:
            JMP QUANTITY_LOOP

        ;------------------------------->sub-total = quantity x ingredient price
        CALCULATION:
        MOV AL, [QUANTITY + 1]
        MOV DH, [INGREDIENT_COST + 1]
        MUL DH
        DIV BL
        ADD SI, 2
        ADD AH, 30H
        MOV BYTE PTR [SUBTOTAL + SI], AH
        MOV BH, AL
        MOV AL, [QUANTITY + 0]
        MUL DH
        ADD AL, BH
        MOV BH, AL
        MOV AL, [QUANTITY + 1]
        MOV DH, [INGREDIENT_COST + 0]
        MUL DH
        MOV DL, AL
        MOV AL, [QUANTITY + 0]
        MUL DH
        MUL BL
        ADD AL, DL
        ADD AL, BH
        DIV BL
        DEC SI
        ADD AH, 30H
        MOV BYTE PTR [SUBTOTAL + SI], AH
        DEC SI
        ADD AL, 30H
        MOV [SUBTOTAL + SI], AL

        ;---------------------->print "Sub-total: RM " & 4-digit sub-total
        MOV AH, 09H
        LEA DX, SUBTOTAL_TEXT
        INT 21H
        MOV AH, 02H
        MOV DL, [SUBTOTAL + SI]
        INT 21H
        INC SI
        MOV DL, [SUBTOTAL + SI]
        INT 21H
        MOV DL, "."
        INT 21H
        INC SI
        MOV DL, [SUBTOTAL + SI]
        INT 21H
        MOV DL, "0"
        INT 21H
        INC SI
        MOV CX, DI
        DEC DI
        MOV AH, 02H
        MOV DL, 0AH
        INT 21H
        LOOP_JMP_QUANTITY_LOOP:
            LOOP JMP_QUANTITY_LOOP
        
        ;-------------------------->total = sub-total 1 + sub-total 2 + sub-total 3, by adding all the hundreds, then tens, then ones
        TOTAL_CALCULATION:
        MOV CX, 3
        MOV DX, 0
        MOV SI, 0
        TOTAL_HUNDREDS:
            MOV AH, 0
            MOV AL, [SUBTOTAL + SI]
            SUB AL, 30H
            MUL BL
            MUL BL
            ADD DX, AX
            ADD SI, 3
        LOOP TOTAL_HUNDREDS
        MOV CX, 3
        MOV SI, 1
        TOTAL_TENS:
            MOV AH, 0
            MOV AL, [SUBTOTAL + SI]
            SUB AL, 30H
            MUL BL
            ADD DX, AX
            ADD SI, 3
        LOOP TOTAL_TENS
        MOV CX, 3
        MOV SI, 2
        TOTAL_ONES:
            MOV AH, 0
            MOV AL, [SUBTOTAL + SI]
            SUB AL, 30H
            ADD DX, AX
            ADD SI, 3
        LOOP TOTAL_ONES
        MOV REAL_TOTAL, DX

        ;----------------->update due amount with total
        MOV AX, REAL_DUE
        ADD AX, REAL_TOTAL
        MOV REAL_DUE, AX

        ;--------------------------->store total amount as individual numbers 
        MOV AX, REAL_TOTAL
        MOV BL, 100
        DIV BL
        MOV BH, AH
        MOV AH, 0
        MOV BL, 10
        DIV BL
        ADD AL, 30H
        MOV BYTE PTR [TOTAL + 0], AL
        ADD AH, 30H
        MOV BYTE PTR [TOTAL + 1], AH
        MOV AH, 0
        MOV AL, BH
        DIV BL
        ADD AL, 30H
        MOV BYTE PTR [TOTAL + 2], AL
        ADD AH, 30H
        MOV BYTE PTR [TOTAL + 3], AH

        ;---------------------->print "Total: RM " & total
        MOV AH, 09H
        LEA DX, TOTAL_TEXT
        INT 21H
        MOV AH, 02H
        CMP REAL_TOTAL, 0
        JE PRINT_TOTAL_ONES
        CMP [TOTAL + 0], 30H
        JE OMIT_TOTAL_HUNDREDS
            MOV DL, [TOTAL + 0]
            INT 21H
        OMIT_TOTAL_HUNDREDS:
        MOV DL, [TOTAL + 1]
        INT 21H
        PRINT_TOTAL_ONES:
        MOV DL, [TOTAL + 2]
        INT 21H
        MOV DL, "."
        INT 21H
        MOV DL, [TOTAL + 3]
        INT 21H
        MOV DL, "0"
        INT 21H
        MOV REAL_TOTAL, 0

        ;--------------------------->initialisation
        MOV CL, 9
        MOV SI, 0
        CLEAR_SUBTOTAL:
            MOV [SUBTOTAL + SI], "0"
            INC SI
        LOOP CLEAR_SUBTOTAL

        ;----------->print "Press anything to return..." & request input
        MOV AH, 09H
        LEA DX, EXIT
        INT 21H
        MOV AH, 07
        INT 21H
        JMP MENU

    PAY_DUE:
        ;------------>clear full screen
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0000H
        MOV DX, 184FH
        INT 10H
        MOV AH, 02H
        MOV BH, 00
        MOV DH, 00
        MOV DL, 00
        INT 10H

        MOV DI, 0
        CURRENT_DUE:
            ;------------------------->organising due value into individual numbers
            MOV AX, REAL_DUE
            MOV BX, 10000
            DIV BX
            ADD AL, 30H
            MOV BYTE PTR [DUE + 0], AL
            MOV AX, DX
            MOV DX, 0
            MOV BX, 100
            DIV BX
            MOV BL, 10
            DIV BL
            ADD AL, 30H
            MOV BYTE PTR [DUE + 1], AL
            ADD AH, 30H
            MOV BYTE PTR [DUE + 2], AH
            MOV AX, DX
            DIV BL
            ADD AL, 30H
            MOV BYTE PTR [DUE + 3], AL
            ADD AH, 30H
            MOV BYTE PTR [DUE + 4], AH
            MOV AH, 09H
            LEA DX, DUE_TEXT
            INT 21H

            ;-------------------->print current due
            MOV AH, 02H
            CMP REAL_DUE, 100
            JB PRINT_DUE_ONES
            CMP [DUE + 0], 30H
            JE OMIT_DUE_THOUSANDS
                MOV DL, [DUE + 0]
                INT 21H
            OMIT_DUE_THOUSANDS:
            CMP REAL_DUE, 1000
            JB OMIT_DUE_HUNDREDS
                MOV DL, [DUE + 1]
                INT 21H
            OMIT_DUE_HUNDREDS:
                MOV DL, [DUE + 2]
                INT 21H
            PRINT_DUE_ONES:
            MOV DL, [DUE + 3]
            INT 21H
            MOV DL, "."
            INT 21H
            MOV DL, [DUE + 4]
            INT 21H
            MOV DL, "0"
            INT 21H
            CMP DI, 1
        JE JMP_RESUME_FINISH_PAY_DUE

        PAYMENT_FUNCTION:
        ;----------------------------->print payment instructions, "Enter payment (RM): "
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 01H
        MOV DL, 30H
        INT 10H
        MOV AH, 09H
        LEA DX, PAYMENT_INSTRUCTIONS_1
        INT 21H
        LEA DX, PAYMENT_INSTRUCTIONS_2
        INT 21H        
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 06H
        MOV DL, 00H
        INT 10H
        MOV AH, 09H
        LEA DX, PAYMENT_TEXT
        INT 21H
        CMP BL, 2
        JNE REPRINT_PAYMENT
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 08H
        MOV DL, 00H
        INT 10H
        MOV AH, 09H
        LEA DX, PAYMENT_TEXT
        INT 21H

        ;---------------------------------->request payment input, number by number, along with validation
        REPRINT_PAYMENT:
        MOV CX, 5
        MOV SI, 0
        MOV BL, 0
        PAYMENT_INPUT:
            MOV AH, 01H
            INT 21H
            CMP AL, 30H
            JB INVALID_PAYMENT_FLAG
            CMP AL, 39H
            JA INVALID_PAYMENT_FLAG
            RESUME_PAYMENT_INPUT_1:
            SUB AL, 30H
            MOV BYTE PTR [PAYMENT + SI], AL
            INC SI
            CMP CX, 2
            JE PRINT_DECIMAL_POINT
            RESUME_PAYMENT_INPUT_2:
        LOOP PAYMENT_INPUT
        MOV AH, 02H
        MOV DL, "0"
        INT 21H
        CMP BL, 1
        JE PAYMENT_REPRINT
    JMP PAYMENT_CALCULATION

    JMP_RESUME_FINISH_PAY_DUE:
        JMP RESUME_FINISH_PAY_DUE

    INVALID_PAYMENT_FLAG:
        MOV BL, 1
    JMP RESUME_PAYMENT_INPUT_1

    ;------------------------->reprint decimal point of previous payment input
    PRINT_DECIMAL_POINT:
        MOV AH, 02H
        MOV DL, "."
        INT 21H
    JMP RESUME_PAYMENT_INPUT_2

    ;------------------------>due = due - payment  
    PAYMENT_CALCULATION:
        MOV AX, [PAYMENT + 0]
        MOV AH, 0
        MOV BX, 10000
        MUL BX
        MOV CX, AX
        MOV AX, [PAYMENT + 1]
        MOV AH, 0
        MOV BX, 1000
        MUL BX
        ADD AX, CX
        MOV CX, AX
        MOV AX, [PAYMENT + 2]
        MOV AH, 0
        MOV BX, 100
        MUL BX
        ADD AX, CX
        MOV CX, AX
        MOV AX, [PAYMENT + 3]
        MOV AH, 0
        MOV BX, 10
        MUL BX
        ADD AX, CX
        MOV CX, AX
        MOV AX, [PAYMENT + 4]
        MOV AH, 0
        ADD AX, CX
        CMP AX, REAL_DUE
        JA PAYMENT_REPRINT
        MOV CX, AX
        MOV AX, REAL_DUE
        SUB AX, CX
        MOV REAL_DUE, AX
        JMP FINISH_PAY_DUE

    PAYMENT_REPRINT:
        ;--------------------------->reprint previous payment input
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 07H
        MOV DL, 14H
        INT 10H
        MOV CX, 5
        MOV SI, 0
        PRINT_PAYMENT:
            MOV AX, [PAYMENT + SI]
            ADD AL, 30H
            MOV AH, 02H
            MOV DL, AL
            INT 21H
            CMP CX, 2
            JNE RESUME_PRINT_PAYMENT
                MOV DL, "."
                INT 21H
            RESUME_PRINT_PAYMENT:
            INC SI
        LOOP PRINT_PAYMENT

        ;------------------------------->print appropriate error messages
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0800H
        MOV DX, 184FH
        INT 10H
        MOV AH, 09H
        CMP BL, 1
        JNE RESUME_PAYMENT_REPRINT
            LEA DX, INVALID_PAYMENT_TEXT
            INT 21H
            MOV BL, 2
            JMP PAYMENT_FUNCTION
        RESUME_PAYMENT_REPRINT:
        LEA DX, OVERPAY_TEXT
        INT 21H
        MOV BL, 2
    JMP PAYMENT_FUNCTION

    ;-------------->initialisation to update due amount
    FINISH_PAY_DUE:
        MOV AX, 0600H
        MOV BH, 07H
        MOV CX, 0119H
        MOV DX, 012FH
        INT 10H
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 00H
        MOV DL, 00H
        INT 10H
        MOV DI, 1
    JMP CURRENT_DUE

    ;--------------------->finish payment function    
    RESUME_FINISH_PAY_DUE:
        MOV AH, 02H
        MOV BH, 00H
        MOV DH, 09H
        MOV DL, 00H
        INT 10H
        MOV AH, 09H
        LEA DX, EXIT
        INT 21H
        MOV AH, 07H
        INT 21H
    JMP MENU
        
    FINISH:
    ;------------>clear full screen
    MOV AX, 0600H
    MOV BH, 07H
    MOV CX, 0000H
    MOV DX, 184FH
    INT 10H
    MOV AH, 02H
    MOV BH, 00
    MOV DH, 00
    MOV DL, 00
    INT 10H

    ;----------------->print "Thank you for using the Food Ingredient Restocking System!"
    MOV AH, 09H
    LEA DX, FINAL_EXIT
    INT 21H

    MOV AH, 4CH
    INT 21H
    
MAIN ENDP
END MAIN