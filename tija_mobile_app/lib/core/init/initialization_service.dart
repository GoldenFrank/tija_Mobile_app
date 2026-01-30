import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

final initializationProvider = FutureProvider<InitResult>((ref) async {
  // 1) Check connectivity
  final conn = await Connectivity().checkConnectivity();

  // 2) Simulate remote config / other async preload work
  await Future.delayed(const Duration(milliseconds: 800));

  // 3) Check auth state (placeholder for Firebase Auth integration)
  // TODO: Replace with real auth check when Firebase is added.
  final bool isLoggedIn = false;

  // Return aggregated initialization result
  return InitResult(isLoggedIn: isLoggedIn, connectivity: conn);
});

class InitResult {
  final bool isLoggedIn;
  final ConnectivityResult connectivity;
  InitResult({required this.isLoggedIn, required this.connectivity});
}
