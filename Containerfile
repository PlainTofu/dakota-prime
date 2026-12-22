FROM ghcr.io/projectbluefin/dakota-gaming:stable@sha256:caf76e92f765602cca305124cfe3043dce0d1d701c17e71d2f00a353f4563a55

# AMD overclocking
COPY build_scripts/amd-overclock.sh /tmp/amd-overclock.sh
RUN bash /tmp/amd-overclock.sh

RUN bootc container lint || true
