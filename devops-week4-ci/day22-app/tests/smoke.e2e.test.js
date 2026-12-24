import { describe, it, expect } from "vitest";
import app from "../src/app.js";

describe("Application journey", () => {
  it("serves health and creates an order", async () => {
    const server = app.listen(0);
    const port = server.address().port;
    const base = `http://127.0.0.1:${port}`;

    try {
      const health = await fetch(`${base}/health`);
      expect(health.status).toBe(200);

      const order = await fetch(`${base}/orders`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ price: 200, quantity: 2 })
      });

      expect(order.status).toBe(201);
      expect(await order.json()).toMatchObject({ total: 400 });
    } finally {
      await new Promise((resolve) => server.close(resolve));
    }
  });
});
