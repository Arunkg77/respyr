import 'package:flutter/material.dart';

class PlaceholderScreen extends StatelessWidget {
  final String screenName;
  const PlaceholderScreen({Key? key, this.screenName = 'Placeholder'}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$screenName Screen'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Text(
          'This is the $screenName screen.',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}