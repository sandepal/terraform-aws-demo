# Terraform – AWS EC2 for Node.js website (POC)

Provisions a single Ubuntu 24.04 LTS EC2 instance in a new VPC.

Current scope: **GitHub Actions → HCP Terraform → AWS EC2 provisioning**. Ansible/AAP integration (including SSH access) will be added in a later phase.

## Resources

- VPC, internet gateway, one public subnet, route table (default security group locked down)
- Security group: HTTP (80) from `http_allowed_cidrs`; all outbound traffic allowed (initial POC, to be tightened later). No SSH ingress.
- EC2 `t3.small` (default), Ubuntu 24.04 AMI looked up from Canonical, IMDSv2 required, 20 GB encrypted gp3 root volume, no key pair
- The instance gets an auto-assigned public IP (no Elastic IP, no detailed monitoring)

## HCP Terraform / GitHub Actions

The workspace is **CLI/API-driven** (not VCS-driven). GitHub Actions runs Terraform (or calls the HCP Terraform API) and HCP Terraform executes the run remotely.

[`backend.tf`](backend.tf) sets the HCP Terraform organization (`ibm-sandepal-org`) and workspace name (`aws-infrastructure-test`) explicitly. The pipeline supplies only the API token:

| Variable | Purpose |
|---|---|
| `TF_TOKEN_app_terraform_io` | HCP Terraform API token (GitHub secret) |

Do not set `TF_CLOUD_ORGANIZATION` or `TF_WORKSPACE` to different values in the pipeline; they must match `backend.tf` or be omitted.

AWS authentication uses **dynamic credentials**, set as environment variables on the HCP Terraform workspace:

- `TFC_AWS_PROVIDER_AUTH` = `true`
- `TFC_AWS_RUN_ROLE_ARN` = ARN of the IAM role trusted by HCP Terraform (OIDC)

These are **HCP Terraform workspace environment variables**. No AWS credentials are stored in GitHub Actions.

Required Terraform variable (workspace variable or `TF_VAR_owner`): `owner`.

## Sentinel-oriented controls built in

- Mandatory tags (`Project`, `Environment`, `Owner`, `ManagedBy`) via provider `default_tags`
- No SSH (port 22) or port 3000 exposed
- Encrypted root volume, IMDSv2 required
- Instance type restricted to an allowed list

## Outputs

`instance_id`, `public_ip`, `public_dns`, `security_group_id`, `ami_id`
