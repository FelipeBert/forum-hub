# Módulo `jenkins_agent`

Provisiona um agente Jenkins em uma instância EC2 e permite gravar objetos no bucket S3 informado.

## Recursos

- Instância EC2 Ubuntu 22.04 e estado `running`.
- Grupo de segurança: SSH (22) com origem no grupo do master e saída IPv4/IPv6.
- Role, política IAM e instance profile para `s3:PutObject` nos objetos do bucket indicado.

## Requisitos e dependências

Terraform com provider AWS configurado e permissões para EC2, IAM e VPC. Requer uma VPC, subnet, grupo de segurança do master e ARN de bucket existentes; recebe-os por inputs. A subnet deve ser apropriada para o agente e ter conectividade necessária à operação.

## Inputs

| Nome | Tipo | Obrigatório | Descrição |
|---|---|---:|---|
| `vpc_id` | `string` | Sim | ID da VPC. |
| `subnet_id` | `string` | Sim | ID da subnet do agente. |
| `instance_type` | `string` | Não (`t3.micro`) | Tipo da instância EC2. |
| `master_sg` | `string` | Sim | ID do grupo de segurança do Jenkins master. |
| `bucket_arn` | `string` | Sim | ARN do bucket S3 cujos objetos o agente pode gravar. |

## Outputs

| Nome | Tipo | Descrição |
|---|---|---|
| `agent_private_ip` | `string` | Endereço IP privado do agente. |
| `security_group_id` | `string` | ID do grupo de segurança do agente. |

## Exemplo

```hcl
module "jenkins_agent" {
  source       = "./modules/jenkins_agent"
  vpc_id       = "vpc-0123456789abcdef0"
  subnet_id    = "subnet-0123456789abcdef0"
  master_sg    = "sg-0123456789abcdef0"
  bucket_arn   = "arn:aws:s3:::exemplo-artifacts"
  instance_type = "t3.micro"
}
```

## Cuidados operacionais

A configuração ignora alterações da AMI após a criação (`ignore_changes = [ami]`); uma AMI Ubuntu mais recente não substitui automaticamente a instância. Planeje backup e substituição explícita para atualizar a imagem.
