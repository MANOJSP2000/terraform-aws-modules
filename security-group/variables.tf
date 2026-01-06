variable "name" {}
variable "description" {}
variable "vpc_id" {}
variable "tags" { type = map(string) }


variable "ingress_rules" {
type = list(object({
from_port = number
to_port = number
protocol = string
cidr_blocks = list(string)
security_groups = list(string)
}))
}