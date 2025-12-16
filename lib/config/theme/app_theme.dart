


import 'package:flutter/material.dart';


// const Color _customColor = Color(0xFF49149F);

const List<Color> _colorThemes = [
   Colors.blue,
   Colors.teal,
   Colors.red,
   Colors.orange,
   Colors.yellow,
   Colors.brown,
];

class AppTheme{
  
  final int selectedColor;

  AppTheme({
     this.selectedColor = 0,
  })
   :assert(selectedColor >= 0 && selectedColor < _colorThemes.length,
            'selectedColor must be between 0 and ${_colorThemes.length - 1}');

  ThemeData theme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[selectedColor],
    );
  }
}