# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

component "vpc" {
  source   = "./modules/vpc"
  for_each = var.regions

  inputs = {
    vpc_name = "stacks-${each.value}-${var.default_tags.Environment}-vpc"
  }

  providers = {
    aws = provider.aws.this[each.value]
  }
}

component "EC2" {
  source   = "./modules/EC2"
  for_each = var.regions

  inputs = {
    network = {
      vpc_id             = component.vpc[each.value].vpc_id
      private_subnet_ids = component.vpc[each.value].private_subnet_ids
      security_group_ids = [component.vpc[each.value].security_group_id_ssh]
    # pvtkey_algo = "ED25519"

    }

    key_name = component.key_pair[each.value].key_name
  }

  providers = {
    aws = provider.aws.this[each.value]
  }
}

component "key_pair" {
  source   = "./modules/key_pair"

  for_each = var.regions

  inputs = {
    pvtkey_algo = "ED25519"
    name_prefix = "${var.default_tags.Environment}-${each.value}"

  }
  providers = {
    aws = provider.aws.this[each.value]
    tls = provider.tls.this
  } 
} 