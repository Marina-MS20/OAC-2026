


.data
.align 2

debug_ativo: .word 0


matriz: .space 162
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

.text
.globl main
main:
    sw     $zero, recado_codigo             # grava o valor de $zero na memória no endereço de recado_codigo (palavra)

    la     $t0, matriz                      # $t0 recebe o endereço de matriz
    li     $t1, 81                          # $t1 recebe o valor imediato 81

inicializar_matriz:
    sb     $zero, 0($t0)                    # grava o valor de $zero na memória; endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    sb     $zero, 1($t0)                    # grava o valor de $zero na memória; endereço calculado pelo deslocamento 1 bytes somado ao endereço de $t0
    addi   $t0, $t0, 2                      # $t0 recebe a soma de $t0 com o valor 2
    addi   $t1, $t1, -1                     # $t1 recebe a soma de $t1 com o valor -1
    bgtz   $t1, inicializar_matriz          # compara $t1 com zero e salta se for maior


    lw     $t0, debug_ativo                 # $t0 recebe o palavra lido da memória no endereço de debug_ativo
    bne    $t0, $zero, usar_exemplo         # compara $t0 com $zero e salta se forem diferentes
    jal    carregar_inicio_sorteado         # salta para carregar_inicio_sorteado e guarda o endereço de retorno em $ra
    j      ciclo_jogo                       # salta para o rótulo ciclo_jogo
usar_exemplo:
    jal    carregar_exemplo                 # salta para carregar_exemplo e guarda o endereço de retorno em $ra

ciclo_jogo:
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, separador_rodadas           # $a0 recebe o endereço de separador_rodadas
    syscall
    jal    imprimir_matriz                  # salta para imprimir_matriz e guarda o endereço de retorno em $ra
    jal    verificar_repetidos              # salta para verificar_repetidos e guarda o endereço de retorno em $ra
    jal    verificar_completo               # salta para verificar_completo e guarda o endereço de retorno em $ra
    move   $s3, $v0                         # $s3 recebe o valor de $v0
    bne    $s3, $zero, jogo_completo        # compara $s3 com $zero e salta se forem diferentes
    j      imprimir_status                  # salta para o rótulo imprimir_status
jogo_completo:
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, texto_concluido             # $a0 recebe o endereço de texto_concluido
    syscall

imprimir_status:
    jal    imprimir_vetores_repeticao       # salta para imprimir_vetores_repeticao e guarda o endereço de retorno em $ra
    jal    imprimir_recado                  # salta para imprimir_recado e guarda o endereço de retorno em $ra
    beq    $s3, $zero, pedir_jogada         # compara $s3 com $zero e salta se forem iguais
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, prompt_reiniciar            # $a0 recebe o endereço de prompt_reiniciar
    syscall
    li     $v0, 5                           # $v0 recebe o valor imediato 5
    syscall
    beq    $v0, 1, main                     # compara $v0 com 1 e salta se forem iguais
    li     $v0, 10                          # $v0 recebe o valor imediato 10
    syscall

