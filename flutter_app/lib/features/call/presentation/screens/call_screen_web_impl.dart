import 'package:askless/index.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/snackbar.dart';
import '../../../../core/widgets/center_content_widget.dart';

enum CallDirection { receivingCall, requestingCall }

class CallScreenArgs {
  final String remoteUserFullName;
  final int remoteUserId;
  final CallDirection callDirection;
  final bool videoCall;
  final ReceivingCall? receivingCall;

  CallScreenArgs({
    required this.remoteUserFullName,
    required this.remoteUserId,
    required this.callDirection,
    required this.videoCall,
    this.receivingCall,
  });
}

class CallScreen extends StatefulWidget {
  static const String route = '/call';

  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  late final CallScreenArgs args;
  bool initialized = false;

  @override
  void didChangeDependencies() {
    if (initialized) return;
    initialized = true;

    assert(ModalRoute.of(context)!.settings.arguments != null,
        "Please, inform the arguments. More info on https://docs.flutter.dev/cookbook/navigation/navigate-with-arguments#4-navigate-to-the-widget");

    args = ModalRoute.of(context)!.settings.arguments! as CallScreenArgs;

    if (kDebugMode) {
      print("CallScreen args: ${args.remoteUserFullName}, videoCall: ${args.videoCall}");
    }

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Call with ${args.remoteUserFullName}'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: CenterContentWidget(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.video_call_outlined,
                size: 120,
                color: Colors.white54,
              ),
              const SizedBox(height: 40),
              Text(
                'Video calls are not supported on web platform',
                style: const TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                'Please use the mobile or desktop app for video calls with ${args.remoteUserFullName}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () {
                  if (args.receivingCall != null) {
                    args.receivingCall!.rejectCall();
                  }
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.call_end),
                label: const Text('Close'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Remove stub classes since they conflict with askless imports