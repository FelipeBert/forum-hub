# Módulo `network`

Cria uma VPC com subnets públicas e privadas, gateway de internet, gateway NAT e tabelas/associações de rotas. As subnets privadas usam o NAT para saída à internet.

## Recursos

- VPC com suporte a DNS e nomes DNS.
- Subnets públicas e privadas distribuídas pelas zonas de disponibilidade disponíveis.
- Internet Gateway, Elastic IP e NAT Gateway na primeira subnet pública.
- Tabelas e associações de rotas públicas e privadas.

## Requisitos e dependências

Terraform com provider AWS configurado e permissões de VPC, rotas, NAT e Elastic IP. O número de CIDRs públicos não pode ser zero; cada lista deve caber nas zonas de disponibilidade disponíveis. O módulo não recebe recursos de entrada além dos CIDRs.

## Inputs

| Nome | Tipo | Obrigatório | Descrição |
|---|---|---:|---|
| `vpc_cidr` | `string` | Sim | Bloco CIDR da VPC. |
| `public_subnets_cidr` | `list(string)` | Sim | CIDRs das subnets públicas; deve conter ao menos um. |
| `private_subnets_cidr` | `list(string)` | Sim | CIDRs das subnets privadas. |

## Outputs

| Nome | Tipo | Descrição |
|---|---|---|
| `vpc_id` | `string` | ID da VPC. |
| `public_subnets_ids` | `list(string)` | IDs das subnets públicas. |
| `private_subnets_ids` | `list(string)` | IDs das subnets privadas. |
| `private_route_table_id` | `string` | ID da tabela de rotas privada. |

## Exemplo

```hcl
module "network" {
  source               = "./modules/network"
  vpc_cidr             = "10.20.0.0/16"
  public_subnets_cidr  = ["10.20.1.0/24"]
  private_subnets_cidr = ["10.20.11.0/24", "10.20.12.0/24"]
}
```

## Cuidados operacionais

O NAT usa `aws_subnet.public[0]`, portanto a lista pública precisa ter pelo menos um item. A quantidade de subnets é determinada pelos comprimentos das listas de CIDR.
