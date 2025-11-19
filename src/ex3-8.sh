#!/bin/bash


DB_DIR="DB"
TRAIN_DIR="train"
ZIP_FILE="${DB_DIR}.zip"
NUM_FILES=5


echo "[ex3-8] ${DB_DIR} 폴더 확인 중..."


if [ ! -d "./${DB_DIR}" ]; then
    echo "${DB_DIR} 폴더가 없어서 새로 생성합니다."
    mkdir -p "${DB_DIR}"
else
    
    echo "${DB_DIR} 폴더가 이미 존재합니다. 내용을 초기화합니다."
    rm -rf "${DB_DIR}"/* 
    
    [ -f "./${ZIP_FILE}" ] && rm -f "./${ZIP_FILE}"
fi

echo ""


echo "${DB_DIR} 폴더 안에 파일 ${NUM_FILES}개 생성 중..."
for i in $(seq 1 ${NUM_FILES}) 
do
    echo "This is file ${i} created on $(date)" > "${DB_DIR}/file${i}.txt"
done

echo "${NUM_FILES}개 파일 생성 완료!"


echo "${DB_DIR} 폴더를 압축합니다..."

if command -v zip &> /dev/null
then
    
    zip -r "${ZIP_FILE}" "${DB_DIR}" > /dev/null 2>&1
    echo "압축 완료! -> ${ZIP_FILE} 생성됨"
else
    
    echo "⚠️ 경고: 'zip' 명령어를 찾을 수 없습니다. 압축 단계는 건너뜁니다."
    echo "압축을 수행하려면 'zip' 패키지를 설치해야 합니다."
fi

echo ""


echo "${TRAIN_DIR} 폴더 생성 및 초기화 중..."

mkdir -p "${TRAIN_DIR}"
rm -rf "${TRAIN_DIR}"/* echo "${TRAIN_DIR} 폴더에 ${DB_DIR} 폴더의 파일 ${NUM_FILES}개 링크 연결 중..."
for i in $(seq 1 ${NUM_FILES})
do
    
    ln -sf "../${DB_DIR}/file${i}.txt" "${TRAIN_DIR}/file${i}.txt"
done

echo ""
echo "[ex3-8] 작업 완료! 🎉"
echo "${TRAIN_DIR} 폴더에서 ${DB_DIR} 파일들이 정상적으로 심볼릭 링크되었습니다."
