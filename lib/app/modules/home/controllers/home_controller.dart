import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../config/app_constants.dart';
import '../../../services/coupon_service.dart';
import '../models/menu_item_model.dart';

class HomeController extends GetxController {
  String searchQuery = "";
  String selectedCategory = "All";
  int currentBannerIndex = 0;
  String? scannedTable = AppConstants.defaultTableNumber;

  bool isBannersLoading = true;
  bool isMenuLoading = true;
  List<String> bannerUrls = [];
  List<String> categories = ["All"];
  List<MenuItemModel> allMenuItems = [];
  int pendingOrderCount = 0;

  StreamSubscription<QuerySnapshot>? _bannersSub;
  StreamSubscription<QuerySnapshot>? _menuSub;
  StreamSubscription<QuerySnapshot>? _ordersSub;

  @override
  void onInit() {
    super.onInit();
    _listenBanners();
    _listenMenuItems();
    loadTableNumber();
    CouponService.to.startListeningToOrders();
  }

  Future<void> loadTableNumber() async {
    final prefs = await SharedPreferences.getInstance();
    scannedTable = prefs.getString(AppConstants.prefSelectedTable);
    _listenPendingOrders();
  }

  void _listenBanners() {
    _bannersSub = FirebaseFirestore.instance
        .collection(AppConstants.bannersCollection)
        .snapshots()
        .listen((snapshot) {
      bannerUrls = snapshot.docs.map((doc) => doc['url'].toString()).toList();
      isBannersLoading = false;
      update(['banners']);
    });
  }

  void _listenMenuItems() {
    _menuSub = FirebaseFirestore.instance
        .collection(AppConstants.menuItemCollection)
        .snapshots()
        .listen((snapshot) {
      final Set<String> categorySet = {"All"};
      final List<MenuItemModel> loaded = [];
      for (final doc in snapshot.docs) {
        final data = doc.data();
        categorySet.add((data['category'] ?? '').toString());
        loaded.add(MenuItemModel.fromMap(data));
      }
      categories = categorySet.toList();
      allMenuItems = loaded;
      isMenuLoading = false;
      update(['categories', 'menu_list']);
    });
  }

  void _listenPendingOrders() {
    _ordersSub?.cancel();
    _ordersSub = FirebaseFirestore.instance
        .collection(AppConstants.ordersCollection)
        .where('tableNumber',
            isEqualTo: scannedTable ?? AppConstants.defaultTableNumber)
        .where('status', isEqualTo: AppConstants.statusPending)
        .snapshots()
        .listen((snapshot) {
      pendingOrderCount = snapshot.docs.length;
      update(['notifications']);
    });
  }

  void updateSearchQuery(String value) {
    searchQuery = value;
    update(['menu_list']);
  }

  void selectCategory(String category) {
    selectedCategory = category;
    update(['categories', 'menu_list']);
  }

  void updateBannerIndex(int index) {
    currentBannerIndex = index;
    update(['banner_dots']);
  }

  List<MenuItemModel> get filteredMenuItems {
    return allMenuItems.where((item) {
      final matchesCategory =
          selectedCategory == "All" || item.category == selectedCategory;
      final matchesSearch =
          item.name.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void onClose() {
    _bannersSub?.cancel();
    _menuSub?.cancel();
    _ordersSub?.cancel();
    super.onClose();
  }
}
