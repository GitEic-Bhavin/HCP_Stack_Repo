# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

identity_token "aws" {
  audience = ["aws.workload.identity"]
}

deployment "development" {
  inputs = {
    regions        = ["us-east-1"]
    pvtkey_algo = "ED25519"

    role_arn       = "arn:aws:iam::075285241029:role/Tf-Stack_OIDC_Role"
    identity_token = identity_token.aws.jwt
    default_tags = {
      Stack       = "HCP_Stack_Repo",
      Environment = "development"
    }
  }


  destroy = true 
}

deployment "production" {
  inputs = {
    regions        = ["us-east-1", "us-west-1"]
    pvtkey_algo = "ED25519"
    role_arn       = "arn:aws:iam::075285241029:role/Tf-Stack_OIDC_Role"
    identity_token = identity_token.aws.jwt
    default_tags = {
      Stack       = "HCP_Stack_Repo",
      Environment = "prod"
    }
  }
    destroy = true
}