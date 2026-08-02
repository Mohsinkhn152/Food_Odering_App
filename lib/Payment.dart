import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:h2/ProviderClass.dart';
import 'package:h2/main.dart';
import 'package:provider/provider.dart';

enum PayMethod { cash, card, wallet }

class PaymentScreen extends StatefulWidget {
  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PayMethod selectedMethod = PayMethod.cash;


  var cardNumber = TextEditingController();
  var cardName = TextEditingController();
  var expiry = TextEditingController();
  var cvv = TextEditingController();


  var walletNumber = TextEditingController();


  var address = TextEditingController();

  bool isPlacingOrder = false;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text("CHECKOUT"),
        centerTitle: true,
      ),
      body: cart.cart.isEmpty
          ? Center(child: Text("YOUR CART IS EMPTY"))
          : SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("ORDER SUMMARY"),
            Card(
              child: Column(
                children: cart.cart.map((cartItem) {
                  return ListTile(
                    title: Text(cartItem.item.name),
                    subtitle: Text("Qty: ${cartItem.qty}"),
                    trailing:
                    Text("Rs ${cartItem.item.price * cartItem.qty}"),
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total",
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  Text("Rs ${cart.total}",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink)),
                ],
              ),
            ),

            _sectionTitle("DELIVERY ADDRESS"),
            TextField(
              controller: address,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: "House #, Street, City",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 20),
            _sectionTitle("PAYMENT METHOD"),
            _buildPaymentOption(
              method: PayMethod.cash,
              label: "Cash on Delivery",
              icon: Icons.money,
            ),
            _buildPaymentOption(
              method: PayMethod.card,
              label: "Credit / Debit Card",
              icon: Icons.credit_card,
            ),
            _buildPaymentOption(
              method: PayMethod.wallet,
              label: "JazzCash / Easypaisa",
              icon: Icons.account_balance_wallet,
            ),

            SizedBox(height: 12),
            if (selectedMethod == PayMethod.card) _buildCardForm(),
            if (selectedMethod == PayMethod.wallet) _buildWalletForm(),

            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: isPlacingOrder
                    ? null
                    : () => _placeOrder(context, cart),
                child: isPlacingOrder
                    ? SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : Text(
                  "PLACE ORDER  •  Rs ${cart.total}",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.pink),
      ),
    );
  }

  Widget _buildPaymentOption({
    required PayMethod method,
    required String label,
    required IconData icon,
  }) {
    return Card(
      color: selectedMethod == method ? Colors.pink.shade50 : null,
      child: RadioListTile<PayMethod>(
        value: method,
        groupValue: selectedMethod,
        activeColor: Colors.pink,
        onChanged: (value) {
          setState(() {
            selectedMethod = value!;
          });
        },
        title: Row(
          children: [
            Icon(icon, color: Colors.pink),
            SizedBox(width: 10),
            Text(label),
          ],
        ),
      ),
    );
  }

  Widget _buildCardForm() {
    return Column(
      children: [
        TextField(
          controller: cardName,
          decoration: InputDecoration(
            labelText: "Name on Card",
            border:
            OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: cardNumber,
          keyboardType: TextInputType.number,
          maxLength: 16,
          decoration: InputDecoration(
            labelText: "Card Number",
            counterText: "",
            border:
            OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: expiry,
                decoration: InputDecoration(
                  labelText: "MM/YY",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: cvv,
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 3,
                decoration: InputDecoration(
                  labelText: "CVV",
                  counterText: "",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWalletForm() {
    return TextField(
      controller: walletNumber,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        labelText: "Mobile Wallet Number (03XXXXXXXXX)",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _placeOrder(BuildContext context, CartProvider cart) async {

    if (address.text.trim().isEmpty) {
      _showMessage("Please enter a delivery address");
      return;
    }
    if (selectedMethod == PayMethod.card) {
      if (cardNumber.text.trim().length != 16 ||
          cardName.text.trim().isEmpty ||
          expiry.text.trim().isEmpty ||
          cvv.text.trim().length != 3) {
        _showMessage("Please fill in valid card details");
        return;
      }
    }
    if (selectedMethod == PayMethod.wallet &&
        walletNumber.text.trim().length < 10) {
      _showMessage("Please enter a valid wallet number");
      return;
    }

    setState(() => isPlacingOrder = true);

    try {
      String methodLabel = selectedMethod == PayMethod.cash
          ? "Cash on Delivery"
          : selectedMethod == PayMethod.card
          ? "Card"
          : "JazzCash/Easypaisa";

      String uid = FirebaseAuth.instance.currentUser?.uid ?? "guest";

      await FirebaseFirestore.instance.collection("Orders").add({
        "uid": uid,
        "items": cart.cart
            .map((c) => {
          "name": c.item.name,
          "price": c.item.price,
          "qty": c.qty,
        })
            .toList(),
        "total": cart.total,
        "paymentMethod": methodLabel,
        "address": address.text.trim(),
        "status": "pending",
        "createdAt": FieldValue.serverTimestamp(),
      });

      // Simulate a short processing delay for card/wallet payments
      if (selectedMethod != PayMethod.cash) {
        await Future.delayed(Duration(seconds: 1));
      }

      cart.clearCart();

      if (!mounted) return;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text("ORDER PLACED 🎉"),
          content: Text(
              "Your order has been placed successfully.\nPayment method: $methodLabel"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // back out of checkout
              },
              child: Text("OK"),
            ),
          ],
        ),
      );
    } catch (ex) {
      _showMessage("Something went wrong: ${ex.toString()}");
    } finally {
      if (mounted) setState(() => isPlacingOrder = false);
    }
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: Duration(seconds: 2)),
    );
  }
}