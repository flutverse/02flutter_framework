import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

void main() => runApp(const PathProviderPracticeApp());

class PathProviderPracticeApp extends StatelessWidget {
  const PathProviderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: PathProviderPracticePage(),
    );
  }
}

class PathProviderPracticePage extends StatefulWidget {
  const PathProviderPracticePage({super.key});

  @override
  State<PathProviderPracticePage> createState() =>
      _PathProviderPracticePageState();
}

class _PathProviderPracticePageState extends State<PathProviderPracticePage> {
  String? _documentsPath;
  String? _temporaryPath;
  String? _savedFilePath;
  String? _errorMessage;
  bool _isLoading = false;

  Future<void> _loadDirectoriesAndSaveFile() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final documentsDirectory = await getApplicationDocumentsDirectory();
      final temporaryDirectory = await getTemporaryDirectory();

      final file = File(
        '${documentsDirectory.path}${Platform.pathSeparator}sample.txt',
      );

      await file.writeAsString(
        'This file was created in the application documents directory.',
      );

      if (!mounted) return;

      setState(() {
        _documentsPath = documentsDirectory.path;
        _temporaryPath = temporaryDirectory.path;
        _savedFilePath = file.path;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Path Provider Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            FilledButton(
              onPressed: _isLoading ? null : _loadDirectoriesAndSaveFile,
              child: Text(_isLoading ? 'Loading...' : 'Get directories & save file'),
            ),
            const SizedBox(height: 20),
            _PathResult(label: 'Documents', path: _documentsPath),
            _PathResult(label: 'Temporary', path: _temporaryPath),
            _PathResult(label: 'Saved file', path: _savedFilePath),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
          ],
        ),
      ),
    );
  }
}

class _PathResult extends StatelessWidget {
  const _PathResult({required this.label, required this.path});

