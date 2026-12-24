import express from "express";
import { calculateTotal } from "./order.js";

const app = express();

app.use(express.json());

app.get("/health", (req, res) => {
  res.status(200).json({ status: "healthy" });
});

app.get("/version", (req, res) => {
  res.json({
    version: process.env.APP_VERSION || "1.0.0"
  });
});

app.post("/orders", (req, res) => {
  try {
    const { price, quantity } = req.body;
    const total = calculateTotal(price, quantity);

    res.status(201).json({
      message: "Order created",
      total
    });
  } catch {
    res.status(400).json({
      error: "Invalid order"
    });
  }
});

export default app;
