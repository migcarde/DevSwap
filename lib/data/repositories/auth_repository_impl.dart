import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/logger/app_logger.dart';
import '../../core/enums/user_status.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseClient _supabase;
  final GoogleSignIn _googleSignIn;

  AuthRepositoryImpl({SupabaseClient? supabase, GoogleSignIn? googleSignIn})
    : _supabase = supabase ?? Supabase.instance.client,
      _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  @override
  Stream<UserEntity?> get authStateChanges {
    return _supabase.auth.onAuthStateChange.map((event) {
      final user = event.session?.user;
      AppLogger.d('Auth state changed: ${event.event} - User: ${user?.email}');
      if (user == null) return null;
      return UserEntity(
        id: user.id,
        email: user.email ?? '',
        displayName: user.userMetadata?['full_name'] as String?,
        status: UserStatus.fromString(user.userMetadata?['status'] as String?),
      );
    });
  }

  @override
  Future<UserEntity?> signInWithGoogle() async {
    try {
      AppLogger.i('Starting Google Sign-In process');
      const webClientId = String.fromEnvironment(
        'GOOGLE_WEB_CLIENT_ID',
        defaultValue: '',
      );
      const iosClientId = String.fromEnvironment(
        'GOOGLE_IOS_CLIENT_ID',
        defaultValue: '',
      );

      if (webClientId.isEmpty) {
        AppLogger.w('Native client IDs not provided, falling back to OAuth');
        // Fallback to standard Supabase OAuth flow if native client ID is not provided
        await _supabase.auth.signInWithOAuth(OAuthProvider.google);
        return null;
      }

      await _googleSignIn.initialize(
        serverClientId: webClientId.isNotEmpty ? webClientId : null,
        clientId: iosClientId.isNotEmpty ? iosClientId : null,
      );

      final googleUser = await _googleSignIn.authenticate();

      final googleAuth = googleUser.authentication;
      if (googleAuth.idToken == null) {
        AppLogger.e('Google Sign In failed: Missing ID token');
        throw Exception('Google Sign In failed: Missing ID token.');
      }

      // Request authorization to get the accessToken
      // On Android, Identity Services requires explicit scope authorization to get an access token
      final authorizedUser = await googleUser.authorizationClient
          .authorizeScopes(['email', 'profile', 'openid']);
      final accessToken = authorizedUser.accessToken;

      final authResponse = await _supabase.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: googleAuth.idToken!,
        accessToken: accessToken,
      );

      final user = authResponse.user;
      if (user == null) {
        AppLogger.w('Supabase auth response returned null user');
        return null;
      }

      AppLogger.i('Successfully signed in with Google: ${user.email}');
      return UserEntity(
        id: user.id,
        email: user.email ?? '',
        displayName: user.userMetadata?['full_name'] as String?,
        status: UserStatus.fromString(user.userMetadata?['status'] as String?),
      );
    } catch (e, stackTrace) {
      AppLogger.e('Error signing in with Google', e, stackTrace);
      throw Exception('Error signing in with Google: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      AppLogger.i('Signing out user');
      await _googleSignIn.signOut();
      await _supabase.auth.signOut();
    } catch (e, stackTrace) {
      AppLogger.e('Error during sign out', e, stackTrace);
      rethrow;
    }
  }
}
