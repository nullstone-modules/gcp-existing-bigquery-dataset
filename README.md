# gcp-existing-bigquery-dataset
Register an existing Google Cloud BigQuery dataset as a Nullstone datastore.

This module does not create or modify any infrastructure. It looks up a BigQuery
dataset that already exists in your GCP project and exposes it to Nullstone as a
datastore. Use it to bring a dataset that was created outside of Nullstone (or by
another tool) under management so apps can connect to it.

This module shares its output contract with `gcp-bigquery-dataset`, so you can
swap between registering an existing dataset and provisioning a new one without
changing downstream connections.

## Configuration

- `dataset_id` (required) — the id of the existing dataset to register. It must
  already exist in the project configured for the Nullstone environment. The
  owning project is inferred from the dataset lookup.

## Access

This module only registers the dataset. To grant an app access to BigQuery,
attach the `gcp-bigquery-access` capability.

## Outputs

| Output             | Description                                                 |
|--------------------|-------------------------------------------------------------|
| `dataset_id`       | The id of the BigQuery dataset.                             |
| `dataset_location` | The location where the dataset resides.                     |
| `project_id`       | The project that owns the dataset.                          |
| `db_protocol`      | The protocol used to connect to the datastore (`bigquery`). |
