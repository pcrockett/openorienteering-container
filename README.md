# OpenOrienteering Container

Uses `distrobox` to build a Debian container with [OpenOrienteering Mapper](https://github.com/OpenOrienteering/mapper)
installed inside. It then configures your remote machine to run Mapper as if it were
installed on your host system.

Particularly useful for Archlinux folks, since Arch seems to not be supported by the
Mapper project even though they provide packages.

```justfile
just app
```
