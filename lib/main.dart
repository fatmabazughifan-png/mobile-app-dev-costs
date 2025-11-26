import 'package:flutter/material.dart';
import 'package:flutter_application_9/SecondPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController textController1 = TextEditingController();
  TextEditingController textController2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('مثال TextField')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: textController1,
              decoration: InputDecoration(
                labelText: 'الحقل الأول',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: textController2,
              decoration: InputDecoration(
                labelText: 'الحقل الثاني',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // نسخ النص من الأول للثاني
                setState(() {
                  textController1.text = textController2.text;
                });
              },
              child: Text('نسخ النص2'),
            ),
    

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
               
                setState(() {
                  textController2.text = textController1.text;
                });
              },
              child: Text('نسخ النص1'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // الانتقال إلى صفحة جديدة مع تمرير البيانات
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SecondPage(data: textController1.text),
                  ),
                );
              },
              child: Text('اذهب للصفحة التالية'),
            ),
          ],
        ),
      ),
    );
  }
}

