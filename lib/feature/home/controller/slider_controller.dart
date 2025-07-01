import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_application/feature/home/models/page_model.dart';

class SliderController extends GetxController {
  final pageController = PageController(viewportFraction: 0.8);

  var pages = <PageItem>[
    PageItem(
      image:
          'https://wpcdn.us-east-1.vip.tn-cloud.net/www.wbbjtv.com/content/uploads/2023/10/q/t/sight-the-movie-poster-horizontal.jpg',
      title: 'Discover Mountains',
      subtitle: 'Explore the highest peaks in the world',
    ),
    PageItem(
      image:
          'https://mb.cision.com/Public/14247/2902071/856b720fb81856ec_org.jpg',
      title: 'Beach Relaxation',
      subtitle: 'Feel the breeze by the seaside',
    ),
    PageItem(
      image:
          'https://m.media-amazon.com/images/I/51BANINoAxL._UF894,1000_QL80_.jpg',
      title: 'City Life',
      subtitle: 'Experience the urban hustle and lights',
    ),
  ].obs;
}
