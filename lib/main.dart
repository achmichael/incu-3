import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(title: const Text('My Home Page')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [MyCounter(), ProfileCard()],
          ),
        ),
      ),
    );
  }
}

class MyCounter extends StatefulWidget {
  const MyCounter({super.key});

  @override
  State<MyCounter> createState() => _MyCounterState();
}

class _MyCounterState extends State<MyCounter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: $count'),
        TextButton(
          onPressed: () {
            setState(() {
              count++;
            });
          },
          child: Text('Increment'),
        ),
      ],
    );
  }
}

Container ProfileCard() {
  return Container(
    child: Column(
      children: [
        Image.asset(
          'assets/images/boy.png',
          width: 100,
          height: 100,
          fit: BoxFit.cover,
        ),
        Text("Achmad Michael Mushoharoin"),
      ],
    ),
  );
}
