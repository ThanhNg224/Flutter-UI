import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';
// import 'package:push_notification/fullApps/flixv2/utils/common_widgets.dart';
import 'package:video_player/video_player.dart';

class VideoComponent extends StatefulWidget {
  final String? videoTitle;

  VideoComponent({this.videoTitle});

  @override
  State<VideoComponent> createState() => VideoComponentState();
}

class VideoComponentState extends State<VideoComponent> {
  ValueNotifier<VideoPlayerValue?> currentPosition = ValueNotifier(null);
  VideoPlayerController? videoPlayerController;
  late Future<void> futureController;

  startVideo() {
    videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.videoTitle!));
    futureController = videoPlayerController!.initialize().catchError((error) {
      // toast("Error initializing video player: $error");
    });
  }

  @override
  void initState() {
    super.initState();
    startVideo();
    videoPlayerController!.addListener(
      () {
        if (videoPlayerController!.value.isInitialized) {
          currentPosition.value = videoPlayerController!.value;
        }
      },
    );
  }

  @override
  void dispose() {
    videoPlayerController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: futureController,
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting)
          return Transform.scale(
              scale: 0.25, child: CircularProgressIndicator());
        else if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasError) {
            return Text(
              'Error loading video: ${snapshot.error}',
              style: boldTextStyle(size: 16),
            );
          }
          return GestureDetector(
            child: Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: VideoPlayer(
                    videoPlayerController!,
                  ),
                ),
                CircleAvatar(
                  backgroundColor: Colors.black12,
                  radius: 20,
                  child: IconButton(
                    icon: Icon(videoPlayerController!.value.isPlaying
                        ? Icons.pause_circle_filled_outlined
                        : Icons.play_arrow_rounded),
                    onPressed: () {
                      setState(() {
                        if (videoPlayerController!.value.isPlaying) {
                          videoPlayerController!.pause();
                        } else {
                          videoPlayerController!.play();
                        }
                      });
                    },
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Container(
                    height: 4,
                    width: MediaQuery.of(context).size.width - 64,
                    decoration: BoxDecoration(
                      color: context.cardColor,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                )
              ],
            ),
          );
        } else {
          return Text(
            'Loading...',
            style: boldTextStyle(
              size: 16,
            ),
          );
        }
      },
    );
  }
} /**/
