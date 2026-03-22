terraform {
  required_version = ">= 0.14.0"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 1.53.0"
    }
  }
}

provider "openstack" {
  user_name   = "admin"
  tenant_name = "terraform"
  # tenant_id = "e364eb118ca64dbba89e3bceda9f6726"
  password = "xvIKOXQ27kVc4XGWanmjCsLwxLii0rCKBDsouOKk"
  auth_url = "http://192.168.180.58:5000/v3"
  region   = "RegionOne"
}

resource "openstack_blockstorage_volume_v3" "vol_server1" {
  name = "vol_server1"
  size = 1
}

resource "openstack_compute_instance_v2" "server1" {
  name            = "my_server1"
  image_id        = "d148b843-7318-4bb7-bb2e-b025a1d98048"
  flavor_id       = "602517eb-6e16-4673-bc74-aeef44b17eaa"
  security_groups = ["cd481cf4-c51e-4d2f-93d1-457784b98719"]

  network {
    uuid = "f0934b37-2f18-4d99-aa8b-44bc29f389e0"
  }

  network {
    uuid = "b919db93-154e-4900-8897-64d8e45a7f4a"
  }
}

resource "openstack_compute_volume_attach_v2" "attched_vol_server1" {
  instance_id = openstack_compute_instance_v2.server1.id
  volume_id   = openstack_blockstorage_volume_v3.vol_server1.id
}


