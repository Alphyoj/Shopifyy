import 'package:hive/hive.dart';
part 'cart_item.g.dart';

@HiveType(typeId: 1)
class CartItem extends HiveObject {
  @HiveField(0)
  int productId;

  @HiveField(1)
  String title;

  @HiveField(2)
  String image;

  @HiveField(3)
  double price;

  @HiveField(4)
  int qty;

  CartItem({
    required this.productId,
    required this.title,
    required this.image,
    required this.price,
    this.qty = 1,
  });
}
