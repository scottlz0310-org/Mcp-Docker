#!/bin/bash
# commit 時の hook と CI が使う yamllint の入口。
# yamllint が無いときに成功させると、検査していないことに気づけないため失敗にする。
set -euo pipefail
if ! command -v yamllint >/dev/null 2>&1; then
    echo "yamllint が見つかりません。'uv tool install yamllint' で入れてください。" >&2
    exit 1
fi
yamllint "$@"
