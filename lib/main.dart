import 'package:dz36mvvm/core/source/api_service.dart';
import 'package:dz36mvvm/view/list_screen.dart';
import 'package:dz36mvvm/viewModel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) =>
              ProductViewModel(apiService: ApiService())..loadProducts(),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: ListScreen(),
      ),
    );
  }
}
