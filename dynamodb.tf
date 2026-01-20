resource "aws_dynamodb_table" "processed_data" {
  name         = "ProcessedDataTable" # DynamoDB table name
  billing_mode = "PAY_PER_REQUEST" # On-Demand capacity mode
  hash_key     = "record_id"       # Primary key

  attribute {
    name = "record_id"
    type = "S"
  }
}


