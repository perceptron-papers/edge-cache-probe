import { createServer } from "node:http";

// Edge-cache probe app. Every origin render increments a counter and
// stamps the time, so a cached response is provable from the body
// alone: a cache hit returns an older stamp and an unchanged counter.
const VERSION = "v2";
let renders = 0;

function page(kind, path) {
  renders += 1;
  return {
    kind,
    path,
    version: VERSION,
    render: renders,
    rendered_at: new Date().toISOString(),
  };
}

const server = createServer((req, res) => {
  const u = new URL(req.url, "http://x");
  const path = u.pathname;
  if (req.method === "GET" && path.startsWith("/papers/")) {
    const body = page("paper", path);
    res.writeHead(200, { "content-type": "application/json" });
    return res.end(JSON.stringify(body));
  }
  if (req.method === "GET" && path === "/feed.xml") {
    const body = page("feed", path);
    res.writeHead(200, { "content-type": "application/rss+xml" });
    return res.end(
      `<?xml version="1.0"?><rss><channel><title>probe</title>` +
      `<render>${body.render}</render><version>${body.version}</version>` +
      `<rendered_at>${body.rendered_at}</rendered_at></channel></rss>`
    );
  }
  if (req.method === "GET" && path === "/short") {
    const body = page("short", path);
    res.writeHead(200, { "content-type": "application/json" });
    return res.end(JSON.stringify(body));
  }
  if (req.method === "GET" && path === "/live") {
    const body = page("live", path);
    res.writeHead(200, { "content-type": "application/json" });
    return res.end(JSON.stringify(body));
  }
  if (req.method === "GET" && path === "/") {
    res.writeHead(200, { "content-type": "application/json" });
    return res.end(JSON.stringify({ app: "perceptron-edge-cache", version: VERSION, renders_so_far: renders }));
  }
  res.writeHead(404, { "content-type": "application/json" });
  res.end(JSON.stringify({ error: "not found" }));
});

const port = Number(process.env.PORT || 3000);
server.listen(port, () => console.log(`listening on ${port}`));
