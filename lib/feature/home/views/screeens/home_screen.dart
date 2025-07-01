import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_application/feature/home/controller/category_controller.dart';
import 'package:movie_application/feature/home/controller/recommed_controller.dart';
import 'package:movie_application/feature/home/controller/slider_controller.dart';
import 'package:movie_application/feature/home/views/widget/appbarTop_widget.dart';
import 'package:movie_application/feature/home/views/widget/category_slider_widget.dart';
import 'package:movie_application/feature/home/views/widget/customBottomBar.dart';
import 'package:movie_application/feature/home/views/widget/imageSlider_widget.dart';
import 'package:movie_application/feature/home/views/widget/recommendSlider_widget.dart';
import 'package:movie_application/feature/home/views/widget/searchBar_widget.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final SliderController controller = Get.put(SliderController());
  final CategoryController categoryController = Get.put(CategoryController());
  final RecommedController recommedController = Get.put(RecommedController());
  // final ButtomnavigationController buttomnavigationController =
  //     Get.put(ButtomnavigationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const appbarTop(),
              const SizedBox(
                height: 5,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: searchBar(),
              ),
              const SizedBox(
                height: 30,
              ),
              ImageSlider(controller: controller),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                child: Text('Categories',
                    style: GoogleFonts.montserrat(
                      textStyle:
                          const TextStyle(fontSize: 20, color: Colors.white),
                    )),
              ),
              category_slider(categoryController: categoryController),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    child: Text(
                      'Recommend for you',
                      style: GoogleFonts.montserrat(
                          textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ),
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          foregroundColor: const Color(0XFF12CDD9)),
                      onPressed: () {},
                      child: const Text('See All'))
                ],
              ),
              recommendSlider(recommedController: recommedController),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    child: Text(
                      'Popular Movie',
                      style: GoogleFonts.montserrat(
                          textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ),
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          foregroundColor: const Color(0XFF12CDD9)),
                      onPressed: () {},
                      child: const Text('See All'))
                ],
              ),
              recommendSlider(recommedController: recommedController),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Custombottombar(),
    );
  }
}
