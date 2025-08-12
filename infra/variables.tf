variable "region"        { type = string  default = "us-east-1" }
variable "bucket_name"   { type = string }
variable "github_owner"  { type = string }
variable "github_repo"   { type = string }
variable "github_branch" { type = string  default = "main" }
variable "name"          { type = string  default = "forensic" }
