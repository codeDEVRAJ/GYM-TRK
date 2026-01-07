import 'package:flutter/material.dart';
class Fieldsignup extends StatefulWidget {
  TextEditingController TextController;
  IconData iconData;
  String title;
  bool isObsecure;

   Fieldsignup({
    required this.iconData ,
     required this.title ,
     required this.TextController,
     this.isObsecure = false
});

  @override
  State<Fieldsignup> createState() => _FieldsignupState();
}

class _FieldsignupState extends State<Fieldsignup> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.TextController,
      style:TextStyle(color:Color(0xFFA0A5AF) , fontSize: 20 , fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: widget.title ,
        hintStyle: TextStyle(color:Color(0xFFA0A5AF) , fontSize: 20 , fontWeight: FontWeight.w500),
          filled: true,
          fillColor: const Color(0xFF323743),
        contentPadding: EdgeInsets.all(20),
        prefixIcon: Icon(widget.iconData , color: Colors.white54,),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Color(0xFFA0A5AF) ,
            width: 1
          )
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
              color : Color(0xFFA0A5AF),
            width: 2

          )
        )

      ),
      obscureText: widget.isObsecure,
    );
  }
}
