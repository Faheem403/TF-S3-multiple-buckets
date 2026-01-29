provider "aws" {
  region = "ap-south-1"
}
resource "aws_s3_bucket" "my_bucket" {
  bucket = "sniffer-bkt-${count.index + 1}"
  count = 3
  versioning {
    enabled = true
  }
  tags = {
    Name        = "sniffer-bkt-${count.index + 1}"
    Environment = "Dev"
    Project     = "demo"
  }
}