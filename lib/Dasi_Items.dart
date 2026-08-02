import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:h2/ProviderClass.dart';
import 'package:h2/cart.dart';
import 'package:h2/main.dart';
import 'package:provider/provider.dart';


class Menu extends StatelessWidget{

  final  List<MenuItem> menuItems= [
    MenuItem(
    name:'BIRYANI',
    price:600,
    image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Dasi%20Items%2FBIRYANI.jpeg?alt=media&token=078d5b7c-bd3d-498f-ae87-b889c6885212',
    ),

    MenuItem(
      name:'PARATHA',
      price:500,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Dasi%20Items%2FPARATHA.jpeg?alt=media&token=4ddfda6c-fa36-4178-9dda-605db9bbc0f3',

),
  MenuItem(
      name:'SAAG',
      price:400,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Dasi%20Items%2FSAAG.jpeg?alt=media&token=726037dc-4d03-4082-904c-35fa7a94e3fd',

),

  MenuItem(
      name:'SAMOSA',
      price:700,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Dasi%20Items%2FSamosa.jpeg?alt=media&token=7f0135b5-a4d9-472b-88bf-0e1c196e08c3',

  ),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(
          backgroundColor: Colors.pink,
          title: Text("DESI ITEMS"),
          actions: [
            Stack(
              children: [
                IconButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:(context) => CartScreen(),));
                  }, icon: Icon(Icons.add_shopping_cart)),

                Positioned(
                    right: 6,
                    top: 6,
                    child:Consumer<CartProvider>(

                        builder: (_,cart,__)=>cart.cart.isEmpty?
                            SizedBox():
                            CircleAvatar(
                              radius: 10,
                              backgroundColor: Colors.black,
                              child: Text('${cart.cart.length}',style: TextStyle(fontSize: 12),),
                            )

                    )

                )
              ],
            )
          ],
        ),
        body: Container(
          color: Colors.pink,
          child: ListView.builder(
            itemCount: menuItems.length,
            itemBuilder: (context, index) {
            var item=menuItems[index];
            return Card(
              margin: EdgeInsets.all(12),
              child: Column(
                children: [

                  Image.network(item.image,height: 180,width: double.infinity,

                    fit: BoxFit.cover,),


                Container(
                  color: Colors.pink,
                  child: ListTile(

                    title: Text(item.name,style: TextStyle(fontWeight:FontWeight.bold),),
                    subtitle: Text("RS ${item.price}",style: TextStyle(color: Colors.pink.shade200),),

                    trailing: ElevatedButton(onPressed: (){

                      context.read<CartProvider>().addToCart(item);
                      ScaffoldMessenger.of(context).showSnackBar
                        (SnackBar(content: Text("${item.name} : ADDED TO CART"),duration: Duration(seconds: 2)),
                      );

                    }, child: Text("ADD TO CART",style: TextStyle(color: Colors.pink),),),
                  ),
                )
                ],
              ),
            );
          },),
        )
    );
  }

}