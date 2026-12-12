resource "google_service_account" "pipeline" {
  account_id   = "pipeline"
  display_name = "Streaming pipeline (VM and Spark)"
}

# Allows connecting to Managed Kafka with SASL
resource "google_project_iam_member" "kafka_client" {
  project = var.project_id
  role    = "roles/managedkafka.client"
  member  = "serviceAccount:${google_service_account.pipeline.email}"
}

resource "google_storage_bucket_iam_member" "lake_rw" {
  bucket = google_storage_bucket.lake.name
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:${google_service_account.pipeline.email}"
}
