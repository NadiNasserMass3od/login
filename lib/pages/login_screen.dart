import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart';
import 'package:login_app/colors/color.dart';
import 'package:login_app/pages/hello_screen.dart';
import 'package:login_app/pages/forget_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _keySignIn = GlobalKey<FormState>();
  TextEditingController emailControllerSignIn = TextEditingController();
  TextEditingController passwordControllerSignIn = TextEditingController();

  bool showPasswordSignIn = false;
  String emailSignIn = '', passwordSignIn = '';

  bool showCreateNewAccount = false;

  final _keySignUp = GlobalKey<FormState>();
  TextEditingController emailControllerSignUp = TextEditingController();
  TextEditingController passwordControllerSignUp = TextEditingController();

  bool showPasswordSignUp = false;
  String emailSignUp = '', passwordSignUp = '';

  void loadEmailPassword() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    emailSignIn = prefs.getString('email') ?? '';
    passwordSignIn = prefs.getString('password') ?? '';
  }

  void updateEmailPassword(String email, String password) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', email);
    await prefs.setString('password', password);
  }

  @override
  Widget build(BuildContext context) {
    loadEmailPassword();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedSwitcher(
                      duration: Duration(milliseconds: 500),
                      transitionBuilder: (child, animation) =>
                          FadeTransition(opacity: animation, child: child),
                      child: Text(
                        showCreateNewAccount ? "SignUp" : "LogIn",
                        key: ValueKey(showCreateNewAccount),
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.08,
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    AnimatedSwitcher(
                      duration: Duration(milliseconds: 500),
                      transitionBuilder: (child, animation) =>
                          FadeTransition(opacity: animation, child: child),
                      child: Text(
                        showCreateNewAccount
                            ? "sign up to learn with Nadi"
                            : "sign in to learn with Nadi",
                        key: ValueKey(showCreateNewAccount),
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.05,
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          Expanded(
            flex: 8,
            child: Row(
              children: [
                AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  width: showCreateNewAccount
                      ? MediaQuery.of(context).size.width * 0.85
                      : MediaQuery.of(context).size.width * 0.10,
                  child: showCreateNewAccount
                      ? Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: black,
                            borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(15),
                              topRight: Radius.circular(15),
                            ),
                          ),
                          child: Form(
                            key: _keySignUp,
                            child: Column(
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Email can't be empty";
                                      } else if (!value
                                          .endsWith("@gmail.com")) {
                                        return "Email must end with '@gmail.com'";
                                      } else {
                                        return null;
                                      }
                                    },
                                    controller: emailControllerSignUp,
                                    style: TextStyle(
                                      color: white,
                                    ),
                                    cursorColor: lightgreen,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: white,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: white,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: white,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      suffixIcon: Icon(
                                        Icons.person_outline_sharp,
                                        color: white,
                                      ),
                                      labelText: "Email",
                                      labelStyle: TextStyle(
                                        color: white,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 5,
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Password can't be empty";
                                      } else if (value.length < 8) {
                                        return "Password must be at least 8 chat";
                                      } else {
                                        return null;
                                      }
                                    },
                                    controller: passwordControllerSignUp,
                                    style: TextStyle(
                                      color: white,
                                    ),
                                    cursorColor: lightgreen,
                                    obscureText: showPasswordSignUp,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: white,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: white,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: white,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            showPasswordSignUp =
                                                !showPasswordSignUp;
                                          });
                                        },
                                        icon: Icon(
                                          showPasswordSignUp
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                          color: white,
                                        ),
                                      ),
                                      labelText: "Password",
                                      labelStyle: TextStyle(
                                        color: white,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      _keySignUp.currentState!.validate();
                                      if (emailControllerSignUp.text
                                              .endsWith("@gmail.com") &&
                                          passwordControllerSignUp
                                                  .text.length >=
                                              8) {
                                        updateEmailPassword(
                                            emailControllerSignUp.text,
                                            passwordControllerSignUp.text);
                                        setState(() {
                                          showCreateNewAccount = false;
                                        });
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      backgroundColor: white,
                                      foregroundColor: black,
                                      padding:
                                          EdgeInsets.fromLTRB(0, 12, 0, 12),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Sign Up",
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            setState(() {
                              showCreateNewAccount = true;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: black,
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                            ),
                            height: 1000,
                            child: RotatedBox(
                              quarterTurns: 3,
                              child: Center(
                                child: Text(
                                  "Create new account",
                                  style: TextStyle(
                                    color: white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.05,
                ),
                AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  width: showCreateNewAccount
                      ? MediaQuery.of(context).size.width * 0.10
                      : MediaQuery.of(context).size.width * 0.85,
                  child: showCreateNewAccount
                      ? GestureDetector(
                          onTap: () {
                            setState(() {
                              showCreateNewAccount = false;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: lightgreen,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(15),
                                topLeft: Radius.circular(15),
                              ),
                            ),
                            height: 1000,
                            child: RotatedBox(
                              quarterTurns: 3,
                              child: Center(
                                child: Text(
                                  "Sign In",
                                  style: TextStyle(
                                    color: black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      : Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: lightgreen,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(15),
                              topLeft: Radius.circular(15),
                            ),
                          ),
                          child: Form(
                            key: _keySignIn,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Email can't be empty";
                                      } else if (!value
                                          .endsWith("@gmail.com")) {
                                        return "Email must end with '@gmail.com'";
                                      } else {
                                        return null;
                                      }
                                    },
                                    controller: emailControllerSignIn,
                                    style: TextStyle(
                                      color: black,
                                    ),
                                    cursorColor: black,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: black,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: black,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: black,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      suffixIcon: Icon(
                                        Icons.person_outline_sharp,
                                        color: black,
                                      ),
                                      labelText: "Email",
                                      labelStyle: TextStyle(
                                        color: black,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 4,
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Password can't be empty";
                                      } else if (value.length < 8) {
                                        return "Password must be at least 8 chat";
                                      } else {
                                        return null;
                                      }
                                    },
                                    controller: passwordControllerSignIn,
                                    style: TextStyle(
                                      color: black,
                                    ),
                                    obscureText: showPasswordSignIn,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: black,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: black,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1.5,
                                          color: black,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            showPasswordSignIn =
                                                !showPasswordSignIn;
                                          });
                                        },
                                        icon: Icon(
                                          showPasswordSignIn
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                          color: black,
                                        ),
                                      ),
                                      labelText: "Password",
                                      labelStyle: TextStyle(
                                        color: black,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      _keySignIn.currentState!.validate();
                                      if (emailControllerSignIn.text ==
                                              emailSignIn &&
                                          passwordControllerSignIn.text ==
                                              passwordSignIn &&
                                          emailControllerSignIn.text
                                              .endsWith("@gmail.com") &&
                                          passwordControllerSignIn
                                                  .text.length >=
                                              8) {
                                        Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                HelloScreen(name: emailSignIn),
                                          ),
                                          (route) => false,
                                        );
                                      } else if (emailControllerSignIn
                                              .text.isNotEmpty &&
                                          passwordControllerSignIn
                                              .text.isNotEmpty &&
                                          emailControllerSignIn.text
                                              .endsWith("@gmail.com") &&
                                          passwordControllerSignIn
                                                  .text.length >=
                                              8) {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AlertDialog(
                                              title: Text("Error"),
                                              content: Text(
                                                  "press forget password to know the correct"),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: Text("OK"),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      backgroundColor: black,
                                      foregroundColor: white,
                                      padding:
                                          EdgeInsets.fromLTRB(0, 12, 0, 12),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Login",
                                      ),
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: Text("Password"),
                                          content: Text(
                                            "your Email: $emailSignIn\nyour Password: $passwordSignIn",
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pushAndRemoveUntil(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        ForgetScreen(),
                                                  ),
                                                  (route) => false,
                                                );
                                              },
                                              child: Text("Change"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              child: Text("OK"),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.all(0),
                                  ),
                                  child: Text(
                                    "Fogget Password?",
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      "Or login with",
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.05,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: MediaQuery.of(context).size.width * 0.05,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: black,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(9999),
                          ),
                          padding: EdgeInsets.all(10),
                          child: Icon(
                            LineIcons.facebookF,
                            size: MediaQuery.of(context).size.width * 0.05,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: black,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(9999),
                          ),
                          padding: EdgeInsets.all(10),
                          child: Icon(
                            LineIcons.googlePlusG,
                            size: MediaQuery.of(context).size.width * 0.05,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: black,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(9999),
                          ),
                          padding: EdgeInsets.all(10),
                          child: Icon(
                            LineIcons.twitter,
                            size: MediaQuery.of(context).size.width * 0.05,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(),
          ),
        ],
      ),
    );
  }
}
