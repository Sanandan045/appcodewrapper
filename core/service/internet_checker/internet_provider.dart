import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class InternetProvider extends ChangeNotifier {
  bool _isConnected = true;

  bool get isConnected => _isConnected;

  StreamSubscription? _connectivitySubscription;

  InternetProvider() {
    _startMonitoring();
  }

  void _startMonitoring() {
    _checkConnection();

    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      _,
    ) async {
      await _checkConnection();
    });
  }

  Future<void> _checkConnection() async {
    final hasInternet = await InternetConnection().hasInternetAccess;

    if (_isConnected != hasInternet) {
      _isConnected = hasInternet;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await _checkConnection();
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }
}
