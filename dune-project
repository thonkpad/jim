(lang dune 3.23)

(name jim)

(generate_opam_files true)

(source
 (codeberg arstdhneio/jim))

(authors "Author Name <author@example.com>")

(maintainers "Maintainer Name <maintainer@example.com>")

(license LICENSE)

(documentation https://url/to/documentation)

(package
 (name jim)
 (synopsis "A short synopsis")
 (description "A longer description")
 (depends ocaml dune ptime (alcotest :with-test) ppx_deriving)
 (tags
  ("add topics" "to describe" your project)))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
