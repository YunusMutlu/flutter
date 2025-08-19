import 'package:flutter/material.dart';

class AdjustUser extends StatefulWidget {
  const AdjustUser(this.userInfo, {super.key});
  final List<String> userInfo;

  @override
  State<AdjustUser> createState() => _AdjustUserState();
}

class _AdjustUserState extends State<AdjustUser> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _updateUserInfo() {
    if (_formKey.currentState!.validate()) {
      List<String> updatedUserInfo = [
        _emailController.text.trim(),
        _passwordController.text,
      ];
      Navigator.pop(context, updatedUserInfo);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kullanıcı Bilgilerini Düzenle')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              TextFormField(
                controller: _emailController..text = widget.userInfo[0],
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains("@")) {
                    return 'Lütfen geçerli bir e-posta adresi girin';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _passwordController..text = widget.userInfo[1],
                decoration: InputDecoration(
                  labelText: 'Şifre',
                  border: OutlineInputBorder(),
                ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Lütfen şifre girin';
                  }
                  if (value.length < 3) {
                    return 'Şifre en az 3 karakter olmalıdır';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _updateUserInfo,
                child: Text('Güncelle'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
