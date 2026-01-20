
# Define the AWS Lambda function for processing S3 uploads and storing data in DynamoDB
resource "aws_lambda_function" "processor" {
  function_name = "Serverless-pipeline-processor"
  runtime       = "python3.13"
  handler       = "lambda.lambda_handler"
  role          = aws_iam_role.lambda_role.arn  # IAM role created in iam.tf this connects the Lambda with necessary permissions
  filename      = "lambda.zip" # Ensure you have packaged your Lambda code into lambda.zip using zip command i.e "zip lambda.zip processor.py"

  timeout = 30 # this is the max time the function can run before being terminated in seconds
}

#To allow S3 to invoke the Lambda function, you need to set up the necessary permissions:
resource "aws_lambda_permission" "allow_s3_invocation" {
  statement_id  = "AllowS3Invocation"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.processor.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.serverless-bucket.arn # S3 bucket ARN for triggering the Lambda
}
