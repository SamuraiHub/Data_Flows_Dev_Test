import 'package:data_flows_dev_test/features/home/data/model/user_data_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/constants/apiState.dart';
import '../model/new_services_model.dart';
import '../model/trending_services_model.dart';
part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    UserDataModel? userData,
    List<NewServicesModel>? newServices,
    List<TrendingServicesModel>? trendingServices,
    String? error,
    ApiState? statusState,
  }) = _HomeState;
}