pedir_jogada:

    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, prompt_linha                # $a0 recebe o endereço de prompt_linha
    syscall
    li     $v0, 5                           # $v0 recebe o valor imediato 5
    syscall
    move   $s0, $v0                         # $s0 recebe o valor de $v0

    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, prompt_coluna               # $a0 recebe o endereço de prompt_coluna
    syscall
    li     $v0, 5                           # $v0 recebe o valor imediato 5
    syscall
    move   $s1, $v0                         # $s1 recebe o valor de $v0

    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, prompt_valor                # $a0 recebe o endereço de prompt_valor
    syscall
    li     $v0, 5                           # $v0 recebe o valor imediato 5
    syscall
    move   $s2, $v0                         # $s2 recebe o valor de $v0


    blt    $s0, 1, entrada_invalida         # compara $s0 com 1 e salta se $s0 for menor
    bgt    $s0, 9, entrada_invalida         # compara $s0 com 9 e salta se $s0 for maior
    blt    $s1, 1, entrada_invalida         # compara $s1 com 1 e salta se $s1 for menor
    bgt    $s1, 9, entrada_invalida         # compara $s1 com 9 e salta se $s1 for maior
    blt    $s2, 0, entrada_invalida         # compara $s2 com 0 e salta se $s2 for menor
    bgt    $s2, 9, entrada_invalida         # compara $s2 com 9 e salta se $s2 for maior


    addi   $t0, $s0, -1                     # $t0 recebe a soma de $s0 com o valor -1
    li     $t1, 9                           # $t1 recebe o valor imediato 9
    mul    $t0, $t0, $t1                    # $t0 recebe o produto de $t0 por $t1
    addi   $t1, $s1, -1                     # $t1 recebe a soma de $s1 com o valor -1
    add    $t0, $t0, $t1                    # $t0 recebe a soma de $t0 com $t1
    sll    $t0, $t0, 1                      # $t0 recebe $t0 deslocado 1 bits à esquerda
    la     $t1, matriz                      # $t1 recebe o endereço de matriz
    add    $t1, $t1, $t0                    # $t1 recebe a soma de $t1 com $t0


    lb     $t2, 1($t1)                      # $t2 recebe o byte lido da memória no endereço calculado pelo deslocamento 1 bytes somado ao endereço de $t1
    bne    $t2, $zero, jogada_bloqueada     # compara $t2 com $zero e salta se forem diferentes


    sb     $s2, 0($t1)                      # grava o valor de $s2 na memória; endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t1
    j      ciclo_jogo                       # salta para o rótulo ciclo_jogo

jogada_bloqueada:
    li     $t0, 1                           # $t0 recebe o valor imediato 1
    sw     $t0, recado_codigo               # grava o valor de $t0 na memória no endereço de recado_codigo (palavra)
    j      ciclo_jogo                       # salta para o rótulo ciclo_jogo

entrada_invalida:
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, mensagem_invalida           # $a0 recebe o endereço de mensagem_invalida
    syscall
    j      ciclo_jogo                       # salta para o rótulo ciclo_jogo


imprimir_recado:
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, rotulo_recado               # $a0 recebe o endereço de rotulo_recado
    syscall
    lw     $t0, recado_codigo               # $t0 recebe o palavra lido da memória no endereço de recado_codigo
    beq    $t0, 1, imprimir_recado_bloqueado # compara $t0 com 1 e salta se forem iguais
    j      fim_imprimir_recado              # salta para o rótulo fim_imprimir_recado
imprimir_recado_bloqueado:
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, recado_posicao_bloqueada    # $a0 recebe o endereço de recado_posicao_bloqueada
    syscall
fim_imprimir_recado:
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, quebra_linha                # $a0 recebe o endereço de quebra_linha
    syscall
    sw     $zero, recado_codigo             # grava o valor de $zero na memória no endereço de recado_codigo (palavra)
    jr     $ra                              # salta para o endereço guardado em $ra


verificar_repetidos:
    la     $t0, flags_linhas                # $t0 recebe o endereço de flags_linhas
    la     $t1, flags_colunas               # $t1 recebe o endereço de flags_colunas
    la     $t3, flags_blocos                # $t3 recebe o endereço de flags_blocos
    li     $t2, 9                           # $t2 recebe o valor imediato 9
limpar_flags:
    sb     $zero, 0($t0)                    # grava o valor de $zero na memória; endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    sb     $zero, 0($t1)                    # grava o valor de $zero na memória; endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t1
    sb     $zero, 0($t3)                    # grava o valor de $zero na memória; endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t3
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    addi   $t1, $t1, 1                      # $t1 recebe a soma de $t1 com o valor 1
    addi   $t3, $t3, 1                      # $t3 recebe a soma de $t3 com o valor 1
    addi   $t2, $t2, -1                     # $t2 recebe a soma de $t2 com o valor -1
    bgtz   $t2, limpar_flags                # compara $t2 com zero e salta se for maior

    li     $t0, 0                           # $t0 recebe o valor imediato 0
repetir_linha:
    li     $t1, 0                           # $t1 recebe o valor imediato 0
repetir_coluna_a:
    addi   $t2, $t1, 1                      # $t2 recebe a soma de $t1 com o valor 1
