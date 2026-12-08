# ----------------------------------------------------------------------------------------------------------------------
# Description of arguments can be found in
# ../modules/single-machine/variables.tf in this repository
# ----------------------------------------------------------------------------------------------------------------------

variable "flavor" {
  default = "m3.quad"
}

variable "region" {
  default = "v2"
}

variable "hostname" {
  default = "aksum"
}

variable "update_os" {
  default = true
}

variable "use_ansible" {
  default = false
}

variable "ansible_inventory" {
  default = "prod-tier3"
}

variable "boot_from_volume" {
  default = true
}

variable "boot_volume_size" {
  default = 120
}

variable "has_data_volume" {
  default = false
}

variable "data_volume_size" {
  default = 10
}

# ----------------------------------------------------------------------------------------------------------------------
# If enabling this, make sure to uncomment the two outputs related to backup
# Those outputs will be copied over manually to ansible, and stored encrypted
# ----------------------------------------------------------------------------------------------------------------------

variable "has_backup" {
  default = true
}

variable "dns_cnames" {
  default = ["hermes", "apollo"]
}

variable "acme_challenge_cnames" {
  default = {
    "aksum"         = "bf620dac-b435-40c0-9abc-e405da6794ea.acme.openmrs.org"
    "apollo"        = "603843f2-4ff1-4113-9d3f-2fd3e4e48b48.acme.openmrs.org"
    "hermes"        = "17ebd274-8646-4e81-a080-22102b958029.acme.openmrs.org"
  }
}

variable "cf_proxied_cnames" {
  default = ["apollo", "hermes"]
}

variable "description" {
  default = "Hermes Agent host for OpenMRS"
}
