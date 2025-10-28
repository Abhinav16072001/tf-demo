output "bucket_id" {
  value = aws_s3_bucket.demo.id
}

output "aws_instance_id" {
  value = aws_instance.demo-instance.private_ip
}