.data
.align 2
debug_ativo: .word 0 #1 pra testar com 2 casas vazias

matriz: .space 162 #2 bytes por casa (valor e bloqueio)
flags_linhas: .space 9
flags_colunas: .space 9
flags_blocos: .space 9
recado_codigo: .word 0

matriz_exemplo:
    .byte 9, 0, 4, 0, 2, 1, 8, 0, 1, 0, 7, 0, 5, 0, 3, 0, 6, 0
    .byte 1, 0, 7, 0, 8, 0, 6, 0, 5, 1, 3, 0, 4, 0, 2, 0, 9, 0
    .byte 3, 0, 5, 0, 6, 0, 9, 0, 4, 0, 2, 0, 1, 0, 7, 0, 8, 1
    .byte 8, 0, 2, 0, 5, 0, 3, 0, 9, 0, 4, 0, 7, 0, 6, 0, 1, 0
    .byte 6, 0, 1, 0, 3, 1, 7, 0, 8, 0, 5, 0, 9, 0, 4, 0, 2, 0
    .byte 4, 0, 9, 0, 7, 0, 1, 0, 2, 1, 6, 0, 8, 0, 5, 1, 3, 0
    .byte 2, 0, 3, 0, 1, 0, 0, 0, 7, 0, 9, 1, 6, 0, 8, 0, 4, 0
    .byte 5, 0, 8, 0, 4, 0, 2, 0, 6, 0, 1, 0, 3, 0, 9, 0, 7, 0
    .byte 0, 0, 6, 0, 9, 1, 4, 0, 3, 0, 8, 0, 2, 0, 1, 1, 5, 0

.align 2
lista_inicios: .word inicio_jogo_0, inicio_jogo_1, inicio_jogo_2, inicio_jogo_3, inicio_jogo_4, inicio_jogo_5, inicio_jogo_6, inicio_jogo_7, inicio_jogo_8, inicio_jogo_9

inicio_jogo_0:
    .byte 0, 0, 4, 1, 8, 1, 0, 0, 5, 1, 3, 1, 0, 0, 2, 1, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 8, 1, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 5, 1, 0, 0, 0, 0, 0, 0, 8, 1, 4, 1, 0, 0
    .byte 0, 0, 0, 0, 2, 1, 3, 1, 0, 0, 5, 1, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 7, 1, 5, 1, 0, 0
    .byte 5, 1, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 1, 0, 0
    .byte 1, 1, 0, 0, 4, 1, 5, 1, 3, 1, 6, 1, 2, 1, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 8, 1, 0, 0, 4, 1, 3, 1, 0, 0

inicio_jogo_1:
    .byte 0, 0, 3, 1, 0, 0, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 9, 1, 0, 0, 0, 0, 2, 1, 8, 1, 0, 0, 0, 0
    .byte 2, 1, 0, 0, 0, 0, 8, 1, 6, 1, 9, 1, 4, 1, 7, 1, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 1, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 9, 1, 7, 1, 0, 0, 0, 0, 1, 1, 0, 0, 2, 1, 6, 1
    .byte 0, 0, 0, 0, 4, 1, 0, 0, 0, 0, 3, 1, 0, 0, 5, 1, 0, 0
    .byte 9, 1, 0, 0, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 6, 1, 0, 0, 5, 1, 8, 1, 0, 0, 4, 1, 9, 1
    .byte 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 7, 1, 2, 1, 0, 0, 0, 0

