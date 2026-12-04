import { test } from "node:test";
import assert from "node:assert/strict";
import { sameSecret } from "./admin_auth.ts";

test("sameSecret accepts the matching secret", async () => {
  assert.equal(await sameSecret("abc123", "abc123"), true);
});

test("sameSecret rejects different, shorter, longer and empty values", async () => {
  assert.equal(await sameSecret("abc124", "abc123"), false);
  assert.equal(await sameSecret("abc12", "abc123"), false);
  assert.equal(await sameSecret("abc1234", "abc123"), false);
  assert.equal(await sameSecret("", "abc123"), false);
});
