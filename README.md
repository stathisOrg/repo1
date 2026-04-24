
### Deploying to k8s

Configure K3S as per <https://gitlab.com/cr87/skopeo/-/blob/main/k3s-notes.md>

Edit `ìmage-pull-secret` with proper credentials and apply to K3S. `kubectl apply -f job.yaml` to have TARIC client as a job.
Check on logs with `kubectl logs <taric-client-pod>` to see result of execution.

Modify `job.yaml` with TARIC codes as needed.