inicio_jogo_2:
    .byte 0, 0, 0, 0, 0, 0, 7, 1, 0, 0, 0, 0, 0, 0, 3, 1, 0, 0
    .byte 8, 1, 6, 1, 0, 0, 0, 0, 2, 1, 3, 1, 0, 0, 1, 1, 9, 1
    .byte 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 1
    .byte 5, 1, 0, 0, 1, 1, 0, 0, 0, 0, 9, 1, 4, 1, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 6, 1, 0, 0, 0, 0, 5, 1, 3, 1, 0, 0, 0, 0
    .byte 0, 0, 4, 1, 0, 0, 0, 0, 6, 1, 0, 0, 5, 1, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 8, 1, 0, 0, 0, 0, 0, 0, 9, 1, 4, 1, 0, 0
    .byte 6, 1, 0, 0, 5, 1, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 3, 1, 0, 0, 9, 1, 0, 0, 6, 1, 0, 0, 2, 1, 0, 0

inicio_jogo_3:
    .byte 2, 1, 0, 0, 3, 1, 4, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 7, 1, 0, 0, 0, 0, 0, 0, 3, 1, 2, 1, 4, 1
    .byte 0, 0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 6, 1, 0, 0, 0, 0
    .byte 7, 1, 0, 0, 0, 0, 5, 1, 2, 1, 0, 0, 0, 0, 0, 0, 6, 1
    .byte 5, 1, 0, 0, 2, 1, 7, 1, 0, 0, 0, 0, 0, 0, 8, 1, 3, 1
    .byte 0, 0, 0, 0, 9, 1, 0, 0, 0, 0, 0, 0, 7, 1, 0, 0, 0, 0
    .byte 0, 0, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 1, 0, 0
    .byte 9, 1, 0, 0, 1, 1, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 2, 1, 9, 1, 0, 0, 7, 1

inicio_jogo_4:
    .byte 0, 0, 3, 1, 0, 0, 8, 1, 7, 1, 0, 0, 9, 1, 0, 0, 0, 0
    .byte 0, 0, 9, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1
    .byte 0, 0, 8, 1, 0, 0, 1, 1, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0
    .byte 9, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 0, 0, 3, 1, 2, 1, 0, 0
    .byte 5, 1, 1, 1, 2, 1, 0, 0, 4, 1, 7, 1, 0, 0, 0, 0, 8, 1
    .byte 0, 0, 6, 1, 0, 0, 7, 1, 1, 1, 0, 0, 5, 1, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 1, 1, 0, 0, 8, 1, 0, 0, 0, 0, 0, 0, 9, 1
    .byte 0, 0, 2, 1, 7, 1, 0, 0, 9, 1, 0, 0, 0, 0, 0, 0, 3, 1

inicio_jogo_5:
    .byte 0, 0, 6, 1, 0, 0, 0, 0, 0, 0, 3, 1, 0, 0, 0, 0, 2, 1
    .byte 0, 0, 4, 1, 0, 0, 7, 1, 0, 0, 0, 0, 3, 1, 1, 1, 0, 0
    .byte 5, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1
    .byte 6, 1, 0, 0, 0, 0, 3, 1, 7, 1, 9, 1, 5, 1, 0, 0, 0, 0
    .byte 1, 1, 0, 0, 0, 0, 2, 1, 0, 0, 5, 1, 0, 0, 8, 1, 0, 0
    .byte 9, 1, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, 2, 1, 3, 1, 0, 0
    .byte 4, 1, 0, 0, 0, 0, 9, 1, 0, 0, 2, 1, 8, 1, 0, 0, 0, 0
    .byte 0, 0, 5, 1, 0, 0, 0, 0, 0, 0, 7, 1, 0, 0, 0, 0, 0, 0

inicio_jogo_6:
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 1
    .byte 0, 0, 2, 1, 4, 1, 9, 1, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 6, 1, 0, 0, 3, 1, 0, 0, 0, 0, 0, 0, 8, 1, 1, 1
    .byte 0, 0, 5, 1, 0, 0, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 1, 1, 6, 1, 0, 0, 0, 0, 2, 1, 0, 0, 7, 1, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 3, 1, 5, 1, 4, 1, 0, 0
    .byte 8, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0
    .byte 0, 0, 9, 1, 2, 1, 0, 0, 7, 1, 1, 1, 3, 1, 0, 0, 0, 0
    .byte 0, 0, 3, 1, 0, 0, 0, 0, 4, 1, 0, 0, 0, 0, 1, 1, 0, 0

