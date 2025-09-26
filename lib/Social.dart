import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

String placeholder = 'https://placehold.co/400x400.png';

class SocialPage extends StatefulWidget {
  const SocialPage({Key? key}) : super(key: key);

  @override
  _SocialPageState createState() => _SocialPageState();
}

class _SocialPageState extends State<SocialPage> {

  Widget storyAvatar(String name, Image avatar, [bool live = false, sample = false]){

    if(sample){
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Column(
          children: [
            Container(
              height: 65,
              width: 65,
              margin: EdgeInsets.symmetric(vertical: 10),
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Colors.deepPurpleAccent,
              ),
              child: Icon(
                Icons.send,
                color: Colors.white,
                size: 30,
              ),
            ),
            Text(
              'New Post',
              style: TextStyle(
                  fontWeight: FontWeight.w600
              ),
            ),
          ],
        ),
      );
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 65,
                width: 65,
                margin: EdgeInsets.symmetric(vertical: 10),
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(
                        color: Colors.deepPurpleAccent,
                        width: 2
                    )
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: avatar,
                ),
              ),
              (!live)? Container(): Positioned(
                bottom: 10,
                left: 2.5,
                child: Container(
                    width: 60,
                    height: 18,
                    decoration: BoxDecoration(
                        color: Colors.deepPurpleAccent,
                        borderRadius: BorderRadius.circular(10)
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.videocam,
                          size: 14,
                          color: Colors.white,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'LIVE',
                          style: TextStyle(
                              fontSize: 10,
                              color: Colors.white
                          ),
                        )
                      ],
                    ),
                ),
              ),
            ],
          ),
          Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.w600
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 40),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(16)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Search', style: TextStyle(color: Colors.grey, fontSize: 16)),
                                  Icon(Icons.search, color: Colors.grey)
                                ],
                              ),
                            ),
                          ),

                          Container(
                            decoration: BoxDecoration(
                                color: Colors.deepPurpleAccent,
                                borderRadius: BorderRadius.circular(20)
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            margin: EdgeInsets.only(left: 20),
                            child: Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 18,
                            ),
                          )
                        ],
                      ),
                    ),

                    Container(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Stories',
                              style: TextStyle(
                                  color: Colors.deepPurpleAccent,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600
                              ),
                            ),
                            Container(
                              height: 115,
                              width: MediaQuery.of(context).size.width-20,
                              child: ListView(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                children: [

                                  storyAvatar('', Image.network(placeholder), false, true),
                                  storyAvatar('Alex', Image.network(placeholder), false),
                                  storyAvatar('Jordan', Image.network(placeholder), true),
                                  storyAvatar('Marcus', Image.network(placeholder), false),
                                  storyAvatar('Daniel', Image.network(placeholder), false),
                                  storyAvatar('Ikarus', Image.network(placeholder), false),

                                ],
                              ),
                            ),
                          ],
                        )
                    ),

                    // Container(
                    //   height: 50,
                    //   width: MediaQuery.of(context).size.width-20,
                    //   child: ListView(
                    //     shrinkWrap: true,
                    //     scrollDirection: Axis.horizontal,
                    //     children: [
                    //
                    //       Row(
                    //         crossAxisAlignment: CrossAxisAlignment.center,
                    //         children: [
                    //           Text(
                    //             'Trending',
                    //             style: TextStyle(
                    //                 color: Colors.deepPurpleAccent,
                    //                 fontSize: 30,
                    //                 fontWeight: FontWeight.w600
                    //             ),
                    //           ),
                    //           SizedBox(width: 20),
                    //
                    //           Text(
                    //             'Latest',
                    //             style: TextStyle(
                    //               color: Colors.deepPurpleAccent.withOpacity(0.5),
                    //               fontSize: 20,
                    //             ),
                    //           ),
                    //           SizedBox(width: 20),
                    //
                    //           Text(
                    //             'Discover',
                    //             style: TextStyle(
                    //               color: Colors.deepPurpleAccent.withOpacity(0.5),
                    //               fontSize: 20,
                    //             ),
                    //           ),
                    //           SizedBox(width: 20),
                    //
                    //           Text(
                    //             'Daily News',
                    //             style: TextStyle(
                    //               color: Colors.deepPurpleAccent.withOpacity(0.5),
                    //               fontSize: 20,
                    //             ),
                    //           ),
                    //           SizedBox(width: 20),
                    //
                    //
                    //         ],
                    //       ),
                    //     ],
                    //   ),
                    // ),

                  ],
                ),
              ),
              Divider(),

              Container(
                child: ListView(
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  children: [

                    PostWidget(),
                    Divider(),
                    PostWidget(),
                    Divider(),
                    PostWidget(),
                    Divider(),

                  ],
                ),
              ),

            ],
          )
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: Colors.grey,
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
            icon: Icon(Icons.home, color: Colors.deepPurpleAccent, size: 30),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.videocam, size: 30),
            label: 'Stream',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message, size: 30),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications, size: 30),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 30),
            label: 'Profile',
          ),
        ],
        currentIndex: 0,
        selectedItemColor: Colors.deepPurpleAccent,
      ),
    );
  }
}

