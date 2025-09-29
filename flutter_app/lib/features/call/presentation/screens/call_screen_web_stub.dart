// Web stub for WebRTC functionality
// This file provides empty implementations for web platform to avoid compilation errors

import 'dart:html' as html;
import 'package:flutter/material.dart';

class RTCVideoRenderer {
  Future<void> initialize() async {}
  void dispose() {}
  set srcObject(dynamic object) {}
}

class RTCPeerConnection {
  static Future<RTCPeerConnection> createPeerConnection(Map<String, dynamic> configuration) async {
    return RTCPeerConnection();
  }

  Future<void> addStream(dynamic stream) async {}
  Future<void> setLocalDescription(dynamic description) async {}
  Future<void> setRemoteDescription(dynamic description) async {}
  Future<void> addCandidate(dynamic candidate) async {}
  Future<dynamic> createOffer(Map<String, dynamic> constraints) async => null;
  Future<dynamic> createAnswer(Map<String, dynamic> constraints) async => null;
  void close() {}

  Function(dynamic)? onAddStream;
  Function(dynamic)? onIceCandidate;
  Function(dynamic)? onConnectionState;
}

class MediaStream {
  List<dynamic> getVideoTracks() => [];
  List<dynamic> getAudioTracks() => [];
  void dispose() {}
  void addTrack(dynamic track, {bool? addToNative}) {}
}

class _Navigator {
  final _MediaDevices mediaDevices = _MediaDevices();
}

class _MediaDevices {
  Future<MediaStream> getUserMedia(Map<String, dynamic> constraints) async {
    return MediaStream();
  }
}

final _Navigator navigator = _Navigator();

// RTCVideoView widget stub for web
Widget RTCVideoView(RTCVideoRenderer renderer) {
  return Container(
    color: Colors.black,
    child: const Center(
      child: Text(
        'Video Call',
        style: TextStyle(color: Colors.white),
      ),
    ),
  );
}