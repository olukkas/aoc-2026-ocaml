# Advent of Code 2026 em OCaml

Este repositório reúne minhas soluções para os desafios do [Advent of Code 2026](https://adventofcode.com/2026), implementadas em OCaml.

## Progresso

| Dia | Parte 1 | Parte 2 | Código |
| --- | :---: | :---: | --- |
| 01 | Concluído | Concluído | [lib/day_one.ml](lib/day_one.ml) |
| 02 | Concluído | Concluído | [lib/day_two.ml](lib/day_two.ml) |
| 03 | Concluído | Concluído | [lib/day_three.ml](lib/day_three.ml) |
| 04 | Concluído | Concluído | [lib/day_four.ml](lib/day_four.ml) |
| 05 | Concluído | Concluído | [lib/day_five.ml](lib/day_five.ml) |
| 06 | Pendente | Concluído | [lib/day_six.ml](lib/day_six.ml) |
| 07-25 | Pendente | Pendente | - |

> Até o momento, os Dias 1 a 5 possuem ambas as partes resolvidas. No Dia 6, apenas a Parte 2 está resolvida.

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
