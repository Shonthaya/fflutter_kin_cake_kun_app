import 'package:fflutter_kin_cake_kun_app/models/cake_shop.dart';
import 'package:flutter/material.dart';

class CakeShopDetailUi extends StatefulWidget {
  CakeShop? cakeShop; // ตัวแปรเก็บข้อมูลร้านเค้กที่ถูกส่งมา

  CakeShopDetailUi({super.key, this.cakeShop}); // Constructor รับข้อมูลร้านเค้ก

  @override
  State<CakeShopDetailUi> createState() => _CakeShopDetailUiState();
}

class _CakeShopDetailUiState extends State<CakeShopDetailUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 157, 17, 7),
        title: Text(
          widget.cakeShop!.name!,
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
