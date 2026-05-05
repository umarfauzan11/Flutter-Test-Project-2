import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String buttonText;
  final double buttonWidth;
  final double buttonHeight;
  final VoidCallback onPressed;
  final Color buttonColor;
  final Color textColor;

  CustomButton({
    required this.buttonText,
    required this.onPressed,
    this.buttonWidth = double.infinity,
    this.buttonHeight = 50,
    this.buttonColor = Colors.black,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: buttonWidth,
      height: buttonHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          )
        ),
        child: Text(
          buttonText,
          style: GoogleFonts.poppins(fontSize: 16, color: textColor),
        ),
      ),
    );
  }
}