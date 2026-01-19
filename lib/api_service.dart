import 'dart:convert';

import 'package:w3_25_rapeephat/product_model.dart';
import 'package:http/http.dart' as http;

class ApiService{
    static Future<List<Product>> fetchProduct() async{
      final response = await   http.get(Uri.parse("https://6964b1ffe8ce952ce1f28c0a.mockapi.io/products"));

      if (response.statusCode == 200){
        final List data = jsonDecode(response.body);
        return data.map((e) => Product.formJson(e)).toList();
      }
      else{
        throw Exception('โหลดไม่สำเร็จ อิอิ');
      }

    }

}