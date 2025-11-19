#!/bin/sh

echo "점수를 입력하세요 (공백으로 여러 개 입력 가능):"
read scores   # 사용자가 입력한 모든 점수를 scores 변수에 저장

# 총합과 개수를 저장할 변수
total=0
count=0

echo "=== 과목별 등급 ==="
for s in $scores
do
    # 정수 체크
    if [ "$s" -ge 0 ] 2>/dev/null; then
        # 점수 누적
        total=$((total + s))
        count=$((count + 1))

        # 개별 등급
        if [ "$s" -ge 90 ]; then
            grade="A"
        else
            grade="B"
        fi

        echo "$s 점 → $grade 등급"
    else
        echo "⚠잘못된 입력: $s"
    fi
done

# 평균 계산
avg=$(( total / count ))

echo ""
echo "총 과목 수: $count"
echo "평균 점수: $avg"

# 평균 등급
if [ "$avg" -ge 90 ]; then
    avg_grade="A"
else
    avg_grade="B"
fi

echo "평균 등급: $avg_grade"

