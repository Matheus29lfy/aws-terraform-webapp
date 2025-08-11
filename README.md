# Infraestrutura AWS com Terraform - Aplicação Web com NGINX

Este projeto cria uma infraestrutura mínima na AWS usando Terraform para rodar uma aplicação web simples com NGINX.

## O que o projeto cria

- VPC customizada com subnet pública  
- Internet Gateway e tabela de rotas para acesso à internet  
- Security Group permitindo SSH apenas do seu IP e HTTP para todos  
- Bucket S3 com versionamento ativado  
- IAM Role com permissão para EC2 acessar o bucket S3  
- Instância EC2 Ubuntu configurada automaticamente via user-data:  
  - Instala NGINX e AWS CLI  
  - Cria página HTML dinâmica que mostra hostname, data/hora e título configurável  
  - Configura logs do NGINX para envio ao CloudWatch Logs

## Variáveis configuráveis

| Variável      | Descrição                                | Exemplo                     |
|---------------|-----------------------------------------|-----------------------------|
| `aws_region`  | Região AWS para criação dos recursos    | `us-east-1`                 |
| `my_ip`       | Seu IP para liberar SSH (com `/32`)     | `200.150.80.55/32`          |
| `key_name`    | Nome do par de chaves SSH na AWS        | `minha-chave-aws`           |
| `page_title`  | Título da página HTML servida pelo NGINX| `Bem-vindo ao Terraform!`  |

## Como usar

1. Configure seu AWS CLI local e tenha o Terraform instalado.

2. Copie o arquivo `terraform.tfvars` e preencha as variáveis `my_ip`, `key_name` e `page_title`.

3. Inicialize o Terraform:

   ```bash
   terraform init
   ```
4.Execute o plano e aplique a infraestrutura:
  ```bash
   terraform apply
   ```
   Você pode passar o título da página dinamicamente assim:
   ```bash
   terraform apply -var="page_title=Meu título dinâmico"
   ```
5. Após a criação, veja o IP público da instância na saída do Terraform e acesse no navegador:
  ```bash
   http://<IP-PUBLICO>
   ```

## Logs no CloudWatch
Os logs do NGINX são enviados para o CloudWatch Logs no grupo nginx-logs, com streams para access-log e error-log.
Você pode acessar os logs pelo Console AWS, pesquisando por CloudWatch > Logs.

## Possíveis melhorias
Usar templatefile para separar o user-data

Adicionar HTTPS com Let's Encrypt

Usar bucket S3 + CloudFront para hospedagem estática

Usar containers para deploy com ECS/EKS

Configurar alarmes no CloudWatch

