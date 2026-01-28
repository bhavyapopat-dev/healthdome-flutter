import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timelines/timelines.dart';

class DirectoryHealthRecordsPage extends StatefulWidget {
  @override
  _DirectoryHealthRecordsPageState createState() =>
      _DirectoryHealthRecordsPageState();
}

class _DirectoryHealthRecordsPageState
    extends State<DirectoryHealthRecordsPage> {
  // List<dynamic> events = [
  //   {
  //     'documentDate': DateTime.now().subtract(Duration(days: 1)),
  //     'typeOfRecord': 'Checkup',
  //     'tags': ['Doctor', 'Routine'],
  //     'fileUrls': ['https://via.placeholder.com/50'],
  //   },
  //   {
  //     'documentDate': DateTime.now().subtract(Duration(days: 1)),
  //     'typeOfRecord': 'Blood Test',
  //     'tags': ['Lab'],
  //     'fileUrls': ['https://via.placeholder.com/50'],
  //   },
  //   {
  //     'documentDate': DateTime.now().subtract(Duration(days: 7)),
  //     'typeOfRecord': 'X-ray',
  //     'tags': ['Radiology'],
  //     'fileUrls': ['https://via.placeholder.com/50'],
  //   },
  //   {
  //     'documentDate': DateTime.now().subtract(Duration(days: 7)),
  //     'typeOfRecord': 'MRI Scan',
  //     'tags': ['Imaging'],
  //     'fileUrls': ['https://via.placeholder.com/50'],
  //   },
  // ];
  List<dynamic> events = [];
  List<dynamic> filteredEvents = [];
  bool isLoading = false;
  String directoryName = "";

  @override
  void initState() {
    super.initState();
    getHealthRecords().then((_) {
      filteredEvents = events.reversed.toList();
    });
  }

  Future<void> getHealthRecords() async {
    setState(() {
      isLoading = true;
    });

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String directoryNumber = prefs.getString('directory_number') ?? "";
    directoryName = prefs.getString('directory_name') ?? "";
    print('Directory Number: ' + directoryNumber);
    // var user = jsonDecode(prefs.getString('user') ?? "{}");
    String endpoint = await getFamilyMemberEndpoint(
        '${APIEndpoints.directoryRecords}/$directoryNumber');

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(endpoint),
      onSuccess: (responseBody) {
        setState(() {
          isLoading = false;
          events = responseBody['data'];
        });
      },
      onError: (error) {
        setState(() {
          isLoading = false;
        });
      },
    );
  }

  void applyFilters(Map<String, dynamic> filters) {
    setState(() {
      filteredEvents = events.where((event) {
        bool matchesDate = true;
        bool matchesTag = true;
        bool matchesType = true;

        if (filters['startDate'] != null) {
          matchesDate = event['documentDate'].isAfter(filters['startDate']) ||
              event['documentDate'].isAtSameMomentAs(filters['startDate']);
        }
        if (filters['endDate'] != null) {
          matchesDate = matchesDate &&
              (event['documentDate'].isBefore(filters['endDate']) ||
                  event['documentDate'].isAtSameMomentAs(filters['endDate']));
        }
        if (filters['tag'] != null && filters['tag'].isNotEmpty) {
          matchesTag = (event['tags'] as List<String>).any((tag) =>
              tag.toLowerCase().contains(filters['tag'].toLowerCase()));
        }
        if (filters['selectedType'] != null) {
          matchesType = event['typeOfRecord'] == filters['selectedType'];
        }

        return matchesDate && matchesTag && matchesType;
      }).toList();
    });
  }

  /// Example: pick an image from Camera
  Future<File?> pickImageFromCamera() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    return pickedFile == null ? null : File(pickedFile.path);
  }

  /// Pick an image from Gallery
  Future<File?> pickImageFromGallery() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    return pickedFile == null ? null : File(pickedFile.path);
  }

  /// Pick an audio file (using file_picker)
  Future<File?> pickAudioFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav', 'm4a'],
    );
    if (result != null && result.files.isNotEmpty) {
      return File(result.files.single.path!);
    }
    return null;
  }

  /// Upload the file with providerName and tags
  Future<void> uploadRecord(
    BuildContext context,
    File file,
    String providerName,
    List<String> tags,
  ) async {
    try {
      // The server endpoint to upload
      final url =
          Uri.parse('${APIClient.baseUrl}${APIEndpoints.addHealthRecords}');
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var jwtToken = prefs.getString('jwt_token');
      var user = jsonDecode(prefs.getString('user') ?? '[]');

      // Build multipart request
      final request = http.MultipartRequest('POST', url)
        ..headers.addAll({
          'Content-Type': 'multipart/form-data',
          'x-auth-token': jwtToken ?? "",
        })
        ..files.add(
          await http.MultipartFile.fromPath('file', file.path),
        )
        // Example fields
        ..fields['userId'] = user['_id'].toString()
        ..fields['providerName'] = providerName;

      // Add tags, e.g. as repeated fields
      for (int i = 0; i < tags.length; i++) {
        request.fields['tags[$i]'] = tags[i];
      }

      print(request.fields);

      // Or send as JSON array if your backend expects that:
      // request.fields['tags'] = jsonEncode(tags);

      // Send the request
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      print(response.body);

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Upload successful!')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Upload failed: ${response.statusCode}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  /// 1) First dialog: Choose camera, gallery, or audio
  void showAddRecordDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Record'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton.icon(
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  final file = await pickImageFromCamera();
                  if (file != null) {
                    showProviderTagsDialog(file);
                  }
                },
                icon: const Icon(Icons.camera_alt, size: 30),
                label: const Text('Camera'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  final file = await pickImageFromGallery();
                  if (file != null) {
                    showProviderTagsDialog(file);
                  }
                },
                icon: const Icon(Icons.image, size: 30),
                label: const Text('Gallery'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  final file = await pickAudioFile();
                  if (file != null) {
                    showProviderTagsDialog(file);
                  }
                },
                icon: const Icon(Icons.audiotrack, size: 30),
                label: const Text('Audio'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  /// 2) Second dialog: collect Provider Name & Tags
  void showProviderTagsDialog(File file) {
    final providerNameController = TextEditingController();
    final tagsController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Details'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Selected file: ${file.path}'),
                const SizedBox(height: 12),
                TextField(
                  controller: providerNameController,
                  decoration: const InputDecoration(
                    labelText: 'Provider Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: tagsController,
                  decoration: const InputDecoration(
                    labelText: 'Tags (comma-separated)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final providerName = providerNameController.text.trim();
                final tagsInput = tagsController.text.trim();
                final tags = tagsInput.isEmpty
                    ? <String>[]
                    : tagsInput.split(',').map((t) => t.trim()).toList();

                Navigator.pop(dialogContext); // Close dialog
                await uploadRecord(context, file, providerName, tags);
              },
              child: const Text('Upload'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(16.0),
          ),
          child: AppBar(
            backgroundColor: Theme.of(context).primaryColor,
            title: Text(
              directoryName,
              style: TextStyle(color: Colors.white),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.filter_alt_outlined, color: Colors.white),
                onPressed: () async {
                  final filters =
                      await showModalBottomSheet<Map<String, dynamic>>(
                    context: context,
                    isScrollControlled: true,
                    builder: (BuildContext context) {
                      return FiltersBottomSheet(events: filteredEvents);
                    },
                  );
                  if (filters != null) {
                    applyFilters(filters);
                  }
                },
              ),
              IconButton(
                icon: Icon(Icons.add, color: Colors.white),
                onPressed: showAddRecordDialog,
              ),
            ],
          ),
        ),
      ),
      body: filteredEvents.isEmpty
          ? Center(child: Text('No Data Found'))
          : HealthRecordsTimeline(events: filteredEvents),
    );
  }
}

