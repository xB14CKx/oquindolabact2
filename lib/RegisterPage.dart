import 'package:flutter/material.dart';
import 'package:oquindolabact2/LoginForm.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController changepasswordController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController civilstatusController = TextEditingController();
  TextEditingController birthdateController = TextEditingController();
  late String errormessage;
  late bool isError;

  void initState() {
    super.initState();
    errormessage = "This is an error";
    isError = false;
  }

  @override
  void dispose() {
    super.dispose();
  }

  void checkRegister(
    name,
    username,
    password,
    changepassword,
    gender,
    civilstatus,
    birthdate,
  ) {
    setState(() {
      if (name == "") {
        errormessage = "Please enter your name";
        isError = true;
      } else if (username == "") {
        errormessage = "Please enter your username";
        isError = true;
      } else if (password == "") {
        errormessage = "Please enter your password";
        isError = true;
      } else if (changepassword == "") {
        errormessage = "Please enter your new password";
        isError = true;
      } else if (gender == "") {
        errormessage = "Please enter your gender";
        isError = true;
      } else if (birthdate == "") {
        errormessage = "Please enter your birthdate";
        isError = true;
      } else if (civilstatus == "") {
        errormessage = "Please enter your civil status";
        isError = true;
      } else {
        errormessage = "";
        isError = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: ListView(
          shrinkWrap: true,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Register', style: txtstyle),

                  const SizedBox(height: 15),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Name',
                      prefixIcon: Icon(Icons.account_box),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: usernameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter User Name',
                      prefixIcon: Icon(Icons.people),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    obscureText: true,
                    controller: passwordController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Password',
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: genderController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Gender',
                      prefixIcon: Icon(Icons.male),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: civilstatusController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Civil Status',
                      prefixIcon: Icon(Icons.social_distance),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: birthdateController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Birth',
                      prefixIcon: Icon(Icons.date_range),
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(height: 15),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: () {
                      checkRegister(
                        usernameController.text,
                        passwordController.text,
                        nameController.text,
                        genderController.text,
                        birthdateController.text,
                        civilstatusController.text,
                        changepasswordController.text,
                      );
                    },
                    child: Text('REGISTER', style: txtstyle2),
                  ),
                  const SizedBox(height: 15),
                  (isError)
                      ? Text(errormessage, style: errormessagestyle)
                      : Container(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
