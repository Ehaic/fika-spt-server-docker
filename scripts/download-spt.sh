#!/bin/sh
set -eu
version=${1:?SPT version required}
curl -fsSL --retry 3 "https://mirror.sp-tushonka.com/builds/SPT-${version}.7z" -o spt.7z

# The 5.0.1 launcher fix reused the original URL. Changing this pin also
# invalidates the download layer in both Dockerfiles. Other releases keep
# their existing download behavior until a digest is pinned for them.
case "$version" in
    5.0.1-48982-e29211c)
        echo "efaa9396730239e1f404ad34d813f810b3a792846f76b131a8416feae10bf5f3  spt.7z" | sha256sum -c -
        ;;
esac
