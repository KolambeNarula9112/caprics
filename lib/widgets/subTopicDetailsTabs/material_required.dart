import 'package:flutter/material.dart';

class MaterialRequired extends StatefulWidget {
  const MaterialRequired({super.key});

  @override
  State<MaterialRequired> createState() => _MaterialRequiredState();
}

class _MaterialRequiredState extends State<MaterialRequired> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Material Required')
      ],
    );
  }
}
