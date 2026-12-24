#!/bin/bash
# SPDX-FileCopyrightText: 2026 Itsuki Okubo
# SPDX-License-Identifier: BSD-3-Clause

ng () {
        echo "${1}行目のテスト失敗"
        res=1
}

res=0

# 1. 空の入力を渡すテスト（デフォルトで1回振る）
out=$(./dice <<< "")
num=$(echo "$out" | sed -n '1p')
sum=$(echo "$out" | sed -n '2p')

echo "$num" | grep -Eq '^[1-6]$' || ng "$LINENO"
[ "$num" = "$sum" ] || ng "$LINENO"

# 2. 1 を渡すテスト（1回振る）
out=$(./dice <<< "1")
num=$(echo "$out" | sed -n '1p')
sum=$(echo "$out" | sed -n '2p')

echo "$num" | grep -Eq '^[1-6]$' || ng "$LINENO"
[ "$num" = "$sum" ] || ng "$LINENO"

# 3. 3 を渡すテスト（3回振り、合計が一致するか確認）
out=$(./dice <<< "3")
num=$(echo "$out" | sed -n '1p')
sum=$(echo "$out" | sed -n '2p')

echo "$num" | grep -Eq '^[1-6]{3}$' || ng "$LINENO"

calc_sum=0
for ((i=0; i<${#num}; i++)); do
    digit=${num:$i:1}
    calc_sum=$((calc_sum + digit))
done
[ "$calc_sum" -eq "$sum" ] || ng "$LINENO"

# 4. 5 を渡すテスト（5回振る）
out=$(./dice <<< "5")
num=$(echo "$out" | sed -n '1p')
sum=$(echo "$out" | sed -n '2p')

echo "$num" | grep -Eq '^[1-6]{5}$' || ng "$LINENO"

calc_sum=0
for ((i=0; i<${#num}; i++)); do
    digit=${num:$i:1}
    calc_sum=$((calc_sum + digit))
done
[ "$calc_sum" -eq "$sum" ] || ng "$LINENO"

# 5. 前後に空白がある入力のテスト（strip() の確認）
out=$(./dice <<< "  2  ")
num=$(echo "$out" | sed -n '1p')
sum=$(echo "$out" | sed -n '2p')

echo "$num" | grep -Eq '^[1-6]{2}$' || ng "$LINENO"

[ "$res" = 0 ] && echo "OK"
exit $res
