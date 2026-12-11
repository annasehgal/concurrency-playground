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
       bash-completion \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /etc/bash_completion.d \
    && curl -fsSL https://raw.githubusercontent.com/docker/cli/master/contrib/completion/bash/docker \
       -o /etc/bash_completion.d/docker

USER opam

RUN echo 'if [ -f /usr/share/bash-completion/bash_completion ]; then source /usr/share/bash-completion/bash_completion; fi' >> /home/opam/.bashrc

RUN opam install -y \
    dune \
    ocaml-lsp-server \
    ocamlformat \
    domainslib

RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
    | sh -s -- -y

ENV PATH="/home/opam/.cargo/bin:${PATH}"

RUN rustup component add rust-analyzer