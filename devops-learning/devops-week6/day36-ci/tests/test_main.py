import pytest

from app.main import calculate_total, get_status


def test_calculate_total():
    assert calculate_total(100, 3) == 300


def test_zero_quantity():
    assert calculate_total(100, 0) == 0


def test_negative_price():
    with pytest.raises(ValueError):
        calculate_total(-100, 2)


def test_application_status():
    assert get_status()["status"] == "running"
