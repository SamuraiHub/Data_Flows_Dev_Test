import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/constants/apiState.dart';
import '../model/products_model.dart';

part 'products_state.freezed.dart';

@freezed
abstract class ProductsState with _$ProductsState {
  factory ProductsState({
    List<ProductsModel>? data,
    String? error,
    ApiState? statusState,
  }) = _ProductsState;
}
