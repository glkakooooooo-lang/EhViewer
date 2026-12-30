#!/bin/bash
set -euo pipefail
# $ bash ../patches/apply.sh

git apply --verbose ../patches/0001-anti-dpi.patch
source ../patches/0002-disable-cronet.sh
#source ../patches/0003-disable-autoupdate.sh
source ../patches/0004-increase-request-timeout.sh
git apply --verbose ../patches/0005-cookie-login.patch
git apply --verbose ../patches/0006-sidebar-site-switch.patch
git apply --verbose ../patches/0007-prefer-ipv4-and-ehgt-hosts.patch
sed -i -e 's/applicationId = "moe.tarsin.ehviewer"/applicationId = "moe.tarsin.ehviewer.cc"/' app/build.gradle.kts
