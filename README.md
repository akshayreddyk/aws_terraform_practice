# Terraform Keywords Cheat Sheet

*(Terraform ≥ 1.6)*

---

## 1  Top‑level & Common **Block Keywords**

| Keyword     | Purpose                                                            |
| ----------- | ------------------------------------------------------------------ |
| `terraform` | Configure Terraform itself (backend, CLI & provider requirements). |
| `provider`  | Configure a plug‑in that talks to an API (AWS, Azure, GCP…).       |
| `resource`  | Declare real‑world infrastructure to create/alter.                 |
| `data`      | Read‑only lookup of infrastructure managed **outside** this run.   |
| `module`    | Re‑use another folder/registry package as a sub‑stack.             |
| `variable`  | Declare user‑supplied inputs.                                      |
| `output`    | Expose values from a module to its caller.                         |
| `locals`    | Define calculated constants/expressions.                           |
| `import`    | *v1.5+:* adopt pre‑existing resources into state.                  |
| `moved`     | Record a rename/refactor so state moves, not recreates.            |
| `removed`   | Tell Terraform to forget a resource but **not** destroy it.        |

# What the terraform block does:
1. It configures Terraform’s own behavior, like:
2. Required Terraform CLI version
3. Provider requirements
4. Backend configuration for state storage

**Examples**

```hcl
Terraform Cloud/Enterprise settings
terraform {
  required_version = ">= 1.6"
  backend "s3" {
    bucket = "tf-state-demo"
    key    = "global/s3/terraform.tfstate"
    region = "eu-west-2"
  }
}

provider "aws" {
  region = "eu-west-2"
}

resource "aws_s3_bucket" "demo" {
  bucket = "example-demo-bucket"
}
```

---

## 2  Nested **Sub‑Blocks** (inside other blocks)

| Sub‑block                    | Goes inside      | Purpose                                 |
| ---------------------------- | ---------------- | --------------------------------------- |
| `backend`                    | `terraform`      | Remote state & locking.                 |
| `required_providers`         | `terraform`      | Pin provider names/versions.            |
| `required_version`           | `terraform`      | Pin Terraform CLI version.              |
| `lifecycle`                  | `resource`       | Fine‑tune create/destroy behaviour.     |
| `provisioner` / `connection` | `resource` (VMs) | Post‑create scripts & file uploads.     |
| `dynamic`                    | any block        | Generate nested blocks from a list/map. |

---

## 3  Universal **Meta‑Arguments**

| Meta‑arg                 | Applies to           | What it does                                             |
| ------------------------ | -------------------- | -------------------------------------------------------- |
| `count`                  | `resource`, `module` | Create *N* identical copies.                             |
| `for_each`               | `resource`, `module` | One copy per element of a map/set—with names.            |
| `depends_on`             | `resource`, `module` | Force an explicit dependency.                            |
| `provider` / `providers` | `resource`, `module` | Pick which provider alias to use.                        |
| `lifecycle`              | `resource`           | Embed rules such as `prevent_destroy`, `ignore_changes`. |

---

## 4  Expression‑Language Reserved Words

| Literal / Keyword | Meaning                                                      |
| ----------------- | ------------------------------------------------------------ |
| `true` / `false`  | Boolean values.                                              |
| `null`            | Unknown / intentionally unset.                               |
| `for`, `in`       | Used in list/map comprehensions (`for k,v in map : k => v`). |
| `if`              | Conditional filter in a `for` expression.                    |
| `? :`             | Ternary operator.                                            |

---

## 5  Special‑Purpose Keywords

| Keyword                          | Where it appears   | Why you might use it                         |
| -------------------------------- | ------------------ | -------------------------------------------- |
| `precondition` / `postcondition` | `resource`, `data` | Assert something is true before/after apply. |
| `check`                          | top level          | Terraform Test (experimental).               |
| `cloud`, `workspaces`            | `terraform`        | Settings for Terraform Cloud/Enterprise.     |

---

## 6  Using Keywords Effectively

1. **Combine blocks & meta‑args** – a VM resource might use `for_each`, a `lifecycle` block, and two `provisioner` blocks.
2. **Chain modules** – outputs from one module become variables for another (`module.vpc.vpc_id`). Dependencies are inferred automatically.
3. **Refactor safely** – add a `moved` block before renaming a resource so state is updated instead of destroy + create.
4. **Guard rails** – `lifecycle { prevent_destroy = true }` protects critical resources in production.

---

## 7 Terraform State (TLDR)

| Question                     | Answer                                                        |
| ---------------------------- | ------------------------------------------------------------- |
| What is `terraform.tfstate`? | Terraform's record of all managed infrastructure              |
| Why is it critical?          | Without it, Terraform cannot safely plan or apply changes     |
| Where should I store it?     | S3/GCS/Blob with locking and encryption; avoid local in teams |
| Can I edit it?               | No—use `terraform state` commands instead                     |

# Security Tips
1. terraform.tfstate often contains secrets and credentials (e.g., IAM access keys, DB passwords)
2. Always store it encrypted (S3 server-side encryption, GCS KMS, etc.)
3. Use IAM policies to restrict access to the state bucket
4. In Terraform Cloud, secrets in state are encrypted at rest and in transit

`Note: Don’t commit terraform.tfstate to Git`

## Terraform Import Keyword

| Action                         | Result                                               |
| ------------------------------ | ---------------------------------------------------- |
| Create resource in AWS console | ✅ It's live, but Terraform doesn't know about it yet |
| Run `terraform import`         | ✅ Now Terraform **tracks it in state**               |
| Write matching `.tf` config    | ✅ Required for ongoing management                    |
| Forget to write config         | ⚠️ Next `plan` may try to destroy or replace it      |


*Last updated May 2025.*
