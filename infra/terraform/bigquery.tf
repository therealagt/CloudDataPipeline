resource "google_bigquery_dataset" "dataset" {
  dataset_id = var.dataset_id
  project    = var.project
  location   = var.region

  depends_on = [
    google_project_service.bigquery,
    google_project_service.storage,
  ]
}

resource "google_bigquery_table" "table" {
  dataset_id = google_bigquery_dataset.dataset.dataset_id
  table_id   = var.table_id
  project    = var.project

  deletion_protection = false

  external_data_configuration {
    autodetect    = true
    source_format = "CSV"
    source_uris = [
      "gs://${google_storage_bucket.bucket.name}/*.csv",
      "gs://${google_storage_bucket.bucket.name}/data/*.csv",
    ]

    csv_options {
      skip_leading_rows = 1
      quote             = "\""
    }
  }

  depends_on = [
    google_project_service.bigquery,
    google_storage_bucket_object.sample_csv,
    google_storage_bucket_iam_member.bq_read_bucket,
  ]
}