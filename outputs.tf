output "dataset_id" {
  value       = data.google_bigquery_dataset.this.dataset_id
  description = "string ||| The id of the BigQuery dataset."
}

output "dataset_location" {
  value       = data.google_bigquery_dataset.this.location
  description = "string ||| The location where the BigQuery dataset resides."
}

output "project_id" {
  value       = local.project_id
  description = "string ||| The project that owns the BigQuery dataset."
}

output "db_protocol" {
  value       = "bigquery"
  description = "string ||| The protocol used to connect to the datastore."
}
