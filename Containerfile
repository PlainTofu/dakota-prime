FROM ghcr.io/projectbluefin/dakota-gaming:stable@sha256:4df0daddc60d2fa9a19a9480cd5dccbf8890121eaea961743986950f64916594

# AMD overclocking
COPY build_scripts/amd-overclock.sh /tmp/amd-overclock.sh
RUN bash /tmp/amd-overclock.sh

RUN bootc container lint || true
