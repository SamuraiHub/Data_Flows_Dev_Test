import 'dart:convert';
import 'package:data_flows_dev_test/features/mall/data/model/products_model.dart';
import 'package:data_flows_dev_test/features/mall/data/state/products_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/apiState.dart';
import '../MallJsonData.dart';

part 'products_api.g.dart';
@riverpod
class ProductApis extends Notifier<ProductsState> {
  @override
  ProductsState build() {
    return ProductsState(statusState: ApiState.initial);
  }

  Future<void> getProducts() async {
    state = state.copyWith(statusState: ApiState.loading);
    try {
      await Future.delayed(const Duration(seconds: 2));
      final List<dynamic> json = jsonDecode(mall_data_json.products);

      List<ProductsModel> products = json.map((product) => ProductsModel.fromJson(product))
          .toList();

      state = state.copyWith(data: products, statusState: ApiState.success);
    }
    on Exception catch (e) {
      state = state.copyWith(
          data: [], error: e.toString(), statusState: ApiState.error);
    }
  }
}