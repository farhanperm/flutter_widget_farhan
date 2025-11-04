import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Layout Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: MovieHomePage(),
    );
  }
}

class MovieHomePage extends StatelessWidget {
  MovieHomePage({super.key});

  final List<String> nowPlaying = [
    'assets/images/freedom.jpeg',
    'assets/images/joker.jpeg',
    'assets/images/prajurit.jpeg',
  ];

  final List<String> trending = [
    'assets/images/pulang.jpeg',
    'assets/images/titanic.jpeg',
    'assets/images/warkop.jpeg',
  ];

  final List<String> popular = [
    'assets/images/prajurit.jpeg',
    'assets/images/freedom.jpeg',
    'assets/images/joker.jpeg',
    'assets/images/pulang.jpeg',
    'assets/images/titanic.jpeg',
    'assets/images/warkop.jpeg',
  ];

  final List<String> topRated = [
    'assets/images/prajurit.jpeg',
    'assets/images/freedom.jpeg',
    'assets/images/joker.jpeg',
    'assets/images/pulang.jpeg',
    'assets/images/titanic.jpeg',
    'assets/images/warkop.jpeg',
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NontonYuk.com'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionTitle('Now Playing'),
            buildCarouselSlider(),

            buildSectionTitle('Trending'),
            buildCardSwiper(),

            buildSection('Popular', popular),
            buildSection('Top Rated', topRated),
          ],
        ),
      ),
    );
  }

  // ===================== SECTIONS =====================

  Widget buildCarouselSlider() {
    return CarouselSlider(
      options: CarouselOptions(
        height: 300,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.8,
      ),
      items: nowPlaying.map((image) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            image,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        );
      }).toList(),
    );
  }

  Widget buildCardSwiper() {
    return SizedBox(
      height: 300,
      child: CardSwiper(
        padding: const EdgeInsets.all(10),
        cardsCount: trending.length,
        cardBuilder: (context, index, percentX, percentY) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              trending[index],
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          );
        },
      ),
    );
  }

  Widget buildSection(String title, List<String> images) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionTitle(title),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(6.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    images[index],
                    width: 100,
                    height: 140,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.redAccent,
        ),
      ),
    );
  }
}