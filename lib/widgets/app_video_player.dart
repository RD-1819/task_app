// // ignore_for_file: must_be_immutable, deprecated_member_use, await_only_futures, camel_case_types

// import 'dart:ui';

// import 'package:chewie/chewie.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:video_player/video_player.dart';

// import '../constants/app_colors.dart';
// import 'app_loader.dart';

// class appVideoPlayer extends StatefulWidget {
//   String videoUrl;

//   appVideoPlayer({
//     super.key,
//     required this.videoUrl,
//   });

//   @override
//   State<appVideoPlayer> createState() => _appVideoPlayerState();
// }

// class _appVideoPlayerState extends State<appVideoPlayer> {
//   VideoPlayerController? videoPlayerController;
//   ChewieController? chewieController;
//   double maxHeight = Get.height * 0.3;
//   var height;

//   initializeVideo() async {
//     await Future.delayed(
//       const Duration(seconds: 5),
//       () {},
//     );

//     videoPlayerController = await VideoPlayerController.network(widget.videoUrl)
//       ..initialize().then((value) async {
//         if (videoPlayerController!.value.size.height <
//             videoPlayerController!.value.size.width) {
//           height = videoPlayerController!.value.size.height;
//         } else {
//           if (videoPlayerController!.value.size.height > maxHeight) {
//             height = maxHeight;
//           } else {
//             height = videoPlayerController!.value.size.height;
//           }
//         }

//         chewieController = await ChewieController(
//           videoPlayerController: videoPlayerController!,
//           allowPlaybackSpeedChanging: false,
//           looping: true,
//           showOptions: false,
//           fullScreenByDefault: false,
//           allowFullScreen: false,
//           showControls: true,
//           deviceOrientationsOnEnterFullScreen: [
//             DeviceOrientation.portraitUp,
//           ],
//           materialProgressColors: ChewieProgressColors(
//             bufferedColor: AppColors.scaffoldColor.withOpacity(0.7),
//             playedColor: AppColors.white,
//           ),
//           placeholder: const Center(
//             child: CupertinoActivityIndicator(
//               color: AppColors.grey,
//             ),
//           ),
//         );

//         setState(() {});
//       });
//   }

//   @override
//   void initState() {
//     initializeVideo();

//     super.initState();
//   }

//   @override
//   void dispose() {
//     videoPlayerController?.dispose();
//     chewieController?.dispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return videoPlayerController != null &&
//             videoPlayerController!.value.isInitialized
//         ? SizedBox(
//             width: Get.width,
//             child: LayoutBuilder(
//               builder: (context, constraints) {
//                 var offset = 0.0;
//                 var viewRatio = constraints.maxWidth / maxHeight;
//                 var videoRatio = videoPlayerController!.value.size.width /
//                     videoPlayerController!.value.size.height;

//                 if (videoRatio < viewRatio) {
//                   offset =
//                       ((constraints.maxWidth / videoRatio) - maxHeight) / 2;
//                 }

//                 return SizedBox(
//                   height: offset == 0.0 ? null : height,
//                   child: InkWell(
//                     onTap: () {
//                       Get.to(() => FullScreenPlayer(
//                             videoPlayerController: chewieController!,
//                           ));
//                     },
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         SingleChildScrollView(
//                           physics: const NeverScrollableScrollPhysics(),
//                           controller: ScrollController(
//                             initialScrollOffset: offset,
//                             keepScrollOffset: true,
//                           ),
//                           child: AspectRatio(
//                             aspectRatio:
//                                 videoPlayerController!.value.aspectRatio,
//                             child: VideoPlayer(videoPlayerController!),
//                           ),
//                         ),
//                         BackdropFilter(
//                           filter: ImageFilter.blur(
//                             sigmaX: 1.5,
//                             sigmaY: 1.5,
//                           ),
//                           child: Container(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 5.w, vertical: 5.h),
//                             decoration: BoxDecoration(
//                               color: AppColors.scaffoldColor,
//                               shape: BoxShape.circle,
//                               border: Border.all(
//                                 width: 1.w,
//                                 color: AppColors.white.withOpacity(0.4),
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.white.withOpacity(0.15),
//                                   blurRadius: 20.r,
//                                   offset: const Offset(0, 0),
//                                 ),
//                               ],
//                             ),
//                             child: Icon(
//                               CupertinoIcons.play_fill,
//                               size: 18.sp,
//                               color: AppColors.white,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           )
//         : appLoader();
//   }
// }

// class FullScreenPlayer extends StatefulWidget {
//   ChewieController videoPlayerController;

//   FullScreenPlayer({
//     super.key,
//     required this.videoPlayerController,
//   });

//   @override
//   State<FullScreenPlayer> createState() => _FullScreenPlayerState();
// }

// class _FullScreenPlayerState extends State<FullScreenPlayer> {
//   @override
//   void initState() {
//     Future.delayed(
//       const Duration(milliseconds: 600),
//       () {
//         widget.videoPlayerController.play();
//       },
//     );

//     super.initState();
//   }

//   @override
//   void dispose() {
//     widget.videoPlayerController.seekTo(Duration.zero);
//     widget.videoPlayerController.pause();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: AppColors.scaffoldColor,
//         body: Stack(
//           children: [
//             Center(
//               child: Chewie(
//                 controller: widget.videoPlayerController,
//               ),
//             ),
//             Positioned(
//               top: 10.h,
//               left: 24.w,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   InkWell(
//                     onTap: () {
//                       Get.back();
//                     },
//                     child: Icon(
//                       Icons.cancel_outlined,
//                       size: 30.sp,
//                       color: AppColors.white,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
