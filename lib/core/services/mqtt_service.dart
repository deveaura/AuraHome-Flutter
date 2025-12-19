import 'dart:async';
import 'dart:io';

import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import '../utilities/logger.dart';

/// MQTT service for managing connection, subscriptions, and publishing
class MqttService {
  late MqttServerClient _client;
  final String _serverUrl = 'mqtt.deveaura.com';
  final int _port = 8883;
  final String _username;
  final String _password;
  final String _clientId;

  bool _isConnected = false;
  bool get isConnected => _isConnected;

  final _connectionController = StreamController<bool>.broadcast();
  Stream<bool> get connectionStream => _connectionController.stream;

  final _messageController =
      StreamController<MqttReceivedMessage<MqttMessage>>.broadcast();
  Stream<MqttReceivedMessage<MqttMessage>> get messageStream =>
      _messageController.stream;

  MqttService({
    required String clientId,
    required String username,
    required String password,
  }) : _clientId = clientId,
       _username = username,
       _password = password {
    _initializeClient();
  }

  void _initializeClient() {
    _client = MqttServerClient.withPort(_serverUrl, _clientId, _port);
    _client.logging(on: false);
    _client.setProtocolV311();
    _client.keepAlivePeriod = 20;
    _client.connectTimeoutPeriod = 10000;
    _client.autoReconnect = true; // Enable auto-reconnect for production

    // Enable secure connection for port 8883
    _client.secure = true;
    _client.securityContext = SecurityContext.defaultContext;

    // Accept self-signed certificates (for testing)
    _client.onBadCertificate = (dynamic certificate) => true;

    _client.onDisconnected = _onDisconnected;
    _client.onConnected = _onConnected;
    _client.onSubscribed = _onSubscribed;
  }

  /// Connect to the MQTT broker
  Future<bool> connect() async {
    final connMessage = MqttConnectMessage()
        .authenticateAs(_username, _password)
        .withClientIdentifier(_clientId)
        .keepAliveFor(20)
        .startClean();

    _client.connectionMessage = connMessage;

    try {
      logger.info('MqttService: Connecting to $_serverUrl:$_port...');
      logger.info('MqttService: ClientId: $_clientId, Username: $_username');
      await _client.connect(_username, _password);

      if (_client.connectionStatus!.state == MqttConnectionState.connected) {
        logger.info('MqttService: Connected successfully');
        _isConnected = true;
        _connectionController.add(true);

        // Listen to incoming messages
        _client.updates!.listen((
          List<MqttReceivedMessage<MqttMessage?>>? messages,
        ) {
          if (messages != null && messages.isNotEmpty) {
            for (final message in messages) {
              if (message.payload != null) {
                _messageController.add(
                  message as MqttReceivedMessage<MqttMessage>,
                );
              }
            }
          }
        });

        return true;
      } else {
        logger.severe(
          'MqttService: Connection failed - ${_client.connectionStatus}',
        );
        _isConnected = false;
        _connectionController.add(false);
        return false;
      }
    } on NoConnectionException catch (e) {
      logger.severe('MqttService: No connection exception - $e');
      _client.disconnect();
      _isConnected = false;
      _connectionController.add(false);
      return false;
    } catch (e) {
      logger.severe('MqttService: Connection error - $e');
      _client.disconnect();
      _isConnected = false;
      _connectionController.add(false);
      return false;
    }
  }

  /// Subscribe to a topic
  void subscribe(String topic, {MqttQos qos = MqttQos.atLeastOnce}) {
    if (!_isConnected) {
      logger.warning('MqttService: Cannot subscribe - not connected');
      return;
    }

    logger.info('MqttService: Subscribing to topic: $topic');
    _client.subscribe(topic, qos);
  }

  /// Unsubscribe from a topic
  void unsubscribe(String topic) {
    if (!_isConnected) {
      logger.warning('MqttService: Cannot unsubscribe - not connected');
      return;
    }

    logger.info('MqttService: Unsubscribing from topic: $topic');
    _client.unsubscribe(topic);
  }

  /// Publish a message to a topic
  void publish(
    String topic,
    String payload, {
    MqttQos qos = MqttQos.atLeastOnce,
  }) {
    if (!_isConnected) {
      logger.warning('MqttService: Cannot publish - not connected');
      return;
    }

    final builder = MqttClientPayloadBuilder();
    builder.addString(payload);

    logger.info('MqttService: Publishing to topic: $topic, payload: $payload');
    _client.publishMessage(topic, qos, builder.payload!);
  }

  /// Get messages for a specific topic
  Stream<String> getMessagesForTopic(String topic) {
    return messageStream.where((message) => message.topic == topic).map((
      message,
    ) {
      final payload = message.payload as MqttPublishMessage;
      final payloadString = MqttPublishPayload.bytesToStringAsString(
        payload.payload.message,
      );
      return payloadString;
    });
  }

  /// Disconnect from the broker
  void disconnect() {
    logger.info('MqttService: Disconnecting...');
    _client.disconnect();
    _isConnected = false;
    _connectionController.add(false);
  }

  /// Dispose resources
  Future<void> dispose() async {
    disconnect();
    await _connectionController.close();
    await _messageController.close();
  }

  void _onConnected() {
    logger.info('MqttService: OnConnected callback');
    _isConnected = true;
    _connectionController.add(true);
  }

  void _onDisconnected() {
    logger.warning('MqttService: OnDisconnected callback');
    _isConnected = false;
    _connectionController.add(false);

    if (_client.connectionStatus!.disconnectionOrigin ==
        MqttDisconnectionOrigin.unsolicited) {
      logger.severe('MqttService: Unsolicited disconnection');
      // Could implement reconnection logic here
    }
  }

  void _onSubscribed(String topic) {
    logger.info('MqttService: Subscribed to topic: $topic');
  }
}
