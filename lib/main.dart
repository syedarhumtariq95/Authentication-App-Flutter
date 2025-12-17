import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:authentication/src/configs/bloc/auth/auth_bloc.dart';
import 'package:authentication/src/repository/auth_repository.dart';
import 'package:authentication/src/services/auth_provider.dart';
import 'package:authentication/src/UI/presentation/screen/login/login_screen.dart';
import 'package:authentication/src/UI/presentation/screen/signup//signup_screen.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final authRepository = AuthRepository(authProvider: AuthProvider());
  runApp(MyApp(authRepository: authRepository));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  const MyApp({super.key, required this.authRepository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(authRepository),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: "/login",
        routes: {
          "/login": (_) => const LoginScreen(),
          "/signup": (_) => const SignupScreen(),
        },
      ),
    );
  }
}
