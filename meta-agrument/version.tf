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


