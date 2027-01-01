#!/bin/bash

# ProjectDozG release version.
#
# Only the below variable(s) need to be changed for a new release!
VERSION_MAJOR=4
VERSION_MINOR=5
VERSION_PATCH=1
BUILD_CODENAME="New Year's Eve"

# The below variable is generated automatically. Shown on the About phone
# page (ro.projectdozg.version). An already-exported ROM_VERSION (e.g. a
# caller overriding it for a test build) wins over this default, same as
# every other ROM_VERSION use in this tree.
if [ -z "$ROM_VERSION" ]; then
    ROM_VERSION="${VERSION_MAJOR}.${VERSION_MINOR}.${VERSION_PATCH}"
    [ -n "$BUILD_CODENAME" ] && ROM_VERSION+=" ${BUILD_CODENAME}"
fi
