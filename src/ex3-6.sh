#!/bin/sh
# ex3-6.sh : Python 실행파일(myprog.py)을 호출하는 셸 스크립트

echo "[ex3-6] Python 프로그램을 실행합니다."
# "$@" 는 셸 스크립트에 들어온 모든 인자를 그대로 넘겨주는 문법
./myprog.py "$@"

