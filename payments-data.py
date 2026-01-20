import csv
import random
import uuid
from datetime import datetime

payment_methods = ["UPI", "CARD", "NETBANKING"]
statuses = ["SUCCESS", "FAILED"]

with open("payments.csv", "w", newline="") as file:
    writer = csv.writer(file)
    writer.writerow([
        "payment_id", "timestamp", "method", "amount", "status", "error_code"
    ])

    for _ in range(100):
        status = random.choice(statuses)
        writer.writerow([
            str(uuid.uuid4()),
            datetime.utcnow().isoformat(),
            random.choice(payment_methods),
            random.randint(100, 5000),
            status,
            "TIMEOUT" if status == "FAILED" else ""
        ])
