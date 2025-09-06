# Ubuntu 25.04
ARG BASE_CONTAINER=trungtien2024/ubuntu-ssh@sha256:dbbd317d8fbfa7523f49087ca04aa8b3c696712e4ade057e6ab5bdddaaf7fa77
FROM ${BASE_CONTAINER}

USER root

RUN apt-get update && \
    apt-get install -yq git curl wget && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Install Golang
RUN mkdir -p /package

WORKDIR /package

RUN wget https://go.dev/dl/go1.25.1.linux-arm64.tar.gz

RUN  rm -rf /usr/local/go && tar -C /usr/local -xzf go1.25.1.linux-arm64.tar.gz

ENV PATH="/usr/local/go/bin:${PATH}"

RUN rm -f go1.25.1.linux-arm64.tar.gz

# Install Dart Sass
RUN wget https://github.com/sass/dart-sass/releases/download/1.92.1/dart-sass-1.92.1-linux-arm64.tar.gz

RUN tar -C /usr/local/bin -xzf dart-sass-1.92.1-linux-arm64.tar.gz

ENV PATH="/usr/local/bin/dart-sass:${PATH}"

ENV PATH="/usr/local/bin/dart-sass/src:${PATH}"

RUN rm -f dart-sass-1.92.1-linux-arm64.tar.gz

# Install hugo
RUN wget https://github.com/gohugoio/hugo/releases/download/v0.124.0/hugo_0.124.0_linux-arm64.tar.gz
RUN tar -C /usr/local/bin -xzf hugo_0.124.0_linux-arm64.tar.gz

RUN rm -f hugo_0.124.0_linux-arm64.tar.gz


WORKDIR /root

# Start the SSH service when the container starts
CMD ["/usr/sbin/sshd", "-D"]
