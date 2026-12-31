output "ec2_instance_id" {
  value = aws_instance.server.id
}
output "rds_identifier" {
  value = aws_db_instance.mysql.identifier
}
output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}
output "s3_bucket_name" {
  value = aws_s3_bucket.storage.bucket
}
