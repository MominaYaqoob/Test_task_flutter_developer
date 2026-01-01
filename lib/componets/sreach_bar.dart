import 'package:flutter/material.dart';

import '../settings/color_settings.dart';
class SreachBar extends StatefulWidget {
  const SreachBar({super.key});

  @override
  State<SreachBar> createState() => _SreachBarState();
}

class _SreachBarState extends State<SreachBar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search) ,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.black),
            borderRadius: BorderRadius.circular(10)
          )
        ),
      ),
    );
  }
}
