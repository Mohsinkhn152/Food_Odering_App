import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:h2/Dasi_Items.dart';
import 'package:h2/ProviderClass.dart';
import 'package:h2/cart.dart';
import 'package:h2/main.dart';
import 'package:provider/provider.dart';

class Chinese extends StatelessWidget{

  final  List<MenuItem> menuItems= [
    MenuItem(
      name:'Chicken Fried Rice',
      price:1000,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/ChineseItems%2FChicken%20Fried%20Rice.jpeg?alt=media&token=703484ce-c0b1-470a-9046-9a8187f09f6a',
    ),

    MenuItem(
      name:'La Zi Ji',
      price:800,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/ChineseItems%2FLa%20Zi%20Ji.jpg?alt=media&token=1e5c2034-8e38-4f67-993f-f76d7440e07d',

    ),
    MenuItem(
      name:'Quick Noodless',
      price:450,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/ChineseItems%2FQuick%20Noodles.jpeg?alt=media&token=01756bac-ebf3-47be-ba10-39f3af973c81',

    ),

    MenuItem(
      name:'Woulton Soup',
      price:700,
      image:'https://firebasestorage.googleapis.com/v0/b/h2project-1611f.firebasestorage.app/o/ChineseItems%2FWounton%20Soup.jpeg?alt=media&token=74d51194-6a61-4c73-a6f0-5045f274eb3f',

    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text("Chinese Items"),
        actions: [
          Stack(
            children: [
              IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen(),));
              }, icon: Icon(Icons.shopping_cart)),

              Positioned(
                  right: 6,
                  top: 6,
                  child:Consumer<CartProvider>(
                      builder:(_,cart,__)=>cart.cart.isEmpty?
                  SizedBox():
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: Colors.black,
                            child: Text("${cart.cart.length}",style: TextStyle(fontSize: 12),),)
                  ) )
            ],
          )
        ],
      ),
      body:Container(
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