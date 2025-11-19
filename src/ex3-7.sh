#!/bin/sh

echo "[ex3-7] 입력된 인자 개수 검사"

# 인자 개수 확인
if [ $# -lt 2 ]; then
    echo "❌ 인자가 부족합니다."
    echo "사용법: ./ex3-7.sh arg1 arg2 ..."
    exit 1
fi

echo "입력된 인자 개수: $#"
echo "입력된 인자 목록: $@"

echo "[ex3-7] 실행 완료"
