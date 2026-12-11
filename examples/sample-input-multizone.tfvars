# !NOTE! - These are only a subset of the variables in CONFIG-VARS.md provided
# as examples. Customize this file to add any variables from CONFIG-VARS.md whose
# default values you want to change.

# ****************  REQUIRED VARIABLES  ****************
# These required variables' values MUST be provided by the User
prefix   = "<prefix-value>"
location = "<aws-location-value>" # e.g., "us-east-1"
# ****************  REQUIRED VARIABLES  ****************

# !NOTE! - Without specifying your CIDR block access rules, ingress traffic
#          to your cluster will be blocked by default.

# **************  RECOMMENDED  VARIABLES  ***************
default_public_access_cidrs = [] # e.g., ["123.45.6.89/32"]
ssh_public_key              = "~/.ssh/id_rsa.pub"
# **************  RECOMMENDED  VARIABLES  ***************

# Tags for all tagable items in your cluster.
tags = {} # e.g., { "key1" = "value1", "key2" = "value2" }

# Postgres config - By having this entry a database server is created. If you do not
#                   need an external database server remove the 'postgres_servers'
#                   block below.
postgres_servers = {
  default = {},
}

## Cluster config
kubernetes_version           = "1.35"
default_nodepool_node_count  = 2
default_nodepool_vm_type     = "r6in.2xlarge"
default_nodepool_custom_data = ""

## General
efs_performance_mode = "maxIO"
storage_type         = "ha"

## Cluster Node Pools config
node_pools = {
  cas = {
    "vm_type"            = "r6idn.2xlarge"
    "cpu_type"           = "AL2023_x86_64_STANDARD"
    "os_disk_type"       = "gp3"
    "os_disk_size"       = 200
    "os_disk_iops"       = 0
    "min_nodes"          = 1
    "max_nodes"          = 5
    "availability_zones" = ["us-east-1a"] # Optional: pin this node pool to specific private subnet AZs.
    "node_taints"        = ["workload.sas.com/class=cas:NoSchedule"]
    "node_labels" = {
      "workload.sas.com/class" = "cas"
    }
    "custom_data"                          = ""
    "metadata_http_endpoint"               = "enabled"
    "metadata_http_tokens"                 = "required"
    "metadata_http_put_response_hop_limit" = 1
  },
  compute = {
    "vm_type"      = "m6idn.xlarge"
    "cpu_type"     = "AL2023_x86_64_STANDARD"
    "os_disk_type" = "gp3"
    "os_disk_size" = 200
    "os_disk_iops" = 0
    "min_nodes"    = 1
    "max_nodes"    = 5
    "node_taints"  = ["workload.sas.com/class=compute:NoSchedule"]
    "node_labels" = {
      "workload.sas.com/class"        = "compute"
      "launcher.sas.com/prepullImage" = "sas-programming-environment"
    }
    "custom_data"                          = ""
    "metadata_http_endpoint"               = "enabled"
    "metadata_http_tokens"                 = "required"
    "metadata_http_put_response_hop_limit" = 1
  },
  stateless = {
    "vm_type"      = "m6in.xlarge"
    "cpu_type"     = "AL2023_x86_64_STANDARD"
    "os_disk_type" = "gp3"
    "os_disk_size" = 200
    "os_disk_iops" = 0
    "min_nodes"    = 1
    "max_nodes"    = 5
    "node_taints"  = ["workload.sas.com/class=stateless:NoSchedule"]
    "node_labels" = {
      "workload.sas.com/class" = "stateless"
    }
    "custom_data"                          = ""
    "metadata_http_endpoint"               = "enabled"
    "metadata_http_tokens"                 = "required"
    "metadata_http_put_response_hop_limit" = 1
  },
  stateful = {
    "vm_type"      = "m6in.xlarge"
    "cpu_type"     = "AL2023_x86_64_STANDARD"
    "os_disk_type" = "gp3"
    "os_disk_size" = 200
    "os_disk_iops" = 0
    "min_nodes"    = 1
    "max_nodes"    = 3
    "node_taints"  = ["workload.sas.com/class=stateful:NoSchedule"]
    "node_labels" = {
      "workload.sas.com/class" = "stateful"
    }
    "custom_data"                          = ""
    "metadata_http_endpoint"               = "enabled"
    "metadata_http_tokens"                 = "required"
    "metadata_http_put_response_hop_limit" = 1
  }
}

# Jump Server
create_jump_vm = true

# *****************************************************************************
# Subnets and Availability Zones Configuration for Multizone Cluster Deployment
# *****************************************************************************

# Availability Zones per subnet type
subnet_azs = {
  public        = [] # e.g., ["us-east-1a", "us-east-1b", "us-east-1c"]
  private       = [] # e.g., ["us-east-1a", "us-east-1b", "us-east-1c"]
  control_plane = [] # e.g., ["us-east-1a", "us-east-1b", "us-east-1c"]
  database      = [] # e.g., ["us-east-1a", "us-east-1b", "us-east-1c"]
}

# CIDR ranges for different subnet types
subnets = {
  private       = [] # e.g., ["192.168.0.0/19", "192.168.32.0/19", "192.168.64.0/19"]
  control_plane = [] # e.g., ["192.168.96.0/28", "192.168.96.16/28", "192.168.96.32/28"]
  public        = [] # e.g., ["192.168.128.0/25", "192.168.128.128/25", "192.168.129.0/25"]
  database      = [] # e.g., ["192.168.130.0/25", "192.168.130.128/25", "192.168.131.0/25"]
}

