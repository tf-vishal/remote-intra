resource "aws_s3_bucket" "remote-bucket-s3" {
  bucket = "remote-bucket-backend-12312323132132"

  tags = {
    Name = "remote-bucket-backend-12312323132132"
  }
}