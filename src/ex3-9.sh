#!/bin/bash

DB_FILE="DB.txt"

# DB 파일이 없으면 생성
if [ ! -f "$DB_FILE" ]; then
    touch "$DB_FILE"
fi

while true
do
    echo "============================"
    echo "1) 팀원 정보 추가"
    echo "2) 팀원과 한 일 기록"
    echo "3) 팀원 검색"
    echo "4) 수행 내용 검색(날짜)"
    echo "5) 종료"
    echo "============================"
    read -p "메뉴 선택: " choice

    case "$choice" in

        1)
            echo "[팀원 정보 추가]"
            read -p "이름: " name
            read -p "생일 또는 전화번호: " info
            echo "[INFO] $name | $info" >> "$DB_FILE"
            echo "추가 완료!"
            ;;

        2)
            echo "[팀원과 한 일 기록]"
            read -p "이름: " name
            read -p "날짜(YYYY-MM-DD): " date
            read -p "무슨 일?: " work
            echo "[WORK] $date | $name | $work" >> "$DB_FILE"
            echo "기록 완료!"
            ;;

        3)
            echo "[팀원 검색]"
            read -p "이름 검색: " key
            echo "== 검색 결과 =="
            grep "$key" "$DB_FILE"
            echo "==============="
            ;;

        4)
            echo "[수행 내용 검색]"
            read -p "날짜 검색(YYYY-MM-DD): " key
            echo "== 검색 결과 =="
            grep "$key" "$DB_FILE"
            echo "==============="
            ;;

        5)
            echo "종료합니다."
            exit 0
            ;;

        *)
            echo "잘못된 입력입니다."
            ;;
    esac
done
