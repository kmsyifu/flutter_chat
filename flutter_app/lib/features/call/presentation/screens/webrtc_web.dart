// Web implementation of WebRTC classes for conditional import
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

// Export navigator as a global variable for compatibility
final _Navigator navigator = _Navigator();

// RTCVideoView widget for web
Widget RTCVideoView(RTCVideoRenderer renderer, {bool mirror = false, bool objectFit = true}) {
  return Container(
    color: Colors.black,
    child: const Center(
      child: Text(
        'Video Call (Web)',
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    ),
  );
}

// Additional WebRTC classes that might be needed
class RTCSessionDescription {
  final String? sdp;
  final String? type;
  RTCSessionDescription({this.sdp, this.type});
}

class RTCIceCandidate {
  final String? candidate;
  final String? sdpMLineIndex;
  final String? sdpMid;
  RTCIceCandidate({this.candidate, this.sdpMLineIndex, this.sdpMid});
}

// Mock constants
const RTCVideo = {'facingMode': 'user'};
const RTCAudio = {'echoCancellation': true};