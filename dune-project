(lang dune 3.25)

(name aoc)

(generate_opam_files true)

(source
 (github olukkas/aoc-2026-ocaml))

(authors "Lucas dos Santos <lukita.m.s@gmail.com>")

(maintainers "Lucas dos Santos <lukita.m.s@gmail.com>")

(license LICENSE)

(documentation https://github.com/olukkas/aoc-2026-ocaml/docs)

(package
 (name aoc)
 (synopsis "2026 Advent of Code solutions in OCaml")
 (description "A longer description")
 (depends ocaml base)
 (tags
  (aoc "Advent of Code 2026" ocaml programming)))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
