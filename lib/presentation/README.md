# Presentation

Camada responsavel pela interface e pela orquestracao da interacao do usuario.

## Responsabilidades
- Renderizar telas e widgets (`pages/`)
- Orquestrar estados e eventos de UI (`stores/`, `controllers/`, `viewmodels/`)
- Consumir casos de uso do dominio para executar fluxos
- Tratar feedback visual de carregamento, sucesso e erro

## Decisoes tecnicas
- Separacao por paginas/features (`login`, `home`, `details`, `dashboard` em `pages/`)
- Uso de `MobX` para estado observavel e reatividade
- Controllers/view models para reduzir logica dentro dos widgets

## Regras desta camada
- Pode depender de `domain` e `core`
- Nao deve conhecer detalhes de persistencia da camada `data`
