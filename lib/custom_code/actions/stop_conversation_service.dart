// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_util.dart';
// Imports other custom actions
import 'package:material_ui/material_ui.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/foundation.dart';
import '/custom_code/elevenlabs_sdk_service.dart';

Future stopConversationService() async {
  try {
    // Get the singleton instance and dispose of it
    final service = ElevenLabsSdkService();
    await service.dispose();

    // Update FFAppState to reflect disconnected state
    FFAppState().update(() {
      FFAppState().wsConnectionState = 'disconnected';
      FFAppState().isRecording = false;
      FFAppState().elevenLabsAgentId = '';
      FFAppState().conversationMessages = [];
    });

    if (kDebugMode) {
      debugPrint('Conversation service stopped and disposed successfully');
    }
  } catch (e) {
    if (kDebugMode) {
      debugPrint('Error stopping conversation service: $e');
    }

    // Still update state even if there was an error
    FFAppState().update(() {
      FFAppState().wsConnectionState = 'error: ${e.toString()}';
      FFAppState().isRecording = false;
    });
  }
}
