terraform {
  backend "s3" {
    region = "eu-north-1"
    key    = "mtciterraform/aws-vpc-dec26/terraform.tfstate"
    bucket = "mtciterraform"
  }
}