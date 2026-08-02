import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:h2/main.dart';

class CartProvider with ChangeNotifier{
  List<CartItem> _cart=[];

  List<CartItem> get cart=>_cart;

  int get total=>_cart.fold(0, (sum,e)=>sum+e.item.price*e.qty);

  void addToCart(MenuItem item){
    int index=_cart.indexWhere((e)=>e.item.name==item.name);

    if(index!=-1){
      _cart[index].qty++;

    }else{
      _cart.add(CartItem(item: item, qty: 1));
    }
    notifyListeners();
  }

void IncreaseQuantity(int index){
    cart[index].qty++;
    notifyListeners();
}
void DecreaseQuantity(int index){
    if(cart[index].qty>1){
      cart[index].qty--;
    }else{
      cart.removeAt(index);
    }
   notifyListeners();
}

  void clearCart(){
    _cart.clear();
    notifyListeners();
  }

}