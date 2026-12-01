import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WalletSyncService {
  static const String _syncKey = 'hashguard_local_wallets_v1';

  static Map<String, String> _wallets = {
    'BEP20': '',
    'ERC20': '',
    'TRC20': '',
    'SOL': '',
  };

  static final ValueNotifier<Map<String, String>> walletsNotifier =
      ValueNotifier<Map<String, String>>(_wallets);

  static bool _isSyncing = false;
  static DateTime? _lastSyncedAt;

  static Map<String, String> get currentWallets => Map.unmodifiable(_wallets);
  static bool get isSyncing => _isSyncing;
  static DateTime? get lastSyncedAt => _lastSyncedAt;
  static int get activeWalletCount => _wallets.values.where((w) => w.trim().isNotEmpty).length;

  /// Initialize wallets from local device storage (standalone mode, no backend)
  static Future<Map<String, String>> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_syncKey);
      if (saved != null) {
        final decoded = jsonDecode(saved);
        if (decoded is Map) {
          _wallets = {
            'BEP20': (decoded['BEP20'] ?? '').toString().trim(),
            'ERC20': (decoded['ERC20'] ?? '').toString().trim(),
            'TRC20': (decoded['TRC20'] ?? '').toString().trim(),
            'SOL': (decoded['SOL'] ?? '').toString().trim(),
          };
          _lastSyncedAt = DateTime.now();
          walletsNotifier.value = Map.unmodifiable(_wallets);
        }
      }
    } catch (e) {
      debugPrint('[WalletSyncService] Local storage read error: $e');
    }
    return _wallets;
  }

  /// Save target receiving wallets locally on device
  static Future<bool> saveWallets(Map<String, String> updatedWallets) async {
    _isSyncing = true;
    try {
      final normalized = <String, String>{
        'BEP20': (updatedWallets['BEP20'] ?? '').trim(),
        'ERC20': (updatedWallets['ERC20'] ?? '').trim(),
        'TRC20': (updatedWallets['TRC20'] ?? '').trim(),
        'SOL': (updatedWallets['SOL'] ?? '').trim(),
      };
      _wallets = normalized;
      _lastSyncedAt = DateTime.now();
      walletsNotifier.value = Map.unmodifiable(_wallets);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_syncKey, jsonEncode(normalized));
      _isSyncing = false;
      return true;
    } catch (e) {
      debugPrint('[WalletSyncService] Local save error: $e');
      _isSyncing = false;
      return false;
    }
  }

  /// Reload wallets from local storage
  static Future<bool> syncFromBackend() async {
    await init();
    return true;
  }

  /// Returns configured receiving address for a given network ID
  static String getWalletForNetwork(String? networkId) {
    if (networkId == null) return '';
    final id = networkId.toLowerCase();
    if (id == 'bsc' || id.contains('binance')) {
      return _wallets['BEP20'] ?? '';
    } else if (id == 'ethereum' || id.contains('eth')) {
      return _wallets['ERC20'] ?? '';
    } else if (id == 'tron' || id.contains('trc')) {
      return _wallets['TRC20'] ?? '';
    } else if (id == 'solana' || id.contains('sol')) {
      return _wallets['SOL'] ?? '';
    }
    return '';
  }
}
