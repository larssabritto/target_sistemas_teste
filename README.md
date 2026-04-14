

# 📱 Desafio Flutter – Login, Grid e Estatísticas

Este projeto foi desenvolvido como parte de um desafio técnico para demonstrar conhecimentos em **Flutter**, aplicando **Clean Architecture**, **MobX**, princípios **SOLID** e boas práticas de programação.

---

## 🚀 Tecnologias Utilizadas
- [Flutter](https://flutter.dev/) – Framework principal
- [MobX](https://pub.dev/packages/mobx) – Gerenciamento de estado reativo
- [GetIt](https://pub.dev/packages/get_it) – Injeção de dependência
- [fl_chart](https://pub.dev/packages/fl_chart) – Gráficos estatísticos
- Dart – Linguagem de programação

---

## 📂 Estrutura do Projeto
```
lib/
  core/                # Configurações globais (tema, rotas, DI)
  domain/              # Regras de negócio (entidades, use cases, interfaces)
    entities/
    usecases/
    repositories/
  data/                # Implementações concretas (repositories, datasources)
    datasources/
    repositories/
  presentation/        # UI e Stores (MobX)
    stores/
    screens/
    widgets/
```

---

## 🧩 Funcionalidades
### 🔑 Tela de Login
- Campos obrigatórios: e-mail e senha
- Validações básicas
- Navegação para tela inicial após login

### 🏠 Tela Inicial (Grid)
- Adicionar, editar e excluir informações
- Estado reativo com MobX
- UI fluida com animações

### 📊 Tela de Detalhes
- Estatísticas:
  - Quantidade de linhas
  - Número de edições
  - Total de caracteres
  - Gráfico de letras vs números
- Implementação com `fl_chart`

---

## 📐 Arquitetura
- **Clean Architecture**: separação clara entre domínio, dados e apresentação
- **SOLID**:
  - SRP: cada classe com responsabilidade única
  - DIP: dependência de abstrações, não implementações
- **Boas práticas**:
  - Injeção de dependência com GetIt
  - Stores organizados e testáveis
  - Widgets reutilizáveis

---

## ▶️ Como Rodar o Projeto
1. Clone o repositório:
   ```bash
   git clone https://github.com/seuusuario/flutter_desafio_login_grid_stats.git
   ```
2. Instale as dependências:
   ```bash
   flutter pub get
   ```
3. Execute o projeto:
   ```bash
   flutter run
   ```

---

## ✅ Diferenciais
- Arquitetura escalável e organizada
- Performance otimizada com `@computed` no MobX
- UI moderna e responsiva
- Código limpo e comentado

---

## 
