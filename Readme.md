# Terraform MLOps Lab — GCP Infrastructure

A beginner Terraform lab that provisions a VM instance and a Cloud Storage bucket on Google Cloud Platform. The goal here isn't to build anything complex — it's to get comfortable with the Terraform workflow: write config, plan, apply, modify, destroy.

---

## What This Lab Covers

- Installing and configuring Terraform with GCP
- Writing a `.tf` configuration file to define cloud resources
- Using `terraform plan`, `apply`, and `destroy` to manage infrastructure
- Modifying existing resources and watching Terraform handle the diff
- Understanding state files and the `.terraform` directory

---

## Resources Created

| Resource | Details |
|---|---|
| **VM Instance** | `mlops-dev-server` — e2-medium, Ubuntu 22.04 LTS, 15GB boot disk, us-east1-b |
| **Storage Bucket** | `mlops-artifact-store-mp2026` — us-east1, uniform bucket-level access enabled |

Both resources are labeled for easy identification in the GCP Console.

---

## How to Run

### Step 1: Authenticate with GCP

If your org allows service account keys, create one and set:
```bash
export GOOGLE_APPLICATION_CREDENTIALS="/path/to/key.json"
```

If service account keys are blocked (common with university/org accounts), use Application Default Credentials instead:
```bash
gcloud auth application-default login
gcloud config set project YOUR_PROJECT_ID
```

### Step 2: Enable the Compute Engine API

```bash
gcloud services enable compute.googleapis.com --project=YOUR_PROJECT_ID
```

Wait a couple of minutes for it to propagate.

### Step 3: Update `main.tf`

Open `main.tf` and replace `<YOUR_PROJECT_ID>` with your actual GCP project ID.

### Step 4: Initialize Terraform

```bash
terraform init
```

This downloads the Google provider plugin into the `.terraform` directory.

### Step 5: Preview the changes

```bash
terraform plan
```

You should see "Plan: 2 to add" — one VM and one bucket.

### Step 6: Create the resources

```bash
terraform apply
```

Type `yes` when prompted. Then check the GCP Console:
- **Compute Engine → VM Instances** for the VM
- **Cloud Storage → Buckets** for the bucket

### Step 7: Modify a resource

Try changing something in `main.tf` — for example, swap the machine type from `e2-medium` to `e2-small`, or change a label. Then:

```bash
terraform apply
```

Terraform will show you exactly what it plans to change before doing anything.

### Step 8: Destroy everything

```bash
terraform destroy
```

Type `yes`. Verify in GCP Console that both resources are gone. This is important — you don't want to get billed for resources you're not using.

---

## Key Terraform Concepts

**State file (`terraform.tfstate`)** — Terraform tracks what it's managing in this JSON file. It compares the state file against your `.tf` config to figure out what needs to change. Never edit this file by hand. Never commit it to Git (it can contain secrets).

**`.terraform` directory** — Created during `terraform init`. Contains the downloaded provider plugins. Think of it like `node_modules` or `venv` — it's local and regenerated from config.

**Plan vs Apply** — `plan` is a dry run that shows what will happen. `apply` actually does it. Always plan before you apply, especially when modifying existing resources.

**Destroy** — Two ways to remove resources. Either `terraform destroy` to nuke everything, or remove the resource block from your `.tf` file and run `terraform apply` — Terraform will detect the removal and delete it.

---
