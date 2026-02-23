#!/bin/bash

cd /home/runner/workspace/backend
PYTHONPATH=/home/runner/workspace/backend uvicorn app.main:app --host 0.0.0.0 --port 8000 --timeout-graceful-shutdown 5 &
BACKEND_PID=$!

cd /home/runner/workspace/frontend
npx vite --host 0.0.0.0 --port 5000 &
FRONTEND_PID=$!

wait $BACKEND_PID $FRONTEND_PID
