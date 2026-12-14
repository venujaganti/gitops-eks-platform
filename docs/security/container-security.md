# Container Security

- Pin base images and dependencies.
- Run static analysis and dependency scans.
- Scan images before promotion.
- Use immutable image digests.
- Generate SBOMs and consider image signing.
- Run as non-root and drop unnecessary capabilities.
- Use read-only root filesystems where compatible.
- Avoid secrets in build arguments, image layers and logs.
- Rebuild regularly for security updates.
