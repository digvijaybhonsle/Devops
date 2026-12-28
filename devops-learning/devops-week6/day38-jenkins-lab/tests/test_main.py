from app.main import greet, multiply


def test_greet():
    assert greet("DevOps") == "Hello, DevOps!"


def test_multiply():
    assert multiply(4, 5) == 20
