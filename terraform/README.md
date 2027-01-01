# Terraform

Esta raiz compõe a plataforma AWS usando os módulos `network`, `jenkins_master`, `jenkins_agent`, `sonarqube`, `s3_bucket` e `rds`. A rede fornece VPC e subnets; master, agente, SonarQube e banco recebem seus IDs/grupos por outputs e inputs. O agente também recebe o ARN do bucket para escopo da política de gravação. Os exemplos detalhados estão nos READMEs de cada módulo.

## Variáveis da raiz

| Nome | Tipo no código | Obrigatório | Descrição |
|---|---|---:|---|
| `region` | Não declarado | Sim | Região AWS do provider. |
| `ip_admin` | Não declarado | Sim | IPv4 administrativo usado nas regras de acesso. |
| `vpc_cidr` | Não declarado | Sim | CIDR da VPC. |
| `public_subnets_cidr` | Não declarado | Sim | CIDRs das subnets públicas. |
| `private_subnets_cidr` | Não declarado | Sim | CIDRs das subnets privadas. |
| `rds_deletion_protection` | `bool` | Não (`true`) | Proteção contra exclusão do RDS. |

As cinco primeiras variáveis não declaram tipo nem valor padrão em `variables.tf`; o tipo efetivo é inferido pelo Terraform do valor fornecido.

## Backend e CI

O backend remoto é S3, configurado em `backend.tf`; a inicialização do backend é separada da configuração normal do provider. O workflow `.github/workflows/platform.yml` executa plan em push e pull request para `main` que alterem `terraform/**`, além de permitir disparo manual. Em push para `main` que toque `terraform/**`, o job de apply é executado após o plan.

O CI prepara os valores de entrada a partir das configurações do ambiente do GitHub e executa `fmt -check`, `init`, `validate` e `plan`; no caminho de apply, gera um plano e o aplica no próprio job.

## Exemplo

```hcl
module "network" {
  source               = "./modules/network"
  vpc_cidr             = "10.20.0.0/16"
  public_subnets_cidr  = ["10.20.1.0/24"]
  private_subnets_cidr = ["10.20.11.0/24", "10.20.12.0/24"]
}
```

Ao destruir o RDS, siga o procedimento de proteção descrito em `modules/rds/README.md`.
