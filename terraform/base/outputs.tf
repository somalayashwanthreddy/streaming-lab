output "subnet_name" { value = google_compute_subnetwork.main.name }
output "bucket_name" { value = google_storage_bucket.lake.name }
output "pipeline_sa" { value = google_service_account.pipeline.email }
