import 'package:flutter/material.dart';
class Fieldlogin extends StatefulWidget {
  TextEditingController TextController ;
  String title;
  bool isSecure;
  Fieldlogin({required this.title , required this.TextController , this.isSecure =false });

  @override
  State<Fieldlogin> createState() => _FieldloginState();
}

class _FieldloginState extends State<Fieldlogin> {
  @override
  Widget build(BuildContext context) {
    return TextField(

      controller:widget.TextController,
      style: TextStyle(color: Color(0xFFA0A5AF), fontWeight: FontWeight.w500 , fontSize: 22),
      decoration: InputDecoration(
        hintText: widget.title ,
        hintStyle: TextStyle(color:Color(0xFFA0A5AF) , fontSize: 20 , fontWeight: FontWeight.w500),
        filled: true,
        fillColor: const Color(0xFF323743),
        contentPadding: EdgeInsets.all(20),
        enabledBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Color(0xFF323743),
            width: 1
          )
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Color(0xFF323743),
            width: 2
          )
        ),

      ),
      obscureText: widget.isSecure,
    );
  }
}
