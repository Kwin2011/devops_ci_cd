terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.38.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-state-bucket-dk-lesson-5" # Назва S3-бакета
    key            = "lesson-5/terraform.tfstate"   
    region         = "eu-north-1"              
    dynamodb_table = "terraform-locks"              
    encrypt        = true                           
  }
}

