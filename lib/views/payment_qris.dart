import 'package:court_booking_app_april_24_2026/views/booking_successful.dart';
import 'package:court_booking_app_april_24_2026/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentQris extends StatelessWidget {
  const PaymentQris({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Payment with QRIS",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Payment Amount",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              Text(
                "Rp. 55.000",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey.shade300,
                ),
                child: Icon(
                  Icons.qr_code,
                  size: 200,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Scan to Pay",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              Text(
                "Point your camera at the QR code",
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade500,
                ),
              ),
              SizedBox(height: 10,),
              Text("Lorem Ipsum kolor sit amet, nasi goreng is salvador",
              style: GoogleFonts.poppins(color: Colors.grey.shade600),
              textAlign: TextAlign.center,
              ),
              SizedBox(height: 20,),
              CustomButton(buttonText: "I Have Paid",
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => BookingSuccessful()),
                );
              },)
            ],
          ),
        ),
      ),
    );
  }
}
