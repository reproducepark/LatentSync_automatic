# LatentSync 환경 설정 PowerShell 스크립트
Write-Host "LatentSync 환경 설정을 시작합니다..." -ForegroundColor Green

# conda 환경 생성
Write-Host "conda 환경을 생성합니다..." -ForegroundColor Yellow
conda create -y -n latentsync python=3.10.13
if ($LASTEXITCODE -ne 0) {
    Write-Host "conda 환경 생성에 실패했습니다." -ForegroundColor Red
    Read-Host "계속하려면 아무 키나 누르세요"
    exit 1
}

# conda 환경 활성화
Write-Host "conda 환경을 활성화합니다..." -ForegroundColor Yellow
conda activate latentsync
if ($LASTEXITCODE -ne 0) {
    Write-Host "conda 환경 활성화에 실패했습니다." -ForegroundColor Red
    Read-Host "계속하려면 아무 키나 누르세요"
    exit 1
}

# ffmpeg 설치
Write-Host "ffmpeg를 설치합니다..." -ForegroundColor Yellow
conda install -y -c conda-forge ffmpeg
if ($LASTEXITCODE -ne 0) {
    Write-Host "ffmpeg 설치에 실패했습니다." -ForegroundColor Red
    Read-Host "계속하려면 아무 키나 누르세요"
    exit 1
}

# Python 의존성 설치
Write-Host "Python 의존성을 설치합니다..." -ForegroundColor Yellow
pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) {
    Write-Host "Python 의존성 설치에 실패했습니다." -ForegroundColor Red
    Read-Host "계속하려면 아무 키나 누르세요"
    exit 1
}

# OpenCV 의존성 - 윈도우에서는 conda로 설치
Write-Host "OpenCV 의존성을 설치합니다..." -ForegroundColor Yellow
conda install -y -c conda-forge opencv
if ($LASTEXITCODE -ne 0) {
    Write-Host "OpenCV 설치에 실패했습니다." -ForegroundColor Red
    Read-Host "계속하려면 아무 키나 누르세요"
    exit 1
}

# checkpoints 디렉토리 생성
if (-not (Test-Path "checkpoints")) {
    New-Item -ItemType Directory -Name "checkpoints"
    Write-Host "checkpoints 디렉토리를 생성했습니다." -ForegroundColor Green
}

# HuggingFace에서 체크포인트 다운로드
Write-Host "체크포인트를 다운로드합니다..." -ForegroundColor Yellow
huggingface-cli download ByteDance/LatentSync-1.6 whisper/tiny.pt --local-dir checkpoints
if ($LASTEXITCODE -ne 0) {
    Write-Host "whisper/tiny.pt 다운로드에 실패했습니다." -ForegroundColor Red
    Read-Host "계속하려면 아무 키나 누르세요"
    exit 1
}

huggingface-cli download ByteDance/LatentSync-1.6 latentsync_unet.pt --local-dir checkpoints
if ($LASTEXITCODE -ne 0) {
    Write-Host "latentsync_unet.pt 다운로드에 실패했습니다." -ForegroundColor Red
    Read-Host "계속하려면 아무 키나 누르세요"
    exit 1
}

Write-Host "환경 설정이 완료되었습니다!" -ForegroundColor Green
Write-Host "conda activate latentsync 명령어로 환경을 활성화하세요." -ForegroundColor Cyan
Read-Host "계속하려면 아무 키나 누르세요" 