inicio_jogo_7:
    .byte 0, 0, 6, 1, 3, 1, 5, 1, 0, 0, 8, 1, 0, 0, 0, 0, 7, 1
    .byte 9, 1, 4, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 3, 1, 0, 0
    .byte 0, 0, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1
    .byte 5, 1, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 1, 0, 0, 8, 1
    .byte 0, 0, 1, 1, 6, 1, 4, 1, 0, 0, 9, 1, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 1, 0, 0, 0, 0, 1, 1
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 7, 1, 0, 0, 8, 1, 0, 0, 3, 1
    .byte 6, 1, 3, 1, 1, 1, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 6, 1, 0, 0, 0, 0

inicio_jogo_8:
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 0, 0, 0, 0
    .byte 0, 0, 8, 1, 7, 1, 6, 1, 9, 1, 4, 1, 1, 1, 0, 0, 0, 0
    .byte 0, 0, 4, 1, 0, 0, 0, 0, 0, 0, 3, 1, 0, 0, 0, 0, 6, 1
    .byte 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 4, 1, 0, 0, 8, 1, 5, 1, 0, 0, 6, 1, 0, 0
    .byte 0, 0, 0, 0, 8, 1, 3, 1, 0, 0, 0, 0, 7, 1, 0, 0, 2, 1
    .byte 0, 0, 0, 0, 6, 1, 4, 1, 0, 0, 0, 0, 5, 1, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 3, 1, 2, 1, 5, 1, 9, 1, 0, 0, 0, 0, 0, 0
    .byte 4, 1, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 1, 7, 1

inicio_jogo_9:
    .byte 8, 1, 5, 1, 0, 0, 6, 1, 0, 0, 7, 1, 2, 1, 0, 0, 4, 1
    .byte 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 1
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 2, 1, 0, 0, 9, 1, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 1, 0, 0, 2, 1, 0, 0
    .byte 0, 0, 0, 0, 1, 1, 7, 1, 3, 1, 0, 0, 8, 1, 0, 0, 0, 0
    .byte 2, 1, 8, 1, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 0, 0, 7, 1
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 1, 9, 1, 0, 0
    .byte 0, 0, 0, 0, 5, 1, 2, 1, 7, 1, 0, 0, 1, 1, 0, 0, 0, 0
    .byte 4, 1, 0, 0, 7, 1, 3, 1, 0, 0, 0, 0, 0, 0, 8, 1, 0, 0

quebra_linha: .asciiz "\n"
cabecalho_colunas: .asciiz "    1  2  3   4  5  6   7  8  9\n"
separador_blocos: .asciiz "  ###############################\n"
prompt_linha: .asciiz "Linha (1-9): "
prompt_coluna: .asciiz "Coluna (1-9): "
prompt_valor: .asciiz "Valor (0-9, 0 apaga): "
mensagem_invalida: .asciiz "Coordenadas devem ser de 1 a 9 e valor de 0 a 9.\n"
separador_rodadas: .asciiz "\n####################################\n"
rotulo_recado: .asciiz "Recado: "
recado_posicao_bloqueada: .asciiz "Posicao bloqueada."
texto_concluido: .asciiz "Sudoku completo! Voce ganhou.\n"
rotulo_linhas_repetidas: .asciiz "Linhas com repetidos: "
rotulo_colunas_repetidas: .asciiz "Colunas com repetidos: "
rotulo_blocos_repetidos: .asciiz "Blocos 3x3 com repetidos: "
prompt_reiniciar: .asciiz "Reiniciar? (1=sim, 0=nao): "

inicio_blocos: .byte 0, 3, 6,  27, 30, 33,  54, 57, 60

