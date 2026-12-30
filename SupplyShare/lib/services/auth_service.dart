import 'dart:convert';
import 'dart:io';

import 'package:supplyshare/models/user_account.dart';

/// Result returned by local authentication and registration operations.
class AuthResult {
  const AuthResult({
    required this.success,
    this.message,
    this.account,
  });

  final bool success;
  final String? message;
  final UserAccount? account;
}

/// Local account storage and authentication service for SupplyShare.
class AuthService {
  AuthService._internal([this._storageFile]) {
    _seedDefaultAccount();
  }

  static final AuthService instance = AuthService._internal();

  /// Creates an isolated instance for testing with optional custom storage.
  factory AuthService.forTesting({File? storageFile}) {
    return AuthService._internal(storageFile);
  }

  final File? _storageFile;
  final Map<String, UserAccount> _accounts = {};
  UserAccount? _currentUser;
  bool _loadedFromDisk = false;

  UserAccount? get currentUser => _currentUser;
  List<UserAccount> get registeredAccounts =>
      List.unmodifiable(_accounts.values);

  void _seedDefaultAccount() {
    const demo = UserAccount(
      name: 'Alex Responder',
      email: 'alex@supplyshare.org',
      phone: '5550101999',
      password: 'relief123',
    );
    _accounts[demo.email.toLowerCase()] = demo;
  }

  Future<void> _ensureLoaded() async {
    if (_loadedFromDisk) return;
    _loadedFromDisk = true;

    final file = _storageFile;
    if (file == null) return;

    try {
      if (await file.exists()) {
        final raw = await file.readAsString();
        if (raw.trim().isNotEmpty) {
          final decoded = jsonDecode(raw) as List<dynamic>;
          for (final item in decoded) {
            final account = UserAccount.fromJson(item as Map<String, dynamic>);
            if (account.email.isNotEmpty) {
              _accounts[account.email.toLowerCase()] = account;
            }
          }
        }
      }
    } catch (_) {
      // Keep in-memory accounts if disk storage is unavailable.
    }
  }

  Future<void> _persistToDisk() async {
    final file = _storageFile;
    if (file == null) return;

    try {
      await file.parent.create(recursive: true);
      final encoded = jsonEncode(
        _accounts.values.map((account) => account.toJson()).toList(),
      );
      await file.writeAsString(encoded);
    } catch (_) {
      // Ignore disk write errors in restricted environments.
    }
  }

  /// Registers a new [UserAccount] in local storage.
  Future<AuthResult> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    await _ensureLoaded();

    final normalizedEmail = email.trim().toLowerCase();
    if (_accounts.containsKey(normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'An account with this email already exists.',
      );
    }

    final account = UserAccount(
      name: name.trim(),
      email: email.trim(),
      phone: phone.trim(),
      password: password,
    );

    _accounts[normalizedEmail] = account;
    _currentUser = account;
    await _persistToDisk();

    return AuthResult(
      success: true,
      message: 'Account created for ${account.name}.',
      account: account,
    );
  }

  /// Authenticates an existing account by [email] and [password].
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    await _ensureLoaded();

    final normalizedEmail = email.trim().toLowerCase();
    final account = _accounts[normalizedEmail];
    if (account == null || account.password != password) {
      return const AuthResult(
        success: false,
        message: 'Invalid email or password.',
      );
    }

    _currentUser = account;
    return AuthResult(
      success: true,
      account: account,
    );
  }

  /// Resets in-memory state (useful for deterministic tests).
  void resetForTest() {
    _accounts.clear();
    _currentUser = null;
    _loadedFromDisk = false;
    _seedDefaultAccount();
  }
}
