import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/core/network/api_error.dart';
import 'package:hungry_app/features/auth/data/auth_repo.dart';
import 'package:hungry_app/features/auth/views/login_in_view.dart';
import 'package:hungry_app/features/auth/widgets/coustom_auth_button.dart';
import 'package:hungry_app/features/auth/widgets/coustom_auth_form_feild.dart';
import 'package:hungry_app/root.dart';
import 'package:hungry_app/shared/coustom_snack_bar.dart';
import 'package:hungry_app/shared/coustom_text.dart';
import 'package:hungry_app/shared/hungray_logo.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController _EmailController = TextEditingController();
  final TextEditingController _PasswordController = TextEditingController();
  final TextEditingController _NameController = TextEditingController();
  final TextEditingController _ImageController = TextEditingController();
  bool isLoading = false;
  bool isPassword = true;
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  AuthRepo authRepo = AuthRepo();
  Future<void> signUp() async {
    if (_formkey.currentState!.validate()) {
      try {
        setState(() {
          isLoading = true;
        });
        final user = await authRepo.signUp(
          _NameController.text.trim(),
          _EmailController.text.trim(),
          _PasswordController.text.trim(),
          _ImageController.text.trim(),
        );
        if (user != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Root()),
          );
          setState(() {
            isLoading = false;
          });
        }
      } catch (e) {
        setState(() {
          isLoading = false;
        });
        String errorMessage = ' Error In Register';
        if (e is ApiError) {
          errorMessage = e.message;
        }
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(coustomSnackBar(errorMessage));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formkey,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Gap(100),
                HungrayLogo(color: AppColors.primary),
                Gap(60),
              ],
            ),
          ),
        ),

        bottomSheet: SingleChildScrollView(
          child: Container(
            height: 650,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade900,
                  blurRadius: 35,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Gap(50),
                  CoustomText(
                    text: 'Wellcome SignUp !',
                    size: 25,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  CoustomAuthFormFeild(
                    isPassword: false,
                    controller: _ImageController,
                    fillColors: Colors.white,
                    isfilled: true,
                    radius: 8,
                    borderColor: Colors.black,
                    errorBorderColor: Colors.red,
                    text: 'Image',
                    hintStyle: TextStyle(fontSize: 24),
                  ),
                  Gap(10),

                  CoustomAuthFormFeild(
                    isPassword: false,
                    controller: _NameController,
                    fillColors: Colors.white,
                    isfilled: true,
                    radius: 8,
                    borderColor: Colors.black,
                    errorBorderColor: Colors.red,
                    text: 'Name',
                    hintStyle: TextStyle(fontSize: 24),
                  ),
                  Gap(15),

                  CoustomAuthFormFeild(
                    isPassword: false,
                    controller: _EmailController,
                    fillColors: Colors.white,
                    isfilled: true,
                    radius: 8,
                    borderColor: Colors.black,
                    errorBorderColor: Colors.red,
                    text: 'Email Address ',
                    hintStyle: TextStyle(fontSize: 24),
                  ),
                  Gap(15),
                  CoustomAuthFormFeild(
                    isPassword: isPassword,
                    controller: _PasswordController,
                    fillColors: Colors.white,
                    isfilled: true,
                    radius: 8,
                    borderColor: Colors.black,
                    errorBorderColor: Colors.red,
                    text: 'Password ',
                    hintStyle: TextStyle(fontSize: 24),
                    suffixIcon: GestureDetector(
                      onTap: () {
                        setState(() {
                          isPassword = !isPassword;
                        });
                      },
                      child: Icon(CupertinoIcons.eye),
                    ),
                  ),

                  Gap(50),
                  isLoading
                      ? CupertinoActivityIndicator(color: Colors.white)
                      : CoustomAuthButton(
                          onTap: signUp,
                          colors: Colors.white,
                          text: 'SignUp',
                          textColor: Colors.black,
                        ),
                  Gap(15),
                  CoustomAuthButton(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginInView()),
                      );
                    },
                    colors: Colors.green,
                    text: ' LogIn',
                    textColor: Colors.white,
                  ),

                  // Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
