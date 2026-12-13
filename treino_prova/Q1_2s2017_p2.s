.text
.globl aluno_t, atualiza_registro

atualiza_registro:  # unsigned int(struct aluno_t* aluno, unsigned int ano) -> unsigned int ingresso (ano de ingresso que já estava presente na struct)
    lw a2, 132(a0)  # Tem que ser 132 pois tem alinhamento de 4 em 4 bytes e 130 % 4 != 0    
    sw a1, 132(a0)
    mv a0, a2
    ret 