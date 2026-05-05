import 'package:court_booking_app_april_24_2026/views/home_page.dart';
import 'package:court_booking_app_april_24_2026/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Onboardingpage extends StatelessWidget {
  const Onboardingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey,
                  image: DecorationImage(
                      image: Image.network(
                              "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8YmVhY2h8ZW58MHx8MHx8&w=1000&q=80")
                          .image,
                      fit: BoxFit.cover)),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              "Court Booking",
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              textAlign: TextAlign.justify,
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam consectetur nulla nec turpis sollicitudin, consequat bibendum neque",
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 20,
            ),
            CustomButton(
              buttonText: "Start",
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => HomePage()),
                );
              },
            )
          ]),
        ),
      ),
    );
  }
}
