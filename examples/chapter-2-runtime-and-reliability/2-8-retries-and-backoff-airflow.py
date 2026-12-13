from datetime import timedelta
default_args = {
    "retries": 4,                                # redial up to 4 more times after the first failure
    "retry_delay": timedelta(seconds=30),        # the base wait before the first redial
    "retry_exponential_backoff": True,           # lengthen the wait after each failed redial
    "max_retry_delay": timedelta(minutes=10),    # never wait longer than this between tries
}
