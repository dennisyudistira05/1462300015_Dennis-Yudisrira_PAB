import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f5f5),

      // BOTTOM NAVBAR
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
            currentIndex: 0,

            type: BottomNavigationBarType.fixed,

            backgroundColor: Colors.black,

            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey,

            selectedFontSize: 13,
            unselectedFontSize: 11,

            iconSize: 28,

            // NAVIGATION
            onTap: (index) {
              // MOVIE
              if (index == 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      title:
                          'Murder on the Orient Express',
                      image: 'images/orient.jpg',
                    ),
                  ),
                );
              }

              // PROFILE
              if (index == 2) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const ProfilePage(),
                  ),
                );
              }
            },

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                label: 'Home',
              ),

              BottomNavigationBarItem(
                icon: Icon(
                  Icons.movie_creation_outlined,
                ),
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
            width: 850,

            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 20,
              ),

              child: Column(
                children: [
                  // TITLE + BACK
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
                          "CINEFRAME",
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

                  SizedBox(height: 20),

                  // DIRECTOR
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundImage:
                            AssetImage(
                          'images/kenneth.jpg',
                        ),
                      ),

                      SizedBox(width: 10),

                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Kenneth Branagh",
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          SizedBox(height: 4),

                          Container(
                            width: 70,
                            height: 2,
                            color: Color(0xffb38b59),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 25),

                  // MOVIE GRID
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.78,

                      children: [
                        movieCard(
                          context,
                          'images/orient.jpg',
                          'Mystery',
                          'Murder on the Orient Express',
                        ),

                        movieCard(
                          context,
                          'images/nile.jpg',
                          'Crime',
                          'Death on the Nile',
                        ),

                        movieCard(
                          context,
                          'images/venice.jpg',
                          'Horror',
                          'A Haunting in Venice',
                        ),

                        movieCard(
                          context,
                          'images/thor.jpg',
                          'Action',
                          'Thor',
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

  Widget movieCard(
    BuildContext context,
    String image,
    String genre,
    String title,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(
              title: title,
              image: image,
            ),
          ),
        );
      },

      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),

              child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(10),

                child: Image.asset(
                  image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  colorBlendMode:
                      BlendMode.darken,
                  color: Colors.black.withOpacity(
                    0.05,
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 6),

          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: 6,
            ),

            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  Color(0xfff0f0f0),
                ],
              ),

              borderRadius:
                  BorderRadius.circular(8),

              border: Border.all(
                color: Colors.black12,
              ),
            ),

            child: Text(
              genre,
              textAlign: TextAlign.center,

              style: TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}