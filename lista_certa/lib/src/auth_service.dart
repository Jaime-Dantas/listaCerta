import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _google = GoogleSignIn.instance;

  // ✅ WEB CLIENT ID (client_type: 3) do seu google-services.json
  static const String _webClientId =
      '552131453898-vo6n64id1cblu7sc75ugpqfmkn7kbg4s.apps.googleusercontent.com';

  bool _googleReady = false;

  Future<void> _ensureGoogleReady() async {
    if (_googleReady) return;

    // google_sign_in v7+: initialize() NÃO recebe scopes
    await _google.initialize(
      serverClientId: _webClientId,
    );

    _googleReady = true;
  }

  Future<UserCredential> signInWithGoogle() async {
    await _ensureGoogleReady();

    try {
      // google_sign_in v7+: use authenticate()
      final GoogleSignInAccount googleUser = await _google.authenticate(
        scopeHint: const ['email'], // opcional (pode remover se quiser)
      );

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final String? idToken = googleAuth.idToken;
      if (idToken == null) {
        throw FirebaseAuthException(
          code: 'MISSING_ID_TOKEN',
          message:
              'Google não retornou idToken. Verifique serverClientId (Web Client ID) e SHA-1 do app no Firebase.',
        );
      }

      // google_sign_in v7 NÃO fornece accessToken aqui
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
      );

      return _auth.signInWithCredential(credential);
    } on GoogleSignInException catch (e) {
      // Cancelado, configuração, etc.
      throw FirebaseAuthException(
        code: 'GOOGLE_SIGN_IN_FAILED',
        message: 'Falha no Google Sign-In: ${e.code} (${e.description})',
      );
    }
  }

  Future<UserCredential> signUpEmail(String email, String password) =>
      _auth.createUserWithEmailAndPassword(email: email, password: password);

  Future<UserCredential> signInEmail(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  Future<void> signOut() async {
    await _google.signOut();
    await _auth.signOut();
  }
}
