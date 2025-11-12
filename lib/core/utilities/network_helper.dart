import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkHelper {
  final Connectivity _connectivity = Connectivity();

  // Checks if device has internet connection
  Future<bool> hasConnection() async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      return !connectivityResult.contains(ConnectivityResult.none);
    } catch (e) {
      return false;
    }
  }

  // Stream of connectivity changes
  Stream<List<ConnectivityResult>> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged;
  }

  // Get connectivity status message
  static String getConnectivityMessage(List<ConnectivityResult> results) {
    if (results.isEmpty || results.contains(ConnectivityResult.none)) {
      return 'No Internet Connection';
    }
    
    if (results.contains(ConnectivityResult.wifi)) {
      return 'Connected to WiFi';
    }
    
    if (results.contains(ConnectivityResult.mobile)) {
      return 'Connected to Mobile Data';
    }
    
    return 'Unknown Connection';
  }
}