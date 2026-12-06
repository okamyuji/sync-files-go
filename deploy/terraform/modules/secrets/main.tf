// Package secrets アプリが起動時に読むシークレットの入れ物。
//
// 名前は deploy/scripts/seed-secrets.sh と一致させる。
// docs/09 §9 にある cloudflared のトークンは、cloudflared を置かない
// 今の EC2 構成 (envs/*/main.tf) では作らない。
//
// 値は Terraform で持たない（state に平文で残るため）。
// 作成後に deploy/scripts/seed-secrets.sh で初期値を入れる。

terraform {
  required_version = ">= 1.7.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.60" }
  }
}

locals {
  tags = merge(var.tags, {
    Project = "sync-files-go"
    Env     = var.env
    Module  = "secrets"
  })
  prefix = "sync-files-go/${var.env}"
}

resource "aws_secretsmanager_secret" "db_password" {
  name                    = "${local.prefix}/db/password"
  description             = "DB_PASSWORD (sync_app ユーザの DB パスワード)"
  recovery_window_in_days = var.recovery_window_in_days
  tags                    = local.tags
}

resource "aws_secretsmanager_secret" "aes_master" {
  name                    = "${local.prefix}/aes/master-key"
  description             = "AES_MASTER_KEY (base64 32 bytes)"
  recovery_window_in_days = var.recovery_window_in_days
  tags                    = local.tags
}

resource "aws_secretsmanager_secret" "totp_hmac" {
  name                    = "${local.prefix}/totp/hmac-key"
  description             = "TOTP_HMAC_KEY (base64 32 bytes)"
  recovery_window_in_days = var.recovery_window_in_days
  tags                    = local.tags
}

resource "aws_secretsmanager_secret" "csrf" {
  name                    = "${local.prefix}/csrf/key"
  description             = "CSRF_KEY (base64 32 bytes)"
  recovery_window_in_days = var.recovery_window_in_days
  tags                    = local.tags
}

resource "aws_secretsmanager_secret" "session" {
  name                    = "${local.prefix}/session/key"
  description             = "SESSION_KEY (base64 32 bytes)"
  recovery_window_in_days = var.recovery_window_in_days
  tags                    = local.tags
}
