import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vita_pos/Controllers/auth_controller.dart';
import 'package:vita_pos/Locale_Memory/save_user_info_locally.dart';
import 'package:vita_pos/Models/RolesAndPermissions/roles.dart';

import '../../Backend/Roles/select_role.dart';
import '../../Backend/Sessions/get_open_session_id.dart';
import '../../Controllers/home_controller.dart';
import '../../Controllers/role_controller.dart';
import '../Authorization/logout.dart';
import '../MobileScreens/mobile_home.dart';
import '../Sessions/sessions_options.dart';
import 'home_page.dart';
import '../../const/colors.dart';

class RolesPage extends StatelessWidget {
  const RolesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 0.0,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(right: 30.0),
              child: LogoutBtn(),
            )
          ],
        ),
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(vertical: 200),
        child: GetBuilder<AuthController>(
            init: AuthController(),
            builder: (controller) {
              return ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.userRoles.length,
                itemBuilder: (context, index) {
                  return ReusableRoleCard(role:controller.userRoles[index]);
                },
              );
            }),
      ),
    );
  }
}

class ReusableRoleCard extends StatefulWidget {
  const ReusableRoleCard({super.key, required this.role});
  final RoleModel role;

  @override
  State<ReusableRoleCard> createState() => _ReusableRoleCardState();
}

class _ReusableRoleCardState extends State<ReusableRoleCard> {
  bool isHover = false;
  HomeController homeController=Get.find();
  // getInfoFromPref() async {
  //   String name = await getNameFromPref();
  //   var company = await getCompanyNameFromPref();
  //   homeController.companyName=company;
  //   var posName = await getPosTerminalNameFromPref();
  //   homeController.posName=posName;
  //   homeController.useName=name;
  //   var companySubjectToVat=await getCompanySubjectToVatFromPref();
  //   homeController.companySubjectToVat=companySubjectToVat;
  //   var vat=getCompanyVatFromPref();
  //   homeController.vat='$vat';
  // }
  @override
  Widget build(BuildContext context) {
    return GetBuilder<RoleController>(
        init: RoleController(),
        builder: (controller) {
          return
            Column(
              children: [
                Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        color: isHover ? Primary.primary : Colors.grey[500]),
                    margin: const EdgeInsets.all(10),
                    width:300,//homeController.isMobile.value? MediaQuery.sizeOf(context).width * 0.5:MediaQuery.sizeOf(context).width * 0.25,
                    height: 60,
                    child: InkWell(
                      onHover: (value) {
                        setState(() {
                          isHover = value;
                        });
                      },
                      onTap: () async {
                        controller.onSelectRole('${widget.role.id}');
                        var name = widget.role.name.toString();
                        controller.setSelectedRoleName(name);
                        controller.setSelectedRoleId('${widget.role.id}');
                        var res = await selectRole(controller.selectedRoleName);
                        // if(res['success'] == true){
                        if(true){
                          // getInfoFromPref();
                          await saveRoleIdInfoLocally(controller.selectedRoleId);
                          await saveRoleNameInfoLocally(controller.selectedRoleName);
                          var currentSessionId = '';
                          var session = await getOpenSessionId();
                          if (session['success'] == true && session['data']!=null) {
                            currentSessionId = '${session['data']['id']}';
                          }
                          if (currentSessionId == '') {
                            // ignore: use_build_context_synchronously
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(
                                    builder: (BuildContext context) {
                                      return const SessionsOptions();
                                    }));
                          } else {
                            if(!homeController.isMobile.value){
                            // ignore: use_build_context_synchronously
                              Navigator.pushReplacement(context,
                                  MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return const HomePage();
                                      }));
                            }else{
                              Navigator.pushReplacement(context,
                                  MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return const MobileHomePage();
                                      }));
                            }
                          }
                        }
                      },
                      child: Center(
                        child: Text(
                          widget.role.name??'',
                          style: TextStyle(
                              fontSize: 20,
                              color: isHover ? Colors.white : Colors.black),
                        ),
                      ),
                    )),
              ],
            );
        });
  }
}
