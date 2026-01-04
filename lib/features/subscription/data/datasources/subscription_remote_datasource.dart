import 'package:dio/dio.dart';

import '../../../../core/constants/api_urls.dart';
import '../../../../core/services/api_service.dart';
import '../models/device_limit_model/device_limit_model.dart';
import '../models/subscription_model/subscription_model.dart';
import '../models/subscription_plan_model/subscription_plan_model.dart';

abstract class SubscriptionRemoteDataSource {
  Future<List<SubscriptionPlanModel>> getAvailablePlans();
  Future<SubscriptionModel> getCurrentSubscription();
  Future<List<SubscriptionModel>> getSubscriptionHistory();
  Future<String> cancelSubscription(String password);
  Future<DeviceLimitModel> checkDeviceLimit();
}

class SubscriptionRemoteDataSourceImpl implements SubscriptionRemoteDataSource {
  @override
  Future<List<SubscriptionPlanModel>> getAvailablePlans() async {
    final response = await ApiService.get(url: ApiUrls.subscriptionPlans);
    final data = response.data['data'] as List;
    return data
        .map((e) => SubscriptionPlanModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<SubscriptionModel> getCurrentSubscription() async {
    final response = await ApiService.get(
      url: ApiUrls.currentSubscription,
      options: Options(
        validateStatus: (status) => status == 200 || status == 404,
      ),
    );
    final data = response.data['data']['subscription'];
    return SubscriptionModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<List<SubscriptionModel>> getSubscriptionHistory() async {
    final response = await ApiService.get(url: ApiUrls.subscriptionHistory);
    final data = response.data['data'] as List;
    return data
        .map((e) => SubscriptionModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<String> cancelSubscription(String password) async {
    final response = await ApiService.post(
      url: ApiUrls.cancelSubscription,
      data: {'password': password},
    );
    return response.data['message'] as String;
  }

  @override
  Future<DeviceLimitModel> checkDeviceLimit() async {
    final response = await ApiService.get(url: ApiUrls.deviceLimit);
    final data = response.data['data'];
    return DeviceLimitModel.fromJson(data as Map<String, dynamic>);
  }
}
