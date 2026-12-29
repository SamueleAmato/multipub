#!/bin/bash

SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
MULTIPUB_CONFIG_PATH="$HOME/.config/multipub.conf"
SUPPORTED_PLATFORM="mastodon telegram discord"

source "${SCRIPT_DIR}/lib/colors"
source "${SCRIPT_DIR}/lib/errors"
source "${SCRIPT_DIR}/lib/helpers"
source "${SCRIPT_DIR}/lib/read_args"
source "${SCRIPT_DIR}/lib/check"
source "${SCRIPT_DIR}/lib/push"

[[ -z $only ]] && only="mastodon telegram matrix youtube discord"

for platform in $only; do
	[[ $SUPPORTED_PLATFORM == *${platform}* ]] && "check_$platform" && "push_$platform"
done

[[ -n $failed ]] && {
	echo "Failed in: $failed"
}
