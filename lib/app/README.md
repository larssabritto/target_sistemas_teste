# App

Camada de composicao da aplicacao. Define bootstrap e ligacao entre as camadas.

## Responsabilidades
- Configurar injecao de dependencia (`dependency_injection/`)
- Montar implementacões concretas para contratos do dominio


## Regras desta camada
- Pode depender de `core`, `data`, `domain` e `presentation`
- Não contem regra de negócio
