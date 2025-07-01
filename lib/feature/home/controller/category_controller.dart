import 'package:get/get.dart';

class CategoryController extends GetxController {
  var selectedIndex = 0.obs;

  final Categories = [
    'All',
    'Bollywood',
    'Tollywood',
    'Hollywood',
    'Tamill',
    'Bangla',
    'Telegu',
  ];

  void changeCategory(int index) {
    selectedIndex.value = index;
  }
}
