import { test } from "node:test";
import assert from "node:assert/strict";
import { withCors } from "./cors.ts";

const handler = withCors(() => new Response("ok", { status: 200 }));
const req = (origin?: string, method = "POST") =>
  new Request("https://example.test/fn", { method, headers: origin ? { origin } : {} });

test("the web app origin is allowed", async () => {
  const res = await handler(req("https://gorse-hill.github.io"));
  assert.equal(res.headers.get("access-control-allow-origin"), "https://gorse-hill.github.io");
});

test("other origins get no allow-origin header", async () => {
  const res = await handler(req("https://evil.example"));
  assert.equal(res.headers.get("access-control-allow-origin"), null);
  assert.equal(res.status, 200);
});

test("preflight answers 204 and requests without Origin still work", async () => {
  assert.equal((await handler(req("https://gorse-hill.github.io", "OPTIONS"))).status, 204);
  assert.equal((await handler(req())).status, 200);
});

test("a thrown error still returns a 500 with CORS headers", async () => {
  const bad = withCors(() => { throw new Error("boom"); });
  const res = await bad(req("https://gorse-hill.github.io"));
  assert.equal(res.status, 500);
  assert.equal(res.headers.get("access-control-allow-origin"), "https://gorse-hill.github.io");
});
