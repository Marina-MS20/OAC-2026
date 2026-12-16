#!/usr/bin/env python3
"""Gera 100 soluções completas e distintas de Sudoku por backtracking aleatório."""

from pathlib import Path
import random

TAMANHO = 9
QUANTIDADE = 100
DIGITOS = list(range(1, TAMANHO + 1))


def resolver_aleatorio(tabuleiro: list[list[int]]) -> bool:
    """Preenche a grade; embaralha os candidatos para variar as soluções."""
    melhor_celula = None
    melhores_candidatos = None

    # Escolhe a casa vazia com menos candidatos (heurística MRV).
    for linha in range(TAMANHO):
        for coluna in range(TAMANHO):
            if tabuleiro[linha][coluna] != 0:
                continue

            inicio_bloco_linha = (linha // 3) * 3
            inicio_bloco_coluna = (coluna // 3) * 3
            usados = set(tabuleiro[linha])
            usados.update(tabuleiro[r][coluna] for r in range(TAMANHO))
            usados.update(
                tabuleiro[r][c]
                for r in range(inicio_bloco_linha, inicio_bloco_linha + 3)
                for c in range(inicio_bloco_coluna, inicio_bloco_coluna + 3)
            )
            candidatos = [n for n in DIGITOS if n not in usados]

            if not candidatos:
                return False
            if melhores_candidatos is None or len(candidatos) < len(melhores_candidatos):
                melhor_celula = (linha, coluna)
                melhores_candidatos = candidatos
                if len(candidatos) == 1:
                    break
        if melhores_candidatos is not None and len(melhores_candidatos) == 1:
            break

    if melhor_celula is None:
        return True

    linha, coluna = melhor_celula
    random.shuffle(melhores_candidatos)
    for numero in melhores_candidatos:
        tabuleiro[linha][coluna] = numero
        if resolver_aleatorio(tabuleiro):
            return True
        tabuleiro[linha][coluna] = 0

    return False


def gerar_solucoes(quantidade: int) -> list[list[list[int]]]:
    solucoes = []
    vistas = set()

    while len(solucoes) < quantidade:
        tabuleiro = [[0] * TAMANHO for _ in range(TAMANHO)]
        if not resolver_aleatorio(tabuleiro):
            continue

        chave = tuple(tuple(linha) for linha in tabuleiro)
        if chave not in vistas:
            vistas.add(chave)
            solucoes.append(tabuleiro)

    return solucoes


def salvar_solucoes(solucoes: list[list[list[int]]], destino: Path) -> None:
    partes = []
    for indice, tabuleiro in enumerate(solucoes, start=1):
        partes.append(f"Solucao {indice}")
        partes.extend(" ".join(map(str, linha)) for linha in tabuleiro)
        partes.append("")
    destino.write_text("\n".join(partes), encoding="utf-8")


def criar_exemplo(tabuleiro: list[list[int]]) -> list[list[tuple[int, int]]]:
    """Mantém a solução preenchida e bloqueia uma casa aleatória por bloco 3x3."""
    bloqueadas = set()

    for bloco_linha in range(3):
        for bloco_coluna in range(3):
            casas_bloco = [
                (linha, coluna)
                for linha in range(bloco_linha * 3, bloco_linha * 3 + 3)
                for coluna in range(bloco_coluna * 3, bloco_coluna * 3 + 3)
            ]
            bloqueadas.add(random.choice(casas_bloco))

    return [
        [(valor, int((linha, coluna) in bloqueadas))
         for coluna, valor in enumerate(valores)]
        for linha, valores in enumerate(tabuleiro)
    ]


def salvar_matrizes_exemplo(solucoes: list[list[list[int]]], destino: Path) -> None:
    """Salva blocos MIPS copiáveis com pares valor/bloqueio para cada casa."""
    partes = []
    for solucao in solucoes:
        exemplo = criar_exemplo(solucao)
        partes.append("matriz_exemplo:")
        for linha in exemplo:
            bytes_linha = [byte for par in linha for byte in par]
            partes.append("\t.byte " + ", ".join(map(str, bytes_linha)))
        partes.append("")
    destino.write_text("\n".join(partes), encoding="utf-8")


def criar_inicio_jogo(solucao: list[list[int]]) -> list[list[tuple[int, int]]]:
    """Cria um início de 30 pistas a partir de uma solução já válida."""
    pistas = set()
    for bloco_linha in range(3):
        for bloco_coluna in range(3):
            casas = [
                (linha, coluna)
                for linha in range(bloco_linha * 3, bloco_linha * 3 + 3)
                for coluna in range(bloco_coluna * 3, bloco_coluna * 3 + 3)
            ]
            pistas.update(random.sample(casas, 3))

    restantes = [
        (linha, coluna)
        for linha in range(TAMANHO)
        for coluna in range(TAMANHO)
        if (linha, coluna) not in pistas
    ]
    pistas.update(random.sample(restantes, 3))

    return [
        [(solucao[linha][coluna], 1) if (linha, coluna) in pistas else (0, 0)
         for coluna in range(TAMANHO)]
        for linha in range(TAMANHO)
    ]


def salvar_inicios_assembly(solucoes: list[list[list[int]]], destino: Path) -> None:
    """Escreve dez tabuleiros iniciais como dados Assembly MIPS."""
    inicios = [criar_inicio_jogo(solucao) for solucao in solucoes[:10]]
    rotulos = [f"inicio_jogo_{indice}" for indice in range(10)]
    linhas = [".align 2", "lista_inicios: .word " + ", ".join(rotulos), ""]

    for rotulo, inicio in zip(rotulos, inicios):
        linhas.append(rotulo + ":")
        for linha in inicio:
            bytes_linha = [byte for par in linha for byte in par]
            linhas.append("    .byte " + ", ".join(map(str, bytes_linha)))
        linhas.append("")

    destino.write_text("\n".join(linhas), encoding="utf-8")


if __name__ == "__main__":
    pasta = Path(__file__).parent
    solucoes = gerar_solucoes(QUANTIDADE)
    arquivo_solucoes = pasta / "solucoes_sudoku.txt"
    arquivo_exemplos = pasta / "matrizes_exemplo.txt"
    salvar_solucoes(solucoes, arquivo_solucoes)
    salvar_matrizes_exemplo(solucoes[:10], arquivo_exemplos)
    arquivo_inicios = pasta / "inicios_jogo.asm"
    salvar_inicios_assembly(solucoes, arquivo_inicios)
    print(f"{len(solucoes)} soluções salvas em {arquivo_solucoes.name}.")
    print(f"10 matrizes de exemplo salvas em {arquivo_exemplos.name}.")
    print(f"10 inícios de jogo salvos em {arquivo_inicios.name}.")
