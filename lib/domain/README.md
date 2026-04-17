# Domain

Camada que concentra regras de negocio e contratos da aplicacao.

## Responsabilidades
- Definir entidades de negocio (`entities/`, sufixo `Entity` na classe e `_entity.dart` no ficheiro)
- Declarar contratos de repositorio (`repositories/`)
- Implementar casos de uso (`usecases/`)
- Definir enums e tipos de resultado de dominio (`enum/`)

## Decisoes tecnicas
- O contrato `GridRepository` abstrai CRUD de `GridItemEntity`
- Casos de uso (`Add`, `Get`, `Update`, `Delete`) mantem o fluxo explicito e testavel
- A camada nao conhece detalhes de UI nem persistencia

## Regras desta camada
- Nao depende de `data` nem de `presentation`
- Deve permanecer estavel mesmo se a tecnologia de armazenamento mudar