import 'package:flutter/material.dart';
import 'widgets/expenses.dart';
// import 'package:flutter/services.dart';

var _theme = Color.fromARGB(255, 255, 0, 0);

var kcolorScheme = ColorScheme.fromSeed(
  seedColor: _theme,
);

var kdarkcolorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: _theme,);

void main() {
  // WidgetsFlutterBinding.ensureInitialized();
  // SystemChrome.setPreferredOrientations(
  //   [DeviceOrientation.portraitUp, 
  //   ],).then((fn){ 
      runApp(MaterialApp(
    darkTheme: ThemeData.dark().copyWith(
      colorScheme: kdarkcolorScheme,
      
    ),
    theme: ThemeData(
      colorScheme: kcolorScheme,
      appBarTheme: AppBarTheme(
        backgroundColor: kcolorScheme.onPrimaryContainer,
        foregroundColor: kcolorScheme.primaryContainer,
      ),
      iconTheme: IconThemeData(
        color: kcolorScheme.onPrimaryContainer,
      ),
      cardTheme: CardThemeData(
        color: kcolorScheme.primaryContainer,
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kcolorScheme.primaryContainer,
          foregroundColor: kcolorScheme.onPrimaryContainer,
        ),
      ),
      textTheme: ThemeData().textTheme.copyWith(
            titleLarge: TextStyle(
              fontWeight: FontWeight.bold,
              color: kcolorScheme.onPrimaryContainer,
              fontSize: 16,
            ),
          ),
    ), 
    themeMode: ThemeMode.system,
    home: Expenses(),
  ));
    //  });

  
}