import 'package:get/get.dart';

import '../data_state/data_state.dart';
import '../handler/handler.dart';

abstract class LoadMultipleDataController extends GetxController {

  int get count => callApi.length;
  
  late final List<DataState> _dataStates;

  List<DataStatus> get statuses => _dataStates.map((e) => e.status).toList();
  List<String> get error => _dataStates.map((e) => e.message).toList();
  get data => _dataStates.map((e) => e.data).toList();
  List<DataState> get states => _dataStates;

  void loadData(int i) async{
    _dataStates[i] = const DataState(
        status: DataStatus.loading
    );
    update();
    _dataStates[i] = await handle(callApi[i]);
    _dataStates[i].fold(onFail,onSuccess);
    update();
  }

  List<Future Function()> get callApi;

  @override
  void onInit() {
    super.onInit();
    _dataStates = List.generate(
        count, (index) => const DataState(status: DataStatus.loading));
  }
  @override
  void onReady() {
    super.onReady();
    for(int i = 0 ; i < count ; i++) {
      loadData(i);
    }
  }

  void onFail(String error){}

  void onSuccess(data){}

}