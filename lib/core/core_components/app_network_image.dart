import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';
import '../consts/color_const.dart';

class AppNetworkImage extends StatelessWidget {
  final String url;
  final BoxShape? shape;
  final double? width;
  final BoxFit? fit;
  final bool withOpen;
  const AppNetworkImage(this.url,{super.key, this.shape, this.width, this.fit,this.withOpen = false,});


  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context);
    return GestureDetector(
      onTap: withOpen ? _show : null,
      child: ExtendedImage.network(
        url,
        width: width,
        enableLoadState: true,
        cache: true,
        shape: shape,
        cacheMaxAge: const Duration(seconds: 30),
        fit: fit ?? BoxFit.cover,
        loadStateChanged: (state){
          if(state.extendedImageLoadState == LoadState.failed){
            return LayoutBuilder(
              builder: (context,constrains) {
                return Center(
                    child: Icon(Icons.image_not_supported_outlined,size: constrains.maxWidth*0.2,)
                );
              }
            );
          }
          if(state.extendedImageLoadState == LoadState.loading){
            return Shimmer(
                gradient: LinearGradient(
                    colors: [AppColors.lightGrey,AppColors.white],
                    begin: Alignment.topLeft,
                    end:  Alignment.bottomRight
                ),
                enabled: true,
                child: Container(
                  width: 50,
                  height: 50,
                  color: AppColors.grey,
                )
            );
          }
          return null;
        },
      ),
    );
  }

  void _show(){
    showDialog(context: Get.context!,
        builder: (_)=> Dialog(
          child: Stack(
            children: [
              InteractiveViewer(
                  child: AppNetworkImage(
                    url,
                    width: 95.vmin,
                  )
              ),
              InkWell(
                onTap: Get.back,
                child: CircleAvatar(
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.blue,
                  child: const Icon(Icons.close),
                ),
              ).paddingAll(2.5.vmin),
            ],
          ),
        )
    );
  }
}
