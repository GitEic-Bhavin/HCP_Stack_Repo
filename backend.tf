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
      source = "hashicorp/aws"
    }
  }
}
