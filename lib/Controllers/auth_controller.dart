import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:vita_pos/Models/Auth/login_model.dart';
import 'package:vita_pos/Models/warehouse_model.dart';

import '../Models/Auth/user_model.dart';
import '../Models/RolesAndPermissions/roles.dart';
import '../Screens/Authorization/sign_up_screen.dart';
import '../Services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  final Rxn<User> user = Rxn<User>();
  final RxnString token = RxnString();


  @override
  void onInit() {
    super.onInit();
    _loadFromStorage();
  }

  void _loadFromStorage() {
    token.value = _authService.token;
    user.value = _authService.user;
  }

  /// Called after successful login
  void loginSuccess(AccountData data) {
    _authService.saveLogin(data);
    token.value = data.token;
    user.value = data.user;
  }

  void logout() {
    _authService.logout();
    token.value = null;
    user.value = null;
    user.value = null;
    Get.offAll(() => const SignInScreen());
  }

  bool get isLoggedIn => token.value != null;

  bool get isManualExchangeRate {
    return user.value?.company?.exchangeRateMode == 'MANUAL';
  }

  bool get isHasGarage {
    return user.value?.company?.hasGarage ?? false;
  }

  int get companyId {
    return user.value?.companyId ?? 0;
  }


  final box = GetStorage();


  bool get hasSelectedPos =>
      box.read('selected_pos_id') != null;

  bool get hasSelectedRole =>
      box.read('selected_role_id') != null;

  Warehouse? get warehouse {
    final data = box.read('warehouse');
    if (data == null) return null;
    return Warehouse.fromJson(Map<String, dynamic>.from(data));
  }

  Future<void> saveWarehouse(Warehouse warehouse) async {
    await box.write('warehouse', warehouse.toJson());
  }

  Future<void> saveSelectedPos(String id) async {
    await box.write('selected_pos_id', id);
  }

  Future<void> saveSelectedRole(String id) async {
    await box.write('selected_role_id', id);
  }

  Future<void> clearSelections() async {
    await box.remove('selected_pos_id');
    await box.remove('selected_role_id');
  }

  // Future<void> logout() async {
  //   await box.erase();
  //   Get.offAll(() => const SignInScreen());
  // }

  List<RoleModel> get userRoles {
    return user.value?.roles ?? [];
  }
}
