import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../data/repositories/auth_repository_impl.dart';
import '../../../domain/usecases/login_with_google_usecase.dart';

part 'auth_provider.g.dart';

@riverpod
AuthRepositoryImpl authRepository(Ref ref) {
  return AuthRepositoryImpl(
    supabase: Supabase.instance.client,
    googleSignIn: GoogleSignIn.instance,
  );
}

@riverpod
LoginWithGoogleUseCase loginWithGoogleUseCase(Ref ref) {
  return LoginWithGoogleUseCase(ref.watch(authRepositoryProvider));
}

@riverpod
Stream<UserEntity?> authState(Ref ref) {
  final repo = ref.watch(authRepositoryProvider);
  return repo.authStateChanges;
}
