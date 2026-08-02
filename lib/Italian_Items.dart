import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:h2/ProviderClass.dart';
import 'package:h2/cart.dart';
import 'package:h2/main.dart';
import 'package:provider/provider.dart';

class ItalianItems extends StatelessWidget{

  final  List<MenuItem> menuItems= [
    MenuItem(
      name:'GELATO',
      price:700,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Italian%20Food%20Items%2FGelato.png?alt=media&token=997fd945-3959-40c7-a7f7-7d74572dab79',
    ),

    MenuItem(
      name:'LASANGA',
      price:600,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Italian%20Food%20Items%2FLasanga.png?alt=media&token=79bdc3f5-920a-491b-9727-40df3fdd1558',

    ),
    MenuItem(
      name:'PISTO',
      price:800,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Italian%20Food%20Items%2FPisto.png?alt=media&token=8fcd182d-55e3-4e43-bbe8-18095082c1f5',

    ),

    MenuItem(
      name:'TIRAMISU',
      price:1000,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Italian%20Food%20Items%2FTiramisu.png?alt=media&token=98fb3ba6-b46e-4f53-aa4e-3fe8d4e24397',

    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(
          backgroundColor: Colors.pink,
          title: Text("FAST FOOD"),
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

                    Image.network(item.image,height: 180,width: double.infinity,fit: BoxFit.cover,),
                    Container(
                      color: Colors.pink.shade200,
                      child: ListTile(
                        title: Text(item.name,style: TextStyle(fontWeight:FontWeight.bold),),
                        subtitle: Text("RS ${item.price}",style: TextStyle(color: Colors.pink),),

                        trailing: ElevatedButton(onPressed: (){

                          context.read<CartProvider>().addToCart(item);
                          ScaffoldMessenger.of(context).showSnackBar
                            (SnackBar(content: Text("${item.name} : ADDED TO CART"),duration: Duration(seconds: 2)),
                          );

                        }, child: Text("ADD TO CART",style: TextStyle(color: Colors.pink.shade200),),),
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