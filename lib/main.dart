import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart'; // Импортируем пакет provider
import 'models/cake_model.dart';
import 'services/api_service.dart';
import 'screens/layer_selection.dart';

void main() {
  runApp(const CakeBuilderApp());
}

class CakeBuilderApp extends StatelessWidget {
  const CakeBuilderApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cake Builder',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.pink[50],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.pink[50],
          foregroundColor: Colors.pink,
          elevation: 0,
        ),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.pink,
          backgroundColor: Colors.pink[50],
        ),
        fontFamily: 'Roboto',
      ),
      home: ChangeNotifierProvider(
        create: (context) => CakeModel(), // Теперь с параметром context
        child: const CakeBuilderHome(),
      ),
    );
  }
}

class CakeBuilderHome extends StatelessWidget {
  const CakeBuilderHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cakeModel = Provider.of<CakeModel>(context);
    final apiService = ApiService(client: http.Client());

    return LayerSelectionScreen(
      cakeModel: cakeModel,
      apiService: apiService,
    );
  }
}