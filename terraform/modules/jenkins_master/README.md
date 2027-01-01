# Módulo `jenkins_master`

Provisiona o controller Jenkins em EC2 e regras de rede para acesso administrativo, SSH e resposta do SonarQube.

## Recursos

- Instância EC2 Ubuntu 22.04 mantida em estado `running`.
- Grupo de segurança com SSH (22) e HTTP (80) limitados ao IP administrativo, regra TCP 8080 originada do grupo SonarQube e saída IPv4/IPv6.

## Requisitos e dependências

Terraform com provider AWS configurado e permissões para EC2 e VPC. Requer VPC, subnet e grupo de segurança do SonarQube existentes. `ip_admin` deve ser um endereço IPv4 sem máscara, pois o módulo acrescenta `/32`.

## Inputs

| Nome | Tipo | Obrigatório | Descrição |
|---|---|---:|---|
| `vpc_id` | `string` | Sim | ID da VPC. |
| `subnet_id` | `string` | Sim | ID da subnet do master. |
| `instance_type` | `string` | Não (`t3.micro`) | Tipo da instância EC2. |
| `sonarqube_sg` | `string` | Sim | ID do grupo de segurança do SonarQube. |
| `ip_admin` | `string` | Sim | IPv4 administrativo, sem sufixo CIDR. |

## Outputs

| Nome | Tipo | Descrição |
|---|---|---|
| `private_ip` | `string` | Endereço IP privado do master. |
| `public_ip` | `string` | Endereço IP público do master. |
| `security_group_id` | `string` | ID do grupo de segurança do master. |

## Exemplo

```hcl
module "jenkins_master" {
  source       = "./modules/jenkins_master"
  vpc_id       = "vpc-0123456789abcdef0"
  subnet_id    = "subnet-0123456789abcdef0"
  sonarqube_sg = "sg-0123456789abcdef0"
  ip_admin     = "192.0.2.10"
}
```

## Cuidados operacionais

A configuração ignora alterações da AMI após a criação (`ignore_changes = [ami]`); atualizações de imagem exigem planejamento de backup e substituição explícita. O grupo limita as portas 22 e 80 ao endereço administrativo informado.
