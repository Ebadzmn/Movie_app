import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_application/feature/home/controller/buttomNavigation_controller.dart';

class Custombottombar extends StatelessWidget {
  Custombottombar({super.key});
  final BottomNavController controller = Get.put(BottomNavController());

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {'icon': Icons.home, 'label': 'Home'},
      {'icon': Icons.search, 'label': 'Search'},
      {'icon': Icons.favorite, 'label': 'Favorites'},
      {'icon': Icons.person, 'label': 'Profile'},
    ];
    return Obx(() => Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: const BoxDecoration(color: Color(0xFF1F1D2B)),
          child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(items.length, (index) {
                final isSelect = controller.selectedIndex.value == index;
                return GestureDetector(
                  onTap: () => controller.changeTab(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(
                      horizontal: isSelect ? 16 : 0,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                        color: isSelect
                            ? const Color(0xFF252836)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(30)),
                    child: Row(
                      children: [
                        Icon(
                          items[index]['icon'],
                          color:
                              isSelect ? const Color(0XFF12CDD9) : Colors.grey,
                        ),
                        if (isSelect)
                          const SizedBox(
                            width: 8,
                          ),
                        if (isSelect)
                          Text(
                            items[index]['label'],
                            style: const TextStyle(
                                color: Color(0XFF12CDD9),
                                fontWeight: FontWeight.bold),
                          )
                      ],
                    ),
                  ),
                );
              })),
        ));
  }
}
