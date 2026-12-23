FROM --platform=linux/amd64 ghcr.io/pxyup/fitter_base:latest

WORKDIR /go/src/fitter_cli

ARG FITTER_CLI_VERSION

RUN wget -O fitter_cli https://github.com/PxyUp/fitter/releases/download/${FITTER_CLI_VERSION}/fitter_cli_${FITTER_CLI_VERSION}-linux-amd64

RUN chmod u+x fitter_cli

ENTRYPOINT ["/go/src/fitter_cli/fitter_cli"]
