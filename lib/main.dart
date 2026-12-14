import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_with_bloc_base/firebase_options.dart';
import 'package:login_with_bloc_base/presentation/authentication_flow_screen.dart';
import 'package:login_with_bloc_base/services/authentication_repo.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    BlocProvider(
      create: (context) => AuthenticationBloc(),
      child: MaterialApp(home: AuthenticationFlowScreen()),
    ),
  );
}
