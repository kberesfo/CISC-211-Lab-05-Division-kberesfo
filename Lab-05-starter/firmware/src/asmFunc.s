/*** asmFunc.s   ***/
/* Tell the assembler to allow both 16b and 32b extended Thumb instructions */
.syntax unified

#include <xc.h>

/* Tell the assembler that what follows is in data memory    */
.data
.align
@ Define the globals so that the C code can access them
/* define and initialize global variables that C can access */
/* create a string */
.global nameStr
.type nameStr,%gnu_unique_object
    
/*** STUDENTS: Change the next line to your name!  **/
nameStr: .asciz "Kiernan Beresford"  

.align   /* realign so that next mem allocations are on word boundaries */
 
/* initialize a global variable that C can access to print the nameStr */
.global nameStrPtr
.type nameStrPtr,%gnu_unique_object
nameStrPtr: .word nameStr   /* Assign the mem loc of nameStr to nameStrPtr */
 
/* define and initialize global variables that C can access */

.global dividend,divisor,quotient,mod,we_have_a_problem
.type dividend,%gnu_unique_object
.type divisor,%gnu_unique_object
.type quotient,%gnu_unique_object
.type mod,%gnu_unique_object
.type we_have_a_problem,%gnu_unique_object

/* NOTE! These are only initialized ONCE, right before the program runs.
 * If you want these to be 0 every time asmFunc gets called, you must set
 * them to 0 at the start of your code!
 */
dividend:          .word     0  
divisor:           .word     0  
quotient:          .word     0  
mod:               .word     0 
we_have_a_problem: .word     0

 /* Tell the assembler that what follows is in instruction memory    */
.text
.align

    
/********************************************************************
function name: asmFunc
function description:
     output = asmFunc ()
     
where:
     output: 
     
     function description: The C call ..........
     
     notes:
        None
          
********************************************************************/    
.global asmFunc
.type asmFunc,%function
asmFunc:   

    /* save the caller's registers, as required by the ARM calling convention */
    push {r4-r11,LR}
 
    
    /** note to profs: asmFunc.s solution is in Canvas at:
     *    Canvas Files->
     *        Lab Files and Coding Examples->
     *            Lab 5 Division
     * Use it to test the C test code */
    
    /*** STUDENTS: Place your code BELOW this line!!! **************/
    /** Step 2-3 **/
    /*load mem addr for dividend*/
    LDR r2, =dividend;
    /*store value of r0 into dividend*/
    STR r0, [r2];
    /*load mem addr for divisor*/
    LDR r2, =divisor;
    /*store value of r1 into divisor*/
    STR r1, [r2];
    
    /** Step 4 **/
    /* load the value 0 into r3 */
    LDR r3, =0;
    /* load mem addr for quotient*/
    LDR r2, =quotient;
    /* store the value 0 into quotient*/
    STR r3, [r2];
    /* load mem addr for mod */
    LDR r2, =mod;
    /* store the value 0 into mod */
    STR r3, [r2];
    
    /** Steps 5-6 **/
    /* check if r0 == 0 */
    CMP r0, r3;
    BEQ problem_branch;
    /* check if r1 == 0 */
    CMP r1, r3;
    BEQ problem_branch;
    
    /** Steps 7-8 part 1  **/
    /* load quotient addr */
    LDR r4, =quotient;
    /* load value from quotient it should be 0 */
    LDR r4, [r4];
    /* copy the value of r0 into r5 */
    MOV r5, r0;
    /* i know i don't need a branch but... */
    B subtract_loop;
    
subtract_loop:
    /** Steps 7-8 part 2 **/
    /* check if r1 is equal to the remaining amount (r5) */
    CMP r5, r1;
    /* if current mod is less than divisor (r1) */
    BLO result_branch;
    /* subtract divisor (r1) from current mod (r5) */
    SUB r5, r5, r1;
    /* increment counter by 1 */
    ADDS r4, r4, 1;
    /* repeat loop */
    B subtract_loop;
    
result_branch:
    /** Steps 9-13 **/
    /* load mem addr for quotient */
    LDR r2, =quotient;
    /* store the current counter into quotient */
    STR r4, [r2];
    /* load mem addr for mod */
    LDR r2, =mod;
    /* store the current remainder into mod */
    STR r5, [r2];
    /* load mem addr for we_have_a_problem */
    LDR r2, =we_have_a_problem;
    /* load the value 0 into r3 */
    LDR r3, =0;
    /* store the value 0 into we_have_a_problem */
    STR r3, [r2]
    /* load the addr of quotient into r0 */
    LDR r0, =quotient
    /* branch to done */
    B done
    
problem_branch:
    /* load mem addr for we_have_a_problem */
    LDR r5, =we_have_a_problem;
    /* store the value 1 into r6 */
    LDR r6, =1;
    /* store 1 into we_have_a_problem */
    STR r6, [r5];
    /* load the mem addr of quotient into r0 */
    LDR r0, =quotient;
    /* branch to done */
    B done;
    /*** STUDENTS: Place your code ABOVE this line!!! **************/

done:    
    /* restore the caller's registers, as required by the 
     * ARM calling convention 
     */
    mov r0,r0 /* these are do-nothing lines to deal with IDE mem display bug */
    mov r0,r0 /* this is a do-nothing line to deal with IDE mem display bug */

screen_shot:    pop {r4-r11,LR}

    mov pc, lr	 /* asmFunc return to caller */
   

/**********************************************************************/   
.end  /* The assembler will not process anything after this directive!!! */
           




