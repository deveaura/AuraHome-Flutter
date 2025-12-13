import '../../../../core/constants/api_urls.dart';
import '../../../../core/services/api_service.dart';
import '../models/device_model/device_model.dart';

abstract class DevicesRemoteDataSource {
  Future<List<DeviceModel>> getDevices();
}

class DevicesRemoteDataSourceImpl implements DevicesRemoteDataSource {
  @override
  Future<List<DeviceModel>> getDevices() async {
    final url = ApiUrls.devices;

    final response = await ApiService.get(url: url);
    final dataList = response.data['data']['devices'] as List;
    return dataList
        .map((deviceJson) => DeviceModel.fromJson(deviceJson))
        .toList();
  }
}
