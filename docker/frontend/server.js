const http = require("http");

const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  if (req.url === "/health") {
    res.writeHead(200, { "Content-Type": "application/json" });
    return res.end(JSON.stringify({ status: "healthy" }));
  }

  if (req.url === "/") {
    res.writeHead(200, { "Content-Type": "text/html" });
    return res.end(`
      <!DOCTYPE html>
      <html>
        <head>
          <title>GitOps EKS Platform</title>
          <meta name="viewport" content="width=device-width, initial-scale=1">
        </head>
        <body>
          <h1>GitOps EKS Platform</h1>
          <p>Frontend is running successfully on Amazon EKS.</p>
          <p>Managed by Argo CD.</p>
        </body>
      </html>
    `);
  }

  res.writeHead(404);
  res.end("Not Found");
});

server.listen(PORT, "0.0.0.0", () => {
  console.log(`Frontend listening on port ${PORT}`);
});
