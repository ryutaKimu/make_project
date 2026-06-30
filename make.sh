#!/bin/bash
if [ $# -lt 2 ]; then
    echo "エラー: 引数が足りません" >&2
    exit 1;
elif [ $# -gt 2 ]; then
    echo "エラー: 引数が多いです" >&2
    exit 1;
fi

contains_japanese() {
    local input=$1
    if [[ $input =~ [^\x00-\x7F] ]]; then
        return 0
    else
        return 1
    fi
}

projectName=$1
targetDir="../"

if contains_japanese "$projectName"; then
    echo "エラー: 日本語は使用できません" >&2
    exit 1
fi

if [ -d "${targetDir}${projectName}" ]; then
    echo "エラー: 指定したディレクトリは既に存在しています" >&2
    exit 1
fi

mkdir "../$projectName"

extensions=("go" "php")
input=$2

isValid=false

for ext in "${extensions[@]}"; do
    if [ "$ext" = "$input" ]; then
        isValid=true
        break
    fi
done

if [ "$isValid" = false ]; then
    echo "エラー: goまたはphp以外の拡張子は使用できません" >&2
    exit 1;
fi

if [ "$input" = "go" ]; then
    bash go.sh "$projectName" "$input"
elif [ "$input" = "php" ]; then
    bash php.sh "$projectName"
fi

