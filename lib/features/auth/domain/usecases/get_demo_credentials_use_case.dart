import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/auth/domain/repositories/auth_repository.dart';

@injectable
class GetDemoCredentialsUseCase {
  const GetDemoCredentialsUseCase(this._source);
  final AuthRepository _source;

  List<DemoCredential> call() => _source.demoCredentials;
}
