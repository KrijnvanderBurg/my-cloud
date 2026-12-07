# My-Cloud

Terraform/OpenTofu and Ansible configuration for my multi-cloud infrastructure.

- See [docs/naming-convention.md](docs/naming-convention.md) for full naming standards.

## Repository

```
.
├── .devcontainer
│   ├── ansible
│   └── opentofu
├── .github
│   ├── actions
│   ├── scripts
│   └── workflows
├── docs
├── 01-onprem
│   ├── 01-hypervisor-setup/
│   ├── 02-base-vms/
│   └── 03-base-vms-hardening/
├── 02-azure/
│   ├── 00-bootstrap/
│   │   ├── stacks/baseline/
│   │   ├── environments/dev/
│   │   │   └── modules-env/
│   │   └── modules/
│   ├── 01-platform-management/
│   │   ├── stacks/baseline/
│   │   ├── environments/dev/
│   │   │   ├── modules-env/
│   │   │   ├── main.tf
│   │   └── modules/
│   ├── 02-platform-identity/
│   │   ├── stacks/baseline/
│   │   ├── environments/dev/
│   │   │   ├── modules-env/
│   │   │   ├── main.tf
│   │   └── modules/
│   ├── 03-platform-connectivity/
│   │   ├── stacks/baseline/
│   │   ├── environments/
│   │   │   ├── dev-weu/
│   │   │   ├── dev-gwc/
│   │   │   └── dev-glb/
│   │   └── modules/
│   ├── 04-platform-landing-zones/
│   │   ├── stacks/baseline/
│   │   ├── environments/drives-dev/
│   │   │   ├── modules-env/
│   │   │   ├── main.tf
│   │   └── modules/
│   └── README.md
└── 03-ovhcloud/
    ├── 01-platform-management/
    │   ├── stacks/baseline/
    │   ├── environments/dev/
    │   │   ├── modules-env/
    │   │   ├── main.tf
    │   └── modules/
    ├── 02-platform-identity/
    │   ├── stacks/baseline/
    │   ├── environments/dev/
    │   │   ├── modules-env/
    │   │   ├── main.tf
    │   └── modules/
    └── README.md
```

## Azure

1. **Create the Azure tenant** (`KrijnvanderBurg`) in the Azure Portal.
2. **Create the management subscription** (`pl-management-co-dev-na-01` / `e388ddce-c79d-4db0-8a6f-cd69b1708954`).
3. **Create the identity subscription** (`9312c5c5-b089-4b62-bb90-0d92d421d66c`).
4. Set the tenant and subscription IDs in [bootstrap dev locals](02-azure/00-bootstrap/environments/dev/locals.tf).
5. In the [bootstrap dev directory](02-azure/00-bootstrap/environments/dev/), run `tofu init`, then `tofu apply`. If the bootstrap resources already exist, import them before applying.
6. Set the GitHub Actions repository secret `TF_VAR_BOOTSTRAP_STATE_PASSPHRASE` to the same passphrase used for `bootstrap_state_passphrase` locally. The [deployment workflow](.github/workflows/opentofu-deployment-all.yml) uses it to read the management and identity client IDs from the encrypted `02-azure/00-bootstrap/environments/dev/terraform.tfstate`.

## OVHcloud

The OVHcloud Terraform setup is in `03-ovhcloud`. See its README for the
one-time remote state bootstrap and local/CI authentication configuration.

1. Create OVHcloud account.
2. Create the Public Cloud project used for remote state
   (`ovh-pl-management-co-dev-na-01` / `f350cf3e972b41fca80eb0a0a1b69dbf`).
3. Create an Object Storage user with S3 credentials on the
   `rg-tfstate-co-dev-par-01` bucket.
4. Create an OVH API application (key / secret / consumer key).

All credentials are provided to CI through GitHub Secrets on the `dev`
environment:

| Purpose                 | GitHub Secret                |
| ----------------------- | ---------------------------- |
| OVH API secret          | `OVH_APPLICATION_SECRET`     |
| OVH API consumer key    | `OVH_CONSUMER_KEY`           |
| Object Storage S3 key   | `OVH_S3_ACCESS_KEY_ID`       |
| Object Storage S3 secret| `OVH_S3_SECRET_ACCESS_KEY`   |
