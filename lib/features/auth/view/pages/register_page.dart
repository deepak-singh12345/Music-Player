import 'package:client/core/failure/failure.dart';
import 'package:client/core/models/user_model.dart';
import 'package:client/features/auth/view/pages/login_page.dart';
import 'package:client/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:client/features/auth/view/widgets/custom_input.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  late final ProviderSubscription<AsyncValue<UserModel?>> _subscription;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    _subscription = ref.listenManual(authViewModelProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Registration Successful')),
            );

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
            );
          }
        },
        error: (error, StackTrace) {
          final failure = error as AppFailure;

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(failure.message)));
        },
      );
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authViewModelProvider);
    // return isLoading
    //     ? CircularProgressIndicator()
    return Scaffold(
      backgroundColor: Color(0xff131313),
      appBar: AppBar(backgroundColor: Color(0xff131313)),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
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
                          'User Name',
                          style: TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        CustomInput(
                          hint: 'name',
                          icon: CupertinoIcons.at_badge_plus,
                          controller: nameController,
                        ),
                        const SizedBox(height: 20),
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
                            // Text(
                            //   'Forgot Password?',
                            //   style: TextStyle(color: Color(0xffc0c1ff)),
                            // ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        CustomInput(
                          hint: 'password',
                          icon: CupertinoIcons.lock,
                          isObscure: true,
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
                                          .register(
                                            username: nameController.text
                                                .trim(),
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
                                : const Text(
                                    'Register -->',
                                    style: TextStyle(
                                      color: Color(0xff1000a9),
                                      fontSize: 20,
                                    ),
                                  ),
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
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: TextStyle(color: Color(0xffc7c4d7)),
                  ),
                  Text('Sign In', style: TextStyle(color: Color(0xffc0c1ff))),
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
