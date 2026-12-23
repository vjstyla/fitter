FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y wget ca-certificates && rm -rf /var/lib/apt/lists/*

WORKDIR /go/src/fitter_cli

ARG FITTER_CLI_VERSION=v0.3.8

RUN wget -O fitter_cli https://github.com/PxyUp/fitter/releases/download/${FITTER_CLI_VERSION}/fitter_cli_${FITTER_CLI_VERSION}-linux-amd64

RUN chmod u+x fitter_cli

ENTRYPOINT ["/go/src/fitter_cli/fitter_cli"]
