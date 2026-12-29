import 'package:material_ui/material_ui.dart';
import 'features/feed/home_page.dart';

void main(){
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: home_page(),
    ),
  );
}