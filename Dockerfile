# Python 3.11 공식 이미지를 기반으로 사용
FROM python:3.11-slim

# 작업 디렉토리 설정
WORKDIR /app

# 시스템 패키지 업데이트 및 필요한 도구 설치
RUN apt-get update && apt-get install -y \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Python 의존성 파일들을 먼저 복사 (캐시 효율성을 위해)
COPY requirements.txt* ./

# requirements.txt가 없는 경우를 대비해 필요한 패키지들을 직접 설치
RUN pip install --no-cache-dir \
    fastapi==0.104.1 \
    uvicorn[standard]==0.24.0 \
    requests==2.31.0 \
    python-dotenv==1.0.0 \
    pydantic==2.4.2

# 애플리케이션 코드 복사
COPY . .

# 포트 8000 노출 (내부 포트)
EXPOSE 8000

# 애플리케이션 실행 명령어
# --host 0.0.0.0: 모든 네트워크 인터페이스에서 접근 허용
# --port 8000: 포트 8000에서 실행
# --reload: 개발 모드 (운영 환경에서는 제거 권장)
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
