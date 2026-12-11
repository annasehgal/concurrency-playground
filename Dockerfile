FROM ocaml/opam:debian-ocaml-5.2

USER root

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       build-essential \
       git \
       curl \
       m4 \
       pkg-config \
       bubblewrap \
       golang-go \
    && rm -rf /var/lib/apt/lists/*

USER opam

RUN opam install -y \
    dune \
    ocaml-lsp-server \
    ocamlformat \
    domainslib

RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
    | sh -s -- -y

ENV PATH="/home/opam/.cargo/bin:${PATH}"

RUN rustup component add rust-analyzer