import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'bloc/catalog_bloc.dart';
import 'services/api_service.dart';
import 'models/cake_model.dart';
import 'screens/catalog_screen.dart';
import 'screens/layer_selection.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ApiService apiService = ApiService(client: http.Client());

  MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CakeModel()),
        BlocProvider(
          create: (_) => CatalogBloc(apiService: apiService)..add(LoadProducts()),
        ),
      ],
      child: MaterialApp(
        title: 'Кондитерская',
        theme: ThemeData(
          primarySwatch: Colors.pink,
          fontFamily: 'Roboto',
        ),
        debugShowCheckedModeBanner: false,
        home: HomeSwitcher(apiService: apiService),
      ),
    );
  }
}

/// Экран выбора между каталогом и конструктором
class HomeSwitcher extends StatelessWidget {
  final ApiService apiService;
  const HomeSwitcher({Key? key, required this.apiService}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cakeModel = Provider.of<CakeModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text('Кондитерская')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text('Перейти в Каталог'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CatalogScreen()),
                );
              },
            ),
            SizedBox(height: 16),
            ElevatedButton(
              child: Text('Конструктор Торта'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LayerSelectionScreen(
                      cakeModel: cakeModel,
                      apiService: apiService,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}