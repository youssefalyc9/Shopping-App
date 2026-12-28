import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:shopping_app/core/constants/api_constants.dart';
import 'package:shopping_app/core/model/item/product_item_card_dto.dart';
import 'package:shopping_app/feature/product_by_category/domain/repositories/product_by_category_data_source_interface.dart';

@Injectable(as: ProductByCategorySource)
class ProductByCategorySourceImpl implements ProductByCategorySource {
  @override
  Future<List<ProductItemDto>> getProductsByCategory({
    required String slug,
  }) async {
    try {
      Uri url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.getProductsByCategory}$slug?skip=0&limit=10',
      );

      var response = await http.get(
        url,
        headers: {'Authorization': 'Bearer ${ApiConstants.token}'},
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        var json = jsonDecode(response.body);

        List<ProductItemDto> products = (json['list'] as List)
            .map((item) => ProductItemDto.fromJson(item))
            .toList();

        return products;
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error in getProductsByCategory: $e');
    }
  }
}
