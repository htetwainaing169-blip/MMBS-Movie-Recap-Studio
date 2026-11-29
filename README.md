---
title: MMBS Movie Recap Studio
sdk: docker
app_port: 7860
---
# MMBS Movie Recap Studio
Local single-user app. Install Python 3.10–3.12 and FFmpeg (including ffprobe) first. Windows: double-click start.bat. Linux/macOS: bash start.sh. Open http://localhost:8000. First transcription downloads the Whisper model (internet required). Install Noto Myanmar, Thai and CJK fonts locally for subtitles. Docker includes fonts and FFmpeg.

Docker: `docker build -t mmbs . && docker run --rm -p 7860:7860 mmbs`. Open localhost:7860. Hugging Face: create Docker Space and upload folder contents. Render: Docker web service; PORT is respected. Free hosts may time out, sleep, lack storage/RAM or restrict outbound services. Not guaranteed suitable for full movies. Use local PC for long jobs. API keys optional for free extractive recap and Google translation; Gemini/OpenAI keys enable narrative recap. Set OPENAI_API_KEY/GEMINI_API_KEY or enter in UI. External services need internet and may rate-limit or change. No guarantee of translation accuracy. Voice availability depends on Edge service. No visual scene understanding or automatic scene selection. Voice replaces original audio and is padded/truncated to video duration. Use authorized media only.

Security: local/private trusted users only. Public hosting requires authentication, quotas, cleanup, persistent storage, HTTPS and durable background jobs; random project IDs are not authentication. Uploaded media stays in data/ until manually removed. API requests can run for a long time. Do not expose private API keys on a shared host. No production certification.
