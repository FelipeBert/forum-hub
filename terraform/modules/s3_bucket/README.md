# Módulo `s3_bucket`

Cria um bucket S3 com prefixo `forum-hub-artifacts-`, destinado a artefatos de build.

## Recursos

- Um bucket `aws_s3_bucket`, com nome final gerado a partir do prefixo.

## Requisitos e dependências

Terraform com provider AWS configurado e permissões para criar e consultar bucket S3. O módulo não possui inputs nem dependências de outros módulos.

## Inputs

Este módulo não declara inputs.

## Outputs

| Nome | Tipo | Descrição |
|---|---|---|
| `bucket_arn` | `string` | ARN do bucket criado. |

## Exemplo

```hcl
module "s3" {
  source = "./modules/s3_bucket"
}

output "bucket_arn" {
  value = module.s3.bucket_arn
}
```

## Cuidados operacionais

Nomes de bucket S3 são globais; o módulo usa um prefixo, mas a disponibilidade do nome resultante depende do serviço.
