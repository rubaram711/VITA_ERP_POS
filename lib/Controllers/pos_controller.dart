import 'package:get/get.dart';

import '../../Backend/get_all_poss.dart';
import '../Models/POS/pos_terminal_model.dart';
import '../Models/warehouse_model.dart';
import '../Screens/Home/roles_page.dart';
import 'auth_controller.dart';

class PossController extends GetxController {
  onSelectPos(String posId,Warehouse warehouse) async {
    final auth = Get.find<AuthController>();
    await auth.saveSelectedPos(posId);
    await auth.saveWarehouse(warehouse);
    Get.offAll(() => const RolesPage());
  }

  List<PosTerminal> posList = [];

  bool isPossFetched = false;
  String selectedPosId = '';
  String selectedPosName = '';

  getPossFromBack() async {
    posList = [];
    isPossFetched = false;
    var res = await getAllPos('');
    if (res.isNotEmpty) {
      posList = res;
      posList = posList.reversed.toList();
    }
    isPossFetched = true;
    update();
  }

  setSelectedRoleId(String newValue) {
    selectedPosId = newValue;
    update();
  }

  setSelectedPosName(String newValue) {
    selectedPosName = newValue;
    update();
  }


}
















  // @override 
  //   void onInit() {
  //      // Here you can fetch you product from server
  //      super.onInit();
  //   }

  //   @override 
  //   void onReady() {
  //      super.onReady();
  //   }

  //   @override
  //   void onClose() { 
  //         // Here, you can dispose your StreamControllers
  //         // you can cancel timers
  //         super.onClose();
  //   }

    
    // roles['${selectedId['id']}'].value = 1;














  // var roleAdmin = 0;
  // var roleCashier = 0;

  // void loginAdmin() {
  //   roleAdmin = 1;
  //   update();
  // }

  // void loginCashier() {
  //   roleCashier = 2;
  //   update();
  // }
