resource "aws_sns_topic" "alerts" {
  name = "serverless-pipeline-alerts"
}

resource "aws_sns_topic_subscription" "email_alert" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

resource "aws_cloudwatch_metric_alarm" "lambda_errors" {
  alarm_name          = "ServerlessPipelineLambdaErrors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1 # Number of periods to evaluate the alarm state
  metric_name         = "Errors" # if you want to monitor invocations, use "Invocations" .but here we monitor errors based on the number of payment failures is more than 20 failed in csv file.
  namespace           = "AWS/Lambda"
  period              = 300 # 5 minutes (in 5 minutes if your function has more than 1 error, the alarm will trigger)
  statistic           = "Sum" # Sum of errors in the period of 5 minutes
  threshold           = 1

  dimensions = {
    FunctionName = aws_lambda_function.processor.function_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]

}