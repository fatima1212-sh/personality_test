import 'package:flutter/material.dart';
import 'package:personality_test/test.dart';

void main() {
  runApp(const PersonalityTest());
}

class PersonalityTest extends StatelessWidget {
  const PersonalityTest({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: PersonalityTestApp());
  }
}
