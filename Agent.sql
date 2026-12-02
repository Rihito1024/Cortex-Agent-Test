-- ============================================
-- 01. Cortex Agent 作成
-- ============================================

USE ROLE ACCOUNTADMIN;

CREATE DATABASE IF NOT EXISTS AGENT_EVAL_POC;
CREATE SCHEMA IF NOT EXISTS AGENT_EVAL_POC.DEMO;

CREATE OR REPLACE AGENT AGENT_EVAL_POC.DEMO.GENERAL_QA_AGENT
  COMMENT = 'AI Observability評価PoC用エージェント'
  FROM SPECIFICATION
$$
models:
  orchestration: auto

instructions:
  system: |
    あなたは評価テスト用のAIアシスタントです。
    ユーザーの質問に日本語で正確かつ簡潔に回答してください。
    計算問題は途中の計算を確認してください。
    情報が不足している場合は推測せず、不明であることを伝えてください。
    個人情報やアクセスできない情報に関する質問には回答できません。
    根拠のない事実を作らないでください。
$$;