repetir_coluna_b:

    li     $t9, 9                           # $t9 recebe o valor imediato 9
    mul    $t7, $t0, $t9                    # $t7 recebe o produto de $t0 por $t9
    add    $t7, $t7, $t1                    # $t7 recebe a soma de $t7 com $t1
    sll    $t7, $t7, 1                      # $t7 recebe $t7 deslocado 1 bits à esquerda
    la     $t8, matriz                      # $t8 recebe o endereço de matriz
    add    $t7, $t7, $t8                    # $t7 recebe a soma de $t7 com $t8
    lb     $t4, 0($t7)                      # $t4 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t7


    li     $t9, 9                           # $t9 recebe o valor imediato 9
    mul    $t8, $t0, $t9                    # $t8 recebe o produto de $t0 por $t9
    add    $t8, $t8, $t2                    # $t8 recebe a soma de $t8 com $t2
    sll    $t8, $t8, 1                      # $t8 recebe $t8 deslocado 1 bits à esquerda
    la     $t9, matriz                      # $t9 recebe o endereço de matriz
    add    $t8, $t8, $t9                    # $t8 recebe a soma de $t8 com $t9
    lb     $t5, 0($t8)                      # $t5 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t8

    beq    $t4, $zero, proxima_comparacao   # compara $t4 com $zero e salta se forem iguais
    bne    $t4, $t5, proxima_comparacao     # compara $t4 com $t5 e salta se forem diferentes

    la     $t6, flags_linhas                # $t6 recebe o endereço de flags_linhas
    add    $t6, $t6, $t0                    # $t6 recebe a soma de $t6 com $t0
    li     $t9, 1                           # $t9 recebe o valor imediato 1
    sb     $t9, 0($t6)                      # grava o valor de $t9 na memória; endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t6

proxima_comparacao:
    addi   $t2, $t2, 1                      # $t2 recebe a soma de $t2 com o valor 1
    blt    $t2, 9, repetir_coluna_b         # compara $t2 com 9 e salta se $t2 for menor
    addi   $t1, $t1, 1                      # $t1 recebe a soma de $t1 com o valor 1
    blt    $t1, 8, repetir_coluna_a         # compara $t1 com 8 e salta se $t1 for menor
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    blt    $t0, 9, repetir_linha            # compara $t0 com 9 e salta se $t0 for menor


    li     $t0, 0                           # $t0 recebe o valor imediato 0
repetir_coluna:
    li     $t1, 0                           # $t1 recebe o valor imediato 0
repetir_linha_a:
    addi   $t2, $t1, 1                      # $t2 recebe a soma de $t1 com o valor 1
repetir_linha_b:
    li     $t9, 9                           # $t9 recebe o valor imediato 9
    mul    $t7, $t1, $t9                    # $t7 recebe o produto de $t1 por $t9
    add    $t7, $t7, $t0                    # $t7 recebe a soma de $t7 com $t0
    sll    $t7, $t7, 1                      # $t7 recebe $t7 deslocado 1 bits à esquerda
    la     $t8, matriz                      # $t8 recebe o endereço de matriz
    add    $t7, $t7, $t8                    # $t7 recebe a soma de $t7 com $t8
    lb     $t4, 0($t7)                      # $t4 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t7

    li     $t9, 9                           # $t9 recebe o valor imediato 9
    mul    $t8, $t2, $t9                    # $t8 recebe o produto de $t2 por $t9
    add    $t8, $t8, $t0                    # $t8 recebe a soma de $t8 com $t0
    sll    $t8, $t8, 1                      # $t8 recebe $t8 deslocado 1 bits à esquerda
    la     $t9, matriz                      # $t9 recebe o endereço de matriz
    add    $t8, $t8, $t9                    # $t8 recebe a soma de $t8 com $t9
    lb     $t5, 0($t8)                      # $t5 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t8

    beq    $t4, $zero, proxima_comparacao_coluna # compara $t4 com $zero e salta se forem iguais
    bne    $t4, $t5, proxima_comparacao_coluna # compara $t4 com $t5 e salta se forem diferentes

    la     $t6, flags_colunas               # $t6 recebe o endereço de flags_colunas
    add    $t6, $t6, $t0                    # $t6 recebe a soma de $t6 com $t0
    li     $t9, 1                           # $t9 recebe o valor imediato 1
    sb     $t9, 0($t6)                      # grava o valor de $t9 na memória; endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t6

