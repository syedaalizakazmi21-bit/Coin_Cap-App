import 'dart:convert';
import 'package:coincap_app/models/app_config.dart';
import 'package:coincap_app/pages/home_page.dart';
import 'package:coincap_app/services/http_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadConfig();
  registerHTTPService();

  runApp(const MyApp());
}

Future<void> loadConfig() async {
  String _configContent = await rootBundle.loadString(
    "assets/config/main.json",
  );
  Map _configData = jsonDecode(_configContent);

  GetIt.instance.registerSingleton<AppConfig>(
    AppConfig(COIN_API_BASE_URL: _configData["COIN_API_BASE_URL"]),
  );
}

void registerHTTPService() {
  GetIt.instance.registerSingleton<HTTPServices>(HTTPServices());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CoinCap App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color.fromARGB(255, 12, 111, 114),
      ),
      home: const HomePage(title: 'CoinCap App'),
    );
  }
}
