import 'package:flutter/material.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    // Web Firebase initialization
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyCkNLRV1_Sa1H8Cz0jDnEan8sziLt56Z3I",
        authDomain: "my-ecommerce-app-17a7c.firebaseapp.com",
        projectId: "my-ecommerce-app-17a7c",
        storageBucket: "my-ecommerce-app-17a7c.appspot.com",
        messagingSenderId: "923854126643",
        appId: "1:923854126643:web:5a9156e6e0910a6ef62d46",
      ),
    );
  } else {
    // Mobile Firebase initialization
    await Firebase.initializeApp();
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const AuthWrapper(), // <-- use AuthWrapper here
      debugShowCheckedModeBanner: false,
    );
  }
}
