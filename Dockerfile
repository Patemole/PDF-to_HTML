FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y sudo gzip zip git

# Clone the repository
RUN git clone https://github.com/pdf2htmlEX/pdf2htmlEX.git /pdf2htmlEX

WORKDIR /pdf2htmlEX

# Set environment variable for unattended installation
ENV UNATTENDED="-y"

# Use the official build scripts
RUN buildScripts/getBuildToolsApt
RUN buildScripts/buildInstallLocallyApt

WORKDIR /pdf

ENTRYPOINT ["pdf2htmlEX"]
