#!/usr/bin/env bash
set -euo pipefail

export OPENAI_API_TYPE="${OPENAI_API_TYPE:-open_ai}"

export OPENAI_API_BASE="${OPENAI_API_BASE:-http://127.0.0.1:8000/v1}"
export OPENAI_API_KEY="${OPENAI_API_KEY:-EMPTY}"
# Other models: Qwen3.6-35B-A3B, Ministral-3-14B-Reasoning-2512
export MODEL_NAME="${MODEL_NAME:-Qwen2.5-Coder-7B-Instruct}"

export TEMPERATURE="${TEMPERATURE:-0}"
export MAX_TOKENS="${MAX_TOKENS:-16384}"

RUN_ID="${RUN_ID:-run01}"
RUN_TAG="${RUN_TAG:-temp${TEMPERATURE}_${RUN_ID}}"

DATA_ROOT="${DATA_ROOT:-../datasets/bird/dev}"
INPUT_FILE="${INPUT_FILE:-${DATA_ROOT}/dev.json}"
DB_PATH="${DB_PATH:-${DATA_ROOT}/dev_databases}"
TABLES_JSON_PATH="${TABLES_JSON_PATH:-${DATA_ROOT}/dev_tables.json}"
OUTPUT_DIR="${OUTPUT_DIR:-outputs/ebasql_bird_dev_${MODEL_NAME}_${RUN_TAG}}"
OUTPUT_FILE="${OUTPUT_FILE:-${OUTPUT_DIR}/ebasql_bird_dev_${MODEL_NAME}_${RUN_TAG}.jsonl}"
LOG_FILE="${LOG_FILE:-${OUTPUT_DIR}/run.log}"
WORKERS="${WORKERS:-16}"

cd "$(dirname "${BASH_SOURCE[0]}")"
EBA_RECORD_API_CONTENT=1 python run.py \
    --workers "${WORKERS}" \
    --dataset_name bird \
    --dataset_mode dev \
    --input_file "${INPUT_FILE}" \
    --db_path "${DB_PATH}" \
    --tables_json_path "${TABLES_JSON_PATH}" \
    --output_file "${OUTPUT_FILE}" \
    --log_file "${LOG_FILE}" \
    "$@"
