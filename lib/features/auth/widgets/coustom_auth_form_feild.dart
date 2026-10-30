import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CoustomAuthFormFeild extends StatefulWidget {
  const CoustomAuthFormFeild({
    super.key,
    this.controller,
    required this.fillColors,
    required this.isfilled,
    required this.radius,
    required this.borderColor,
    required this.errorBorderColor,
    required this.text,
    required this.hintStyle,
    required this.isPassword,
    this.suffixIcon,
  });
  final TextEditingController? controller;
  final Color fillColors;
  final bool isfilled;
  final double radius;
  final Color borderColor;
  final Color errorBorderColor;
  final String text;
  final TextStyle hintStyle;

  final bool isPassword;
  final Widget? suffixIcon;

  @override
  State<CoustomAuthFormFeild> createState() => _CoustomAuthFormFeildState();
}

class _CoustomAuthFormFeildState extends State<CoustomAuthFormFeild> {
  late bool _obscureText;

  @override
  void initState() {
    _obscureText = widget.isPassword;
    super.initState();
  }

  void _toggelePassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextFormField(
        controller: widget.controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'The TExt Fild ${widget.text} is Has Error';
          }
          null;
        },
        obscureText: widget.isPassword,
        decoration: InputDecoration(
          fillColor: widget.fillColors,
          filled: widget.isfilled,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.radius),
            borderSide: BorderSide(color: widget.borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.radius),
            borderSide: BorderSide(color: widget.borderColor),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.radius),
            borderSide: BorderSide(color: widget.borderColor),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.radius),
            borderSide: BorderSide(color: widget.borderColor),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.radius),
            borderSide: BorderSide(color: widget.borderColor),
          ),

          hintText: widget.text,
          hintStyle: widget.hintStyle,
          suffixIcon: widget.suffixIcon,
        ),
      ),
    );
  }
}



















// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';

// class CoustomTextFormFeild extends StatefulWidget {
//   const CoustomTextFormFeild({
//     super.key,
//      this.controller,
//     required this.fillColors,
//     required this.filled,
//     required this.radius,
//     required this.borderColor,
//     required this.errorBorderColor,
//     required this.text,
//     required this.hintStyle,

//     this.isPassword,
//     this.suffixIcon,
//   });

//   final TextEditingController? controller;
//   final Color fillColors;
//   final bool filled;
//   final double radius;
//   final Color borderColor;
//   final Color errorBorderColor;
//   final String text;
//   final TextStyle hintStyle;

//   final bool isPassword;
//   final Widget? suffixIcon;

//   @override
//   State<CoustomTextFormFeild> createState() => _CoustomTextFormFeildState();
// }

// class _CoustomTextFormFeildState extends State<CoustomTextFormFeild> {
//   late bool _obscureText;

//   @override
//   void initState() {
//     _obscureText = widget.isPassword;
//     super.initState();
//   }

//   void _toggelePassword() {
//     setState(() {
//       _obscureText = !_obscureText;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       child: TextFormField(
//         controller: widget.controller,
//         validator: (value) {
//           if (value == null || value.isEmpty) {
//             return 'The TExt Fild ${widget.text} is Has Error';
//           }
//           null;
//         },
//         obscureText: _obscureText,
//         decoration: InputDecoration(
//           fillColor: widget.fillColors,
//           filled: widget.filled,
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.radius),
//             borderSide: BorderSide(color: widget.borderColor),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.radius),
//             borderSide: BorderSide(color: widget.borderColor),
//           ),
//           errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.radius),
//             borderSide: BorderSide(color: widget.errorBorderColor),
//           ),
//           disabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.radius),
//             borderSide: BorderSide(color: widget.borderColor),
//           ),
//           focusedErrorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.radius),
//             borderSide: BorderSide(color: widget.errorBorderColor),
//           ),
          
//           hintText: widget.text,
//           hintStyle: widget.hintStyle,
//           suffixIcon: widget.isPassword == true
//               ? GestureDetector(
//                   onTap: _toggelePassword,
//                   child: Icon(CupertinoIcons.eye),
//                 )
//               : null,
//         ),
//       ),
//     );
//   }
// }
