# Harbor post-render branding (Helm + Kustomize)

This repo contains a Helm post-renderer that brands Harbor's portal UI by mounting:
- `setting.json`
- `images/company-logo-white.png`

## Helm Setup

```bash
helm repo add harbor https://helm.goharbor.io
helm repo update
```

## Make the post-render script executable
```bash
chmod +x post-render/kustomize.sh
```

## Dry-run verify (namespace: helm-demo) 

```bash
helm template almaz harbor/harbor \
  --namespace helm-demo \
  --post-renderer ./post-render/kustomize.sh \
| grep -A3 -E 'setting.json|company-logo-white.png'
```

## Install/upgrade

```bash
helm upgrade --install almaz harbor/harbor \
  --namespace helm-demo \
  --create-namespace \
  --post-renderer ./post-render/kustomize.sh
```

## With helm-secrets (optional)

```bash
helm secrets upgrade --install almaz harbor/harbor \
  --namespace helm-demo \
  -f values.yaml -f secrets.yaml \
  --post-renderer ./post-render/kustomize.sh
```
