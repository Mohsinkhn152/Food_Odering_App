import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:h2/Payment.dart';
import 'package:h2/ProviderClass.dart';
import 'package:h2/main.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget{



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("MY CART"),
      ),
      body: Consumer<CartProvider>(
          
          builder: (context,cart,child){
            if(cart.cart.isEmpty){
              return Center(child: Text("CART IS EMPTY",style: TextStyle(fontSize: 13),),);
            }
            return Column(
              children: [
                
                Expanded(
                    child: ListView.builder(
                      itemCount: cart.cart.length,
                      itemBuilder: (context, index) {
                  var cartItem=cart.cart[index];
                  
                  return Column(
                    children: [
                      ListTile(
                        leading: Image.network(cartItem.item.image,width: 50,height: 50,fit: BoxFit.cover,),
                      title: Text(cartItem.item.name),
                        subtitle: Text("Rs ${cartItem.item.price}"),
                        trailing: Text("Rs ${cartItem.item.price*cartItem.qty}"),

                      ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(onPressed: (){
                              cart.DecreaseQuantity(index);
                            }, icon:Icon(Icons.remove_circle_outline)),
                            Text("${cartItem.qty}"),
                            IconButton(onPressed: (){
                              cart.IncreaseQuantity(index);
                            }, icon:Icon(Icons.add_circle_outline)),


                          ],
                        ),

                      ]
                  );


                },
                    ),

                ),
                Container(
                  padding: EdgeInsets.all(20),
                  color: Colors.pink.shade900,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total :",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
                      Text("RS ${cart.total}",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
                     ElevatedButton(onPressed:(){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentScreen(),));
                     }, child: Text("PAY BILL",style: TextStyle(fontSize: 23,color: Colors.black),))
                    ],
                  ),
                )
              ],
            );
          })
    );
  }

}