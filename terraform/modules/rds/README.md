# Módulo `rds`

Cria uma instância MySQL RDS, subnet group e grupo de segurança que permite conexão TCP 3306 a partir do grupo de segurança do agente.

## Recursos

- Instância MySQL 8.0 com armazenamento criptografado e retenção de backup configurada em sete dias.
- Senha mestra gerada e gerenciada pelo RDS no AWS Secrets Manager.
- DB subnet group usando as subnets fornecidas.
- Grupo de segurança com entrada TCP 3306 a partir de `agent_sg` e regras de saída IPv4/IPv6.

## Requisitos e dependências

Terraform com provider AWS configurado e permissões para RDS e VPC. Requer VPC, grupo de segurança do agente e IDs de subnets existentes.

## Inputs

| Nome | Tipo | Obrigatório | Descrição |
|---|---|---:|---|
| `agent_subnet_id` | `list(string)` | Sim | IDs das subnets usadas pelo DB subnet group. |
| `agent_sg` | `string` | Sim | ID do grupo de segurança autorizado a conectar ao banco. |
| `vpc_id` | `string` | Sim | ID da VPC. |
| `deletion_protection` | `bool` | Não (`true`) | Protege a instância contra exclusão. |

## Outputs

Este módulo não declara outputs.

## Exemplo

```hcl
module "rds" {
  source                = "./modules/rds"
  vpc_id                = "vpc-0123456789abcdef0"
  agent_sg              = "sg-0123456789abcdef0"
  agent_subnet_id       = ["subnet-0123456789abcdef0", "subnet-0fedcba9876543210"]
  deletion_protection   = true
}
```

## Cuidados operacionais

A senha mestra é gerenciada no Secrets Manager pelo RDS. Para destruir: altere `deletion_protection` para `false`, aplique essa alteração e só então execute a destruição. Com a proteção desligada, `skip_final_snapshot` fica verdadeiro e não é criado snapshot final.
