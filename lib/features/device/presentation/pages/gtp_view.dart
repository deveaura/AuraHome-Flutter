part of 'device_page.dart';

class GTPView extends StatefulWidget {
  final Device device;
  final void Function(String)? onLocationUpdated;

  const GTPView({super.key, required this.device, this.onLocationUpdated});

  @override
  State<GTPView> createState() => _GTPViewState();
}

class _GTPViewState extends State<GTPView> {
  bool _hasSubscribed = false;

  @override
  void initState() {
    super.initState();
    // Don't subscribe immediately - wait for MQTT connection
  }

  void _subscribeToSensors() {
    if (_hasSubscribed) return; // Prevent duplicate subscriptions
    _hasSubscribed = true;

    final cubit = context.read<DeviceCubit>();

    // Subscribe to all sensors for this device
    for (final sensor in widget.device.sensors) {
      cubit.subscribeToSensorTopic(
        mqttTopic: sensor.mqttTopic,
        sensorId: sensor.sensorId,
        sensorType: sensor.type,
        unit: sensor.unit,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      buildWhen: (previous, current) => current.maybeWhen(
        mqttConnecting: () => true,
        mqttConnected: () => true,
        sensorReadingReceived: (_, _) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        // Check if MQTT is connected and we have readings
        final isLoading = state.maybeWhen(
          mqttConnecting: () => true,
          mqttConnected: () {
            // Subscribe once MQTT is connected
            if (!_hasSubscribed) {
              _subscribeToSensors();
            }
            // Still loading if no readings yet
            final cubit = context.read<DeviceCubit>();
            return cubit.latestReadings.isEmpty;
          },
          orElse: () => false,
        );

        return Skeletonizer(
          enabled: isLoading,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 24.h),
                _buildCurrentReadingCard(context),
                SizedBox(height: 16.h),
                _buildTemperatureReadingCard(context),
                SizedBox(height: 16.h),
                _buildRecentEventsSection(context),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Builds the current gas reading card with value, unit, status badge and icon
  Widget _buildCurrentReadingCard(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        final cubit = context.read<DeviceCubit>();
        final gasReading = cubit.getLatestReading('gas');

        final gasValue = gasReading?.value ?? 0.0;
        final status = SensorStatus.fromGasReading(gasValue);

        return _buildSensorCard(
          context: context,
          title: AppStrings.currentReading,
          value: gasValue.toInt().toString(),
          unit: gasReading?.unit ?? AppStrings.ppm,
          icon: LucideIcons.flame,
          status: status,
        );
      },
    );
  }

  /// Builds the temperature reading card with value, unit, status badge and icon
  Widget _buildTemperatureReadingCard(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        final cubit = context.read<DeviceCubit>();
        final tempReading = cubit.getLatestReading('temp');

        final tempValue = tempReading?.value ?? 0.0;
        final status = SensorStatus.fromTemperatureReading(tempValue);

        return _buildSensorCard(
          context: context,
          title: AppStrings.temperatureReading,
          value: tempValue.toInt().toString(),
          unit: tempReading?.unit ?? AppStrings.celsiusDegree,
          icon: LucideIcons.thermometer,
          status: status,
        );
      },
    );
  }

  /// Generic method to build a sensor card with reading value, unit, status and icon
  Widget _buildSensorCard({
    required BuildContext context,
    required String title,
    required String value,
    required String unit,
    required IconData icon,
    required SensorStatus status,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: DeviceCardDecoration.build(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildReadingSection(context, title, value, unit),
          _buildStatusSection(context, icon, status),
        ],
      ),
    );
  }

  /// Builds the left section showing the reading label, value and unit
  Widget _buildReadingSection(
    BuildContext context,
    String title,
    String value,
    String unit,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        SizedBox(height: 4.h),
        _buildValueWithUnit(context, value, unit),
      ],
    );
  }

  /// Builds the value and unit display with proper alignment
  Widget _buildValueWithUnit(BuildContext context, String value, String unit) {
    return Skeleton.unite(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            value,
            style: AppStyles.f32w700.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.25,
            ),
          ),
          SizedBox(width: 8.w),
          Padding(
            padding: EdgeInsets.only(bottom: 6.h),
            child: Text(
              unit,
              style: AppStyles.f16w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the right section showing status badge and sensor icon
  Widget _buildStatusSection(
    BuildContext context,
    IconData icon,
    SensorStatus status,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Skeleton.leaf(
          child: StatusBadge(
            text: status.displayText,
            backgroundColor: status.backgroundColor,
            textColor: status.textColor,
          ),
        ),
        SizedBox(height: 8.h),
        Skeleton.leaf(child: _buildIconContainer(context, icon, status)),
      ],
    );
  }

  /// Builds the circular icon container for sensor type
  Widget _buildIconContainer(
    BuildContext context,
    IconData icon,
    SensorStatus status,
  ) {
    return CircularIconContainer(
      icon: icon,
      backgroundColor: status.backgroundColor,
      iconColor: status.backgroundColor,
      size: 56,
      iconSize: 32,
    );
  }

  /// Builds the recent events section showing GTP-related notifications
  Widget _buildRecentEventsSection(BuildContext context) {
    return RecentEventsSection(device: widget.device);
  }
}
