# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

resource "tls_private_key" "stack" {
#   algorithm = "ED25519"
    algorithm = var.pvtkey_algo
}

resource "aws_key_pair" "stack" {
  public_key = tls_private_key.stack.public_key_openssh
  key_name = local.key_name
}

locals {
  key_name = var.key_name != null ? var.key_name : "kp-${terraform.workspace}"
}