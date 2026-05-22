output "bucket_name" {
  value = google_storage_bucket.bucket.name
}

output "dataset_id" {
  value = google_bigquery_dataset.dataset.dataset_id
}

output "table_id" {
  value = google_bigquery_table.table.table_id
}

output "csv_uri" {
  value = "gs://${google_storage_bucket.bucket.name}/${google_storage_bucket_object.sample_csv.name}"
}