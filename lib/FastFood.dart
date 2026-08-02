import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:h2/ProviderClass.dart';
import 'package:h2/cart.dart';
import 'package:h2/main.dart';
import 'package:provider/provider.dart';

class FastFoodMenu extends StatelessWidget{

  final  List<MenuItem> menuItems= [
    MenuItem(
      name:'BURGER',
      price:500,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Fast%20Food%20Items%2FBurger.jpeg?alt=media&token=e5251f27-8acb-41af-9828-9e2718d92754',
    ),

    MenuItem(
      name:'CHOWMIN',
      price:450,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Fast%20Food%20Items%2FChowmin.jpeg?alt=media&token=8c31910d-7361-4c58-9bc2-c1e591d1f8f1',

    ),
    MenuItem(
      name:'PASTA',
      price:400,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Fast%20Food%20Items%2FPasta.jpeg?alt=media&token=855e888d-71dc-48a9-9be5-bcc97fedf294',

    ),

    MenuItem(
      name:'PIZZA',
      price:650,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/Fast%20Food%20Items%2FPizza.jpeg?alt=media&token=1bbf4238-5484-4ba3-b45b-4484e9c328cf',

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