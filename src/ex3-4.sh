#!/bin/sh

scores=""

while true
do
    echo "===================="
    echo "1) 과목 성적 추가"
    echo "2) 입력된 모든 점수 보기"
    echo "3) 평균 점수 확인"
    echo "4) 평균 등급(GPA) 변환"
    echo "5) 종료"
    echo "===================="
    printf "번호 선택: "
    read choice

    case $choice in
        1)
            printf "성적 입력 (0~100): "
            read score
            scores="$scores $score"
            echo "성적이 추가되었습니다."
            ;;

        2)
            echo "=== 입력된 모든 점수 ==="
            echo $scores
            ;;

        3)
            count=0
            sum=0
            for s in $scores
            do
                sum=$((sum + s))
                count=$((count + 1))
            done

            if [ $count -eq 0 ]; then
                echo "성적이 없습니다."
            else
                avg=$((sum / count))
                echo "평균 점수: $avg"
            fi
            ;;

        4)
            count=0
            sum=0
            for s in $scores
            do
                sum=$((sum + s))
                count=$((count + 1))
            done

            if [ $count -eq 0 ]; then
                echo "성적이 없습니다."
            else
                avg=$((sum / count))
                if [ $avg -ge 90 ]; then grade="A"
                elif [ $avg -ge 80 ]; then grade="B"
                elif [ $avg -ge 70 ]; then grade="C"
                else grade="D"
                fi

                echo "평균 등급(GPA): $grade"
            fi
            ;;

        5)
            echo "프로그램을 종료합니다."
            exit 0
            ;;

        *)
            echo "잘못된 입력입니다. 1~5 중 선택하세요."
            ;;
    esac
done
