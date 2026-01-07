import 'package:ecommerce/DBHelper/DBHelper.dart';
import 'package:ecommerce/provider/DBProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  var count;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final dbProvider = Provider.of<DBProvider>(context, listen: false);
    dbProvider.getInitialProduct();
    count = dbProvider.listProduct.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 2,
        foregroundColor: Colors.black87,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Consumer<DBProvider>(
              builder: (_, provider, child) {
                final count = provider.listProduct.length;
                return Badge(
                  label: Text(count.toString()),
                  child: const Icon(Icons.shopping_cart),
                );
              },
            ),
          ),
        ],
      ),
      body: Consumer<DBProvider>(
        builder: (ctx, provider, child) {
          List productList = provider.listProduct;
          if (productList.isEmpty) {
            return _emptyCartView();
          } else {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: productList.length,
                    itemBuilder: (ctx, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12.0,
                          vertical: 4,
                        ),
                        child: Card(
                          elevation: 3,
                          child: ListTile(
                            leading: Image.network(
                              productList[index][DBHelper.COLUMN_IMAGE],
                            ),
                            title: Text(
                              productList[index][DBHelper.COLUMN_PRODUCT_NAME],
                            ),
                            subtitle: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '\$ ${productList[index][DBHelper.COLUMN_PRICE]}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        _updateQuantity(
                                          productList[index][DBHelper.COLUMN_ID],
                                          productList[index][DBHelper
                                              .COLUMN_QUANTITY],
                                          -1,
                                        );
                                      },
                                      child: Icon(
                                        Icons.remove_circle_rounded,
                                        color: Colors.red,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      '${productList[index][DBHelper.COLUMN_QUANTITY]}',
                                      style: TextStyle(fontWeight: FontWeight.w600),
                                    ),
                                    SizedBox(width: 8),
                                    InkWell(
                                      onTap: () {
                                        _updateQuantity(
                                          productList[index][DBHelper.COLUMN_ID],
                                          productList[index][DBHelper
                                              .COLUMN_QUANTITY],
                                          1,
                                        );
                                      },
                                      child: Icon(
                                        Icons.add_circle_rounded,
                                        color: Colors.green[400],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            trailing: IconButton(
                              onPressed: () {
                                // context.read<DBProvider>().deleteProduct(
                                //   productList[index][DBHelper.COLUMN_ID],
                                // );
                                showDialog(context: context, builder: (context) => AlertDialog(
                                  title: Text('Delete Product'),
                                  content: Text('Are you sure you want to remove ${productList[index][DBHelper.COLUMN_PRODUCT_NAME]} from your cart?'),
                                  actions: [
                                    TextButton(onPressed: (){
                                      Navigator.pop(context);
                                    }, child: Text('Cancel')),
                                    ElevatedButton(
                                      onPressed: () {
                                        provider.deleteProduct(productList[index][DBHelper.COLUMN_ID]);
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('${productList[index][DBHelper.COLUMN_PRODUCT_NAME]} removed from cart'),
                                            duration: const Duration(seconds: 2),
                                          ),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                      child: const Text('Remove',style: TextStyle(color: Colors.white),),
                                    ),
                                  ],

                                ));
                                // ScaffoldMessenger.of(context).showSnackBar(
                                //   SnackBar(
                                //     content: Text('Product successfully delete'),
                                //     duration: const Duration(seconds: 1),
                                //   ),
                                // );
                              },
                              icon: Icon(Icons.delete, color: Colors.red[400]),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  color: Colors.grey[200],
                  child: _TotalPrice(provider),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _TotalPrice(DBProvider provider){
    double total = provider.listProduct.fold(0, (sum, item) {
      final price = item[DBHelper.COLUMN_PRICE]?.toDouble() ?? 0.0;
      final quantity = item[DBHelper.COLUMN_QUANTITY] ?? 1;
      return sum + (price * quantity);
    });

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Checkout'),
                    content: Text('Your total is \$${total.toStringAsFixed(2)}. Proceed with payment?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Order placed successfully!'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          // Clear cart after successful checkout
                          final provider = Provider.of<DBProvider>(context, listen: false);
                          for (var product in provider.listProduct) {
                            provider.deleteProduct(product[DBHelper.COLUMN_ID]);
                          }
                        },
                        child: const Text('Confirm'),
                      ),
                    ],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Proceed to Checkout',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _updateQuantity(int id, int quantity, int change) {
     int current_quantity = quantity;
     int newqunatity = current_quantity + change;
   if(newqunatity >= 1){
     context.read<DBProvider>().UpdateProduct(id, newqunatity);
   }else{
     return;
   }
  }

  Widget _emptyCartView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey[600]),
          SizedBox(height: 16),
          const Text(
            'Your cart is empty',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8),
          Text(
            'Add some products to get started',
            style: TextStyle(color: Colors.grey[600]),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              'Continue Shopping',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
