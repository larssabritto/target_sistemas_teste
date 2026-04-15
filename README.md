# Prova de conceito — «Target» Sistemas

Aplicação Flutter desenvolvida como desafio técnico, com foco em *MVVM*, *Clean Architecture*, *Clean Code* e *SOLID*.

---

## 🛠 Decisões técnicas

As decisões por camada estão documentadas em:

- `lib/app/README.md`: composição da aplicação e configuração de *DI*
- `lib/core/README.md`: fundamentos partilhados (tema, rotas, validações e erros)
- `lib/data/README.md`: fontes de dados, *DTOs*, serviços e implementação de repositório
- `lib/domain/README.md`: entidades, contratos e casos de uso (regras de negócio)
- `lib/presentation/README.md`: módulos de *UI*, *controllers*, *stores* e *view models*

---

## 📌 *Stack*

- **Arquitetura:** *MVVM* + *Clean Architecture*
- **Linguagem:** Dart
- ***Framework*:** Flutter `3.41.6`
- **Estado e *DI*:** MobX + GetIt
- **Autenticação:** *FirebaseAuth*
- **Persistência *offline*:** *SharedPreferences*
- **Testes:** unitários, *widget* e integração

---

## 🚀 Funcionalidades

- Início de sessão com autenticação via *FirebaseAuth*
- Tratamento de erros de autenticação (utilizador não encontrado, palavra-passe incorreta, rede, etc.)
- Registo, edição e remoção de textos
- *Dashboard* de regras técnicas
- Ecrã de detalhes com estatísticas e gráfico
- *Cache* local para funcionamento *offline*

---

## ⚙️ Como executar

### Requisitos

- Flutter `>=3.41.6 <4.0.0`
- Projeto Firebase configurado (`firebase_options.dart` já presente no código-fonte)

### Passo 1 — Clonar o repositório

```bash
git clone https://github.com/seuusuario/prova_conceito_target_sistemas.git
cd prova_conceito_target_sistemas
```

### Passo 2 — Instalar dependências

```bash
flutter pub get
```

### Passo 3 — Executar a aplicação

```bash
flutter run
```

### Início de sessão na aplicação

1. Abra o ecrã de início de sessão.
2. Indique o endereço eletrónico e a palavra-passe de um utilizador já registado no *Firebase Authentication*.
3. Toque em **Entrar**.

Se ainda não tiver um utilizador de teste, siga o guia em `docs/README_AUTENTICACAO.md`.

---

## 🧪 Testes locais

Executar todos os testes:

```bash
flutter test
```

Executar integração **sem** *Firebase* real (repositório simulado):

```bash
flutter test integration_test
```

Executar integração **com** *Firebase* real (credenciais só na linha de comandos ou no *CI*):

```bash
flutter test integration_test \
  --dart-define=INTEGRATION_TEST_EMAIL="seu@email.pt" \
  --dart-define=INTEGRATION_TEST_PASSWORD="sua-palavra-passe"
```

No *GitHub Actions*, configure os *repository secrets* `INTEGRATION_TEST_EMAIL` e `INTEGRATION_TEST_PASSWORD`; o *workflow* já passa estes valores via `--dart-define`.

Executar análise estática:

```bash
flutter analyze
```

---

## 🔁 *CI/CD*

*Workflow:* `.github/workflows/flutter_ci_cd.yml`

*Pipeline* atual (*job* `analyze-test`):

- *cache* de `~/.pub-cache`
- `flutter pub get`
- `flutter analyze`
- `flutter test --coverage`
- `flutter test integration_test` com `--dart-define` a partir dos *secrets* `INTEGRATION_TEST_EMAIL` e `INTEGRATION_TEST_PASSWORD`

*Job* `build-release` (*push* em `main`): *build* Android *APK* e *Web* + artefactos.

---

## 🖼 Evidências

- Início de sessão com validação de credenciais e navegação para *Home*
- Navegação entre *Dashboard*, *Editor* e *Detalhes*
- Gráfico com dados dinâmicos de letras *versus* números

Sugestão: adicionar capturas de ecrã ou *GIF* em `assets/images/` e referenciar aqui.

---

## ⚠️ Limitações conhecidas

- Os testes de integração usam `AuthRepository` simulado (*fake*) quando `INTEGRATION_TEST_EMAIL` / `INTEGRATION_TEST_PASSWORD` não são definidos; com *secrets* no *GitHub* ou `--dart-define` local, usam *Firebase* real.
- É necessário ter o Flutter configurado localmente (ou via *FVM*) para executar os comandos.
- As mensagens de erro de autenticação cobrem os códigos mais frequentes do *FirebaseAuth*, não a totalidade dos casos possíveis.
