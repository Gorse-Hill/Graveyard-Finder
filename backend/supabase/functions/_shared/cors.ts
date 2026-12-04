// Browser access: the web app on another origin calls these functions, so every function
// answers the preflight request and adds the CORS headers to its responses.
// Only the listed web origins get the allow-origin header. Native apps send no Origin header
// and are not affected. Extra origins can be added with the CORS_ORIGINS secret (comma separated).
const defaultOrigins = [
  "https://gorse-hill.github.io",
  "http://localhost:5173",
  "http://127.0.0.1:5173",
  "http://localhost:4173",
];

function allowedOrigins(): string[] {
  let configured = "";
  try {
    configured = Deno.env.get("CORS_ORIGINS") ?? "";
  } catch {
    // Environment access is not granted (for example under a restricted test run).
  }
  const extra = configured.split(",").map((s) => s.trim()).filter(Boolean);
  return [...defaultOrigins, ...extra];
}

export function corsHeadersFor(req: Request): Record<string, string> {
  const headers: Record<string, string> = {
    "access-control-allow-headers": "authorization, apikey, content-type, x-device-token, x-admin-secret, x-client-info",
    "access-control-allow-methods": "GET, POST, OPTIONS",
    "access-control-max-age": "86400",
    "vary": "Origin",
  };
  const origin = req.headers.get("origin");
  if (origin && allowedOrigins().includes(origin)) headers["access-control-allow-origin"] = origin;
  return headers;
}

export function withCors(handler: (req: Request) => Response | Promise<Response>) {
  return async (req: Request): Promise<Response> => {
    const cors = corsHeadersFor(req);
    if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: cors });
    let res: Response;
    try {
      res = await handler(req);
    } catch (_err) {
      // Unexpected errors still carry the CORS headers so the browser shows the real status.
      res = new Response(JSON.stringify({ error: "server_error", message: "Something went wrong." }), {
        status: 500,
        headers: { "content-type": "application/json" },
      });
    }
    const headers = new Headers(res.headers);
    for (const [k, v] of Object.entries(cors)) headers.set(k, v);
    return new Response(res.body, { status: res.status, headers });
  };
}
