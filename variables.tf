variable "aws_region" {
  description = "Região AWS onde os recursos serão criados"
  type        = string
  default     = "us-east-1"
}

variable "my_ip" {
  description = "Seu IP para liberar acesso SSH (com /32 no final)"
  type        = string
}

variable "key_name" {
  description = "Nome do par de chaves SSH criado na AWS"
  type        = string
}

variable "page_title" {
  description = "Título da página HTML servida pelo NGINX"
  type        = string
  default     = "Minha Página NGINX via Terraform"
}
