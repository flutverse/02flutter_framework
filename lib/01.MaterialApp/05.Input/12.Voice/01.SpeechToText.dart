import 'package:material_ui/material_ui.dart';
import 'package:speech_to_text/speech_to_text.dart';

void main() => runApp(const SpeechToTextPracticeApp());

class SpeechToTextPracticeApp extends StatelessWidget {
  const SpeechToTextPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: SpeechToTextPracticePage(),
    );
  }
}

class SpeechToTextPracticePage extends StatefulWidget {
  const SpeechToTextPracticePage({super.key});

  @override
  State<SpeechToTextPracticePage> createState() =>
      _SpeechToTextPracticePageState();
}

class _SpeechToTextPracticePageState extends State<SpeechToTextPracticePage> {
  final SpeechToText _speech = SpeechToText();

  bool _speechAvailable = false;
  String _recognizedWords = '';
  String _status = 'Initializing';
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeSpeech();
  }

  Future<void> _initializeSpeech() async {
    try {
      final available = await _speech.initialize(
        onStatus: (status) {
          if (!mounted) return;
          setState(() => _status = status);
        },
        onError: (error) {
          if (!mounted) return;
          setState(() => _errorMessage = error.errorMsg);
        },
      );

      if (!mounted) return;

      setState(() {
        _speechAvailable = available;
        _status = available ? 'Ready' : 'Speech recognition unavailable';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    }
  }

  Future<void> _startListening() async {
    if (!_speechAvailable || _speech.isListening) return;

    setState(() {
      _recognizedWords = '';
      _errorMessage = null;
    });

    try {
      await _speech.listen(
        onResult: (result) {
          if (!mounted) return;
          setState(() => _recognizedWords = result.recognizedWords);
        },
        listenOptions: SpeechListenOptions(
          partialResults: true,
          cancelOnError: true,
          listenMode: ListenMode.dictation,
          listenFor: const Duration(seconds: 30),
          pauseFor: const Duration(seconds: 3),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    }
  }

  Future<void> _stopListening() async {
    await _speech.stop();
  }

  Future<void> _cancelListening() async {
    await _speech.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final isListening = _speech.isListening;

    return Scaffold(
      appBar: AppBar(title: const Text('SpeechToText Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Status: $_status'),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.teal),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SingleChildScrollView(
                  child: Text(
                    _recognizedWords.isEmpty
                        ? 'Tap the microphone and speak...'
                        : _recognizedWords,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: !_speechAvailable || isListening
                      ? null
                      : _startListening,
                  icon: const Icon(Icons.mic),
                  label: const Text('Start'),
                ),
                OutlinedButton.icon(
                  onPressed: isListening ? _stopListening : null,
                  icon: const Icon(Icons.stop),
                  label: const Text('Stop'),
                ),
                TextButton(
                  onPressed: isListening ? _cancelListening : null,
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. SpeechToText instance application session-এ একবার তৈরি করা হয়েছে।
2. initialize() device speech recognition initialize করে; success হলে true return করে।
3. onStatus listening/notListening/done status update করে।
4. onError recognition error message দেয়।
5. listen() speech recognition session শুরু করে।
6. SpeechListenOptions listen duration, pause, locale ও recognition mode configure করে।
7. onResult partial/final recognized text দেয়।
8. stop() current session stop করে; cancel() session cancel করে।
9. UI isListening state অনুযায়ী Start/Stop/Cancel button enable করে।
10. SpeechToText initialize সফল না হলে listen call করা হয় না।

================================================================================
🇧🇩 3. LEARNING TOPIC – SPEECH TO TEXT
================================================================================

📌 SpeechToText কী?
   - speech_to_text external plugin; device/browser speech recognition service ব্যবহার করে voice-কে text-এ convert করে।
   - এটি Widget নয়; SpeechToText controller-like service object।
   - Intended use short commands, phrases ও intermittent recognition; continuous always-on transcription নয়।

📌 Important lifecycle:
   1. App session-এ initialize() একবার call করো।
   2. initialize() true return না করলে listen ব্যবহার করো না।
   3. listen() একেকটি recognition session শুরু করে।
   4. onResult partial/final text update করে।
   5. Session complete হলে stop/cancel lifecycle handle করো।
   6. onStatus ও onError callback monitor করো।
   7. Device/network/OS recognition time limit impose করতে পারে।
   8. Android-এ short pause-এর পরে recognition stop হতে পারে।
   9. Browser support browser/vendor অনুযায়ী ভিন্ন।
   10. Password/health/financial-এর মতো sensitive speech recognition-এ পাঠিও না।

📌 শেখার লক্ষ্য:
   - SpeechToText initialize/listen/stop/cancel flow বোঝা।
   - SpeechListenOptions configure করা।
   - Partial/final results handle করা।
   - Locale selection ও permission configuration বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SPEECHTOTEXT
================================================================================

📌 Package:

speech_to_text: ^7.4.0

📌 Import:

import 'package:speech_to_text/speech_to_text.dart';

📌 Constructor:

SpeechToText()

📌 Important methods:

1. initialize({
     SpeechErrorListener? onError,
     SpeechStatusListener? onStatus,
     dynamic debugLogging = false,
     Duration finalTimeout = defaultFinalTimeout,
     List<SpeechConfigOption>? options,
   }) → Future<bool>

   - Speech recognition service initialize করে।
   - সফল হলে true return করে।
   - একবার সফল initialize করার পর একই app session-এ পুনরায় initialize প্রয়োজন নেই।

2. listen({
     SpeechResultListener? onResult,
     SpeechSoundLevelChange? onSoundLevelChange,
     SpeechListenOptions? listenOptions,
     ...
   }) → Future

   - Recognition session start করে।
   - onResult recognized text দেয়।

3. stop() → Future<void>
   - Current recognition session stop করে।

4. cancel() → Future<void>
   - Current session cancel করে; result discard হতে পারে।

5. changePauseFor(Duration pauseFor) → void
   - Active listening session-এর pause timeout update করে।

6. locales() → Future<List<LocaleName>>
   - Installed recognition locales দেয়।

6. systemLocale() → Future<LocaleName?>
   - Device default speech locale দেয়।

7. hasPermission → bool
   - Microphone/speech permission state।

8. isAvailable → bool
   - Speech recognition available কি না।

9. isListening → bool
   - Currently listening কি না।

10. isNotListening → bool
    - Currently listening নয় কি না।

11. hasError → bool
    - Last operation-এ error হয়েছে কি না।

12. hasRecognized → bool
    - Current listen session-এ words recognized হয়েছে কি না।

13. lastError → SpeechRecognitionError?
    - Last recognition error।

14. lastStatus → String
    - Last recognition status।

15. lastRecognizedWords → String
    - Last recognized text।

16. lastSoundLevel → double
    - Last microphone sound level।

================================================================================
🇧🇩 4.1 SPEECHLISTENOPTIONS – SESSION CONFIGURATION
================================================================================

SpeechListenOptions({
  dynamic cancelOnError = false,
  dynamic partialResults = true,
  dynamic onDevice = false,
  ListenMode listenMode = ListenMode.confirmation,
  dynamic sampleRate = 0,
  dynamic autoPunctuation = false,
  dynamic enableHapticFeedback = false,
  Duration? pauseFor,
  Duration? listenFor,
  String? localeId,
  List<String>? contextualPhrases,
})

1. cancelOnError → bool
   - Permanent error হলে session auto cancel।

2. partialResults → bool
   - Interim/partial text callback enable করে।

3. onDevice → bool
   - Device-local recognition attempt; unavailable হলে session fail হতে পারে।

4. listenMode → ListenMode
   - Recognition engine-এর expected speech type।

5. sampleRate → int
   - Platform-specific audio sample rate option।

6. autoPunctuation → bool
   - Supported platform-এ punctuation automatically add করে।

7. enableHapticFeedback → bool
   - Supported platform-এ haptic feedback enable করে।

8. pauseFor → Duration?
   - Speech pause-এর maximum duration।

9. listenFor → Duration?
   - Maximum listen duration।

10. localeId → String?
    - Recognition locale identifier।

11. contextualPhrases → List<String>?
    - Recognition context hints, supported platform-এ।

📌 listen() পুরোনো আলাদা listenFor/pauseFor/localeId ইত্যাদি parameters deprecated করেছে;
   নতুন code-এ SpeechListenOptions ব্যবহার করো।

================================================================================
🇧🇩 4.2 LISTENMODE – ENUM
================================================================================

1. ListenMode.confirmation
   - Short confirmation/command phrases; default।

2. ListenMode.dictation
   - Longer spoken text/sentences।

3. ListenMode.search
   - Search terms/phrases।

4. ListenMode.deviceDefault
   - Device default recognition intent।

================================================================================
🇧🇩 4.3 SPEECHRECOGNITIONRESULT – IMPORTANT PROPERTIES
================================================================================

1. recognizedWords → String
   - Recognized text।

2. finalResult → bool
   - Final result কি না; false হলে partial result।

3. alternates → List<SpeechRecognitionWords>
   - Alternative recognition candidates, যেখানে available।

4. confidence → double
   - Recognition confidence, platform support অনুযায়ী।

📌 Partial result বারবার update হতে পারে; finalResult true হলে current recognition result final।

================================================================================
🇧🇩 4.4 SPEECHRECOGNITIONERROR / LOCALE
================================================================================

📌 SpeechRecognitionError:

1. errorMsg → String
   - Error message/code।

2. permanent → bool
   - Error permanent কি না।

📌 LocaleName:

1. localeId → String
   - Locale identifier; যেমন en_US।

2. name → String
   - Human-readable locale name।

📌 SpeechStatusListener:
   - Status strings: listening, notListening, done।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SpeechToText
   - Recognition service instance।

2. SpeechListenOptions
   - Per-session options।

3. SpeechRecognitionResult
   - Recognized text/result data।

4. SpeechRecognitionError
   - Recognition error information।

5. LocaleName
   - Available language/locale information।

6. ListenMode
   - Recognition mode enum।

7. SpeechErrorListener
   - Error callback typedef।

8. SpeechStatusListener
   - Status callback typedef।

9. SpeechResultListener
   - Result callback typedef।

10. SpeechSoundLevelChange
    - Input sound level callback typedef।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Initialize once

final speech = SpeechToText();

final available = await speech.initialize(
  onStatus: (status) => debugPrint(status),
  onError: (error) => debugPrint(error.errorMsg),
);

📌 B. Start listening

await speech.listen(
  onResult: (result) {
    debugPrint(result.recognizedWords);
  },
  listenOptions: SpeechListenOptions(
    partialResults: true,
    listenMode: ListenMode.dictation,
  ),
);

📌 C. Stop/cancel

await speech.stop();
await speech.cancel();

📌 D. Choose language

final locales = await speech.locales();
final systemLocale = await speech.systemLocale();

// Use a selected LocaleName.localeId:
await speech.listen(
  onResult: onResult,
  listenOptions: SpeechListenOptions(
    localeId: systemLocale?.localeId,
  ),
);

📌 E. On-device recognition

SpeechListenOptions(
  onDevice: true,
  listenMode: ListenMode.dictation,
);

📌 F. Sound level

await speech.listen(
  onResult: onResult,
  onSoundLevelChange: (level) {
    // Update a microphone level indicator.
  },
);

📌 G. Android setup
   - AndroidManifest.xml-এ android.permission.RECORD_AUDIO যোগ করো।
   - Target SDK 30+ হলে queries-এ android.speech.RecognitionService intent যোগ করো।

📌 H. iOS/macOS setup
   - Info.plist-এ NSSpeechRecognitionUsageDescription যোগ করো।
   - Info.plist-এ NSMicrophoneUsageDescription যোগ করো।
   - macOS entitlements-এ audio-input permission configure করো।

📌 I. Platform notes
   - Android/iOS/macOS/Web supported।
   - Windows speech support partial/beta depending on package version।
   - Linux speech recognition supported নয়।
   - Web support only selected browsers।

📌 J. Privacy
   - Speech recognition may use network services.
   - onDevice true only when device supports local recognition.
   - Password/health/financial sensitive speech process করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================

- SpeechToText
- SpeechListenOptions
- SpeechRecognitionResult
- SpeechRecognitionError
- LocaleName
- ListenMode
- SpeechConfigOption
- SpeechErrorListener
- SpeechStatusListener
- SpeechResultListener
- SpeechSoundLevelChange

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and initialize speech recognition.
2. Speak a short sentence and display partial results.
3. Stop and cancel listening separately.
4. Show listening/notListening/done status.
5. Display recognition errors.
6. Load available locales and select one.
7. Use ListenMode.search and ListenMode.dictation.
8. Set listenFor and pauseFor durations.
9. Test onDevice recognition where supported.
10. Explain why speech_to_text is not intended for continuous always-on transcription.

================================================================================
*/
