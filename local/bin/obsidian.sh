#!/usr/bin/env bash

OBSIDIAN_BASE_VAULT="/home/m0squito/shared_storage/Obsidian"
OBSIDIAN_VAULT="$OBSIDIAN_BASE_VAULT/Obsidian"

# 바로가기
alias obs='cd "$OBSIDIAN_VAULT"'


# 현재 분기 폴더 이름 반환
obsidian_quarter() {
    local today=$(date +%F)
    local year=${today:0:4}
    local month=${today:5:2}
    local quarter=$(( (10#$month - 1) / 3 + 1 ))

    echo "${year}_Q${quarter}"
}

# 당일 로그 생성 및 열기
log() {
    local today=$(date +%F)
    local folder=$(obsidian_quarter)
    local dir="$OBSIDIAN_VAULT/05_Logs/$folder"
    local file="$dir/$today.md"

    mkdir -p "$dir" || return 1

    if [[ ! -e "$file" ]]; then
        (
            set -o noclobber
            cat > "$file" <<EOF
---
tags:
  - $folder
today:
  - $today
---

## 오늘 한 일


## 후일담

EOF
        ) || return 1
    fi

    if [[ "${1:-}" != "--init" ]]; then
        nvim "$file"
    fi
}




# 현재 분기 퀘스트 보드 생성 및 열기
questboard() {
    local folder=$(obsidian_quarter)
    local dir="$OBSIDIAN_VAULT/05_Logs/$folder"
    local file="$dir/${folder}_questboard.md"

    mkdir -p "$dir" || return 1

    if [[ ! -e "$file" ]]; then
        (
            set -o noclobber
            cat > "$file" <<EOF
---
tags:
  - $folder
---

# 📜 $folder 퀘스트 보드
> 해야 할 일을 모두 모아두고, 오늘 할 일만 \`Log\`로 옮긴다.

## 📥 할 일 보관함


## 🔁 반복할 일


## ✅ 완료

EOF
        ) || return 1
    fi

    if [[ "${1:-}" != "--init" ]]; then
        nvim "$file"
    fi
}
