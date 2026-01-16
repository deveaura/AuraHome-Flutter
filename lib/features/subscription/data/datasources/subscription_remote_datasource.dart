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
    final url = ApiUrls.subscriptionPlans;

    final response = await ApiService.get(url: url);
    final data = response.data['data'] as List;
    return data
        .map((e) => SubscriptionPlanModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<SubscriptionModel> getCurrentSubscription() async {
    final url = ApiUrls.currentSubscription;

    final response = await ApiService.get(
      url: url,
      options: Options(
        validateStatus: (status) => status == 200 || status == 404,
      ),
    );
    final data = response.data['data']['subscription'];
    return SubscriptionModel.fromJson(data);
  }

  @override
  Future<List<SubscriptionModel>> getSubscriptionHistory() async {
    final url = ApiUrls.subscriptionHistory;

    final response = await ApiService.get(url: url);
    final data = response.data['data'] as List;
    return data
        .map((e) => SubscriptionModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<String> cancelSubscription(String password) async {
    final url = ApiUrls.cancelSubscription;

    final response = await ApiService.post(
      url: url,
      data: {'password': password},
    );
    return response.data['message'] as String;
  }

  @override
  Future<DeviceLimitModel> checkDeviceLimit() async {
    final url = ApiUrls.deviceLimit;

    final response = await ApiService.get(url: url);
    final data = response.data['data'];
    return DeviceLimitModel.fromJson(data);
  }
}
