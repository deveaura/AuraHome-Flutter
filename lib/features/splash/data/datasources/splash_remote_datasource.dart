import '../../../../core/constants/api_urls.dart';
import '../../../../core/services/api_service.dart';
import '../models/subscription_status_model.dart';

abstract class SplashRemoteDataSource {
  Future<void> checkServerHealth();
  Future<SubscriptionStatusModel> getSubscriptionStatus();
}

class SplashRemoteDataSourceImpl implements SplashRemoteDataSource {
  @override
  Future<void> checkServerHealth() async {
    await ApiService.get(url: ApiUrls.checkServerHealth);
  }

  @override
  Future<SubscriptionStatusModel> getSubscriptionStatus() async {
    final response = await ApiService.get(url: ApiUrls.subscriptionStatus);
    final data = response.data['data'];
    return SubscriptionStatusModel.fromJson(data as Map<String, dynamic>);
  }
}
