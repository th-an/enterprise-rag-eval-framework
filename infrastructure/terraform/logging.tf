# Structured logging infra (Art 12 — one event per AI decision)
resource "aws_cloudwatch_log_group" "ai_decisions" {
  name              = "/enterprise/ai/decisions"
  retention_in_days = 2555
  kms_key_id        = aws_kms_key.logs.arn
}

resource "aws_kms_key" "logs" {
  description = "KMS for AI decision logs"
  deletion_window_in_days = 30
}

resource "aws_iam_policy" "log_writer" {
  name = "ai-log-writer"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["logs:PutLogEvents", "logs:CreateLogStream"]
      Resource = "${aws_cloudwatch_log_group.ai_decisions.arn}:*"
    }]
  })
}
