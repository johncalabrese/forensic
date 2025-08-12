output "bucket_name"  { value = aws_s3_bucket.lake.bucket }
output "gha_role_arn" { value = aws_iam_role.gha_writer.arn }
