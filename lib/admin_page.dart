import 'package:flutter/material.dart';
import 'adjust_user.dart';

class AdminPage extends StatefulWidget {
  const AdminPage(this.userInfo, {super.key});
  final Map<int, List<String>> userInfo;

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  void _deleteUser(int index) {
    setState(() {
      widget.userInfo.remove(index);
    });
  }

  void _navigateToAdjustUser(int index) {
    Navigator.push<List<String>>(
      context,
      MaterialPageRoute(
        builder: (context) => AdjustUser(widget.userInfo[index]!),
      ),
    ).then((updatedUserInfo) {
      if (updatedUserInfo != null) {
        setState(() {
          widget.userInfo[index] = updatedUserInfo;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kayıtlı Kullanıcılar')),
      body: widget.userInfo.isEmpty
          ? Center(child: Text('Henüz kayıtlı kullanıcı yok'))
          : SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Toplam ${widget.userInfo.length} kullanıcı',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: widget.userInfo.entries.map((entry) {
                        int index = entry.key;
                        List<String> user = entry.value;
                        return Card(
                          margin: EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              CircleAvatar(child: Text('${index + 1}')),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(user[0]),
                                    Text('Şifre: ${user[1]}'),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(Icons.delete),
                                style: IconButton.styleFrom(
                                  foregroundColor: Colors.red,
                                ),
                                onPressed: () => _deleteUser(index),
                              ),
                              IconButton(
                                onPressed: () => _navigateToAdjustUser(index),
                                icon: Icon(Icons.edit),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
