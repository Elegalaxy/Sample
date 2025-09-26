import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

class TuitionPage extends StatefulWidget {
  const TuitionPage({Key? key}) : super(key: key);

  @override
  _TuitionPageState createState() => _TuitionPageState();
}

class _TuitionPageState extends State<TuitionPage> {

  Widget sizeButton(String size, [bool select=false]){
    return Container(
      height: 40,
      width: 40,
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 7),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        border: Border.all(
            width: 1,
            color: (select)? Colors.blue: Colors.white
        )
      ),
      child: Center(
        child: Text(
          size,
          style: TextStyle(
              fontSize: 16
          ),
        ),
      ),
    );
  }

  Widget colorButton(Color color, [bool select=false]){
    return Container(
      height: 40,
      width: 40,
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color
      ),
      child: (!select)? Container(): Center(
        child: Container(
          height: 10,
          width: 10,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
        )
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: (){
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.chevron_left),
        ),
        actions: [
          IconButton(
            onPressed: (){
              //Navigator.of(context).pop();
            },
            icon: Icon(Icons.more_vert),
          ),
        ],
        title: Text('Nike'),
      ),
      body: Container(
        color: Colors.grey[100],
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Container(
                      height: 250,
                      child: ImageSlideshow(
                        initialPage: 0,
                        indicatorColor: Colors.blue,
                        indicatorBackgroundColor: Colors.grey,
                        children: [
                          Image.asset(
                            'assets/images/nike.jpg',
                            fit: BoxFit.contain,
                          ),
                        ],
                        autoPlayInterval: 3000,
                        isLoop: true,
                      ),
                    ),
                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Nike Shoes',
                          style: TextStyle(
                              fontSize: 20
                          ),
                        ),
                        IconButton(
                          onPressed: (){},
                          icon: Icon(
                            Icons.favorite,
                            color: Colors.red,
                            size: 26,
                          ),
                        )
                      ],
                    ),

                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.yellow,
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.yellow,
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.yellow,
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.yellow,
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.grey[200],
                        ),
                      ],
                    ),
                    SizedBox(height: 14),

                    Text(
                      '\$ 120.00',
                      style: TextStyle(
                          fontSize: 18
                      ),
                    ),
                    SizedBox(height: 10),

                    Text(
                      'Select Size',
                      style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 18
                      ),
                    ),
                    SizedBox(height: 15),

                    Container(
                      height: 50,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          sizeButton('6'),
                          sizeButton('6.5'),
                          sizeButton('7'),
                          sizeButton('7.5'),
                          sizeButton('8'),
                          sizeButton('8.5', true),
                          sizeButton('9'),
                          sizeButton('9.5'),
                          sizeButton('10'),
                          sizeButton('10.5'),
                          sizeButton('11'),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    Text(
                      'Select Color',
                      style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 18
                      ),
                    ),
                    SizedBox(height: 15),

                    Container(
                      height: 50,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          colorButton(Colors.red, true),
                          colorButton(Colors.blue),
                          colorButton(Colors.yellow),
                          colorButton(Colors.green),
                          colorButton(Colors.black),
                        ],
                      ),
                    ),


                  ],
                ),
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                          color: Colors.grey[100],
                          margin: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                          child: ElevatedButton(
                            onPressed: () {

                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue, // Background color
                              foregroundColor: Colors.white, // Text color
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                              textStyle: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text('Add to cart'),
                          ),
                        )
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      )
    );
  }
}
