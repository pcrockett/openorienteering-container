FROM docker.io/library/debian:trixie-slim
ARG DEBIAN_FRONTEND=noninteractive

# don't need to pin apt package versions
# hadolint ignore=DL3008
RUN --mount=target=/var/lib/apt/lists,type=cache,sharing=locked \
    --mount=target=/var/cache/apt,type=cache,sharing=locked \
rm -f /etc/apt/apt.conf.d/docker-clean && \
apt-get update && \
apt-get install --yes --no-install-recommends curl ca-certificates openorienteering-mapper

RUN \
useradd --create-home user && \
mkdir /work && \
chown -R user:user /work

USER user
WORKDIR /work

# RUN STUFF HERE
