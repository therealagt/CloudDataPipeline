resource "google_storage_bucket" "bucket" {
  name                        = var.bucket_name
  location                    = var.region
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true

  depends_on = [
    google_project_service.bigquery,
    google_project_service.storage,
    google_project_service.iam,
  ]
}

resource "google_project_service_identity" "bigquery_connection" {
  provider = google-beta
  project  = var.project
  service  = "bigqueryconnection.googleapis.com"

  depends_on = [google_project_service.bigquery_connection]
}

resource "google_storage_bucket_object" "sample_csv" {
  name   = "data/input.csv"
  bucket = google_storage_bucket.bucket.name
  source = "${path.module}/../../data/sample/events.csv"

  depends_on = [google_storage_bucket.bucket]
}

resource "google_storage_bucket_iam_member" "bq_read_bucket" {
  bucket = google_storage_bucket.bucket.name
  role   = "roles/storage.objectViewer"
  member = google_project_service_identity.bigquery_connection.member

  depends_on = [
    google_storage_bucket.bucket,
    google_project_service_identity.bigquery_connection,
  ]
}

