# Cloud Data Pipeline

Minimal GCP pipeline: sample CSV in Cloud Storage, queried via a BigQuery external table. Infrastructure is defined with Terraform.

## Prerequisites

- [Terraform](https://www.terraform.io/) >= 1.0
- [Google Cloud SDK](https://cloud.google.com/sdk) (`gcloud auth application-default login`)
- A GCP project with billing enabled

## Quick start

```bash
cd infra/terraform
cp terraform.tfvars.example terraform.tfvars   # set project, region, bucket_name
terraform init
terraform apply
```

After apply, query the table in BigQuery or use the `csv_uri` output from `terraform output`.

## Layout

```
data/sample/     Sample CSV uploaded to GCS
infra/terraform/ GCS bucket, BigQuery dataset & external table
docs/            Optional notes (e.g. Data Studio)
```
