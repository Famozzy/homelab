# Hermes Agent

Single-replica Discord gateway with persistent state on NFS. Dashboard, API server, Service, and Ingress are disabled. Channel `1576269262975406140` accepts messages without `@mention`; the user allowlist still applies.

## Secrets

`secret.yaml` is the local plaintext source and is gitignored. Seal it to the Kustomize resource:

```sh
kubeseal --controller-name sealed-secrets-controller --controller-namespace kube-system --format yaml < apps/hermes-agent/secret.yaml > apps/hermes-agent/secrets.sealed.yaml
```

Only commit `secrets.sealed.yaml`. Its keys are lowercase snake_case: `discord_bot_token`, `discord_allowed_users`, and `google_api_key`. Enable Discord's **Message Content Intent**. Select Gemini after startup with `hermes model`; restart the Deployment after changing an existing Secret.

## Storage

Hermes stores session state in SQLite. It detects fresh NFS databases and uses rollback-journal mode; back up the `hermes-agent-data` PVC.
