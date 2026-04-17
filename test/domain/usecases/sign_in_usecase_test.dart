import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:prova_conceito_target_sistemas/domain/enum/login_result_enum.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/auth_repository.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/sign_in_usecase.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  group('SignInUseCase', () {
    late _MockAuthRepository repository;
    late SignInUseCase useCase;

    setUp(() {
      repository = _MockAuthRepository();
      useCase = SignInUseCase(repository);
      when(
        () => repository.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => LoginResult.success);
    });

    test('deve delegar autenticação para o repositório', () async {
      await useCase(email: 'teste@target.com', password: '1234');

      verify(
        () => repository.signInWithEmailAndPassword(
          email: 'teste@target.com',
          password: '1234',
        ),
      ).called(1);
      verifyNoMoreInteractions(repository);
    });
  });
}

