import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

void main() => runApp(const FilePickerPracticeApp());

class FilePickerPracticeApp extends StatelessWidget {
  const FilePickerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: FilePickerPracticePage(),
    );
  }
}

class FilePickerPracticePage extends StatefulWidget {
  const FilePickerPracticePage({super.key});

  @override
  State<FilePickerPracticePage> createState() => _FilePickerPracticePageState();
}

class _FilePickerPracticePageState extends State<FilePickerPracticePage> {
  List<PlatformFile> _selectedFiles = [];
  bool _isPicking = false;
  String? _errorMessage;

  Future<void> _pickFiles() async {
    setState(() {
      _isPicking = true;
      _errorMessage = null;
    });

    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (!mounted) return;

      setState(() => _selectedFiles = files);
    } catch (error) {
      if (!mounted) return;

      setState(() => _errorMessage = error.toString());
    } finally {
      if (mounted) {
        setState(() => _isPicking = false);
      }
    }
  }

  Future<void> _readFile(PlatformFile file) async {
    try {
      final bytes = await file.readAsBytes();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${file.name}: ${bytes.length} bytes read')),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not read file: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FilePicker Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            FilledButton.icon(
              onPressed: _isPicking ? null : _pickFiles,
              icon: _isPicking
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.attach_file),
              label: Text(_isPicking ? 'Opening picker...' : 'Choose files'),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            Expanded(
              child: _selectedFiles.isEmpty
                  ? const Center(child: Text('No files selected'))
                  : ListView.builder(
                      itemCount: _selectedFiles.length,
                      itemBuilder: (context, index) {
                        final file = _selectedFiles[index];

                        final length = file.lengthSync();

                        return ListTile(
                          leading: const Icon(Icons.insert_drive_file),
                          title: Text(file.name),
                          subtitle: Text(
                            '${file.extension ?? 'Unknown type'} • '
                            length == null ? 'Size unavailable' : '$length bytes',
                          ),
                          trailing: IconButton(
                            tooltip: 'Read file',
                            onPressed: () => _readFile(file),
                            icon: const Icon(Icons.visibility),
                          ),
                        );
                      },
                    ),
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

1. file_picker package native/browser file selection API provide করে।
2. FilePicker.pickFiles() multiple selected PlatformFile-এর List return করে।
3. FileType.custom ও allowedExtensions extension filtering করে।
4. Empty List মানে user selection cancel করেছে বা কোনো file select হয়নি।
5. PlatformFile.name file name দেয়।
6. PlatformFile.extension file extension দেয়।
7. PlatformFile.lengthSync() available metadata size দিতে পারে; null হলে unknown।
8. PlatformFile.readAsBytes() file content Uint8List হিসেবে read করে।
9. Async picker/read operation-এর পরে mounted check করা হয়েছে।
10. try/catch/finally error ও loading state manage করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – FILE PICKER PACKAGE
================================================================================

📌 FilePicker কী?
   - file_picker একটি external Flutter plugin/package।
   - Native file explorer বা browser file chooser দিয়ে file select করে।
   - Android, iOS, Windows, macOS, Linux ও Web support করে; exact features platform অনুযায়ী ভিন্ন।

📌 Important distinction:
   1. FilePicker Widget নয়; package-এর static API/class।
   2. FilePicker.pickFile() একটি file select করে।
   3. FilePicker.pickFiles() একাধিক file select করে এবং List<PlatformFile> দেয়।
   4. v12+ API-তে FilePickerResult removed; pickFiles() direct List return করে।
   5. PlatformFile.size removed; length()/lengthSync() ব্যবহার করো।
   6. FilePicker.pickFiles() cancel হলে empty List return করে।
   7. PlatformFile.readAsBytes() file content memory-তে load করে।
   8. বড় file-এর জন্য readAsByteStream() ব্যবহার করে streaming করা যায়।
   9. Web-এ local filesystem path পাওয়া/ব্যবহার করা যায় না; PlatformFile API ব্যবহার করো।
   10. File bytes memory-তে load করলে বড় file-এর memory cost বিবেচনা করো।

📌 শেখার লক্ষ্য:
   - Package dependency install করা।
   - Single/multiple file select করা।
   - Extension filter ব্যবহার করা।
   - PlatformFile metadata/content access করা।
   - Bytes বনাম stream ও platform differences বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FILEPICKER
================================================================================

📌 Package:

file_picker: ^13.6.3

📌 Import:

import 'package:file_picker/file_picker.dart';

📌 Static methods:

1. FilePicker.pickFile({...}) → Future<PlatformFile?>
   - Single file picker open করে।
   - Cancel হলে null return করে।

2. FilePicker.pickFiles({...}) → Future<List<PlatformFile>>
   - Multiple file picker open করে।
   - Cancel হলে empty List return করে।

3. FilePicker.getDirectoryPath({...}) → Future<String?>
   - Supported platform-এ directory-এর local path select করে।
   - Web-এ supported নয়।

4. FilePicker.pickDirectory({...}) → Future<Uri?>
   - Directory selection API; local directory Uri return করে; Web-এ supported নয়।

5. FilePicker.pickFileAndDirectoryPaths({...}) → Future<List<String>>
   - এক dialog-এ files/directories select করার API; platform অনুযায়ী সীমাবদ্ধতা আছে।

6. FilePicker.saveFile({required String fileName, required Uint8List bytes, ...}) → Future<Uri?>
   - Save dialog open করে এবং selected destination Uri return করে; cancel হলে null।

7. FilePicker.saveFileFromStream({required String fileName, required Stream<Uint8List> data, ...}) → Future<Uri?>
   - Stream থেকে chunks লিখে save dialog-এর মাধ্যমে file save করে।

8. FilePicker.clearTemporaryFiles() → Future<void>
   - Android/iOS temporary files cleanup করে; সব platform support করে না।

📌 Common picker parameters:

1. type → FileType
   - File category filter।

2. allowedExtensions → List<String>?
   - FileType.custom হলে extension allow-list।
   - saveFile() context-এ deprecated; saveExtensions platform options-এ ব্যবহার করো।

3. dialogTitle → String?
   - Platform picker dialog title যেখানে supported।

4. initialDirectory → String?
   - Initial directory hint যেখানে supported।

5. lockParentWindow / platform options
   - Platform-specific window behavior; current package version অনুযায়ী options class ব্যবহার করো।

📌 v13 migration:
   - FilePicker-এর static methods ব্যবহার করো; FilePicker.platform API ব্যবহার করো না।
   - pickFiles() returns List<PlatformFile>; FilePickerResult ব্যবহার করো না।
   - Single file-এর জন্য pickFile()।
   - allowMultiple/withData/withReadStream parameters removed।
   - PlatformFile.size removed; length() বা lengthSync() ব্যবহার করো।
   - withData true-এর বদলে readAsBytes() call করো।
   - withReadStream true-এর বদলে readAsByteStream() call করো।

================================================================================
🇧🇩 4.1 FILETYPE – ENUM
================================================================================

1. FileType.any
   - Any file type।

2. FileType.media
   - Media files।

3. FileType.image
   - Image files।

4. FileType.video
   - Video files।

5. FileType.audio
   - Audio files।

6. FileType.custom
   - allowedExtensions list অনুযায়ী filter।

📌 FileType.custom ব্যবহার করলে allowedExtensions provide করো।

================================================================================
🇧🇩 4.2 PLATFORMFILE – IMPORTANT PROPERTIES
================================================================================

1. name → String
   - Selected file name।

2. extension → String?
   - File extension; extension না থাকলে null।

3. uri → Uri
   - Underlying file-এর Uri representation।

4. path → String?
   - Local disk-এ না থাকলে null।
   - Cross-platform code-এ path-এর উপর নির্ভর করো না।

5. xFile → XFile
   - cross_file package-এর XFile representation।

📌 size property v12+ এ removed; lengthSync() অথবা await length() ব্যবহার করো।
📌 saveFile() returns Uri?; required fileName ও bytes দিতে হয়।

================================================================================
🇧🇩 4.3 PLATFORMFILE – IMPORTANT METHODS
================================================================================

1. readAsBytes() → Future<Uint8List>
   - File content memory-তে read করে।

2. readAsByteStream() → Stream<Uint8List>
   - File content chunks/stream হিসেবে read করে।

3. length() → Future<int?>
   - File length read করে; unavailable হলে null হতে পারে।

4. lengthSync() → int?
   - Picker-reported length synchronously দেয়; unavailable হলে null।

5. clearTemporaryFiles()
   - FilePicker static API; PlatformFile instance method নয়।

================================================================================
🇧🇩 4.4 FILEPICKER – IMPORTANT USAGE PATTERNS
================================================================================

📌 Single file:

final PlatformFile? file = await FilePicker.pickFile();

📌 Multiple files:

final List<PlatformFile> files = await FilePicker.pickFiles();

📌 Custom extensions:

final files = await FilePicker.pickFiles(
  type: FileType.custom,
  allowedExtensions: ['pdf', 'jpg', 'png'],
);

📌 Read bytes:

final Uint8List bytes = await file.readAsBytes();

📌 Stream bytes:

final stream = file.readAsByteStream();

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. PlatformFile
   - Selected file metadata/content reader।

2. FileType
   - File category enum।

3. XFile
   - cross_file package file abstraction।

4. Uint8List
   - Binary file bytes।

5. Stream<Uint8List>
   - Chunked binary data।

6. FilePickerOptions
   - Picker configuration types।

7. AndroidOptions
   - Android-specific picker options।

8. DarwinOptions
   - iOS/macOS-specific options।

9. WebOptions
   - Browser-specific picker options।

10. WindowsOptions/LinuxOptions
    - Desktop-specific picker options।

11. path_provider
    - App-owned storage directories; file_picker-এর বিকল্প নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Pick one file

final PlatformFile? file = await FilePicker.pickFile();

if (file == null) {
  // User cancelled.
  return;
}

📌 B. Pick multiple files

final files = await FilePicker.pickFiles();

if (files.isEmpty) {
  // User cancelled or selected nothing.
  return;
}

📌 C. Filter PDF files

final files = await FilePicker.pickFiles(
  type: FileType.custom,
  allowedExtensions: ['pdf'],
);

📌 D. Read bytes

final Uint8List bytes = await file.readAsBytes();

📌 E. Stream large file

final Stream<Uint8List> byteStream = file.readAsByteStream();

📌 F. File size

final int? knownLength = file.lengthSync();
final int? actualLength = knownLength ?? await file.length();

📌 G. Save file
   - FilePicker.saveFile() platform support ও API version check করে ব্যবহার করো।
   - User-selected save destination-এ bytes write করার package API অনুযায়ী implementation করো।

📌 H. Security/privacy
   - User-selected file contents trusted input নয়।
   - Extension alone দিয়ে file type/security নিশ্চিত হয় না।
   - Upload-এর আগে size/type/content validation করো।
   - Large files পুরোটা memory-তে load না করে stream করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================

- FilePicker
- PlatformFile
- FileType
- XFile
- Uint8List
- Stream<Uint8List>
- AndroidOptions
- DarwinOptions
- WebOptions
- WindowsOptions
- LinuxOptions
- FilePicker.pickFile
- FilePicker.pickFiles
- FilePicker.saveFile
- path_provider

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and choose a PDF/image file.
2. Select multiple files.
3. Select one file using pickFile().
4. Filter only PDF extensions.
5. Read a selected file using readAsBytes().
6. Read a large file using readAsByteStream().
7. Display name, extension and length.
8. Handle cancel and platform errors.
9. Compare Android, desktop and web behavior.
10. Explain why PlatformFile.path and file size may be unavailable on some platforms.

================================================================================
*/
