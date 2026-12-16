#!/usr/bin/env python3
import random
from pathlib import Path

TAMANHO = 9
QUANTIDADE = 100
DIGITOS = range(1, TAMANHO + 1)
CASAS = [(i, j) for i in range(TAMANHO) for j in range(TAMANHO)]


def casas_do_bloco(linha, coluna):
    # Volta ao canto superior esquerdo do bloco 3x3.
    inicio_linha = (linha // 3) * 3
    inicio_coluna = (coluna // 3) * 3
    casas = []
    for i in range(inicio_linha, inicio_linha + 3):
        for j in range(inicio_coluna, inicio_coluna + 3):
            casas.append((i, j))
    return casas


def numeros_disponiveis(tabuleiro, linha, coluna):
    usados = set(tabuleiro[linha])
    for valores in tabuleiro:
        usados.add(valores[coluna])
    for i, j in casas_do_bloco(linha, coluna):
        usados.add(tabuleiro[i][j])
    return [n for n in DIGITOS if n not in usados]


def resolver_aleatorio(tabuleiro):
    # Começa pela casa com menos opções.
    casa = None
    opcoes = []
    for linha, coluna in CASAS:
        if tabuleiro[linha][coluna] != 0:
            continue

        candidatos = numeros_disponiveis(tabuleiro, linha, coluna)
        if not candidatos:
            return False
        if casa is None or len(candidatos) < len(opcoes):
            casa = (linha, coluna)
            opcoes = candidatos
            if len(opcoes) == 1:
                break

    if casa is None:
        return True

    linha, coluna = casa
    random.shuffle(opcoes)
    for numero in opcoes:
        tabuleiro[linha][coluna] = numero
        if resolver_aleatorio(tabuleiro):
            return True
        tabuleiro[linha][coluna] = 0
    return False


def gerar_solucoes(quantidade):
    solucoes = []
    while len(solucoes) < quantidade:
        tabuleiro = [[0] * TAMANHO for _ in range(TAMANHO)]
        if resolver_aleatorio(tabuleiro) and tabuleiro not in solucoes:
            solucoes.append(tabuleiro)
    return solucoes


def sortear_pistas(por_bloco):
    pistas = set()
    for linha in range(0, TAMANHO, 3):
        for coluna in range(0, TAMANHO, 3):
            bloco = casas_do_bloco(linha, coluna)
            pistas.update(random.sample(bloco, por_bloco))
    return pistas


def criar_exemplo(tabuleiro):
    # O exemplo mostra a solução inteira, com uma casa fixa por bloco.
    exemplo = [[(n, 0) for n in linha] for linha in tabuleiro]
    for linha, coluna in sortear_pistas(1):
        exemplo[linha][coluna] = (tabuleiro[linha][coluna], 1)
    return exemplo


def criar_inicio_jogo(solucao):
    # Três pistas por bloco dão 27. As outras três podem cair em qualquer bloco.
    pistas = sortear_pistas(3)
    livres = [casa for casa in CASAS if casa not in pistas]
    pistas.update(random.sample(livres, 3))

    inicio = [[(0, 0)] * TAMANHO for _ in range(TAMANHO)]
    for linha, coluna in pistas:
        inicio[linha][coluna] = (solucao[linha][coluna], 1)
    return inicio


def salvar_solucoes(solucoes, destino):
    linhas = []
    for indice, tabuleiro in enumerate(solucoes, start=1):
        linhas.append(f"Solucao {indice}")
        for linha in tabuleiro:
            linhas.append(" ".join(map(str, linha)))
        linhas.append("")
    destino.write_text("\n".join(linhas), encoding="utf-8")


def linhas_assembly(matriz, recuo):
    linhas = []
    for linha in matriz:
        pares = [f"{valor}, {fixa}" for valor, fixa in linha]
        linhas.append(recuo + ".byte " + ", ".join(pares))
    return linhas


def salvar_matrizes_exemplo(solucoes, destino):
    linhas = []
    for solucao in solucoes:
        linhas.append("matriz_exemplo:")
        linhas.extend(linhas_assembly(criar_exemplo(solucao), "\t"))
        linhas.append("")
    destino.write_text("\n".join(linhas), encoding="utf-8")


def salvar_inicios_assembly(solucoes, destino):
    rotulos = [f"inicio_jogo_{i}" for i in range(10)]
    linhas = [".align 2", "lista_inicios: .word " + ", ".join(rotulos), ""]
    for rotulo, solucao in zip(rotulos, solucoes):
        linhas.append(rotulo + ":")
        linhas.extend(linhas_assembly(criar_inicio_jogo(solucao), "    "))
        linhas.append("")
    destino.write_text("\n".join(linhas), encoding="utf-8")


if __name__ == "__main__":
    pasta = Path(__file__).parent
    arquivo_solucoes = pasta / "solucoes_sudoku.txt"
    arquivo_exemplos = pasta / "matrizes_exemplo.txt"
    arquivo_inicios = pasta / "inicios_jogo.asm"

    solucoes = gerar_solucoes(QUANTIDADE)
    salvar_solucoes(solucoes, arquivo_solucoes)
    salvar_matrizes_exemplo(solucoes[:10], arquivo_exemplos)
    salvar_inicios_assembly(solucoes, arquivo_inicios)

    print(f"{len(solucoes)} soluções salvas em {arquivo_solucoes.name}.")
    print(f"10 matrizes de exemplo salvas em {arquivo_exemplos.name}.")
    print(f"10 inícios de jogo salvos em {arquivo_inicios.name}.")
