import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:vita_pos/Models/Sessions/sessions_model.dart';

import '../Backend/Sessions/get_open_session_id.dart';
import '../Backend/Sessions/get_sessions.dart';




class SessionController extends GetxController {
  int selectedTabIndex = 0;
  TextEditingController searchInSessionsController = TextEditingController();

  var currentSessionId='';
  bool isTheirOpenedSession=false;
  setIsTheirOpenedSession(bool newVal){
    isTheirOpenedSession=newVal;
    update();
  }
  getCurrentOpenSessionId() async {
    var session=await getOpenSessionId();
    if(session['success'] == true && session['data']!=null){
      currentSessionId= '${session['data']['id']}';
      isTheirOpenedSession=true;
      update();
    }else{
      currentSessionId= '';
      isTheirOpenedSession=false;
      update();
    }
  }

  List<Session> sessionsList = [];
  bool isLoading = false;
  var hasMore = true;
  int currentPage=1;
  bool isSessionsFetched = false;



  getSessionsFromBack() async {

    print('start');
    if (isLoading || !hasMore) return;

    isLoading = true;
    print('start222');


    final p = await getAllSessions(
      searchInSessionsController.text,
      currentPage,
    );
    final newItems = p.map((e) => Session.fromJson(e)).toList();

    if (newItems.isNotEmpty) {
      sessionsList.addAll(newItems);

      currentPage++;

      if (newItems.length < 20) {
        hasMore = false;
      }
    } else {
      hasMore = false;
    }

    isLoading = false;
    isSessionsFetched = true;
    update();
  }


  setSelectedTabIndex(int val){
     selectedTabIndex = val;
     update();
  }

}
