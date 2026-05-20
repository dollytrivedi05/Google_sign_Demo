import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignin extends StatefulWidget {
  const GoogleSignin({super.key});

  @override
  State<GoogleSignin> createState() => _GoogleSigninState();
}

class _GoogleSigninState extends State<GoogleSignin> {
  GoogleSignIn googleSignIn = GoogleSignIn.instance;
  void signIn() async {
    await googleSignIn.initialize(
      serverClientId:
          "684049380865-u5s50kf4aa8tpqn804g1bpgmtf2obadc.apps.googleusercontent.com",
    );
    var user = await googleSignIn.authenticate();
    if (user != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              DashBoard(name: user.displayName!, email: user.email!),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Google Sign-in")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            signIn();
          },
          child: Text("Sign in with Google"),
        ),
      ),
    );
  }
}

class DashBoard extends StatelessWidget {
  final String name;
  final String email;
  const DashBoard({super.key, required this.name, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text("Welcome, $name!"), Text(email)],
        ),
      ),
    );
  }
}
