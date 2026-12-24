export function calculateTotal(price, quantity) {
  if (price <= 0 || quantity <= 0) {
    throw new Error("Invalid order");
  }

  return price * quantity;
}
