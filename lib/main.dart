import 'package:expense_manager/providers/expense_provider.dart';
import 'package:expense_manager/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();
  await initializeDateFormatting('fr_FR', null); // Initialise le français
  runApp(
    MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => ExpenseProvider(localStorage))
        ],
      child: MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple
      ),
      home: MyHomePage(title: "Expense Tracker",),
      debugShowCheckedModeBanner: false,
    );
  }
}

