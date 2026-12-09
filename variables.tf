variable "servicecatalog_portfolio_constraints_lookup" {
  description = <<EOT
Map of servicecatalog_portfolio_constraints_lookup, attributes below
Required:
    - portfolio_id
Optional:
    - accept_language
    - product_id
    - region
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    portfolio_id    = string
    accept_language = optional(string)
    product_id      = optional(string)
    region          = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicecatalog_portfolio_constraints_lookup : (
        v.accept_language == null || (contains(["en", "jp", "zh"], v.accept_language))
      )
    ])
    error_message = "must be one of: \"en\", \"jp\", \"zh\""
  }
}

