import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NetworkController extends GetxController{

final Connectivity _connectivity = Connectivity();

@override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);

  }

  void _updateConnectionStatus(List<ConnectivityResult> result){
  if(result.contains(ConnectivityResult.none)){
    Get.rawSnackbar(
      messageText: const Text("No Internet Connection",style: TextStyle(
        color: CupertinoColors.white
      ),),
      isDismissible: false,
        duration: const Duration(days: 1), // Jab tak net na aaye, dikhate raho
        backgroundColor: Colors.red[400]!,
        icon: const Icon(Icons.wifi_off, color: Colors.white),
        snackPosition: SnackPosition.BOTTOM,
    );
  }
  else{
    if(Get.isSnackbarOpen){
      Get.closeCurrentSnackbar();
    }
  }
  }

}