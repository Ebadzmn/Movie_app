import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_application/feature/home/controller/movie_controller.dart';
import 'package:movie_application/feature/home/controller/recommed_controller.dart';
import 'package:movie_application/feature/home/views/screeens/movieDetails_screen.dart';

class recommendSlider extends StatelessWidget {
  recommendSlider({
    super.key,
    required this.recommedController,
  });

  final RecommedController recommedController;
  final MovieController movieController = Get.put(MovieController());

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 220,
        child: Obx(() {
          return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: recommedController.pages.length,
              itemBuilder: (context, index) {
                final page = recommedController.pages[index];
                return GestureDetector(
                    onTap: () {
                      movieController.setSelectedMovie(page);
                      Get.to(() => MoviedetailsScreen());
                    },
                    child: Container(
                      width: 155,
                      height: 231,
                      margin: const EdgeInsets.only(left: 24),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xFF252836)),
                      child: Stack(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  page.image,
                                  height: 160,
                                  width: 155,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(6.0),
                                child: Text(
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  page.title,
                                  style: GoogleFonts.montserrat(
                                      textStyle: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white)),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 7),
                                child: Text(
                                  page.subtitle,
                                  style: GoogleFonts.montserrat(
                                      textStyle: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.grey)),
                                ),
                              ),
                            ],
                          ),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '⭐ ${page.rating}',
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ));
              });
        }));
  }
}
