def calculate_total(price, quantity):
    if price < 0 or quantity < 0:
        raise ValueError("Price and quantity must be non-negative")

    return price * quantity


def get_status():
    return {
        "application": "week6-ci-demo",
        "status": "running"
    }
