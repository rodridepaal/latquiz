import 'package:flutter/material.dart';
import 'package:olah_data/screen/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();
  bool isLoginSuccess = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 27, 40, 56),
        appBar: AppBar(
          title: const Text(
            "Login",
            style: TextStyle(color: Color.fromARGB(255, 199, 213, 224)),
          ),
          backgroundColor: const Color.fromARGB(255, 42, 71, 94),
          elevation: 0,
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Image.network(
                      'https://upload.wikimedia.org/wikipedia/commons/8/87/New_Steam_Logo_with_name.jpg',
                      color: const Color.fromARGB(255, 199, 213, 224),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                _usernameField(),
                const SizedBox(height: 16),
                _passwordField(),
                const SizedBox(height: 24),
                _loginButton(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _usernameField() {
    return TextFormField(
      controller: usernameC,
      style: const TextStyle(
        color: Color(0xFFC7D5E0),
        fontSize: 16,
      ),
      decoration: InputDecoration(
        hintText: "Username",
        hintStyle: TextStyle(
          color: const Color.fromARGB(255, 199, 213, 224).withOpacity(0.5),
        ),
        filled: true,
        fillColor: const Color.fromARGB(255, 42, 71, 94),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _passwordField() {
    return TextFormField(
      enabled: true,
      obscureText: true,
      controller: passwordC,
      style: const TextStyle(
        color: Color(0xFFC7D5E0),
        fontSize: 16,
      ),
      decoration: InputDecoration(
        hintText: "Password",
        hintStyle: TextStyle(
          color: const Color.fromARGB(255, 199, 213, 224),
        ),
        filled: true,
        fillColor: const Color.fromARGB(255, 42, 71, 94),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _loginButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 20, 
        vertical: 10
      ),
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: () {
          print("LOGIN");
          _login();
        },
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Colors.cyan,
        ),
        child: Text("LOGIN", 
        style: TextStyle(
          fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }

  void _login(){
    String text = "", username, password;
      username = usernameC.text.trim();
      password = passwordC.text.trim();
      if(username == "aufa" && password == "ganteng"){
        //usn aufa, pw ganteng
        setState(() {
          text = "Login Berhasil!";
          isLoginSuccess = true;
        });
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context){
          return HomePage(username: username,);
        }));
      }else{
        // login gagal
        setState(() {
          text = "Login Gagal";
          isLoginSuccess = false;
        });
      }

      SnackBar snackBar = SnackBar(
        backgroundColor: (isLoginSuccess) ? Colors.green : Colors.red,
        content: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
        )
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
