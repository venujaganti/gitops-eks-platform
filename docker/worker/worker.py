import os
import time
import logging
from datetime import datetime, timezone

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)

environment = os.getenv("APP_ENV", "development")

logging.info("GitOps EKS Worker started")
logging.info("Environment: %s", environment)

while True:
    logging.info(
        "Worker heartbeat: processing background tasks | UTC: %s",
        datetime.now(timezone.utc).isoformat()
    )
    time.sleep(30)