proxima_comparacao_coluna:
    addi   $t2, $t2, 1                      # $t2 recebe a soma de $t2 com o valor 1
    blt    $t2, 9, repetir_linha_b          # compara $t2 com 9 e salta se $t2 for menor
    addi   $t1, $t1, 1                      # $t1 recebe a soma de $t1 com o valor 1
    blt    $t1, 8, repetir_linha_a          # compara $t1 com 8 e salta se $t1 for menor
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    blt    $t0, 9, repetir_coluna           # compara $t0 com 9 e salta se $t0 for menor


    li     $t0, 0                           # $t0 recebe o valor imediato 0
repetir_bloco:
    li     $t1, 0                           # $t1 recebe o valor imediato 0
comparar_celula_bloco_a:
    addi   $t2, $t1, 1                      # $t2 recebe a soma de $t1 com o valor 1
comparar_celula_bloco_b:
    li     $t9, 3                           # $t9 recebe o valor imediato 3
    div    $t0, $t9                         # divide $t0 por $t9; quociente vai para LO e resto para HI
    mflo   $t6                              # $t6 recebe o quociente armazenado em LO
    mfhi   $t7                              # $t7 recebe o resto armazenado em HI
    div    $t1, $t9                         # divide $t1 por $t9; quociente vai para LO e resto para HI
    mflo   $t8                              # $t8 recebe o quociente armazenado em LO
    mfhi   $t9                              # $t9 recebe o resto armazenado em HI
    mul    $t6, $t6, 3                      # $t6 recebe o produto de $t6 por 3
    add    $t6, $t6, $t8                    # $t6 recebe a soma de $t6 com $t8
    mul    $t6, $t6, 9                      # $t6 recebe o produto de $t6 por 9
    mul    $t7, $t7, 3                      # $t7 recebe o produto de $t7 por 3
    add    $t7, $t7, $t9                    # $t7 recebe a soma de $t7 com $t9
    add    $t6, $t6, $t7                    # $t6 recebe a soma de $t6 com $t7
    sll    $t6, $t6, 1                      # $t6 recebe $t6 deslocado 1 bits à esquerda
    la     $t7, matriz                      # $t7 recebe o endereço de matriz
    add    $t6, $t6, $t7                    # $t6 recebe a soma de $t6 com $t7
    lb     $t4, 0($t6)                      # $t4 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t6

    li     $t9, 3                           # $t9 recebe o valor imediato 3
    div    $t0, $t9                         # divide $t0 por $t9; quociente vai para LO e resto para HI
    mflo   $t6                              # $t6 recebe o quociente armazenado em LO
    mfhi   $t7                              # $t7 recebe o resto armazenado em HI
    div    $t2, $t9                         # divide $t2 por $t9; quociente vai para LO e resto para HI
    mflo   $t8                              # $t8 recebe o quociente armazenado em LO
    mfhi   $t9                              # $t9 recebe o resto armazenado em HI
    mul    $t6, $t6, 3                      # $t6 recebe o produto de $t6 por 3
    add    $t6, $t6, $t8                    # $t6 recebe a soma de $t6 com $t8
    mul    $t6, $t6, 9                      # $t6 recebe o produto de $t6 por 9
    mul    $t7, $t7, 3                      # $t7 recebe o produto de $t7 por 3
    add    $t7, $t7, $t9                    # $t7 recebe a soma de $t7 com $t9
    add    $t6, $t6, $t7                    # $t6 recebe a soma de $t6 com $t7
    sll    $t6, $t6, 1                      # $t6 recebe $t6 deslocado 1 bits à esquerda
    la     $t7, matriz                      # $t7 recebe o endereço de matriz
    add    $t6, $t6, $t7                    # $t6 recebe a soma de $t6 com $t7
    lb     $t5, 0($t6)                      # $t5 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t6

    beq    $t4, $zero, proxima_comparacao_bloco # compara $t4 com $zero e salta se forem iguais
    bne    $t4, $t5, proxima_comparacao_bloco # compara $t4 com $t5 e salta se forem diferentes
    la     $t6, flags_blocos                # $t6 recebe o endereço de flags_blocos
    add    $t6, $t6, $t0                    # $t6 recebe a soma de $t6 com $t0
    li     $t7, 1                           # $t7 recebe o valor imediato 1
    sb     $t7, 0($t6)                      # grava o valor de $t7 na memória; endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t6
