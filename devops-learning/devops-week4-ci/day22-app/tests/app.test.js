import { describe, it, expect } from "vitest";
import app from "../src/app.js";

describe("Application", () => {
  it("should expose a health endpoint", async () => {
    const response = await new Promise((resolve) => {
      const server = app.listen(0, () => {
        const port = server.address().port;

        fetch(`http://127.0.0.1:${port}/health`)
          .then(resolve)
          .finally(() => server.close());
      });
    });

    expect(response.status).toBe(200);
    expect(await response.json()).toEqual({
      status: "healthy"
    });
  });
});
