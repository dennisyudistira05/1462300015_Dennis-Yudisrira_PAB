import 'package:flutter/material.dart';
import 'home_page.dart';

class WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Container(
          width: 260,
          height: 500,
          padding: EdgeInsets.all(20),

          decoration: BoxDecoration(
            border: Border.all(color: Colors.black54),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              // TEXT ATAS
              Column(
                children: [
                  Text(
                    "Welcome to",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 1),

                  Text(
                    "PRAKTIKUM PAB 2023",
                    style: TextStyle(fontSize: 18),
                  ),

                  SizedBox(height: 40),

                  // NBI
                  Text(
                    "1462300015",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              // GAMBAR + NAMA
              Column(
                children: [
                  Image.asset(
                    'images/pikir.jpg',
                    height: 180,
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Dennis Yudistira",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              // BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePage(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent.shade100,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  child: Text(
                    "Masuk",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}