import 'package:event/app_theme.dart';
import 'package:event/auth/login_screen.dart';
import 'package:event/auth/register_screen.dart';
import 'package:event/create_event_screen.dart';
import 'package:event/home_screen.dart';
import 'package:event/providers/events_provider.dart';
import 'package:event/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(
          create: (_) => EventsProvider()..getEvents(), //كاسكيد اوبيراتور ..
        ),
      ],
      child: EventApp(),
    ),
  );
}

class EventApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: LoginScreen.routeName,
      routes: {
        HomeScreen.routeName: (_) => HomeScreen(),
        LoginScreen.routeName: (_) => LoginScreen(),
        RegisterScreen.routeName: (_) => RegisterScreen(),
        CreateEventScreen.routeName: (_) => CreateEventScreen(),
      },
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
    );
  }
}
