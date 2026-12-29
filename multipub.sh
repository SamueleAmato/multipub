#!/bin/bash

source lib/read_args

MULTIPUB_CONFIG_PATH="$HOME/.config/multipub.conf"
SUPPORTED_PLATFORM="mastodon telegram"

source lib/check
source lib/push


failed=()

[[ -z $only ]] && only="mastodon telegram matrix youtube"

for platform in $only; do
	[[ $SUPPORTED_PLATFORM == *${platform}* ]] && "check_$platform" && "push_$platform"
done


[[ -n $failed ]] && {
	echo "Failed in: $failed"
}