class FiltersBottomSheet extends StatefulWidget {
  final List<dynamic> events;

  const FiltersBottomSheet({super.key, required this.events});
  @override
  _FiltersBottomSheetState createState() => _FiltersBottomSheetState();
}

class _FiltersBottomSheetState extends State<FiltersBottomSheet> {
  DateTime? startDate;
  DateTime? endDate;
  TextEditingController tagController = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  String? selectedType;

  @override
  Widget build(BuildContext context) {
    final types =
        widget.events.map((e) => e['typeOfRecord'].toString()).toSet().toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Filters', style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 16),
            TextField(
              controller: startDateController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Start Date',
                border: OutlineInputBorder(),
              ),
              onTap: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (picked != null) {
                  setState(() {
                    startDate = picked;
                    startDateController.text = DateFormat.yMd().format(picked);
                  });
                }
              },
            ),
            SizedBox(height: 16),
            TextField(
              controller: endDateController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'End Date',
                border: OutlineInputBorder(),
              ),
              onTap: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (picked != null) {
                  setState(() {
                    endDate = picked;
                    endDateController.text = DateFormat.yMd().format(picked);
                  });
                }
              },
            ),
            SizedBox(height: 16),
            TextField(
              controller: tagController,
              decoration: InputDecoration(
                labelText: 'Search by Tag',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              hint: Text('Select Type of Record'),
              value: selectedType,
              onChanged: (value) => setState(() => selectedType = value),
              items: types
                  .map((type) =>
                      DropdownMenuItem(value: type, child: Text(type)))
                  .toList(),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pop(context, {
                        'startDate': startDate,
                        'endDate': endDate,
                        'tag': tagController.text,
                        'selectedType': selectedType,
                      });
                    },
                    child: Text('Apply'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      setState(() {
                        startDate = null;
                        endDate = null;
                        tagController.clear();
                        selectedType = null;
                        startDateController.clear();
                        endDateController.clear();
                      });
                      Navigator.pop(context, {
                        'startDate': startDate,
                        'endDate': endDate,
                        'tag': tagController.text,
                        'selectedType': selectedType,
                      });
                    },
                    child: Text('Reset'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HealthRecordsTimeline extends StatelessWidget {
  final List<dynamic> events;

  HealthRecordsTimeline({required this.events});

  @override
  Widget build(BuildContext context) {
    final groupedEvents = groupEventsByDate(events);

    return events.isEmpty
        ? Center(child: Text('No Data Found'))
        : ListView.builder(
            itemCount: groupedEvents.length,
            itemBuilder: (context, index) {
              final date = groupedEvents.keys.elementAt(index);
              final eventsOnDate = groupedEvents[date]!;

              return Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 16.0, horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: date == null
                      ? [Container()]
                      : [
                          Text(date ?? "Unknown",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(color: Colors.grey[700])),
                          Divider(color: Colors.grey.shade300),
                          FixedTimeline.tileBuilder(
                            theme: TimelineThemeData(
                              nodePosition: 0.0, // Align timeline to the left
                              indicatorTheme: IndicatorThemeData(
                                size: 20.0, // Larger avatars
                                color: Theme.of(context).primaryColor,
                              ),
                              connectorTheme: ConnectorThemeData(
                                thickness: 2.0,
                                color: Colors.grey.shade400,
                              ),
                            ),
                            builder: TimelineTileBuilder.connected(
                              connectionDirection: ConnectionDirection.before,
                              itemCount: eventsOnDate.length,
                              contentsBuilder: (context, index) => DocumentCard(
                                date: eventsOnDate[index]['documentDate']
                                    .toString(),
                                id: '$index',
                                images: eventsOnDate[index]['fileUrls'],
                                tags: eventsOnDate[index]['tags'],
                                type: eventsOnDate[index]['typeOfRecord'],
                                provider: eventsOnDate[index]['providerName'],
                              ),
                              indicatorBuilder: (_, index) => CircleAvatar(
                                backgroundColor: Theme.of(context).primaryColor,
                                radius: 18.0,
                                child: Text('BP',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                              ),
                              connectorBuilder: (_, index, __) =>
                                  SolidLineConnector(),
                            ),
                          ),
                        ],
                ),
              );
            },
          );
  }

  dynamic groupEventsByDate(List<dynamic> events) {
    final dynamic grouped = {};

    for (var event in events) {
      final date = event['documentDate'];
      if (!grouped.containsKey(date)) {
        grouped[date] = [];
      }
      grouped[date]!.add(event);
    }

    return grouped;
  }
}

class DocumentCard extends StatefulWidget {
  final String date;
  final String type;
  final List<dynamic> tags;
  final List<dynamic> images;
  final String? provider;
  final String id;

  DocumentCard({
    required this.date,
    required this.type,
    required this.tags,
    required this.images,
    this.provider,
    required this.id,
  });

  @override
  _DocumentCardState createState() => _DocumentCardState();
}

class _DocumentCardState extends State<DocumentCard> {
  void openDialog(String image) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            color: Colors.black,
            child: Center(
              child: InteractiveViewer(
                child: Image.network(image, fit: BoxFit.contain),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      elevation: 2.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.date,
                          style: Theme.of(context).textTheme.bodySmall),
                      SizedBox(height: 8.0),
                      if (widget.type.isNotEmpty)
                        Text('Type: ${widget.type}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold)),
                      SizedBox(height: 8.0),
                      if (widget.provider != null &&
                          widget.provider!.isNotEmpty)
                        Text('Provider Name: ${widget.provider}',
                            style: Theme.of(context).textTheme.titleMedium),
                      SizedBox(height: 8.0),
                      Text('Tags:',
                          style: Theme.of(context).textTheme.bodySmall),
                      Wrap(
                        spacing: 8.0,
                        children: widget.tags
                            .map((tag) => Chip(
                                  label: Text(tag),
                                  backgroundColor: Theme.of(context)
                                      .primaryColor
                                      .withOpacity(0.1),
                                  labelStyle: TextStyle(
                                      color: Theme.of(context).primaryColor),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Preview Documents:',
                          style: Theme.of(context).textTheme.bodySmall),
                      SizedBox(height: 8.0),
                      Wrap(
                        spacing: 8.0,
                        runSpacing: 8.0,
                        children: widget.images.map((image) {
                          return GestureDetector(
                            onTap: () => openDialog(image),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Stack(
                                children: [
                                  Image.network(
                                    image,
                                    width: 40,
                                    height: 40,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned.fill(
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        splashColor: Colors.black26,
                                        onTap: () => openDialog(image),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
