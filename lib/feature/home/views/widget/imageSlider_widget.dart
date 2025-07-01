import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_application/feature/home/controller/slider_controller.dart';

class ImageSlider extends StatelessWidget {
  const ImageSlider({
    super.key,
    required this.controller,
  });

  final SliderController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 175,
      child: PageView.builder(
        controller: controller.pageController,
        itemCount: controller.pages.length,
        itemBuilder: (context, index) {
          return Obx(() {
            final Page = controller.pages[index];
            return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black,
                            image: DecorationImage(
                                image: NetworkImage(Page.image),
                                fit: BoxFit.cover)),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 80,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.9),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                          left: 16,
                          bottom: 40,
                          child: Text(
                            Page.title,
                            style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold)),
                          )),
                      Positioned(
                          left: 16,
                          bottom: 20,
                          child: Text(
                            Page.subtitle,
                            style: GoogleFonts.inter(
                                textStyle: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500)),
                          )),
                    ],
                  ),
                ));
          });
        },
      ),
    );
  }
}
