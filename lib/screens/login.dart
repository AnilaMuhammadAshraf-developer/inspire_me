import 'package:flutter/material.dart';
import 'package:inspire_me/providers/qoute_provider.dart';
import 'package:inspire_me/providers/user_provider.dart';
import 'package:inspire_me/screens/master.dart';
import 'package:inspire_me/utils/app_colors.dart';
import 'package:inspire_me/utils/app_dialogs.dart';
import 'package:inspire_me/utils/app_strings.dart';
import 'package:inspire_me/utils/app_validations.dart';
import 'package:inspire_me/widgets/custom_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isObscureText = true;
  bool isLoading = false;
   final FirebaseAuth _auth = FirebaseAuth.instance;

  void togglePassword() {
    setState(() {
      isObscureText = !isObscureText;
    });
  }

  void onDialogTap(BuildContext context) {
    Navigator.of(context).pop();
  }

  void loginSubmit(userProvider) async {
     setState(() {
      isLoading = true;
    });
    if (formKey.currentState!.validate()) {
        
      try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      if (userCredential.user != null) {
        print("Login Successful: ${userCredential.user!.email}");
        print("User UID: ${userCredential.user!.uid}");
        userProvider.setUserEmail(userCredential.user!.email);
      }
      AppDialogs.showCustomDialog(
        context,
        "Success",
        "Login Successful",
        onDialogTap,
      );
       Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MasterScreen()),
      );
     
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided.';
      } else {
        message = e.message ?? 'Something went wrong';
      }
     AppDialogs.showErrorDialog(context, "Invalid Credentials");

    
    } finally {
      setState(() {
        isLoading = false;
      });
    }
      
    }else{
       setState(() {
      isLoading = false;
    });
    }
  }

  @override
  Widget build(BuildContext context) {
     final userProvider = Provider.of<UserProvider>(context, listen: false);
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

                Center(
                  child: Icon(
                    Icons.format_quote,
                    size: 80,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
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
                  key: formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        style: TextStyle(color: AppColors.appWhiteColor),
                        validator:
                            (value) =>
                                AppValidations.isEmptyField(value, "Email"),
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
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color:
                                  Colors
                                      .redAccent, // dark theme ke liye thoda brighter red
                              width: 2,
                            ),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.redAccent,
                              width: 2,
                            ),
                          ),
                          errorStyle: const TextStyle(
                            color: Colors.redAccent, // error text color
                            fontWeight: FontWeight.bold,
                           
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
                          style: TextStyle(color: AppColors.appWhiteColor),
                        validator:
                            (value) =>
                                AppValidations.isEmptyField(value, "Password"),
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
                           focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.redAccent,
                              width: 2,
                            ),
                          ),
                          errorStyle: const TextStyle(
                            color: Colors.redAccent, // error text color
                            fontWeight: FontWeight.bold,
                           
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
                      SizedBox(height: 10,),
                   isLoading  ? const CircularProgressIndicator(color: AppColors.appWhiteColor,) : SizedBox.shrink(),
                      SizedBox(height: 30),
                      CustomButton(
                        label: 'Log In',
                        onTap:()=>loginSubmit(userProvider),
                        radius: 12,
                      ),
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
