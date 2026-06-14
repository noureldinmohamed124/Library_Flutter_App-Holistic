import 'package:flutter/material.dart';
import 'package:library_holistic_flutter_app/Providers/sign_provider.dart';
import 'package:library_holistic_flutter_app/Screens/sign_in_screen.dart';
import 'package:library_holistic_flutter_app/Widgets/custom_text_form_field.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatelessWidget {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final Color? themeColor = Colors.orange[700];

  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var signProv = Provider.of<SignProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up", style: TextStyle(fontWeight: FontWeight.bold)),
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
                    label: "User Name",
                    myIcon: Icon(Icons.person),
                    myCustomController: nameController,
                    myValidator: (value) {
                      if (value == null || value == "") {
                        return "Username can't be empty";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  CustomTextFormField(
                    label: "Phone",
                    myIcon: Icon(Icons.phone),
                    myCustomController: phoneController,
                    myValidator: (value) {
                      if (value == null || value == "") {
                        return "Phone can't be empty";
                      }
                      return null;
                    },
                  ),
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
                  await signProv.SignUp(
                    name: nameController.text,
                    phone: phoneController.text,
                    email: emailController.text,
                    password: passController.text,
                  );

                  if (signProv.signUpModel!.statusCode == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(signProv.signUpModel!.message),
                        duration: Duration(seconds: 1),
                        backgroundColor: Colors.green,
                      ),
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (nav) => SignInScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(signProv.signUpModel!.message),
                        duration: Duration(seconds: 1),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              child: Text("Sign Up", style: TextStyle(color: themeColor)),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Already have an Account ?",
                  style: TextStyle(color: Colors.grey),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (nav) => SignInScreen()),
                    );
                  },
                  child: Text("Login", style: TextStyle(color: themeColor)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
