import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f5f5),

      // NAVBAR
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
          ),

          child: BottomNavigationBar(
            currentIndex: 2,

            type: BottomNavigationBarType.fixed,

            backgroundColor: Colors.black,

            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey,

            selectedFontSize: 13,
            unselectedFontSize: 11,

            iconSize: 28,

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                label: 'Home',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.movie_creation_outlined),
                label: 'Movie',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: Container(
            width: 350,

            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  // TITLE
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                        ),
                      ),

                      Expanded(
                        child: Divider(
                          color: Colors.grey.shade400,
                          thickness: 0.8,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                        ),

                        child: Text(
                          "PROFILE",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 22,
                            letterSpacing: 1,
                            color: Color(0xffb38b59),
                          ),
                        ),
                      ),

                      Expanded(
                        child: Divider(
                          color: Colors.grey.shade400,
                          thickness: 0.8,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  // PROFILE CARD
                  Container(
                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        // TOP PROFILE
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            vertical: 30,
                          ),

                          decoration: BoxDecoration(
                            color: Color(0xfff0f0f0),

                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(18),
                              topRight: Radius.circular(18),
                            ),
                          ),

                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 45,
                                backgroundColor:
                                    Colors.grey.shade300,

                                backgroundImage:
                                    AssetImage(
                                  'images/pikir.jpg',
                                ),
                              ),

                              SizedBox(height: 15),

                              Text(
                                "Dennis Yudistira",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // INFO
                        profileItem(
                          Icons.school_outlined,
                          "PAB 2025",
                        ),

                        profileItem(
                          Icons.phone_outlined,
                          "082251630339",
                        ),

                        profileItem(
                           Icons.pages_outlined,
                           "1462300015",
                        ),

                        profileItem(
                          Icons.email_outlined,
                          "dennisyudistira@gmail.com",
                        ),

                        profileItem(
                          Icons.location_on_outlined,
                          "Surabaya",
                        ),

                        profileItem(
                          Icons.movie_creation_outlined,
                          "Kenneth Branagh Fans",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget profileItem(
    IconData icon,
    String text,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),

      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
      ),

      child: Row(
        children: [
          Icon(
            icon,
            color: Color(0xffb38b59),
          ),

          SizedBox(width: 15),

          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}