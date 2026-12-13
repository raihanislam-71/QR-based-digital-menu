class AppConstants {
  AppConstants._();

  // Firestore collections
  static const String bannersCollection = 'banners';
  static const String menuItemCollection = 'manu_item';
  static const String ordersCollection = 'orders';
  static const String couponsCollection = 'coupons';
  static const String userCouponsCollection = 'user_coupons';

  // Order statuses (must match backend/admin spelling)
  static const String statusPending = 'panding';
  static const String statusAccepted = 'accepted';

  // Coupon statuses
  static const String couponAvailable = 'available';
  static const String couponUsed = 'used';

  // SharedPreferences keys
  static const String prefSelectedTable = 'selected_table';
  static const String prefDeviceUserId = 'device_user_id';
  static const String defaultTableNumber = '1';
  static const String defaultGuestId = 'default_guest';

  // Messaging topics
  static const String fcmAllUsersTopic = 'all_users';
}
