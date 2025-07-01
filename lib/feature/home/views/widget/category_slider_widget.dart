import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_application/feature/home/controller/category_controller.dart';

class category_slider extends StatelessWidget {
  const category_slider({
    super.key,
    required this.categoryController,
  });

  final CategoryController categoryController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categoryController.Categories.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () => categoryController.changeCategory(index),
              child: Obx(() {
                final isSelect =
                    categoryController.selectedIndex.value == index;
                return Container(
                  width: 100,
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: isSelect
                          ? const Color(0xFF252836)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [
                      Text(categoryController.Categories[index],
                          style: GoogleFonts.montserrat(
                            textStyle: TextStyle(
                                color: isSelect
                                    ? const Color(0XFF12CDD9)
                                    : Colors.white),
                          )),
                    ],
                  ),
                );
              }),
            );
          }),
    );
  }
}
