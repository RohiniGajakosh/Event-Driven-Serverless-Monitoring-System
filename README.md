# 📊 Event-Driven Serverless Monitoring System (AWS)

## Overview
This project demonstrates how a real-world, event-driven serverless monitoring system can be designed on AWS using Terraform.
Instead of focusing on CI/CD pipelines or application development, the goal here is to understand how systems automatically react to events, process data, and generate alerts — without managing servers.
The project simulates how backend systems generate logs (for example, payment or transaction logs) and how those logs can be automatically monitored for anomalies.

## 📌 What Problem Does This Solve?

In many real systems:
- Transaction or operational failures are detected too late
- Teams rely on manual checks or dashboards
- There is no automated alerting when failure patterns appear

This project solves that by:
- Automatically processing logs when they arrive
- Converting business anomalies into operational alerts
- Notifying teams in near real time
- Doing all of this serverlessly

## 🧰 Technologies Used:
- AWS S3 – log ingestion
- AWS Lambda – serverless processing
- AWS DynamoDB – storing aggregated metrics
- Amazon CloudWatch – monitoring and alarms
- Amazon SNS – email notifications
- Terraform – Infrastructure as Code
- Python – data generation and processing

## 🔑 Key Concepts You’ll Learn
- Event-driven architecture (S3 → Lambda)
- Serverless monitoring and alerting
- Terraform state management
- CloudWatch metrics vs business logic
- Debugging real AWS integration issues

## 🚀 Step-by-Step Setup Guide

### 1️⃣ Prerequisites
Make sure you have:
- AWS account
- AWS CLI configured (`aws configure`)
- Terraform ≥ 1.5
- Python ≥ 3.9

### 2️⃣ Generate Synthetic Payment Data
We do not use real payment data. Instead, we generate synthetic transaction logs that mimic real backend exports.

Run the data generator:
```bash
python payments-data.py
```
This creates `payments.csv` with 100 fake payment records.

### 3️⃣ Deploy Infrastructure with Terraform
Navigate to the project directory:
```bash
cd Event-Driven-Serverless-Monitoring-System
```

Initialize Terraform:
```bash
terraform init
```

Plan the deployment:
```bash
terraform plan
```

Apply the changes:
```bash
terraform apply
```
Confirm with `yes`. This will:
- Create S3 bucket
- Set up DynamoDB table
- Deploy Lambda function
- Configure IAM roles and policies
- Set up CloudWatch alarms and SNS notifications
- Upload `payments.csv` to S3 (triggering the Lambda)

### 4️⃣ Verify the System
- Check DynamoDB table `ProcessedDataTable` for inserted items.
- Check CloudWatch logs for Lambda execution.
- If failure rate > 30%, an alarm triggers (check SNS for email).

### 5️⃣ Clean Up
Destroy resources:
```bash
terraform destroy
```

## 📁 Project Structure
- `payments-data.py`: Generates synthetic CSV data.
- `lambda.py`: Lambda function for metadata insertion.
- `processor.py`: (Optional) Advanced processing Lambda.
- `*.tf`: Terraform configuration files.
- `README.md`: This file.

## 🐛 Common Issues & Fixes
- **S3 Bucket Name Taken**: Change `bucket` in `s3.tf`.
- **IAM Permissions**: Ensure policies are attached.
- **Lambda Runtime**: Use supported Python version.
- **Event Not Triggering**: Manual upload or use null_resource.

