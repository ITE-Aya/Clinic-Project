import 'package:get/get.dart';

extension ApplyMiddleware on GetMiddleware{

  List<GetPage> apply(List<GetPage> pages)=>
      pages.map(
              (e) => e.copy(
                middlewares: [...(e.middlewares ?? []),this]
              )
      ).toList();

}