variable "rds_instance_states" {
  description = <<EOT
Map of rds_instance_states, attributes below
Required:
    - identifier
    - state
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - update (optional)
EOT

  type = map(object({
    identifier = string
    state      = string
    region     = optional(string)
    timeouts = optional(object({
      create = optional(string)
      update = optional(string)
    }))
  }))
}

