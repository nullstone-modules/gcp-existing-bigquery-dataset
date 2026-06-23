variable "dataset_id" {
  type        = string
  description = <<EOF
The id of the existing BigQuery dataset to register.
The dataset must already exist in the same project as this Nullstone environment.
EOF
}
