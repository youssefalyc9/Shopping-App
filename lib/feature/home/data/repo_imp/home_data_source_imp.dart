import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:shopping_app/core/constants/api_constants.dart';
import 'package:shopping_app/feature/home/data/model/category_dto.dart';
import 'package:shopping_app/feature/home/data/model/product_dto.dart';
import 'package:shopping_app/feature/home/domain/repo_interface/home_data_source_interface.dart';

@Injectable(as: HomeDataSourceInterface)
class HomeDataSourceImpl implements HomeDataSourceInterface {
  @override
  Future<CategoryDto> getCategories() async {
    try {
      Uri url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.getCategories}',
      );

      var response = await http.get(
        url,
        headers: {'Authorization': 'Bearer ${ApiConstants.token}'},
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        var json = jsonDecode(response.body);
        return CategoryDto.fromJson(json);
      } else {
        throw Exception('Failed to load categories: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error in getCategories: $e');
    }
  }

  @override
  Future<ProductDto> getProduct() async {
    try {
      Uri url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.getAllProduct}',
      );

      url = url.replace(
        queryParameters: {...url.queryParameters, 'limit': '194'},
      );

      var response = await http.get(
        url,
        headers: {'Authorization': 'Bearer ${ApiConstants.token}'},
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        var json = jsonDecode(response.body);
        return ProductDto.fromJson(json);
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error in getProduct: $e');
    }
  }
}
