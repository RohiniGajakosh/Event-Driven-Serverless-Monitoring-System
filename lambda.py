import boto3
import uuid
import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table("ProcessedDataTable")

def lambda_handler(event, context):
    logger.info("Lambda triggered with event: %s", event)
    bucket = event["Records"][0]["s3"]["bucket"]["name"]
    key = event["Records"][0]["s3"]["object"]["key"]

    logger.info("Bucket: %s, Key: %s", bucket, key)

    record_id = str(uuid.uuid4())

    table.put_item(
        Item={
            "record_id": record_id,
            "bucket": bucket,
            "filename": key
        }
    )

    logger.info("Item inserted: %s", record_id)

    return {"status": "success"}