class PostWidget extends StatefulWidget {
  const PostWidget({Key? key}) : super(key: key);

  @override
  _PostWidgetState createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget> {

  Widget avatarWidget(int ind){
    return Positioned(
      right: 18.0*ind,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.deepPurpleAccent,
            )
        ),
        child: CircleAvatar(
          radius: 14, // Adjust the size of the avatar
          backgroundImage: NetworkImage(
            placeholder,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    height: 55,
                    width: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.network(placeholder),
                    ),
                  ),
                  SizedBox(width: 15),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Name',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 18
                        ),
                      ),
                      Text(
                        '4 hours ago',
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              ElevatedButton(
                onPressed: (){},
                style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurpleAccent,
                    side: BorderSide(
                      color: Colors.deepPurpleAccent, // Border color
                      width: 1, // Border width
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20)
                ),
                child: Text('Follow'),
              )
            ],
          ),

          Container(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text(
              'Content Content Content Content Content Content Content Content Content Content Content Content Content Content Content Content',
              overflow: TextOverflow.visible,
              maxLines: null,
            ),
          ),

          Container(
            height: 100,
            child: ListView(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              children: [
                Container(
                  padding: EdgeInsets.only(right: 15),
                  child: Image.network(placeholder),
                ),

                Container(
                  padding: EdgeInsets.only(right: 15),
                  child: Image.network(placeholder),
                ),

                Container(
                  padding: EdgeInsets.only(right: 15),
                  child: Image.network(placeholder),
                ),

                Container(
                  padding: EdgeInsets.only(right: 15),
                  child: Image.network(placeholder),
                ),

                Container(
                  padding: EdgeInsets.only(right: 15),
                  child: Image.network(placeholder),
                ),

              ],
            ),
          ),

          Container(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Row(
                  children: [
                    Icon(
                      Icons.favorite,
                      color: Colors.deepPurpleAccent,
                    ),
                    SizedBox(width: 10),
                    Text(
                      '1130',
                      style: TextStyle(
                          color: Colors.deepPurpleAccent
                      ),
                    ),
                    SizedBox(width: 25),

                    Icon(
                      Icons.comment,
                      color: Colors.deepPurpleAccent,
                    ),
                    SizedBox(width: 10),
                    Text(
                      '89',
                      style: TextStyle(
                          color: Colors.deepPurpleAccent
                      ),
                    ),
                  ],
                ),

                Container(
                  width: 100,
                  height: 30,
                  child: Stack(
                    children: [
                      avatarWidget(2),
                      avatarWidget(1),
                      avatarWidget(0),

                    ],
                  ),
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}
