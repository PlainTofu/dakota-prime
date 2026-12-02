FROM ghcr.io/projectbluefin/dakota-gaming:stable@sha256:33b1a0babe335266b245a74578296ecc0c53b220d3505ed3deb9d8534379c042

# AMD overclocking
COPY build_scripts/amd-overclock.sh /tmp/amd-overclock.sh
RUN bash /tmp/amd-overclock.sh

RUN bootc container lint || true
