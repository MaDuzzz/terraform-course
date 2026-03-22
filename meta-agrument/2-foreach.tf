# locals {
#   flavor_mapping = {
#     "CLOUD_1CPU_2RAM" = "602517eb-6e16-4673-bc74-aeef44b17eaa"
#     "CLOUD_2CPU_4RAM" = "0bf06f07-e480-4405-8799-23f2b5958b5b"
# 
#   }
# }
# resource "openstack_blockstorage_volume_v3" "vol_server" {
#   for_each   = local.flavor_mapping
#   name       = "vol_server_${each.key}"
#   size       = 1
#   depends_on = [openstack_compute_instance_v2.server]
# }
# 
# resource "openstack_compute_instance_v2" "server" {
#   for_each        = local.flavor_mapping
#   name            = "my_server_${each.key}"
#   image_id        = "d148b843-7318-4bb7-bb2e-b025a1d98048"
#   flavor_id       = each.value
#   security_groups = ["cd481cf4-c51e-4d2f-93d1-457784b98719"]
# 
#   network {
#     uuid = "f0934b37-2f18-4d99-aa8b-44bc29f389e0"
#   }
# 
#   network {
#     uuid = "b919db93-154e-4900-8897-64d8e45a7f4a"
#   }
# }
# 
# resource "openstack_compute_volume_attach_v2" "attched_vol_server" {
#   for_each    = local.flavor_mapping
#   instance_id = openstack_compute_instance_v2.server[each.key].id
#   volume_id   = openstack_blockstorage_volume_v3.vol_server[each.key].id
# }
# 
# 
