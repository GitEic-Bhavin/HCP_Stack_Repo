# terraform { 
#   cloud { 
    
#     organization = "HCP_Stack" 

#     workspaces { 
#       name = "stack" 
#     } 
#   } 
# }
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.14.1"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.1.0"
    }
  }
}

