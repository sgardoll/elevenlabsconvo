// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:material_ui/material_ui.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/foundation.dart';
import '/custom_code/elevenlabs_sdk_service.dart';

/// Initialize the ElevenLabs SDK Conversation Service
/// Uses the official ElevenLabs Flutter SDK for WebRTC-based conversations
Future<String> initializeConversationService(
  BuildContext context,
  String agentId,
  String endpoint,
) async {
  try {
    if (kDebugMode) {
      debugPrint('Initializing ElevenLabs SDK Conversation Service');
    }

    final service = ElevenLabsSdkService();
    final result =
        await service.initialize(agentId: agentId, endpoint: endpoint);

    if (kDebugMode) {
      debugPrint('Service initialization result: $result');
    }
    return result;
  } catch (e) {
    if (kDebugMode) {
      debugPrint('Error initializing conversation service: $e');
    }
    return 'error: ${e.toString()}';
  }
}
