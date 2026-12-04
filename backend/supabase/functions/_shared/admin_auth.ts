// Admin secret check for the admin-actions function. Until the web console exists,
// admin calls carry the secret in the x-admin-secret header.

async function sha256(text: string): Promise<Uint8Array> {
  return new Uint8Array(await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text)));
}

/// Compares two secrets by their SHA-256 digests. Both digests are 32 bytes, so the
/// comparison takes the same time whatever length the presented value has.
export async function sameSecret(presented: string, expected: string): Promise<boolean> {
  const [a, b] = await Promise.all([sha256(presented), sha256(expected)]);
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a[i] ^ b[i];
  return diff === 0;
}
