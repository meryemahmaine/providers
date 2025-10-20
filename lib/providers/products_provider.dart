import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_files/models/product.dart' show Product;

part "products_provider.g.dart";

const List<Product> allProducts = [
  Product(
    id: "1",
    title: "backpack",
    price: 99,
    image: "assets/products/backpack.png",
  ),
  Product(
    id: "2",
    title: "drum",
    price: 49,
    image: "assets/products/drum.png",
  ),
  Product(
    id: "3",
    title: "guitar",
    price: 49,
    image: "assets/products/guitar.png",
  ),
  Product(
    id: "4",
    title: "jeans",
    price: 29,
    image: "assets/products/jeans.png",
  ),
  Product(
    id: "5",
    title: "karati",
    price: 99,
    image: "assets/products/karati.png",
  ),
  Product(
    id: "6",
    title: "shorts",
    price: 49,
    image: "assets/products/shorts.png",
  ),
  Product(
    id: "7",
    title: "skates",
    price: 79,
    image: "assets/products/skates.png",
  ),
  Product(
    id: "8",
    title: "suitcase",
    price: 99,
    image: "assets/products/suitcase.png",
  ),
];


@riverpod
List<Product> products(ref) {
  return allProducts;
}
@riverpod
List<Product>reduceProducts(){
  return allProducts.where((p) => p.price < 50).toList();
}