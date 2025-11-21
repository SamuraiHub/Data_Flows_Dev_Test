import 'dart:convert';
import 'package:data_flows_dev_test/features/home/data/model/new_services_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/apiState.dart';
import '../home_data_json.dart';
import '../model/trending_services_model.dart';
import '../model/user_data_model.dart';
import '../state/home_state.dart';
part 'home_api.g.dart';
@riverpod
class HomeApis extends Notifier<HomeState> {
  @override
  HomeState build() {
    return HomeState(statusState: ApiState.initial);
  }

  Future<void> getHomeData() async {
    state = state.copyWith(statusState: ApiState.loading);
    try {
      await Future.delayed(const Duration(seconds: 2));
      final Map<String, dynamic> userDatajson = jsonDecode(HomeJsonData.userData);
      UserDataModel userData = UserDataModel.fromJson(userDatajson);

      final List<dynamic> newServicesjson = jsonDecode(HomeJsonData.newServices);
      List<NewServicesModel> newServices = newServicesjson.map((service) => NewServicesModel.fromJson(service)).toList();

      final List<dynamic> trendingServicesjson = jsonDecode(HomeJsonData.TrendingServices);
      List<TrendingServicesModel> trendingServices = trendingServicesjson.map((service) => TrendingServicesModel.fromJson(service)).toList();

      state = state.copyWith(userData: userData, newServices: newServices, trendingServices: trendingServices, statusState: ApiState.success);
    }
    on Exception catch (e) {
      state = state.copyWith(
          userData: null, newServices: null, trendingServices: null, error: e.toString(), statusState: ApiState.error);
    }
  }
}