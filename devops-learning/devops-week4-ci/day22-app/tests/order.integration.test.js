import { describe, it, expect } from "vitest";
import request from "supertest";
import app from "../src/app.js";

describe("Order API integration", () => {
  it("creates a valid order", async () => {
    const response = await request(app)
      .post("/orders")
      .send({ price: 100, quantity: 3 });

    expect(response.status).toBe(201);
    expect(response.body.total).toBe(300);
  });

  it("rejects an invalid order", async () => {
    const response = await request(app)
      .post("/orders")
      .send({ price: -100, quantity: 3 });

    expect(response.status).toBe(400);
  });
});