#1 pro lado, 9 pra baixo
casas_linha:  .byte 0, 1, 2,  3, 4, 5,  6, 7, 8
casas_coluna: .byte 0, 9, 18,  27, 36, 45,  54, 63, 72
casas_bloco:  .byte 0, 1, 2,  9, 10, 11,  18, 19, 20
vistos: .space 10 #só usa os índices de 1 a 9

.text
.globl main
main:
    jal carregar_tabuleiro
    sw $zero, recado_codigo

ciclo_jogo:
    jal imprimir_matriz

    li $s0, 0
verificar_repetidos:
    mul $a0, $s0, 9
    la $a1, casas_linha
    jal tem_repetido
    sb $v0, flags_linhas($s0)

    move $a0, $s0
    la $a1, casas_coluna
    jal tem_repetido
    sb $v0, flags_colunas($s0)

    lb $a0, inicio_blocos($s0)
    la $a1, casas_bloco
    jal tem_repetido
    sb $v0, flags_blocos($s0)

    addi $s0, $s0, 1
    blt $s0, 9, verificar_repetidos

    jal verificar_completo
    move $s3, $v0
    beq $s3, $zero, imprimir_status
    li $v0, 4
    la $a0, texto_concluido
    syscall

imprimir_status:
    la $a0, rotulo_linhas_repetidas
    la $a1, flags_linhas
    jal imprimir_repetidos

    la $a0, rotulo_colunas_repetidas
    la $a1, flags_colunas
    jal imprimir_repetidos

    la $a0, rotulo_blocos_repetidos
    la $a1, flags_blocos
    jal imprimir_repetidos

    jal imprimir_recado
    beq $s3, $zero, pedir_jogada

    la $a0, prompt_reiniciar
    jal ler_inteiro
    beq $v0, 1, main
    li $v0, 10
    syscall

pedir_jogada:
    la $a0, prompt_linha
    jal ler_inteiro
    move $s0, $v0

    la $a0, prompt_coluna
    jal ler_inteiro
    move $s1, $v0

    la $a0, prompt_valor
    jal ler_inteiro
    move $s2, $v0

    blt $s0, 1, entrada_invalida
    bgt $s0, 9, entrada_invalida
    blt $s1, 1, entrada_invalida
    bgt $s1, 9, entrada_invalida
    blt $s2, 0, entrada_invalida
    bgt $s2, 9, entrada_invalida

    addi $s0, $s0, -1 #na matriz começa em 0
    addi $s1, $s1, -1
    mul $t0, $s0, 9
    add $t0, $t0, $s1
    mul $t0, $t0, 2

    la $t1, matriz
    add $t1, $t1, $t0
    lb $t2, 1($t1)
    bne $t2, $zero, jogada_bloqueada
    sb $s2, 0($t1)
    j ciclo_jogo

jogada_bloqueada:
    li $t0, 1
    sw $t0, recado_codigo
    j ciclo_jogo

entrada_invalida:
    li $v0, 4
    la $a0, mensagem_invalida
    syscall
    j ciclo_jogo

ler_inteiro:
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    jr $ra

carregar_tabuleiro:
    la $t0, matriz_exemplo
    lw $t1, debug_ativo
    bne $t1, $zero, copiar_tabuleiro

    li $v0, 42
    li $a0, 0
    li $a1, 10
    syscall #sorteia de 0 a 9 em $a0
    mul $t1, $a0, 4 #4 bytes por endereço
    lw $t0, lista_inicios($t1)

copiar_tabuleiro:
    li $t1, 0
copiar_byte:
    lb $t2, 0($t0)
    sb $t2, matriz($t1)
    addi $t0, $t0, 1
    addi $t1, $t1, 1
    blt $t1, 162, copiar_byte
    jr $ra

tem_repetido:
    li $t0, 1
limpar_vistos:
    sb $zero, vistos($t0)
    addi $t0, $t0, 1
    blt $t0, 10, limpar_vistos

    li $t0, 0
