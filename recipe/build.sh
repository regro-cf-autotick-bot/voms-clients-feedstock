#!/usr/bin/env bash
set -eu

mvn -Dmaven.javadoc.skip=true \
    -Dvoms-clients.libs="${PREFIX}/share/voms-clients/lib" \
    package

tar xvf target/voms-clients.tar.gz
mkdir -p "${PREFIX}/bin" "${PREFIX}/share/voms-clients/lib"
cp voms-clients/bin/* "${PREFIX}/bin"
mv voms-clients/share/java/voms-clients/* "${PREFIX}/share/voms-clients/lib"