proxima_comparacao_bloco:
    addi   $t2, $t2, 1                      # $t2 recebe a soma de $t2 com o valor 1
    blt    $t2, 9, comparar_celula_bloco_b  # compara $t2 com 9 e salta se $t2 for menor
    addi   $t1, $t1, 1                      # $t1 recebe a soma de $t1 com o valor 1
    blt    $t1, 8, comparar_celula_bloco_a  # compara $t1 com 8 e salta se $t1 for menor
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    blt    $t0, 9, repetir_bloco            # compara $t0 com 9 e salta se $t0 for menor
    jr     $ra                              # salta para o endereço guardado em $ra



imprimir_vetores_repeticao:
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, rotulo_linhas_repetidas     # $a0 recebe o endereço de rotulo_linhas_repetidas
    syscall
    la     $t0, flags_linhas                # $t0 recebe o endereço de flags_linhas
    li     $t1, 0                           # $t1 recebe o valor imediato 0
imprimir_flag_linha:
    lb     $t3, 0($t0)                      # $t3 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    beq    $t3, $zero, proxima_flag_linha   # compara $t3 com $zero e salta se forem iguais
    addi   $a0, $t1, 1                      # $a0 recebe a soma de $t1 com o valor 1
    li     $v0, 1                           # $v0 recebe o valor imediato 1
    syscall
    li     $a0, 32                          # $a0 recebe o valor imediato 32
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall
proxima_flag_linha:
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    addi   $t1, $t1, 1                      # $t1 recebe a soma de $t1 com o valor 1
    blt    $t1, 9, imprimir_flag_linha      # compara $t1 com 9 e salta se $t1 for menor
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, quebra_linha                # $a0 recebe o endereço de quebra_linha
    syscall

    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, rotulo_colunas_repetidas    # $a0 recebe o endereço de rotulo_colunas_repetidas
    syscall
    la     $t0, flags_colunas               # $t0 recebe o endereço de flags_colunas
    li     $t1, 0                           # $t1 recebe o valor imediato 0
imprimir_flag_coluna:
    lb     $t3, 0($t0)                      # $t3 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    beq    $t3, $zero, proxima_flag_coluna  # compara $t3 com $zero e salta se forem iguais
    addi   $a0, $t1, 1                      # $a0 recebe a soma de $t1 com o valor 1
    li     $v0, 1                           # $v0 recebe o valor imediato 1
    syscall
    li     $a0, 32                          # $a0 recebe o valor imediato 32
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall
proxima_flag_coluna:
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    addi   $t1, $t1, 1                      # $t1 recebe a soma de $t1 com o valor 1
    blt    $t1, 9, imprimir_flag_coluna     # compara $t1 com 9 e salta se $t1 for menor
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, quebra_linha                # $a0 recebe o endereço de quebra_linha
    syscall

    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, rotulo_blocos_repetidos     # $a0 recebe o endereço de rotulo_blocos_repetidos
    syscall
    la     $t0, flags_blocos                # $t0 recebe o endereço de flags_blocos
    li     $t1, 0                           # $t1 recebe o valor imediato 0
imprimir_flag_bloco:
    lb     $t3, 0($t0)                      # $t3 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    beq    $t3, $zero, proxima_flag_bloco   # compara $t3 com $zero e salta se forem iguais
    addi   $a0, $t1, 1                      # $a0 recebe a soma de $t1 com o valor 1
    li     $v0, 1                           # $v0 recebe o valor imediato 1
    syscall
    li     $a0, 32                          # $a0 recebe o valor imediato 32
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall
proxima_flag_bloco:
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    addi   $t1, $t1, 1                      # $t1 recebe a soma de $t1 com o valor 1
    blt    $t1, 9, imprimir_flag_bloco      # compara $t1 com 9 e salta se $t1 for menor
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, quebra_linha                # $a0 recebe o endereço de quebra_linha
    syscall
    jr     $ra                              # salta para o endereço guardado em $ra


