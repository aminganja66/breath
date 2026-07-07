import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Fixed method ordering used to assign a stable pastel color pair to each
/// breathing method, matching the order they appear in on the home grid.
const List<String> methodPaletteOrder = [
  'box_breathing',
  'four_seven_eight',
  'wim_hof',
  'anapanasati',
  'nadi_shodhana',
  'coherent_breathing',
];

int paletteIndexForMethod(String id) {
  final index = methodPaletteOrder.indexOf(id);
  return index == -1 ? 0 : index;
}

Color methodBackground(String id) =>
    AppColors.methodBackgrounds[paletteIndexForMethod(id) %
        AppColors.methodBackgrounds.length];

Color methodAccent(String id) =>
    AppColors.methodAccents[paletteIndexForMethod(id) %
        AppColors.methodAccents.length];
