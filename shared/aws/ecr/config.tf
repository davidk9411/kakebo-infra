terraform {
    required_version = ">= 1.17.3"
    required_providers {
    aws = {
        source  = "hashicorp/aws"
        version = "~> 6.75.0"
    }
    }
}

terraform {
    backend "s3" {
        bucket       = "kakebo-shared-tfstate-378653386874"
        key          = "envs/shared/ecr.tfstate"
        region       = "us-east-1"
        encrypt      = true
        use_lockfile = true
    }
}

provider "aws" {
    region = var.region
    default_tags {
        tags = {
        Project     = "kakebo"
        Environment = "dev"
        ManagedBy   = "terraform"
        }
    }
}