# int y = 2653;
# int foo()
# {
# short x = 32;
# return bar(&x);
# }

.data
    .align 2    # Alinhamento da global y
    y: .word 2653   # Variável global y inicializada em .data

.text
.align 2
.globl foo, y

foo:
    addi sp, sp, -16    # Armazena espaço no sp para empilhar o que deve ser salvo
    sw ra, 12(sp)    # Salva o ra para não perdê-lo na chamada da rotina
    li t0, 32   # short x = 32
    sh t0, 8(sp)    # Salva o short x antes de chamar a rotina     
    addi a0, sp, 8   # a0 = &t0 = &x que está em 8(sp)
    jal bar # Pula para a rotina bar 
    lw ra, 12(sp)    # Recupera o ra após voltar da rotina
    addi sp, sp, 16 # Desempilha o sp
    ret # O return de bar já está em a0, basta retornar para quem chamou foo