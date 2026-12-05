variable "env" {
  description = "環境名"
  type        = string
}

variable "recovery_window_in_days" {
  description = "削除後に復元できる日数。0 なら即時削除 (dev 用)"
  type        = number
  default     = 30

  validation {
    condition     = floor(var.recovery_window_in_days) == var.recovery_window_in_days && (var.recovery_window_in_days == 0 || (var.recovery_window_in_days >= 7 && var.recovery_window_in_days <= 30))
    error_message = "recovery_window_in_days は整数の 0 か 7〜30 (Secrets Manager の制約)。"
  }
}

variable "tags" {
  description = "共通タグ"
  type        = map(string)
  default     = {}
}
