import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';


class VideoCallScreen extends StatelessWidget {
  final String userID;
  final String userName;
  final String roomID;

  const VideoCallScreen({
    super.key,
    required this.userID,
    required this.userName,
    required this.roomID,
  });

  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltCall(
      appID: 348457924, // Fill in the appID that you get from ZEGOCLOUD Admin Console.
      appSign: "d2aab23048b0ecbb677841fb845137e3279f83a5f29d46f04fe9b1a655ed33bd", // Fill in the appSign that you get from ZEGOCLOUD Admin Console.
      userID: userID,
      userName: userName,
      callID: roomID,
      // You can also use groupVideo/groupVoice/oneOnOneVoice to make more types of calls.
      config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
    );
  }
}
