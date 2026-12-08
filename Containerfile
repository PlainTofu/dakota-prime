FROM ghcr.io/projectbluefin/dakota-gaming:stable@sha256:a6d9e6446653aaf9eb8bab8a17158817f78f8dcb2de75fdd52906c2854c3178c

# AMD overclocking
COPY build_scripts/amd-overclock.sh /tmp/amd-overclock.sh
RUN bash /tmp/amd-overclock.sh

RUN bootc container lint || true
