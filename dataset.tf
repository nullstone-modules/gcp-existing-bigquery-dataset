data "google_bigquery_dataset" "this" {
  dataset_id = var.dataset_id
}

locals {
  project_id = data.google_bigquery_dataset.this.project
}
