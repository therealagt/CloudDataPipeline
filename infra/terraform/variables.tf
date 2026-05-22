variable "region" {
  type        = string
  description = "The region to deploy the infrastructure to"
}

variable "project" {
  type        = string
  description = "The project to deploy the infrastructure to"
}

variable "bucket_name" {
  type        = string
  description = "The name of the bucket to deploy the infrastructure to"
}

variable "dataset_id" {
  type        = string
  description = "The ID of the dataset to deploy the infrastructure to"
}

variable "table_id" {
  type        = string
  description = "The ID of the table to deploy the infrastructure to"
}