import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: Home(),
  ));
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  final _textController = TextEditingController();
  final _textController2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Mobile Phone",
              style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 20.0
              ),
            ),
            SizedBox(height: 10.0),
            TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: "Telefon raqamingizni kiriting:",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: (){
                    _textController.clear();
                  },
                  icon: Icon(Icons.clear))
              ),
            ),
            SizedBox(height: 20.0),
            Text("Name",
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 20.0
              ),
            ),
            SizedBox(height: 10.0),
            TextField(
              controller: _textController2,
              decoration: InputDecoration(
                hintText: "Ismingizni kiriting:",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: (){
                    _textController.clear();
                  },
                  icon: Icon(Icons.clear)
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        child: Icon(
          Icons.app_registration_sharp,
          color: Colors.white,
          size: 35.0,
        ),
        backgroundColor: Colors.lightBlue,
      ),
    );
  }
}

