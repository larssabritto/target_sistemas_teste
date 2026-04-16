# Data

Camada responsavel por obter, transformar e persistir dados.

## Responsabilidades
- Implementar contratos do dominio (`repositories/`)
- Ler/escrever dados em fontes locais (`datasources/`)
- Persistir estado para funcionamento offline (`services/`)
- Converter entre formatos de persistencia e entidades (`dto/`)

## Decisões tecnicas
- Persistencia local via `SharedPreferences` para manter itens sem internet
- `GridLocalDataSource` encapsula CRUD local e serialização JSON
- `GridRepositoryImpl` isola a camada de apresentação dos detalhes de armazenamento

## Regras desta camada
- Pode depender de `domain` e `core`
- Não deve depender de widgets/telas da `presentation`

##
##