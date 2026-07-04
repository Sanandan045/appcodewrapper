import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:teamsync/utils/no_internet_screen.dart';

import 'internet_provider.dart';

class InternetWrapper extends StatelessWidget {
  final Widget child;

  const InternetWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Consumer<InternetProvider>(
      builder: (_, provider, __) {
        if (!provider.isConnected) {
          return const NoInternetScreen();
        }

        return child;
      },
    );
  }
}