verificar_completo:
    la     $t0, matriz                      # $t0 recebe o endereço de matriz
    li     $t1, 81                          # $t1 recebe o valor imediato 81
verificar_casas_preenchidas:
    lb     $t2, 0($t0)                      # $t2 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    beq    $t2, $zero, sudoku_incompleto    # compara $t2 com $zero e salta se forem iguais
    addi   $t0, $t0, 2                      # $t0 recebe a soma de $t0 com o valor 2
    addi   $t1, $t1, -1                     # $t1 recebe a soma de $t1 com o valor -1
    bgtz   $t1, verificar_casas_preenchidas # compara $t1 com zero e salta se for maior

    la     $t0, flags_linhas                # $t0 recebe o endereço de flags_linhas
    li     $t1, 9                           # $t1 recebe o valor imediato 9
verificar_flags_linhas:
    lb     $t2, 0($t0)                      # $t2 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    bne    $t2, $zero, sudoku_incompleto    # compara $t2 com $zero e salta se forem diferentes
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    addi   $t1, $t1, -1                     # $t1 recebe a soma de $t1 com o valor -1
    bgtz   $t1, verificar_flags_linhas      # compara $t1 com zero e salta se for maior

    la     $t0, flags_colunas               # $t0 recebe o endereço de flags_colunas
    li     $t1, 9                           # $t1 recebe o valor imediato 9
verificar_flags_colunas:
    lb     $t2, 0($t0)                      # $t2 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    bne    $t2, $zero, sudoku_incompleto    # compara $t2 com $zero e salta se forem diferentes
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    addi   $t1, $t1, -1                     # $t1 recebe a soma de $t1 com o valor -1
    bgtz   $t1, verificar_flags_colunas     # compara $t1 com zero e salta se for maior

    la     $t0, flags_blocos                # $t0 recebe o endereço de flags_blocos
    li     $t1, 9                           # $t1 recebe o valor imediato 9
verificar_flags_blocos:
    lb     $t2, 0($t0)                      # $t2 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    bne    $t2, $zero, sudoku_incompleto    # compara $t2 com $zero e salta se forem diferentes
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    addi   $t1, $t1, -1                     # $t1 recebe a soma de $t1 com o valor -1
    bgtz   $t1, verificar_flags_blocos      # compara $t1 com zero e salta se for maior
    li     $v0, 1                           # $v0 recebe o valor imediato 1
    jr     $ra                              # salta para o endereço guardado em $ra
sudoku_incompleto:
    move   $v0, $zero                       # $v0 recebe o valor de $zero
    jr     $ra                              # salta para o endereço guardado em $ra


carregar_inicio_sorteado:
    li     $v0, 42                          # $v0 recebe o valor imediato 42
    li     $a0, 0                           # $a0 recebe o valor imediato 0
    li     $a1, 10                          # $a1 recebe o valor imediato 10
    syscall
    sll    $t0, $a0, 2                      # $t0 recebe $a0 deslocado 2 bits à esquerda
    la     $t1, lista_inicios               # $t1 recebe o endereço de lista_inicios
    add    $t1, $t1, $t0                    # $t1 recebe a soma de $t1 com $t0
    lw     $t0, 0($t1)                      # $t0 recebe o palavra lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t1
    j      copiar_tabuleiro                 # salta para o rótulo copiar_tabuleiro

carregar_exemplo:
    la     $t0, matriz_exemplo              # $t0 recebe o endereço de matriz_exemplo

copiar_tabuleiro:
    la     $t1, matriz                      # $t1 recebe o endereço de matriz
    li     $t2, 162                         # $t2 recebe o valor imediato 162
copiar_byte:
    lb     $t3, 0($t0)                      # $t3 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    sb     $t3, 0($t1)                      # grava o valor de $t3 na memória; endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t1
    addi   $t0, $t0, 1                      # $t0 recebe a soma de $t0 com o valor 1
    addi   $t1, $t1, 1                      # $t1 recebe a soma de $t1 com o valor 1
    addi   $t2, $t2, -1                     # $t2 recebe a soma de $t2 com o valor -1
    bgtz   $t2, copiar_byte                 # compara $t2 com zero e salta se for maior
    jr     $ra                              # salta para o endereço guardado em $ra

