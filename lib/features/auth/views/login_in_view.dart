import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/core/network/api_error.dart';
import 'package:hungry_app/features/auth/data/auth_repo.dart';
import 'package:hungry_app/features/auth/views/sign_up.dart';
import 'package:hungry_app/features/auth/widgets/coustom_auth_button.dart';
import 'package:hungry_app/features/auth/widgets/log_in_as_a_guest.dart';
import 'package:hungry_app/root.dart';
import 'package:hungry_app/shared/coustom_snack_bar.dart';
import 'package:hungry_app/shared/coustom_text.dart';
import 'package:hungry_app/features/auth/widgets/coustom_auth_form_feild.dart';
import 'package:hungry_app/shared/hungray_logo.dart';
import 'package:hungry_app/shared/splash_image.dart';

class LoginInView extends StatefulWidget {
  const LoginInView({super.key});

  @override
  State<LoginInView> createState() => _LoginInViewState();
}

class _LoginInViewState extends State<LoginInView> {
  bool isLoading = false;
  bool isPassword = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AuthRepo authRepo = AuthRepo();
  Future<void> login() async {
   
    if (_formKey.currentState!.validate()) {
      try {
        setState(() => isLoading = true);
        final user = await authRepo.login(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );
      
        if (user != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Root()),
          );
          setState(() => isLoading = false);
        }
      } catch (e) {
        String errorMessage = ' unhandeld Error';
        if (e is ApiError) {
          setState(() => isLoading = false);
          errorMessage = e.message;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(coustomSnackBar(errorMessage));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Form(
        key: _formKey,
        child: PopScope(
          canPop: false,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const Gap(80),
                  HungrayLogo(color: AppColors.primary),
                  const Gap(20),
                  CoustomText(
                    text: 'Welcome Back, Discver Fast Food!',
                    color: AppColors.primary,
                    size: 20,
                    fontWeight: FontWeight.w700,
                  ),
                  Gap(190),
                  Container(
                    width: double.infinity,
                    height: 600,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade900,
                          blurRadius: 35,
                          offset: const Offset(0, 0),
                        ),
                      ],
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const Gap(50),
                          CoustomAuthFormFeild(
                            isPassword: false,
                            controller: _emailController,
                            fillColors: Colors.white,
                            isfilled: true,
                            radius: 8,
                            borderColor: Colors.black,
                            errorBorderColor: Colors.red,
                            text: 'Email Address ',
                            hintStyle: const TextStyle(fontSize: 24),
                          ),
                          const Gap(20),
                          CoustomAuthFormFeild(
                            isPassword: isPassword,
                            controller: _passwordController,
                            fillColors: Colors.white,
                            isfilled: true,
                            radius: 8,
                            borderColor: Colors.black,
                            errorBorderColor: Colors.red,
                            text: 'Password ',
                            hintStyle: const TextStyle(fontSize: 24),
                            suffixIcon: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isPassword = !isPassword;
                                });
                              },
                              child: const Icon(CupertinoIcons.eye),
                            ),
                          ),
                          const Gap(20),
                          isLoading
                              ? CupertinoActivityIndicator(color: Colors.white)
                              : CoustomAuthButton(
                                  onTap: () async {
                                    await login();
                                  },
                                  colors: Colors.white,
                                  text: 'Login',
                                  textColor: Colors.black,
                                ),
                          const Gap(15),
                          CoustomAuthButton(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SignUp(),
                                ),
                              );
                            },
                            colors: Colors.green,
                            text: 'SignUp',
                            textColor: Colors.black,
                          ),
                          Gap(20),
                          LogInAsAGuest(),

                          SplashImage(hight: 180),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