  final String label;
  final String? path;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(label),
        subtitle: SelectableText(path ?? 'Not loaded'),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. path_provider package platform-specific app directories-এর path দেয়।
2. getApplicationDocumentsDirectory() app documents Directory return করে।
3. getTemporaryDirectory() temporary Directory return করে।
4. Directory.path absolute directory path দেয়।
5. dart:io File দিয়ে ওই directory-তে file create করা হয়েছে।
6. Platform.pathSeparator platform-specific path separator দেয়।
7. writeAsString() text file create/write করে।
8. Async operation-এর পরে mounted check করা হয়েছে।
9. Directory/file I/O error try/catch দিয়ে handle করা হয়েছে।
10. Path result SelectableText-এ দেখানো হয়েছে যাতে copy করা যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – PATH_PROVIDER
================================================================================

📌 path_provider কী?
   - External Flutter plugin; app-এর জন্য common filesystem directories locate করে।
   - এটি Widget নয়; asynchronous top-level functions provide করে।
   - Android, iOS, Linux, macOS ও Windows support করে।
   - Web platform support করে না।

📌 Important directory purposes:
   1. Temporary: short-lived/cache-like temporary files।
   2. Application Support: app support/configuration data।
   3. Application Documents: user-generated/app documents।
   4. Application Cache: regeneratable cache data।
   5. Library: iOS/macOS application library data।
   6. Downloads: platform downloads directory, যেখানে supported।
   7. External Storage: Android-specific external storage locations।

📌 Important:
   1. Functions Future<Directory> বা nullable Directory/List return করে।
   2. Returned path absolute path।
   3. Directory path পাওয়া মানেই application permission ছাড়াই যেকোনো location access সম্ভব নয়।
   4. App-private directories-এর জন্য broad storage permission সাধারণত প্রয়োজন হয় না।
   5. Cache/temporary data OS remove করতে পারে; important data সেখানে রাখবে না।
   6. Documents/support data app uninstall হলে সাধারণত app data-এর সঙ্গে remove হয়।
   7. Downloads/external storage availability platform-dependent।
   8. Path separator manually hardcode না করে Platform.pathSeparator বা path package ব্যবহার করো।
   9. File I/O-এর জন্য dart:io ব্যবহার করা হয়; এটি Flutter Web-এ available নয়।
   10. Plugin path return করে; file create/read/write করতে dart:io File/Directory লাগে।

📌 শেখার লক্ষ্য:
   - App directory types বোঝা।
   - get*Directory functions ব্যবহার করা।
   - Directory/File API দিয়ে data save করা।
   - Platform support ও storage lifecycle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PATH PROVIDER FUNCTIONS
================================================================================

📌 Package:

path_provider: ^2.1.6

📌 Import:

import 'package:path_provider/path_provider.dart';

1. getTemporaryDirectory() → Future<Directory>
   - Temporary directory return করে।
   - Cache/temporary files-এর জন্য।

2. getApplicationSupportDirectory() → Future<Directory>
   - App support files/configuration-এর directory।
   - Android/iOS/Linux/macOS/Windows।

3. getApplicationDocumentsDirectory() → Future<Directory>
   - User-generated/app documents-এর directory।
   - Android/iOS/Linux/macOS/Windows।

4. getApplicationCacheDirectory() → Future<Directory>
   - Application cache directory।
   - Cache data regeneratable হওয়া উচিত।

5. getLibraryDirectory() → Future<Directory>
   - iOS/macOS application Library directory।
   - অন্য platform-এ supported নয়।

6. getDownloadsDirectory() → Future<Directory?>
   - User downloads directory; platform implementation null return করতে পারে।

7. getExternalStorageDirectory() → Future<Directory?>
   - Android external storage directory।
   - Android-specific।

8. getExternalCacheDirectories() → Future<List<Directory>?>
   - Android external cache directories।

9. getExternalStorageDirectories({StorageDirectory? type})
   → Future<List<Directory>?>
   - Android external storage directories; optional storage type।

📌 Note:
   - Not all functions are supported on every platform.
   - Unsupported platform call করলে UnsupportedError হতে পারে; nullable result-ও handle করো।
   - Plugin version ও platform implementation অনুযায়ী availability যাচাই করো।

================================================================================
🇧🇩 4.1 STORAGE DIRECTORY – ENUM
================================================================================

StorageDirectory values include:

1. StorageDirectory.music
2. StorageDirectory.podcasts
3. StorageDirectory.ringtones
4. StorageDirectory.alarms
5. StorageDirectory.notifications
6. StorageDirectory.pictures
7. StorageDirectory.movies
8. StorageDirectory.downloads
9. StorageDirectory.documents
10. StorageDirectory.audiobooks

📌 StorageDirectory mainly external storage directory selection-এ ব্যবহার হয়।
📌 Platform support ও returned directory availability ভিন্ন হতে পারে।

================================================================================
🇧🇩 4.2 DART:IO – DIRECTORY CLASS
================================================================================

1. Directory(path)
   - Path দিয়ে Directory object তৈরি করে।

2. path → String
   - Directory path।

3. exists() → Future<bool>
   - Directory exists কি না।

4. create({bool recursive = false}) → Future<Directory>
   - Directory তৈরি করে।

5. createSync({bool recursive = false}) → Directory
   - Synchronous directory create।

6. list({bool recursive = false, bool followLinks = true})
   → Stream<FileSystemEntity>
   - Directory contents stream করে।

7. delete({bool recursive = false}) → Future<FileSystemEntity>
   - Directory delete করে।

8. absolute → Directory
   - Absolute directory representation।

================================================================================
🇧🇩 4.3 DART:IO – FILE CLASS
================================================================================

1. File(path)
   - File object তৈরি করে।

2. path → String
   - File path।

3. exists() → Future<bool>
   - File exists কি না।

4. create({bool recursive = false, bool exclusive = false})
   → Future<File>
   - File create করে।

5. readAsString() → Future<String>
   - Text read করে।

6. writeAsString(String contents) → Future<File>
   - Text write করে।

7. readAsBytes() → Future<Uint8List>
   - Binary bytes read করে।

8. writeAsBytes(List<int> bytes) → Future<File>
   - Binary bytes write করে।

9. openRead() → Stream<List<int>>
   - File read stream।

10. delete() → Future<File>
    - File delete করে।

11. length() → Future<int>
    - File length bytes-এ।

12. rename(String newPath) → Future<File>
    - File rename/move করে।

================================================================================
🇧🇩 4.4 PLATFORM – PATH SEPARATOR
================================================================================

1. Platform.pathSeparator → String
   - Current OS-এর path separator।

2. Platform.isAndroid → bool
3. Platform.isIOS → bool
4. Platform.isLinux → bool
5. Platform.isMacOS → bool
6. Platform.isWindows → bool

📌 dart:io Platform class Web-এ available নয়।
📌 Cross-platform path join-এর জন্য package:path ব্যবহার করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. path_provider
   - App-specific directories locate করে।

2. dart:io Directory
   - Directory operations।

3. dart:io File
   - File read/write/create/delete।

4. dart:io Platform
   - OS information ও path separator।

5. StorageDirectory
   - External storage directory type enum।

6. package:path
   - Cross-platform path join/normalize utilities।

7. FilePicker
   - User-selected files choose করে; path_provider-এর কাজ আলাদা।

8. XFile
   - Cross-platform file abstraction।

9. Directory.systemTemp
   - Dart system temporary directory; app-specific temp-এর alternative নয়।

10. SharedPreferences
    - Small key-value preferences; large files-এর জন্য নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Temporary directory

final Directory temp = await getTemporaryDirectory();

📌 B. Application support directory

final Directory support = await getApplicationSupportDirectory();

📌 C. Documents directory

final Directory documents = await getApplicationDocumentsDirectory();

📌 D. Create a file

final file = File(
  '${documents.path}${Platform.pathSeparator}notes.txt',
);

await file.writeAsString('Hello Flutter');

📌 E. Read a file

final text = await file.readAsString();

📌 F. Create nested directory

final directory = Directory(
  '${documents.path}${Platform.pathSeparator}reports',
);

await directory.create(recursive: true);

📌 G. Check before reading

if (await file.exists()) {
  final text = await file.readAsString();
}

📌 H. Storage choice
   - Temporary/cache: regeneratable content।
   - Application Support: app support/config files।
   - Documents: user-created documents।
   - Downloads: user-visible downloads, where supported।

📌 I. Web limitation
   - path_provider/dart:io File APIs web-এ কাজ করে না।
   - Web app-এর জন্য browser download, IndexedDB বা web-compatible storage solution ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================

- getTemporaryDirectory
- getApplicationSupportDirectory
- getApplicationDocumentsDirectory
- getApplicationCacheDirectory
- getLibraryDirectory
- getDownloadsDirectory
- getExternalStorageDirectory
- getExternalCacheDirectories
- getExternalStorageDirectories
- StorageDirectory
- Directory
- File
- Platform
- package:path
- FilePicker

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example on Android or desktop.
2. Read the documents directory path.
3. Read the temporary directory path.
4. Create a text file in application documents.
5. Read the text file back.
6. Create a nested directory recursively.
7. Check whether a file exists before reading.
8. Compare documents, support, cache and temporary directories.
9. Use StorageDirectory.downloads where supported.
10. Explain why path_provider and dart:io File APIs do not work on Flutter Web.

================================================================================
*/
