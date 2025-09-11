import 'package:flutter/material.dart';
import 'package:inspire_me/utils/app_colors.dart';
import 'package:inspire_me/utils/app_strings.dart';
import 'package:inspire_me/widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isObscureText = true;

  void togglePassword() {
    setState(() {
      isObscureText = !isObscureText;
    });
  }

  void loginSubmit() {}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.appGradientColor2, AppColors.appQouteBoxColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(10),
            height: MediaQuery.of(context).size.height,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 40),
              
                    Center(child:Icon(Icons.format_quote, size: 80, color: Colors.white)),
                    SizedBox(height: 10),
                    Center(child:Text(
                      AppStrings.appTitle,
                      style: TextStyle(
                        color: AppColors.appWhiteColor,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ),
                 
                SizedBox(height: 40),
                Text(
                  "Login",
                  style: TextStyle(
                    color: AppColors.appWhiteColor,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Form(
                  child: Column(
                    children: [
                      TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: "user@getnada.com",
                          hintStyle: TextStyle(color: AppColors.appWhiteColor),
                          focusColor: AppColors.appWhiteColor,
                          prefixIcon: Icon(
                            Icons.email,
                            color: AppColors.appWhiteColor,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              12,
                            ), // rounded corners
                            borderSide: const BorderSide(
                              color: AppColors.appWhiteColor,
                              width: 1,
                            ),
                          ),
                          fillColor: AppColors.appTextFieldColor,
                          filled: true,
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.blue,
                              width: 2,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: AppColors.appWhiteColor,
                              width: 1,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 10,
                          ),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 30),
                      TextFormField(
                        obscureText: isObscureText,
                        controller: passwordController,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.lock,
                            color: AppColors.appWhiteColor,
                          ),
                          hintText: "Enter Password",
                          hintStyle: TextStyle(color: AppColors.appWhiteColor),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              12,
                            ), // rounded corners
                            borderSide: const BorderSide(
                              color: AppColors.appWhiteColor,
                              width: 1,
                            ),
                          ),
                          fillColor: AppColors.appTextFieldColor,
                          filled: true,
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.blue,
                              width: 2,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: AppColors.appWhiteColor,
                              width: 1,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 10,
                          ),

                          suffixIcon: IconButton(
                            onPressed: togglePassword,
                            icon: Icon(
                              isObscureText
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppColors.appWhiteColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      CustomButton(label: 'Log In', onTap: loginSubmit,radius: 12,),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
