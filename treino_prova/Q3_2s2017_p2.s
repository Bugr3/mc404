.text
.globl foo, bar

foo:
    addi sp, sp, -16
    sw s0, 0(sp)
    sw ra, 4(sp)
    add s0, a0, a1
    jal ra, bar
    add a0, a0, s0
    lw ra, 4(sp)
    lw s0, 0(sp)
    addi sp, sp, 16
    ret