import 'package:connectivity_plus/connectivity_plus.dart';

class InternetAdapters {
  Future<bool> buscarStatusConexaoInternet() async {
    var connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.mobile)) {
      return true;
    }
    if (connectivityResult.contains(ConnectivityResult.wifi)) {
      return true;
    }
    return false;
  }
}
