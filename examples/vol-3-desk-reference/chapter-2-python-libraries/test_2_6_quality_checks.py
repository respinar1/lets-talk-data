# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 2.6 pytest data-quality checks. Run with: pytest -q

import pandas as pd
import pytest


# This fixture is not in the book. It supplies sample orders so the tests can run.
@pytest.fixture
def orders_df():
    return pd.DataFrame({"order_id": [100, 101, 102], "total": [9.0, 20.0, 45.0]})


def test_order_ids_unique(orders_df):
    assert orders_df["order_id"].is_unique
def test_no_missing_totals(orders_df):
    assert orders_df["total"].notna().all()
