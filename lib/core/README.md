# core

Camada de suporte transversal do app. Aqui ficam componentes reutilizáveis e configurações usadas por todas as outras camadas.

## Responsabilidades
- Definir tema/sistema de design (`theme/`, `components/`, `constants/`)
- Centralizar rotas e navegação (`rotas/`)
- Padronizar erros e mapear falhas (`errors/`)
- Disponibilizar validadores e modelos compartilhados (`validators/`, `models/`)

## Regras desta camada
- Não depende de `apresentação` ou `dados`
- Pode ser usado por qualquer outra camada
- Deve permanecer genérica e desacoplada das funcionalidades
