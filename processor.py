import boto3
import csv
import uuid
from collections import Counter

s3 = boto3.client("s3")
dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table("ProcessedDataTable")

def lambda_handler(event, context):
    bucket = event["Records"][0]["s3"]["bucket"]["name"]
    key = event["Records"][0]["s3"]["object"]["key"]

    obj = s3.get_object(Bucket=bucket, Key=key)
    lines = obj["Body"].read().decode("utf-8").splitlines()

    reader = csv.DictReader(lines)

    total = 0
    failed = 0
    method_failures = Counter()

    for row in reader:
        total += 1
        if row["status"] == "FAILED":
            failed += 1
            method_failures[row["method"]] += 1

    table.put_item(
        Item={
            "record_id": str(uuid.uuid4()),
            "file_name": key,
            "total_payments": total,
            "failed_payments": failed,
            "upi_failures": method_failures.get("UPI", 0),
            "card_failures": method_failures.get("CARD", 0),
            "netbanking_failures": method_failures.get("NETBANKING", 0),
        }
    )

    failure_rate = (failed / total) * 100

    if failure_rate > 30:
        raise Exception(
            f"High failure rate detected: {failure_rate:.2f}%"
        )
    #if failed > 20:
     #   raise Exception("High payment failure rate detected")

    return {"status": "processed"}
