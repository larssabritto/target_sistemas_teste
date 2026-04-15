# Autenticacao Firebase (Login)

Este projeto usa **Firebase Authentication** com provedor **Email/Senha**.

## Como fazer login no app
1. Execute o app.
2. Na tela de login, informe email e senha de um usuario ja cadastrado no Firebase.
3. Toque em **Entrar**.

Se as credenciais estiverem corretas, o app navega para a tela inicial (`/home`).

## Como criar usuario de teste no Firebase
1. Abra o [Firebase Console](https://console.firebase.google.com/).
2. Entre no projeto configurado neste app.
3. Va em **Authentication** -> **Sign-in method**.
4. Habilite o provedor **Email/Password**.
5. Va em **Authentication** -> **Users**.
6. Clique em **Add user** e cadastre email e senha de teste.

## Erros tratados no app
O app mapeia os principais erros do FirebaseAuth:
- `user-not-found` -> usuario nao encontrado
- `wrong-password` -> senha incorreta
- `invalid-credential` -> credenciais invalidas
- `too-many-requests` -> muitas tentativas
- `network-request-failed` -> falha de rede

## Observacoes importantes
- Nao existe tela de cadastro no app; o usuario precisa ser criado no Firebase Console.
- Em testes automatizados, a autenticacao real e substituida por fake (`AuthRepository` fake).
- Se estiver usando FVM, execute com:
```bash
fvm flutter run
```
