resource "google_storage_bucket" "lake" {
  name                        = "${var.project_id}-lake"
  location                    = var.region
  uniform_bucket_level_access = true
  force_destroy               = true # lets you delete it at the end of the project
}
