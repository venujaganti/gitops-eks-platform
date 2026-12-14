# Kubernetes Pod Security

The applications namespace uses the Restricted Pod Security Standard.

Application containers should:

- Run as non-root.
- Drop Linux capabilities.
- Disable privilege escalation.
- Use RuntimeDefault seccomp.
- Avoid privileged containers.
- Avoid hostPath mounts.
- Use read-only root filesystems where supported.
- Define resource requests and limits.

Exceptions require documented security review.