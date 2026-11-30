#!/usr/bin/env bash
set -euo pipefail

export OPENAI_API_TYPE="${OPENAI_API_TYPE:-open_ai}"
export OPENAI_API_BASE="${OPENAI_API_BASE:-http://127.0.0.1:8000/v1}"
export OPENAI_API_KEY="${OPENAI_API_KEY:-EMPTY}"

export TEMPERATURE="${TEMPERATURE:-0}"
export MODEL_NAME="${MODEL_NAME:-Qwen3.6-35B-A3B}"
# export MODEL_NAME="Qwen2.5-Coder-7B-Instruct"
# export MODEL_NAME="Ministral-3-14B-Reasoning-2512"

DATA_ROOT="${DATA_ROOT:-../datasets/spider}"
INPUT_FILE="${INPUT_FILE:-${DATA_ROOT}/dev.json}"
DB_PATH="${DB_PATH:-${DATA_ROOT}/database}"
TABLES_JSON_PATH="${TABLES_JSON_PATH:-${DATA_ROOT}/tables.json}"
export MAX_TOKENS="${MAX_TOKENS:-16384}"
MODEL_TAG="${MODEL_TAG:-${MODEL_NAME//\//_}}"
RUN_ID="${RUN_ID:-run01}"
RUN_TAG="${RUN_TAG:-temp${TEMPERATURE}_${RUN_ID}}"
OUTPUT_DIR="${OUTPUT_DIR:-outputs/ebasql_spider_dev_${MODEL_TAG}_${RUN_TAG}}"
OUTPUT_FILE="${OUTPUT_FILE:-${OUTPUT_DIR}/output.jsonl}"
LOG_FILE="${LOG_FILE:-${OUTPUT_DIR}/run.log}"
WORKERS="${WORKERS:-16}"

cd "$(dirname "${BASH_SOURCE[0]}")"
mkdir -p "${OUTPUT_DIR}"
exec "${PYTHON_BIN:-python}" run.py \
    --dataset_name spider \
    --dataset_mode dev \
    --input_file "${INPUT_FILE}" \
    --db_path "${DB_PATH}" \
    --tables_json_path "${TABLES_JSON_PATH}" \
    --output_file "${OUTPUT_FILE}" \
    --log_file "${LOG_FILE}" \
    --workers "${WORKERS}" \
    "$@"
