import { describe, it, expect } from "vitest";
import { calculateTotal } from "../src/order.js";

describe("Order calculation", () => {
  it("calculates total price", () => {
    expect(calculateTotal(100, 3)).toBe(300);
  });

  it("rejects invalid price", () => {
    expect(() => calculateTotal(0, 2)).toThrow();
  });
});
