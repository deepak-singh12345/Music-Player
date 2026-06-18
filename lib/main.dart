// import 'package:client/core/providers/current_user_notifier.dart';
// import 'package:client/features/auth/view/pages/login_page.dart';
import 'package:client/features/auth/view/pages/register_page.dart';
// import 'package:client/features/auth/viewmodel/authViewmodel.dart';
// import 'package:client/features/home/view/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final container = ProviderContainer();

  runApp(UncontrolledProviderScope(container: container, child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final currentUser = ref.watch(currentUserProvider);
    return MaterialApp(
      // home: currentUser == null ? const RegisterPage() : const HomePage(),
      home: RegisterPage(),
    );
  }
}
