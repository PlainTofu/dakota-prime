FROM ghcr.io/projectbluefin/dakota-gaming:stable@sha256:7947628e1b5e24311ce47d46d9f525d6754769735c3d1c087e1a70fe68eb4fff

# AMD overclocking
COPY build_scripts/amd-overclock.sh /tmp/amd-overclock.sh
RUN bash /tmp/amd-overclock.sh

RUN bootc container lint || true
