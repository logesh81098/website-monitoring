terraform {
  backend "s3" {
    bucket = "terraform-backend-files-logesh"
    key    = "website-monitoring"
    region = "us-east-1"
  }
}