data "google_project" "this" {}

resource "google_managed_kafka_cluster" "main" {
  cluster_id = "streaming-kafka"
  location   = var.region

  capacity_config {
    vcpu_count   = 3
    memory_bytes = 3221225472 # 3 GiB
  }

  gcp_config {
    access_config {
      network_configs {
        subnet = "projects/${data.google_project.this.number}/regions/${var.region}/subnetworks/streaming-subnet"
      }
    }
  }

  rebalance_config {
    mode = "AUTO_REBALANCE_ON_SCALE_UP"
  }

  labels = {
    project = "streaming-lab"
  }
}
