# Advent of Code 2026 em OCaml

Este repositório reúne minhas soluções para os desafios do [Advent of Code 2026](https://adventofcode.com/2026), implementadas em OCaml.

## Progresso

| Dia | Parte 1 | Parte 2 | Código |
| --- | :---: | :---: | --- |
| 01 | Concluído | Concluído | [lib/day_one.ml](lib/day_one.ml) |
| 02-25 | Pendente | Pendente | - |

> Até o momento, somente o Dia 1 possui uma implementação completa.

## Executando as soluções

### Pré-requisitos

- OCaml
- Opam
- Dune

### Compilar

Na raiz do repositório, execute:

```sh
dune build
```

### Executar um dia

Os desafios podem ser executados informando o número do dia:

```sh
dune exec aoc -- 1
```

Saída esperada:

```text
Day 1 - Part A: <resultado>
Day 1 - Part B: <resultado>
```

## Estrutura do projeto

```text
.
├── bin/
│   └── main.ml
├── inputs/
│   └── day1.txt
├── lib/
│   ├── day_one.ml
│   ├── day_two.ml
│   └── utils.ml
├── test/
│   └── test_aoc.ml
├── dune-project
└── aoc.opam
```

- `bin/main.ml` recebe o número do dia e inicia a solução correspondente.
- `lib/` contém as implementações dos desafios e utilitários comuns.
- `inputs/` contém os arquivos de entrada usados pelas soluções.
- `test/` contém os testes do projeto.

## Testes

Para executar os testes:

```sh
dune runtest
```

## Entrada dos desafios

Cada arquivo de entrada deve ser colocado na pasta `inputs/`, seguindo o padrão `dayN.txt`. Por exemplo:

```text
inputs/day1.txt
```

As entradas pessoais do Advent of Code não devem ser compartilhadas publicamente.

## Licença

Consulte o repositório para obter as informações de licença.
