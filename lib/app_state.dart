import 'package:material_ui/material_ui.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _endpoint = await secureStorage.getString('ff_endpoint') ?? _endpoint;
    });
    await _safeInitAsync(() async {
      _isSignedUrlExpired =
          await secureStorage.getBool('ff_isSignedUrlExpired') ??
              _isSignedUrlExpired;
    });
    await _safeInitAsync(() async {
      _cachedSignedUrl = await secureStorage.getString('ff_cachedSignedUrl') ??
          _cachedSignedUrl;
    });
    await _safeInitAsync(() async {
      _signedUrlExpirationTime =
          await secureStorage.read(key: 'ff_signedUrlExpirationTime') != null
              ? DateTime.fromMillisecondsSinceEpoch(
                  (await secureStorage.getInt('ff_signedUrlExpirationTime'))!)
              : _signedUrlExpirationTime;
    });
    await _safeInitAsync(() async {
      _elevenLabsAgentId =
          await secureStorage.getString('ff_elevenLabsAgentId') ??
              _elevenLabsAgentId;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  List<dynamic> _conversationMessages = [];
  List<dynamic> get conversationMessages => _conversationMessages;
  set conversationMessages(List<dynamic> value) {
    _conversationMessages = value;
  }

  void addToConversationMessages(dynamic value) {
    conversationMessages.add(value);
  }

  void removeFromConversationMessages(dynamic value) {
    conversationMessages.remove(value);
  }

  void removeAtIndexFromConversationMessages(int index) {
    conversationMessages.removeAt(index);
  }

  void updateConversationMessagesAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    conversationMessages[index] = updateFn(_conversationMessages[index]);
  }

  void insertAtIndexInConversationMessages(int index, dynamic value) {
    conversationMessages.insert(index, value);
  }

  String _lastAudioResponse = '';
  String get lastAudioResponse => _lastAudioResponse;
  set lastAudioResponse(String value) {
    _lastAudioResponse = value;
  }

  String _wsConnectionState = 'disconnected';
  String get wsConnectionState => _wsConnectionState;
  set wsConnectionState(String value) {
    _wsConnectionState = value;
  }

  bool _isRecording = false;
  bool get isRecording => _isRecording;
  set isRecording(bool value) {
    _isRecording = value;
  }

  String _endpoint = '';
  String get endpoint => _endpoint;
  set endpoint(String value) {
    _endpoint = value;
    secureStorage.setString('ff_endpoint', value);
  }

  void deleteEndpoint({bool resetState = false}) {
    if (resetState) {
      _endpoint = '';
    }
    secureStorage.delete(key: 'ff_endpoint');
  }

  bool _isSignedUrlExpired = false;
  bool get isSignedUrlExpired => _isSignedUrlExpired;
  set isSignedUrlExpired(bool value) {
    _isSignedUrlExpired = value;
    secureStorage.setBool('ff_isSignedUrlExpired', value);
  }

  void deleteIsSignedUrlExpired({bool resetState = false}) {
    if (resetState) {
      _isSignedUrlExpired = false;
    }
    secureStorage.delete(key: 'ff_isSignedUrlExpired');
  }

  String _cachedSignedUrl = '';
  String get cachedSignedUrl => _cachedSignedUrl;
  set cachedSignedUrl(String value) {
    _cachedSignedUrl = value;
    secureStorage.setString('ff_cachedSignedUrl', value);
  }

  void deleteCachedSignedUrl({bool resetState = false}) {
    if (resetState) {
      _cachedSignedUrl = '';
    }
    secureStorage.delete(key: 'ff_cachedSignedUrl');
  }

  DateTime? _signedUrlExpirationTime;
  DateTime? get signedUrlExpirationTime => _signedUrlExpirationTime;
  set signedUrlExpirationTime(DateTime? value) {
    _signedUrlExpirationTime = value;
    value != null
        ? secureStorage.setInt(
            'ff_signedUrlExpirationTime', value.millisecondsSinceEpoch)
        : secureStorage.remove('ff_signedUrlExpirationTime');
  }

  void deleteSignedUrlExpirationTime({bool resetState = false}) {
    if (resetState) {
      _signedUrlExpirationTime = null;
    }
    secureStorage.delete(key: 'ff_signedUrlExpirationTime');
  }

  bool _isInConversation = false;
  bool get isInConversation => _isInConversation;
  set isInConversation(bool value) {
    _isInConversation = value;
  }

  bool _isAgentSpeaking = false;
  bool get isAgentSpeaking => _isAgentSpeaking;
  set isAgentSpeaking(bool value) {
    _isAgentSpeaking = value;
  }

  String _lastUserTranscript = '';
  String get lastUserTranscript => _lastUserTranscript;
  set lastUserTranscript(String value) {
    _lastUserTranscript = value;
  }

  String _lastAgentResponse = '';
  String get lastAgentResponse => _lastAgentResponse;
  set lastAgentResponse(String value) {
    _lastAgentResponse = value;
  }

  double _lastVadScore = 0.0;
  double get lastVadScore => _lastVadScore;
  set lastVadScore(double value) {
    _lastVadScore = value;
  }

  String _lastSignedUrl = '';
  String get lastSignedUrl => _lastSignedUrl;
  set lastSignedUrl(String value) {
    _lastSignedUrl = value;
  }

  String _elevenLabsAgentId = '';
  String get elevenLabsAgentId => _elevenLabsAgentId;
  set elevenLabsAgentId(String value) {
    _elevenLabsAgentId = value;
    secureStorage.setString('ff_elevenLabsAgentId', value);
  }

  void deleteElevenLabsAgentId({bool resetState = false}) {
    if (resetState) {
      _elevenLabsAgentId = '';
    }
    secureStorage.delete(key: 'ff_elevenLabsAgentId');
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async {
    final value = await read(key: key);
    return value == null ? null : value == 'true';
  }

  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        // Lists are stored as JSON. Older versions stored CSV, which never
        // starts with `["` because CSV quotes any field containing a quote.
        if (result == '[]' || result.startsWith('["')) {
          return (jsonDecode(result) as List).map((e) => e.toString()).toList();
        }
        return const CsvToListConverter(shouldParseNumbers: false)
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: jsonEncode(value));
}
