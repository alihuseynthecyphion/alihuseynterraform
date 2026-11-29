terraform {
  backend "s3" {
    bucket = "s3bucketalihuseyn"
    key    = "terraform.tfstate"
    region = "eu-north-1"
  }
}
