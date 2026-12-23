FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y wget ca-certificates && rm -rf /var/lib/apt/lists/*

WORKDIR /go/src/fitter

ARG FITTER_VERSION=1.0.20

RUN wget -O fitter https://github.com/PxyUp/fitter/releases/download/v${FITTER_VERSION}/fitter_v${FITTER_VERSION}-linux-amd64

RUN chmod u+x fitter

ENTRYPOINT ["/go/src/fitter/fitter"]
