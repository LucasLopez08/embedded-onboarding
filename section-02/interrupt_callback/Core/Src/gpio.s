// DO NOT edit below
.syntax unified
.thumb
// DO NOT edit above

// FIND IN DATASHEET REGISTER MAP
.equ RCC_BASE,       0x40021000                // RCC base address
.equ RCC_AHBENR,     RCC_BASE + 0x14     // AHB Peripheral enable register
.equ GPIO_MODER,     0x00                // GPIO mode register offset
.equ GPIO_ODR,       0x14                // GPIO output data register offset

.global my_gpio_init
.global my_gpio_toggle
.global my_hal_delay

// !!! dont be afraid to look at the C implementation for help !!!
// dont over think it!! nothing is here to trick you !!

.thumb_func
my_gpio_init:
    push {r4-r6}
    ldr r3, =RCC_AHBENR                        // We have to enable some clock thing to init GPIOs
    ldr r4, [r3]
    movs r5, #1
    lsls r5, r5, #17
    orrs r4, r5             // Find the correct bit position to enable the RCC
    str r4, [r3]

    // r0: port base, r1: pin, r2: mode
    lsls r3, r1, #1
    movs r4, #3
    lsls r4, r4, r3

    ldr r5, [r0, #GPIO_MODER]                  // what register are we modifying to set the mode?
    bics r5, r4
    movs r6, r2
    lsls r6, r6, r3
    orrs r5, r6
    str r5, [r0, #GPIO_MODER]                  // write back to the what register

    pop {r4-r6}
    bx lr                                 // branch link register

.thumb_func
my_gpio_toggle:
    // r0 = port base
    // r1 = pin number

    ldr r2, [r0, #GPIO_ODR]                  // read output data register
    movs r3, #1               
    lsls r3, r3, r1                      // create bitmask for pin using bit shift
    eors r2, r2, r3                      // what logic element toggles something?
    str r2, [r0, #GPIO_ODR]                  // write back to what register?

    bx lr                               // branch link register = return to caller

.thumb_func
my_hal_delay:
    // r0 = delay in ms
    cmp r0, #0
    beq delay_done

ms:
    ldr r1, = 12000                       // adjust based on system clock frq  [CONSTANT]

cnt:
    subs r1, r1, #1                      // count down or count up? which instruction mnemonic supports that?
    bne cnt                             // loop until done, what branch condition do we want?

    subs r0, r0, #1
    bne ms       

delay_done:
    bx lr
