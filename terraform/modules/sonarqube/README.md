# Módulo `sonarqube`

Provisiona uma instância EC2 Ubuntu 22.04 para SonarQube e limita a entrada da porta 9000 ao grupo do agente e ao endereço administrativo.

## Recursos

- Instância EC2 e recurso de estado que a mantém `running`.
- Grupo de segurança com TCP 9000 permitido a partir do grupo do agente e do IPv4 administrativo, mais saída IPv4/IPv6.

## Requisitos e dependências

Terraform com provider AWS configurado e permissões para EC2 e VPC. Requer VPC, subnet e grupo de segurança do agente existentes. `ip_admin` deve ser IPv4 sem máscara. A configuração cria a instância, mas instalação/configuração do software SonarQube na máquina não aparece nos arquivos do módulo; a confirmar.

## Inputs

| Nome | Tipo | Obrigatório | Descrição |
|---|---|---:|---|
| `vpc_id` | `string` | Sim | ID da VPC. |
| `subnet_id` | `string` | Sim | ID da subnet da instância. |
| `instance_type` | `string` | Não (`t3.micro`) | Tipo da instância EC2. |
| `agent_sg` | `string` | Sim | ID do grupo de segurança autorizado a acessar a porta 9000. |
| `ip_admin` | `string` | Sim | IPv4 administrativo, sem sufixo CIDR. |

## Outputs

| Nome | Tipo | Descrição |
|---|---|---|
| `security_group_id` | `string` | ID do grupo de segurança do SonarQube. |

## Exemplo

```hcl
module "sonarqube" {
  source       = "./modules/sonarqube"
  vpc_id       = "vpc-0123456789abcdef0"
  subnet_id    = "subnet-0123456789abcdef0"
  agent_sg     = "sg-0123456789abcdef0"
  ip_admin     = "192.0.2.10"
}
```

## Cuidados operacionais

A configuração ignora alterações da AMI após a criação (`ignore_changes = [ami]`); uma AMI mais recente não substitui automaticamente a instância. Planeje backup e substituição explícita para atualizar a imagem.
