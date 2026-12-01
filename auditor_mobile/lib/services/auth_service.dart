import 'package:shared_preferences/shared_preferences.dart';
import 'audit_history_service.dart';

class AuthResult {
  final bool success;
  final String message;
  final Map<String, dynamic>? user;

  const AuthResult({
    required this.success,
    required this.message,
    this.user,
  });

  factory AuthResult.success({String message = 'Success', Map<String, dynamic>? user}) {
    return AuthResult(success: true, message: message, user: user);
  }

  factory AuthResult.failure(String message) {
    return AuthResult(success: false, message: message);
  }
}

class AuthService {
  static const String _userNameKey = 'hashguard_operator_name';
  static const String _userEmailKey = 'hashguard_operator_email';
  static const String _userPhoneKey = 'hashguard_operator_phone';
  static const String _userAgentCodeKey = 'hashguard_operator_code';

  /// Clean up any legacy remote/mock auth keys if present
  static Future<void> cleanupLegacyMockData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.containsKey('chainscan_users')) {
        await prefs.remove('chainscan_users');
      }
    } catch (_) {}
  }

  /// Local standalone login (no backend/database required)
  static Future<AuthResult> login(String identifier, String password) async {
    final cleanId = identifier.trim();
    if (cleanId.isEmpty) {
      return AuthResult.failure('Please enter an Operator Name or ID.');
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, cleanId);
    await prefs.setString(_userEmailKey, cleanId.contains('@') ? cleanId : '');
    await prefs.setString(_userAgentCodeKey, 'HG-LOCAL');
    await AuditHistoryService.getHistory();

    return AuthResult.success(message: 'Welcome $cleanId');
  }

  /// Standalone mode is always accessible without a remote backend session
  static Future<bool> isLoggedIn() async {
    return true;
  }

  /// Get local operator details
  static Future<Map<String, String>> getCurrentPartner() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return {
        'id': 'local',
        'name': prefs.getString(_userNameKey) ?? 'HashGuard Operator',
        'email': prefs.getString(_userEmailKey) ?? 'auditor@hashguard.local',
        'phone': prefs.getString(_userPhoneKey) ?? '',
        'agentCode': prefs.getString(_userAgentCodeKey) ?? 'HG-001',
        'role': 'operator',
        'referralCode': '',
      };
    } catch (_) {
      return {
        'id': 'local',
        'name': 'HashGuard Operator',
        'email': 'auditor@hashguard.local',
        'phone': '',
        'agentCode': 'HG-001',
        'role': 'operator',
        'referralCode': '',
      };
    }
  }

  /// Returns local operator profile (no remote backend sync)
  static Future<Map<String, String>> syncCurrentPartnerProfile() async {
    return getCurrentPartner();
  }

  /// Clear local operator session
  static Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_userNameKey);
      await prefs.remove(_userEmailKey);
      await prefs.remove(_userPhoneKey);
      await prefs.remove(_userAgentCodeKey);
      AuditHistoryService.historyNotifier.value = [];
    } catch (_) {}
  }
}
