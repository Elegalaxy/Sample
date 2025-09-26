import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MusicPlayer extends StatefulWidget {
  const MusicPlayer({Key? key}) : super(key: key);

  @override
  _MusicPlayerState createState() => _MusicPlayerState();
}

class _MusicPlayerState extends State<MusicPlayer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: (){
            Navigator.of(context).pop();
          },
          icon: Icon(
              Icons.chevron_left,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: (){
              //Navigator.of(context).pop();
            },
            icon: Icon(
                Icons.menu,
              color: Colors.white,
            ),
          ),
        ],
        title: Text(
            'Dashboard',
          style: TextStyle(
            color: Colors.white
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 34, vertical: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

                Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Listen to music',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              fontSize: 28
                            ),
                          ),
                          Text(
                            'without restrictions',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 28
                            ),
                          ),
                        ],
                      ),
                    ]
                  ),
                ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 30),
                child: ElevatedButton(
                  onPressed: () {
                    // Add your onPressed code here!
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white, // Background color
                    foregroundColor: Colors.black, // Text color
                    padding: EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                    textStyle: TextStyle(
                      fontSize: 18,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text('Trial version'),
                ),
              ),

              Text(
                  'Free for 3 months, then \$12 a month',
                style: TextStyle(
                  color: Colors.white
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 40),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'New releases',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w600
                          ),
                        ),
                        Text(
                            'View All',
                          style: TextStyle(
                              color: Colors.white,
                            fontSize: 14
                          ),
                        ),
                      ],
                    ),

                    Container(
                      margin: EdgeInsets.symmetric(vertical: 20),
                      child: LayoutBuilder(
                          builder: (context, cons){
                            final itemWidth = (cons.maxWidth / 2)-20;
                            return Row(
                              children: [
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 10),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(18),
                                        child: Image.asset(
                                          'assets/images/music1.jpg',
                                          height: itemWidth,
                                          width: itemWidth,
                                          fit: BoxFit.fitHeight,

                                        ),
                                      ),
                                      SizedBox(height: 15),

                                      Text(
                                        'Release 1',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600
                                        ),
                                      ),
                                      Text(
                                        'Album 1',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14
                                        ),
                                      ),
                                    ],
                                  )
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 10),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(18),
                                        child: Image.asset(
                                          'assets/images/music2.jpg',
                                          height: itemWidth,
                                          width: itemWidth,
                                          fit: BoxFit.fitHeight,

                                        ),
                                      ),
                                      SizedBox(height: 15),

                                      Text(
                                        'Release 2',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600
                                        ),
                                      ),
                                      Text(
                                        'Album 2',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14
                                        ),
                                      ),
                                    ],
                                  )
                                ),
                              ],
                            );
                          }
                      ),
                    ),

                  ],
                ),
              ),

            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [

          Column(
            children: [
              Container(
                // padding: EdgeInsets.only(top: 10),
                // decoration: BoxDecoration(
                //   border: Border(
                //     top: BorderSide(
                //       width: 1,
                //       color: Colors.grey.withOpacity(0.5)
                //     )
                //   )
                // ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Icon(Icons.keyboard_arrow_up, color: Colors.white, size: 30),
                    Row(
                      children: [
                        Icon(
                          Icons.album,
                          color: Colors.white,
                          size: 26,
                        ),
                        SizedBox(width: 10),
                        Text('Song Name', style: TextStyle(color: Colors.white, fontSize: 16))
                      ],
                    ),

                    Icon(Icons.pause, color: Colors.white, size: 30),
                  ],
                ),
              ),
              SizedBox(height: 15),

              LinearProgressIndicator(
                value: 0.5, // Progress value (0.0 to 1.0)
                backgroundColor: Colors.grey[700],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
            ],
          ),

          BottomNavigationBar(
            showUnselectedLabels: true,
            backgroundColor: Colors.black,
            type: BottomNavigationBarType.fixed,
            unselectedItemColor: Colors.white,
            selectedLabelStyle: TextStyle(
                height: 2,
                fontSize: 14
            ),
            unselectedLabelStyle: TextStyle(
                height: 2,
                fontSize: 14
            ),
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                backgroundColor: Colors.black,
                icon: Icon(Icons.home, color: Colors.green[400], size: 30),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                backgroundColor: Colors.black,
                icon: Icon(Icons.music_note, color: Colors.white, size: 30),
                label: 'Top',
              ),
              BottomNavigationBarItem(
                backgroundColor: Colors.black,
                icon: Icon(Icons.bookmark, color: Colors.white, size: 30),
                label: 'Favourite',
              ),
              BottomNavigationBarItem(
                backgroundColor: Colors.black,
                icon: Icon(Icons.search, color: Colors.white, size: 30),
                label: 'Search',
              ),
            ],
            currentIndex: 0,
            selectedItemColor: Colors.green[400],
          ),
        ],
      )
    );
  }
}
