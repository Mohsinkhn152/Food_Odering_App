import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:h2/SeLect_food_type.dart';
import 'package:h2/Dasi_Items.dart';
import 'package:h2/ProviderClass.dart';
import 'package:h2/Splash_screen.dart';
import 'package:h2/firebase_options.dart';

import 'package:provider/provider.dart';

void main()async{
  WidgetsFlutterBinding();
await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
      ChangeNotifierProvider(create: (_)=>CartProvider(),

    child:  App()),

  );
}
class App extends StatefulWidget{

  @override
  State<App> createState() => AppState();
}

class AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     title: "RESTURENT APP",
     debugShowCheckedModeBanner: false,
     theme: ThemeData(
       primarySwatch: Colors.pink
     ),
     home: SplashScreen(),
   );
  }
  }
  class Homepage extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return Scaffold(

      );
    }
  }
  class MenuItem {
    final String name;
    final int price;
    final String image;

    MenuItem({
      required this.name, required this.price, required this.image
    });
  }
  class CartItem{
  final MenuItem item;
  int qty;
  CartItem({
  required this.item,required this.qty
  });
  }




