output "secret_arns" {
  description = "Secrets Manager ARN マップ (db_password / aes_master / totp_hmac / csrf / session)"
  value = {
    db_password = aws_secretsmanager_secret.db_password.arn
    aes_master  = aws_secretsmanager_secret.aes_master.arn
    totp_hmac   = aws_secretsmanager_secret.totp_hmac.arn
    csrf        = aws_secretsmanager_secret.csrf.arn
    session     = aws_secretsmanager_secret.session.arn
  }
}
