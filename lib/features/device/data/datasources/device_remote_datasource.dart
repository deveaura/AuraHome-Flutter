import '../../../../core/constants/api_urls.dart';
import '../../../../core/services/api_service.dart';

abstract class DeviceRemoteDataSource {
  Future<void> updateDeviceLocation(int deviceId, String newLocation);
}

class DeviceRemoteDataSourceImpl implements DeviceRemoteDataSource {
  @override
  Future<void> updateDeviceLocation(int deviceId, String newLocation) async {
    final url = ApiUrls.deviceLocation(deviceId);
    final body = {'location': newLocation};

    await ApiService.patch(url: url, data: body);
  }
}
