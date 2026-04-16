# Autenticação *Firebase* (início de sessão)

Este projeto usa ***Firebase Authentication*** com o fornecedor **correio eletrónico e palavra-passe** (*Email/Password*).

## Como iniciar sessão na aplicação

1. Execute a aplicação.
2. No ecrã de início de sessão, indique o endereço eletrónico e a palavra-passe de um utilizador já registado no *Firebase*.
3. Toque em **Entrar**.

Se as credenciais estiverem corretas, a aplicação navega para o ecrã inicial (`/home`).

## Como criar um utilizador de teste no *Firebase*

1. Abra a [*Firebase Console*](https://console.firebase.google.com/).
2. Entre no projeto configurado nesta aplicação.
3. Vá a **Authentication** → **Sign-in method**.
4. Ative o fornecedor **Email/Password**.
5. Vá a **Authentication** → **Users**.
6. Clique em **Add user** e registe um endereço eletrónico e uma palavra-passe de teste.

## Erros tratados na aplicação

A aplicação mapeia os principais erros do *FirebaseAuth*:

- `user-not-found` → utilizador não encontrado
- `wrong-password` → palavra-passe incorreta
- `invalid-credential` → credenciais inválidas
- `too-many-requests` → demasiadas tentativas
- `network-request-failed` → falha de rede

## Notas importantes

- Não existe ecrã de registo na aplicação; o utilizador tem de ser criado na *Firebase Console*.
- **Testes de integração:** sem `--dart-define`, usa-se `AuthRepository` *fake*. Com `INTEGRATION_TEST_EMAIL` e `INTEGRATION_TEST_PASSWORD` (localmente ou *secrets* no *GitHub*), o fluxo usa *Firebase* real.
- Se utilizar *FVM*, execute com:

```bash
fvm flutter run
```
