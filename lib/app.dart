import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'routes.dart';
import 'utils/theme.dart';
import 'providers/socket_provider.dart';

class NortriApp extends StatelessWidget {
  const NortriApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Norix',
      debugShowCheckedModeBanner: false,
      theme: NorixTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
      builder: (context, child) {
        // Set socket provider context for navigation
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final socketProvider = Provider.of<SocketProvider>(context, listen: false);
          socketProvider.setContext(context);
        });

        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(1.0), // Prevent font scaling
          ),
          child: child!,
        );
      },
    );
  }
}
