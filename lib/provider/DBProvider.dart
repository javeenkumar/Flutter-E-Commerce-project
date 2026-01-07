
import 'package:ecommerce/DBHelper/DBHelper.dart';
import 'package:flutter/material.dart';

class DBProvider with  ChangeNotifier{

  DBHelper dbHelper;
  DBProvider({required this.dbHelper});

  List<Map<String,dynamic>> _listProduct = [];

  List<Map<String,dynamic>>  get listProduct => _listProduct;

  void getInitialProduct()async{
    _listProduct = await dbHelper.fetchProduct();
    notifyListeners();
  }

  Future<bool> isProductExists(int id) async {
    final db = await dbHelper.init();
    var res = await db.query(
      'cart',
      where: '${DBHelper.COLUMN_PRODUCT_ID} = ?',
      whereArgs: [id],
    );
    return res.isNotEmpty;
  }


  void addProduct(int proid,int price, String name,String desc,String image,{int quantity = 1})async{
    bool check = await dbHelper.addProduct(
        productID: proid,
        productName: name,
        productdesc: desc,
        productImage: image,
        productprice: price,
        productquantity: quantity
    );
    if(check){
      _listProduct = await dbHelper.fetchProduct();
      notifyListeners();
    }
  }

  void UpdateProduct(int id,int quantity)async{
    bool check = await dbHelper.updateProduct(
        id: id,
        productquantity: quantity
    );
    if(check){
      _listProduct = await dbHelper.fetchProduct();
      notifyListeners();
    }
  }

  void deleteProduct(int id)async{
    bool check = await dbHelper.deleteProduct(id: id);
    if(check){
      _listProduct = await dbHelper.fetchProduct();
      notifyListeners();
    }
  }
}