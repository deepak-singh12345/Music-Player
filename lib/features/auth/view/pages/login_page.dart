import 'package:client/core/failure/failure.dart';
import 'package:client/core/models/user_model.dart';
import 'package:client/features/auth/view/pages/register_page.dart';
import 'package:client/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:client/features/home/view/pages/home_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:client/features/auth/view/widgets/custom_input.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  late final ProviderSubscription _subscription;

  @override
  void initState() {
    super.initState();

    _subscription = ref.listenManual(authViewModelProvider, (previous, next) {
      if (next is AsyncData<UserModel?>) {
        final user = next.value;

        if (user != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        }
      } else if (next is AsyncError) {
        final error = next.error;

        final message = error is AppFailure
            ? error.message
            : 'Something went wrong';

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    });
  }

  @override
  void dispose() {
    _subscription.close();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authViewModelProvider);

    return Scaffold(
      backgroundColor: Color(0xff131313),
      appBar: AppBar(backgroundColor: Color(0xff131313)),
      // body: isLoading
      //     ? CircularProgressIndicator()
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          //top image and greeting
          children: [
            Column(
              children: [
                Image.asset('assets/images/margin.png', width: 100),
                const SizedBox(height: 10),
                Text(
                  'Melody',
                  style: TextStyle(
                    color: Color(0xffc0c1ff),
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Welcome back',
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xffe5e2e1),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            //card with all the inputs and buttons
            Card(
              color: Color(0xff1f1f1f),
              elevation: 0,
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Color(0xff464554), width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Email Address',
                          style: TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        CustomInput(
                          hint: 'name@example.com',
                          icon: CupertinoIcons.mail,
                          controller: emailController,
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Password',
                              style: TextStyle(color: Colors.white),
                            ),
                            Text(
                              'Forgot Password?',
                              style: TextStyle(color: Color(0xffc0c1ff)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        CustomInput(
                          hint: 'password',
                          icon: CupertinoIcons.lock,
                          controller: passwordController,
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xffc0c1ff),
                              padding: EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(12),
                              ),
                            ),
                            onPressed: authState.isLoading
                                ? null
                                : () {
                                    if (_formKey.currentState!.validate()) {
                                      ref
                                          .read(authViewModelProvider.notifier)
                                          .login(
                                            email: emailController.text.trim(),
                                            password: passwordController.text
                                                .trim(),
                                          );
                                    }
                                  },
                            child: authState.isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(),
                                  )
                                : const Text('Login'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegisterPage()),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have an account? ',
                    style: TextStyle(color: Color(0xffc7c4d7)),
                  ),
                  Text('Sign Up', style: TextStyle(color: Color(0xffc0c1ff))),
                ],
              ),
            ),
          ],

          // dont have an account
        ),
      ),
    );
  }
}
