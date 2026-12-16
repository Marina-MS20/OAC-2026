#!/usr/bin/env python3
"""Comenta instruções MIPS sem comentário ou apaga comentários existentes."""

from pathlib import Path
import re

PADRAO_INSTRUCAO = re.compile(r"^(\s*)([A-Za-z][A-Za-z0-9.]*)\s+(.*)$")


def separar_comentario(linha: str) -> tuple[str, str | None]:
    """Separa comentário MIPS sem tratar # dentro de strings como comentário."""
    dentro_string = False
    escape = False
    for indice, caractere in enumerate(linha):
        if caractere == '"' and not escape:
            dentro_string = not dentro_string
        elif caractere == "#" and not dentro_string:
            return linha[:indice].rstrip(), linha[indice + 1:].strip()

        if caractere == "\\" and not escape:
            escape = True
        else:
            escape = False
    return linha.rstrip(), None


def explicar(instrucao: str, operandos: str) -> str | None:
    partes = [parte.strip() for parte in operandos.split(",")]
    op = instrucao.lower()

    if op == "la" and len(partes) == 2:
        return f"{partes[0]} recebe o endereço de {partes[1]}"
    if op == "li" and len(partes) == 2:
        return f"{partes[0]} recebe o valor imediato {partes[1]}"
    if op in {"lw", "lb"} and len(partes) == 2:
        destino, endereco = partes
        tamanho = "palavra" if op == "lw" else "byte"
        memoria = re.fullmatch(r"(-?\d+)\((\$[\w]+)\)", endereco)
        if memoria:
            deslocamento, base = memoria.groups()
            return (f"{destino} recebe o {tamanho} lido da memória no endereço calculado "
                    f"pelo deslocamento {deslocamento} bytes somado ao endereço de {base}")
        return f"{destino} recebe o {tamanho} lido da memória no endereço de {endereco}"
    if op in {"sw", "sb"} and len(partes) == 2:
        origem, endereco = partes
        tamanho = "palavra" if op == "sw" else "byte"
        memoria = re.fullmatch(r"(-?\d+)\((\$[\w]+)\)", endereco)
        if memoria:
            deslocamento, base = memoria.groups()
            return (f"grava o valor de {origem} na memória; endereço calculado pelo deslocamento "
                    f"{deslocamento} bytes somado ao endereço de {base}")
        return f"grava o valor de {origem} na memória no endereço de {endereco} ({tamanho})"
    if op == "move" and len(partes) == 2:
        return f"{partes[0]} recebe o valor de {partes[1]}"
    if op == "add" and len(partes) == 3:
        return f"{partes[0]} recebe a soma de {partes[1]} com {partes[2]}"
    if op == "addi" and len(partes) == 3:
        return f"{partes[0]} recebe a soma de {partes[1]} com o valor {partes[2]}"
    if op == "mul" and len(partes) == 3:
        return f"{partes[0]} recebe o produto de {partes[1]} por {partes[2]}"
    if op == "div" and len(partes) == 2:
        return f"divide {partes[0]} por {partes[1]}; quociente vai para LO e resto para HI"
    if op == "mfhi" and len(partes) == 1:
        return f"{partes[0]} recebe o resto armazenado em HI"
    if op == "mflo" and len(partes) == 1:
        return f"{partes[0]} recebe o quociente armazenado em LO"
    if op == "sll" and len(partes) == 3:
        return f"{partes[0]} recebe {partes[1]} deslocado {partes[2]} bits à esquerda"
    if op == "beq" and len(partes) == 3:
        return f"compara {partes[0]} com {partes[1]} e salta se forem iguais"
    if op == "bne" and len(partes) == 3:
        return f"compara {partes[0]} com {partes[1]} e salta se forem diferentes"
    if op in {"blt", "bgt"} and len(partes) == 3:
        relacao = "menor" if op == "blt" else "maior"
        return f"compara {partes[0]} com {partes[1]} e salta se {partes[0]} for {relacao}"
    if op == "bgtz" and len(partes) == 2:
        return f"compara {partes[0]} com zero e salta se for maior"
    if op == "j" and len(partes) == 1:
        return f"salta para o rótulo {partes[0]}"
    if op == "jal" and len(partes) == 1:
        return f"salta para {partes[0]} e guarda o endereço de retorno em $ra"
    if op == "jr" and len(partes) == 1:
        return f"salta para o endereço guardado em {partes[0]}"
    if op == "syscall":
        return "executa o serviço selecionado em $v0"
    return None


def apagar_comentarios(caminho: Path) -> int:
    linhas = caminho.read_text(encoding="utf-8").splitlines()
    removidos = 0
    resultado = []
    for linha in linhas:
        codigo, comentario = separar_comentario(linha)
        if comentario is not None:
            removidos += 1
        resultado.append(codigo)
    caminho.write_text("\n".join(resultado) + "\n", encoding="utf-8")
    return removidos


def comentar_instrucoes_sem_comentario(caminho: Path) -> int:
    linhas = caminho.read_text(encoding="utf-8").splitlines()
    adicionados = 0
    resultado = []

    for linha in linhas:
        codigo, comentario = separar_comentario(linha)
        correspondencia = PADRAO_INSTRUCAO.match(codigo)
        if correspondencia and comentario is None:
            indentacao, instrucao, operandos = correspondencia.groups()
            explicacao = explicar(instrucao, operandos.strip())
            if explicacao:
                codigo = f"{indentacao}{instrucao:<6} {operandos.rstrip():<32} # {explicacao}"
                adicionados += 1
        resultado.append(codigo)

    caminho.write_text("\n".join(resultado) + "\n", encoding="utf-8")
    return adicionados


def main() -> None:
    assembly = Path(__file__).with_name("sudoku.asm")
    escolha = input("Apagar todos os comentários? (s/N): ").strip().lower()

    if escolha in {"s", "sim"}:
        confirmar = input("Tem certeza? Esta ação remove todos os comentários. (s/N): ").strip().lower()
        if confirmar in {"s", "sim"}:
            quantidade = apagar_comentarios(assembly)
            print(f"Comentários removidos: {quantidade}.")
        else:
            print("Ação cancelada.")
        return

    quantidade = comentar_instrucoes_sem_comentario(assembly)
    print(f"Comentários adicionados: {quantidade}.")


if __name__ == "__main__":
    main()
