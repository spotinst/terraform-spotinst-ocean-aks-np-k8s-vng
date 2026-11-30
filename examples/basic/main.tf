provider "spotinst" {
  //  version = "~> 0.11"

  # Credentials should be fetched from ENV VARS injected by Jenkins
  token = "123456789123456789"
  account = "act-12345"
}
terraform {
  required_version = ">= 0.13.1"
  required_providers {
    spotinst = {
      source  = "spotinst/spotinst"
      version = ">=1.105.0"
    }
  }
}

module "ocean-aks-np-vng" {
  source           = "../.."

  count = 1
  ocean_vng_name                            = "Terraform_AKS_NP_VNG_Test"
  ocean_id                                  = "o-12345"
  autoscale_auto_headroom_percentage        = 5
  autoscale_headrooms_cpu_per_unit          = 6
  autoscale_headrooms_memory_per_unit       = 10
  autoscale_headrooms_gpu_per_unit          = 4
  autoscale_headrooms_num_of_units          = 10
  availability_zones                        = ["1", "3"]
  max_pods_per_node                         = 110
  enable_node_public_ip                     = false
  encryption_at_host                        = true
  os_disk_size_gb                           = 128
  os_disk_type                              = "Managed"
  dynamic_volume_size = {
    base_size                               = 50
    resource                                = "CPU"
    size_per_resource_unit                  = 20
  }
  os_type                                   = "Linux"
  os_sku                                    = "Ubuntu"
  kubernetes_version                        = "1.26"
  pod_subnet_ids                            = ["/subscriptions/123456-1234-1234-1234-123456789/resourceGroups/ExampleResourceGroup/providers/Microsoft.Network/virtualNetworks/ExampleVirtualNetwork/subnets/default"]
  vnet_subnet_ids                           = ["/subscriptions/123456-1234-1234-1234-123456789/resourceGroups/ExampleResourceGroup/providers/Microsoft.Network/virtualNetworks/ExampleVirtualNetwork/subnets/default"]
  linux_os_config                          = {
    vm_max_map_count                       = 65531}
  node_min_count                            = 0
  node_max_count                            = 1000
  spot_percentage                           = 100
  draining_timeout                          = 600
  should_utilize_commitments                = false
  fallback_to_ondemand                      = true
  orientation                               = "cost"
  restrict_scale_down                       = true
  tags                                      = { "key1": "value1", "key2": "value2" }
  labels                                    = { "labelkey1": "labelvalue1","labelkey2": "labelvalue2"}
  taints                                    = [{"key":"key1","value":"value1", "effect" : "NoSchedule"}]
  vmsizes_filters_min_vcpu                 = 2
  vmsizes_filters_max_vcpu                 = 128
  vmsizes_filters_min_memory_gib           = 8
  vmsizes_filters_max_memory_gib           = 128
  vmsizes_filters_series                   = ["D v3", "Dds_v4", "Dsv2", "A", "A v2","Ncas T4 v3","Ncs v2"]
  vmsizes_filters_exclude_series           = ["E v3","Esv3", "Eas_v5"]
  vmsizes_filters_architectures            = ["X86_64"]
  vmsizes_filters_accelerated_networking   = "Enabled"
  vmsizes_filters_disk_performance         = "Premium"
  vmsizes_filters_min_gpu                  = 1
  vmsizes_filters_max_gpu                  = 8
  vmsizes_filters_min_nics                 = 1
  vmsizes_filters_vm_types                 = ["generalPurpose","GPU"]
  vmsizes_filters_min_disk                 = 1
  vmsizes_filters_gpu_types                = ["nvidia-tesla-p100","nvidia-tesla-t4"]
  vmsizes_preferred_vm_sizes               = ["Standard_D4s_v3","Standard_D8s_v3"]
  should_roll                              = false
  batch_size_percentage                    = 25

  # Local DNS Profile
  local_dns_profile = {
    mode = "Required"
    vnet_dns_overrides = {
      "." = {
        query_logging                   = "Error"
        protocol                        = "PreferUDP"
        forward_destination              = "VnetDNS"
        forward_policy                   = "Sequential"
        max_concurrent                   = 1000
        cache_duration_in_seconds        = 3600
        serve_stale_duration_in_seconds  = 3600
        serve_stale                      = "Immediate"
      }
      "cluster.local" = {
        query_logging                   = "Error"
        protocol                        = "ForceTCP"
        forward_destination              = "ClusterCoreDNS"
        forward_policy                   = "Sequential"
        max_concurrent                   = 1000
        cache_duration_in_seconds        = 3600
        serve_stale_duration_in_seconds  = 3600
        serve_stale                      = "Immediate"
      }
    }
    kube_dns_overrides = {
      "." = {
        query_logging                   = "Error"
        protocol                        = "PreferUDP"
        forward_destination              = "ClusterCoreDNS"
        forward_policy                   = "Sequential"
        max_concurrent                   = 1000
        cache_duration_in_seconds        = 3600
        serve_stale_duration_in_seconds  = 3600
        serve_stale                      = "Immediate"
      }
      "cluster.local" = {
        query_logging                   = "Error"
        protocol                        = "ForceTCP"
        forward_destination              = "ClusterCoreDNS"
        forward_policy                   = "Sequential"
        max_concurrent                   = 1000
        cache_duration_in_seconds        = 3600
        serve_stale_duration_in_seconds  = 3600
        serve_stale                      = "Immediate"
      }
    }
  }

  shutdown_hours                           = { is_enabled = false,
                                                 time_windows = ["Fri:15:30-Sat:13:30", "Sun:15:30-Mon:13:30"] }
}