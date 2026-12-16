FROM ghcr.io/projectbluefin/dakota-gaming:stable@sha256:d241c3d7a0727610f4e0760c8f1500a8f03020ac876b352384d66ab9155d0180

# AMD overclocking
COPY build_scripts/amd-overclock.sh /tmp/amd-overclock.sh
RUN bash /tmp/amd-overclock.sh

RUN bootc container lint || true