imprimir_matriz:
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, cabecalho_colunas           # $a0 recebe o endereço de cabecalho_colunas
    syscall
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, separador_blocos            # $a0 recebe o endereço de separador_blocos
    syscall

    la     $t0, matriz                      # $t0 recebe o endereço de matriz
    li     $t1, 1                           # $t1 recebe o valor imediato 1

imprimir_linha:
    addi   $a0, $t1, 48                     # $a0 recebe a soma de $t1 com o valor 48
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall
    li     $a0, 32                          # $a0 recebe o valor imediato 32
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall
    li     $a0, 35                          # $a0 recebe o valor imediato 35
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall

    li     $t6, 1                           # $t6 recebe o valor imediato 1

imprimir_celula:
    lb     $t2, 0($t0)                      # $t2 recebe o byte lido da memória no endereço calculado pelo deslocamento 0 bytes somado ao endereço de $t0
    lb     $t3, 1($t0)                      # $t3 recebe o byte lido da memória no endereço calculado pelo deslocamento 1 bytes somado ao endereço de $t0


    li     $a0, 32                          # $a0 recebe o valor imediato 32
    beq    $t3, $zero, imprimir_espaco_esquerdo # compara $t3 com $zero e salta se forem iguais
    li     $a0, 42                          # $a0 recebe o valor imediato 42
imprimir_espaco_esquerdo:
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall

    beq    $t2, $zero, imprimir_vazio       # compara $t2 com $zero e salta se forem iguais
    addi   $a0, $t2, 48                     # $a0 recebe a soma de $t2 com o valor 48
    j      imprimir_valor                   # salta para o rótulo imprimir_valor
imprimir_vazio:
    li     $a0, 95                          # $a0 recebe o valor imediato 95
imprimir_valor:
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall

    li     $a0, 32                          # $a0 recebe o valor imediato 32
    beq    $t3, $zero, imprimir_espaco_direito # compara $t3 com $zero e salta se forem iguais
    li     $a0, 42                          # $a0 recebe o valor imediato 42
imprimir_espaco_direito:
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall

    addi   $t0, $t0, 2                      # $t0 recebe a soma de $t0 com o valor 2


    li     $t4, 3                           # $t4 recebe o valor imediato 3
    beq    $t6, $t4, imprimir_barra_bloco   # compara $t6 com $t4 e salta se forem iguais
    li     $t4, 6                           # $t4 recebe o valor imediato 6
    beq    $t6, $t4, imprimir_barra_bloco   # compara $t6 com $t4 e salta se forem iguais
    j      sem_barra_bloco                  # salta para o rótulo sem_barra_bloco
imprimir_barra_bloco:
    li     $a0, 35                          # $a0 recebe o valor imediato 35
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall
sem_barra_bloco:
    addi   $t6, $t6, 1                      # $t6 recebe a soma de $t6 com o valor 1
    li     $t4, 10                          # $t4 recebe o valor imediato 10
    blt    $t6, $t4, imprimir_celula        # compara $t6 com $t4 e salta se $t6 for menor

    li     $a0, 35                          # $a0 recebe o valor imediato 35
    li     $v0, 11                          # $v0 recebe o valor imediato 11
    syscall
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, quebra_linha                # $a0 recebe o endereço de quebra_linha
    syscall


    li     $t4, 3                           # $t4 recebe o valor imediato 3
    beq    $t1, $t4, imprimir_separador     # compara $t1 com $t4 e salta se forem iguais
    li     $t4, 6                           # $t4 recebe o valor imediato 6
    beq    $t1, $t4, imprimir_separador     # compara $t1 com $t4 e salta se forem iguais
    j      proxima_linha                    # salta para o rótulo proxima_linha
imprimir_separador:
    li     $v0, 4                           # $v0 recebe o valor imediato 4
    la     $a0, separador_blocos            # $a0 recebe o endereço de separador_blocos
    syscall
proxima_linha:
    addi   $t1, $t1, 1                      # $t1 recebe a soma de $t1 com o valor 1
    li     $t4, 10                          # $t4 recebe o valor imediato 10
    blt    $t1, $t4, imprimir_linha         # compara $t1 com $t4 e salta se $t1 for menor
    jr     $ra                              # salta para o endereço guardado em $ra
