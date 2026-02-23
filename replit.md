# AI Manus - AI Agent Platform

## Overview
AI Manus is an AI Agent platform with FastAPI backend and Vue 3 frontend, migrated from GitHub to run on Replit. The project maintains original logic unchanged - only adapted for Replit compatibility.

## Current State
- Application is running: Frontend (Vite on port 5000) + Backend (FastAPI on port 8000)
- MongoDB connected (external MongoDB Atlas)
- Redis connected (external Redis Cloud, port 16364)
- Docker sandbox gracefully disabled (Docker unavailable on Replit)
- Login page is accessible

## Architecture
- **Backend**: Python FastAPI, Beanie ODM (MongoDB), Redis for caching/queues
- **Frontend**: Vue 3 + Vite + TailwindCSS 3 + Monaco Editor
- **Auth**: Local auth provider (JWT)
- **AI**: Custom API proxy at API_BASE with MODEL_NAME=openai

## Key Configuration
- Frontend runs on port 5000, proxies /api to backend on port 8000
- REDIS_PORT=16364 (non-standard port for Redis Cloud)
- Docker imports made conditional (try-except) for Replit compatibility
- noVNC downgraded to v1.5.0 (v1.6.0 had top-level await issues with esbuild)
- TailwindCSS v3.3.2 (v4 incompatible with project's PostCSS config)

## Important Files
- `start.sh` - Startup script (runs backend + frontend)
- `backend/app/core/config.py` - Backend configuration
- `backend/app/main.py` - FastAPI application entry
- `frontend/vite.config.ts` - Vite configuration
- `backend/app/infrastructure/external/sandbox/docker_sandbox.py` - Docker sandbox (conditionally disabled)
- `backend/app/infrastructure/external/llm/openai_llm.py` - LLM integration

## Environment Variables / Secrets
- API_KEY, API_BASE - AI API proxy credentials
- JWT_SECRET_KEY - JWT authentication
- MONGODB_URI - MongoDB Atlas connection
- REDIS_HOST, REDIS_PASSWORD, REDIS_PORT - Redis Cloud connection
- MODEL_NAME=openai, AUTH_PROVIDER=local, LOG_LEVEL=INFO

## User Preferences
- Do NOT change original project logic - only migrate for Replit compatibility
- Must test chat AI functionality until it works successfully
- User's API proxy: https://github.com/Dzakiart19/apiai (Provider: Auto, Model: openai)

## Recent Changes
- 2026-02-23: Initial Replit migration complete
  - Installed Python 3.11, Node.js 18, all dependencies
  - Fixed Docker imports (conditional try-except)
  - Fixed noVNC version (1.6.0 -> 1.5.0)
  - Fixed TailwindCSS version (4.x -> 3.3.2)
  - Set REDIS_PORT=16364 for Redis Cloud
  - Configured Vite with esnext target, allowedHosts, proxy
  - Application starts and shows login page
