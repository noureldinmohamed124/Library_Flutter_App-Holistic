import 'package:flutter/material.dart';
import 'package:library_holistic_flutter_app/Providers/sign_provider.dart';
import 'package:library_holistic_flutter_app/Screens/home_screen.dart';
import 'package:library_holistic_flutter_app/Screens/sign_up_screen.dart';
import 'package:library_holistic_flutter_app/Widgets/custom_text_form_field.dart';
import 'package:provider/provider.dart';

class SignInScreen extends StatelessWidget {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final Color? themeColor = Colors.orange[700];

  SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var signProv = Provider.of<SignProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Login", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        foregroundColor: themeColor,
      ),
      body: Container(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.account_circle, size: 150, color: themeColor),
            Form(
              key: _formkey,
              child: Column(
                children: [
                  SizedBox(height: 15),
                  CustomTextFormField(
                    label: "Email",
                    myIcon: Icon(Icons.email),
                    myCustomController: emailController,
                    myValidator: (value) {
                      if (value == null || value == "") {
                        return "Email can't be empty";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  CustomTextFormField(
                    label: "Password",
                    myIcon: Icon(Icons.password),
                    myCustomController: passController,
                    myValidator: (value) {
                      if (value == null || value == "") {
                        return "Password can't be empty";
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (_formkey.currentState!.validate()) {
                  await signProv.SignIn(
                    email: emailController.text,
                    password: passController.text,
                  );

                  if (signProv.signInModel!.statusCode == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(signProv.signInModel!.message),
                        duration: Duration(seconds: 1),
                        backgroundColor: Colors.green,
                      ),
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (nav) => HomeScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(signProv.signInModel!.message),
                        duration: Duration(seconds: 1),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              child: Text("Login", style: TextStyle(color: themeColor)),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Don't have an Account ?",
                  style: TextStyle(color: Colors.grey),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (nav) => SignUpScreen()),
                    );
                  },
                  child: Text("Register", style: TextStyle(color: themeColor)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
