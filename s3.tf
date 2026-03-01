resource "aws_s3_bucket" "serverless-bucket" {
  bucket = "my-serverless-bucket-00123" # Ensure this name is globally unique
  force_destroy = true

  tags = {
    Name        = "My-serverless-bucket"
    Environment = "Dev"
  }
}
# resource "aws_s3_object" "payment_csv" {
#   bucket = aws_s3_bucket.serverless-bucket.id
#   key    = "input/payments.csv"
#   source = "payments.csv"

#   etag = filemd5("payments.csv")
#   depends_on = [ aws_s3_bucket.serverless-bucket ]
# }


#To trigger a Lambda function on S3 events, by setting up the event notification in the S3 bucket resource or use a separate aws_s3_bucket_notification resource. Here's an example of how to set up an S3 event notification to trigger a Lambda function:
resource "aws_s3_bucket_notification" "s3_lambda_trigger" {
  bucket = aws_s3_bucket.serverless-bucket.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.processor.arn
    events              = ["s3:ObjectCreated:*"]
  }

  depends_on = [aws_lambda_permission.allow_s3_invocation]
}

# Null resource to upload the CSV after the bucket and notification are set up
resource "null_resource" "upload_csv" {
  depends_on = [aws_s3_bucket_notification.s3_lambda_trigger]
  # this will run a local command in cli to upload the file to S3
  provisioner "local-exec" {
    command = "aws s3 cp payments.csv s3://${aws_s3_bucket.serverless-bucket.bucket}/input/payments.csv"
  }
}