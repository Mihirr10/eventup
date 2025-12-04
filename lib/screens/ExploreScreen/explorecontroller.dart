import 'package:eventup/model/categorymodel.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ExploreController extends GetxController {
  var selectedCategory = 'All'.obs;

  final categories = <CategoryItem>[
    CategoryItem(name: 'All', icon: Icons.bolt),
    CategoryItem(name: 'Events'),
    CategoryItem(name: 'Collection'),
    CategoryItem(name: 'Organization'),
    CategoryItem(name: 'Culture'),
  ].obs;

  void selectCategory(String name) {
    selectedCategory.value = name;
  }
}
