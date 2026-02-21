import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

void main()=> runApp(
  MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(),
  )
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Slider" , style: TextStyle(
          fontWeight: FontWeight.bold,
        ),),
      ),
      body: CarouselSlider(
          options: CarouselOptions(
            viewportFraction: 0.8,
            height: 400,
            autoPlay: true,
          ),
        items: [
          "images/1.jpg",
          "images/2.jpg",
          "images/3.jpg",
          "images/4.png",
          "images/5.png",
          "images/6.png",
          "images/7.png",
        ].map((e) {
          return Builder(
            builder: (context) {
              return Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.symmetric(horizontal: 5),
                child: Image.asset(
                  e,
                  fit: BoxFit.cover,
                ),
              );
            },
          );
        }).toList(),

      ),

    );
  }
}