conferir_casa:
    lb $t1, 0($a1)
    add $t1, $a0, $t1 #primeira casa + deslocamento
    mul $t1, $t1, 2
    lb $t2, matriz($t1)
    beq $t2, $zero, proxima_casa

    lb $t3, vistos($t2)
    bne $t3, $zero, repetido
    li $t3, 1
    sb $t3, vistos($t2)

proxima_casa:
    addi $a1, $a1, 1
    addi $t0, $t0, 1
    blt $t0, 9, conferir_casa
    li $v0, 0
    jr $ra
repetido:
    li $v0, 1
    jr $ra

verificar_completo:
    li $t0, 0
verificar_casas:
    lb $t1, matriz($t0)
    beq $t1, $zero, sudoku_incompleto
    addi $t0, $t0, 2
    blt $t0, 162, verificar_casas

    li $t0, 0
verificar_flags:
    lb $t1, flags_linhas($t0)
    bne $t1, $zero, sudoku_incompleto
    lb $t1, flags_colunas($t0)
    bne $t1, $zero, sudoku_incompleto
    lb $t1, flags_blocos($t0)
    bne $t1, $zero, sudoku_incompleto
    addi $t0, $t0, 1
    blt $t0, 9, verificar_flags
    li $v0, 1
    jr $ra
sudoku_incompleto:
    li $v0, 0
    jr $ra

imprimir_repetidos:
    li $v0, 4
    syscall
    li $t0, 1
imprimir_marcacao:
    lb $t1, 0($a1)
    beq $t1, $zero, proxima_marcacao
    li $v0, 1
    move $a0, $t0
    syscall
    li $v0, 11
    li $a0, ' '
    syscall
proxima_marcacao:
    addi $a1, $a1, 1
    addi $t0, $t0, 1
    blt $t0, 10, imprimir_marcacao
    li $v0, 4
    la $a0, quebra_linha
    syscall
    jr $ra

imprimir_recado:
    li $v0, 4
    la $a0, rotulo_recado
    syscall
    lw $t0, recado_codigo
    beq $t0, $zero, fim_recado
    la $a0, recado_posicao_bloqueada
    syscall
    sw $zero, recado_codigo
fim_recado:
    la $a0, quebra_linha
    syscall
    jr $ra

imprimir_matriz:
    li $v0, 4
    la $a0, separador_rodadas
    syscall
    la $a0, cabecalho_colunas
    syscall
    la $a0, separador_blocos
    syscall

    la $t0, matriz
    li $t1, 1
imprimir_linha:
    li $v0, 1
    move $a0, $t1
    syscall
    li $v0, 11
    li $a0, ' '
    syscall
    li $a0, '#'
    syscall

    li $t2, 1
imprimir_casa:
    lb $t3, 0($t0)
    lb $t4, 1($t0)

    li $t5, ' '
    beq $t4, $zero, imprimir_esquerda
    li $t5, '*'
imprimir_esquerda:
    move $a0, $t5
    syscall

    li $a0, '_'
    beq $t3, $zero, imprimir_valor
    addi $a0, $t3, '0' #passa pra ascii
imprimir_valor:
    syscall
    move $a0, $t5
    syscall

    beq $t2, 3, imprimir_barra
    beq $t2, 6, imprimir_barra
    bne $t2, 9, proxima_coluna
imprimir_barra:
    li $a0, '#'
    syscall
proxima_coluna:
    addi $t0, $t0, 2
    addi $t2, $t2, 1
    blt $t2, 10, imprimir_casa

    li $a0, '\n'
    syscall
    beq $t1, 3, imprimir_separador
    bne $t1, 6, proxima_linha
imprimir_separador:
    li $v0, 4
    la $a0, separador_blocos
    syscall
proxima_linha:
    addi $t1, $t1, 1
    blt $t1, 10, imprimir_linha
    jr $ra
