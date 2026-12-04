variable "project" {
  description = "Project name. Must match this project's entry in the infra repo's projects map; the deploy role only reaches resources named or tagged with it."
  type        = string
  default     = "jan-mcsparin-site"
}
