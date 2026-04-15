# Prova Conceito Target Sistemas

Aplicativo Flutter desenvolvido como desafio técnico, com foco em **MVVM**, **Clean Architecture**, **Clean Code** e **SOLID**.

---

## 🛠 Decisões Técnicas
As decisões por camada estão documentadas em:

- `lib/app/README.md`: composição da aplicação e configuração de DI
- `lib/core/README.md`: fundamentos compartilhados (tema, rotas, validações e erros)
- `lib/data/README.md`: fontes de dados, DTOs, serviços e implementação de repositório
- `lib/domain/README.md`: entidades, contratos e casos de uso (regras de negócio)
- `lib/presentation/README.md`: módulos de UI, controllers, stores e view models

---

## 📌 Stack
- **Arquitetura:** MVVM + Clean Architecture
- **Linguagem:** Dart
- **Framework:** Flutter `3.41.6`
- **Estado e DI:** MobX + GetIt
- **Autenticação:** FirebaseAuth
- **Persistência offline:** SharedPreferences
- **Testes:** Unitários, Widget e Integração

---

## 🚀 Funcionalidades
- Login com autenticação via FirebaseAuth
- Tratamento de erros de autenticação (usuário não encontrado, senha incorreta, rede, etc.)
- Cadastro, edição e remoção de textos
- Dashboard de regras técnicas
- Tela de detalhes com estatísticas e gráfico
- Cache local para funcionamento offline

---

## ⚙️ Como executar

### Requisitos
- Flutter `>=3.41.6 <4.0.0`
- Projeto Firebase configurado (`firebase_options.dart` já versionado)

### Passos
1. Clonar o repositório:
```bash
git clone https://github.com/seuusuario/prova_conceito_target_sistemas.git
cd prova_conceito_target_sistemas
```

2. Instalar dependências:
```bash
flutter pub get
```

3. Executar o app:
```bash
flutter run
```

### Login no app
1. Abra a tela de login.
2. Informe um e-mail e senha de um usuário já cadastrado no Firebase Authentication.
3. Toque em **Entrar**.

Se você ainda não tiver usuário de teste, siga o guia em `docs/README_AUTENTICACAO.md`.

---

## 🧪 Testes locais
Executar todos os testes:
```bash
flutter test
```

Executar integração:
```bash
flutter test integration_test
```

Executar análise estática:
```bash
flutter analyze
```

---

## 🔁 CI/CD
Workflow: `.github/workflows/flutter_ci_cd.yml`

Pipeline atual:
- `flutter pub get`
- `flutter analyze`
- `flutter test --coverage`
- `flutter test integration_test`
- Build release Android APK e Web (em push para `main`)

---

## 🖼 Evidências
- Login validando credenciais e navegando para Home
- Navegação entre `Dashboard`, `Editor` e `Detalhes`
- Gráfico com dados dinâmicos de letras x números

Sugestão: adicionar screenshots/GIF em `assets/images/` e referenciar aqui.

---

## ⚠️ Limitações conhecidas
- Os testes de integração usam `AuthRepository` fake para não depender de backend real.
- É necessário ambiente Flutter configurado localmente para execução dos comandos.
- Mensagens de erro de autenticação cobrem os códigos mais comuns do FirebaseAuth.


##
