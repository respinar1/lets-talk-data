# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 2.6 pytest. Run with: pytest -q

import pytest
def add(a, b):
    return a + b
@pytest.mark.parametrize("a,b,r", [(1, 2, 3), (0, 0, 0)])
def test_add(a, b, r):
    assert add(a, b) == r
def test_divide_by_zero():
    with pytest.raises(ZeroDivisionError):
        1 / 0
