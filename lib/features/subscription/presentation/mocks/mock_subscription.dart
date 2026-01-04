part of '../pages/subscription_page.dart';

final _mockSubscription = Subscription(
  id: 1,
  plan: _mockPlans[1],
  planName: 'Premium Plan',
  startsAt: DateTime.now().subtract(const Duration(days: 30)),
  endsAt: DateTime.now(),
  status: 'expired',
  pricePaid: 19.99,
  pricePaidFormatted: '\$19.99',
  paymentMethod: 'Credit Card',
  isActive: false,
  isExpired: true,
  daysRemaining: 0,
  createdAt: DateTime.now().subtract(const Duration(days: 30)),
);

final _mockPlans = [
  SubscriptionPlan(
    id: 1,
    name: 'Basic Plan',
    description: 'Good for starters',
    price: 9.99,
    priceFormatted: '\$9.99',
    periodDays: 30,
    maxDevices: 1,
    isActive: true,
    createdAt: DateTime.now(),
  ),
  SubscriptionPlan(
    id: 2,
    name: 'Premium Plan',
    description: 'Best value',
    price: 19.99,
    priceFormatted: '\$19.99',
    periodDays: 30,
    maxDevices: 5,
    isActive: true,
    createdAt: DateTime.now(),
  ),
];

final _mockHistory = [_mockSubscription];

const _mockDeviceLimit = DeviceLimit(canAddDevice: true, remainingSlots: 2);
