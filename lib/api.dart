import 'package:dio/dio.dart';
import 'package:flutter_nhom5/model/product.dart';

class API{
  Future<List<Product>> getAllProducts() async {
    var dio= Dio();
    await dio.request('https://fakestoreapi.com/products');
    var response = await dio.get('https://fakestoreapi.com/products');
    List<Product> ls =[];
    if(response.statusCode == 200){
      List data =response.data;
     ls = data.map((x)=>Product.fromJson(x)).toList();
    } else{ 
      ('Lỗi kết nối API');
      }
      return ls;
  }
   
}
var test_api = API();