import 'package:flutter/material.dart';
import 'package:textboxfield/sayac.dart';
import 'register.dart';
import 'admin_page.dart';
import 'user_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _mailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final FocusNode _focusNode = FocusNode();
  final String adminEmail = "admin@example.com";
  final String adminPassword = "admin123";
  Map<int, List<String>> userInfo = {};
  void _navigateToSayac() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => Sayac()));
  }

  void _navigateToRegister() {
    Navigator.of(context)
        .push<Map<int, List<String>>>(
          MaterialPageRoute(builder: (context) => Register(userInfo)),
        )
        .then((value) {
          if (value != null) {
            setState(() {
              userInfo = value;
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Toplam ${value.length} kullanıcı kayıtlı'),
              ),
            );
          }
        });
  }

  void _navigateToUserPage() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => UserPage()));
  }

  void _navigateToAdminPage() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => AdminPage(userInfo)));
  }

  @override
  void initState() {
    super.initState();

    _focusNode.addListener(() => {});
  }

  void setFocus() {
    FocusScope.of(context).requestFocus(_focusNode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        backgroundColor: Color.fromARGB(255, 70, 108, 139),
      ),

      body: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(91, 70, 108, 139),
              const Color.fromARGB(179, 138, 167, 241),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            transform: GradientRotation(0.1),
          ),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                keyboardType: TextInputType.text,
                focusNode: _focusNode,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: InputDecoration(
                  labelText: 'Enter mail',
                  hintText: "E-mail",
                  border: OutlineInputBorder(),
                ),
                controller: _mailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter some text';
                  }
                  if (!value.contains("@")) {
                    return 'Please enter valid mail';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                  hintText: "Password",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: _passwordController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a valid password';
                  }
                  if (value.length < 3) {
                    return 'Password must be at least 3 characters';
                  }
                  return null;
                },
              ),
              ElevatedButton(
                onPressed: () {
                  setFocus();
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Processing Data')),
                    );

                    bool loginSuccess = false;
                    for (var entry in userInfo.entries) {
                      List<String> user = entry.value;

                      if (user[0] == _mailController.text.trim() &&
                          user[1] == _passwordController.text) {
                        loginSuccess = true;
                        break;
                      }
                    }
                    if (_mailController.text.trim() == adminEmail &&
                        _passwordController.text == adminPassword) {
                      _navigateToAdminPage();
                    }
                    if (loginSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Giriş başarılı!')),
                      );
                      _formKey.currentState!.reset();
                      _navigateToUserPage();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Email veya şifre hatalı!'),
                        ),
                      );
                    }
                  }
                },
                child: Text('Submit'),
              ),
              TextButton(
                onPressed: _navigateToRegister,
                child: Text("Register?", style: TextStyle(color: Colors.blue)),
              ),
              ElevatedButton(onPressed: _navigateToSayac, child: Text("Sayaç")),
            ],
          ),
        ),
      ),
    );
  }
}
