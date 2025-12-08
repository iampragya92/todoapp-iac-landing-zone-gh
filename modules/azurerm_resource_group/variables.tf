variable "resource_group_names" {
  type = map(object({
    rg_name     = string
    location = string
    tags     = optional(map(string))
  }))
}
