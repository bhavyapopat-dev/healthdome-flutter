import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FamilyMembersPage extends StatefulWidget {
  const FamilyMembersPage({Key? key}) : super(key: key);

  @override
  _FamilyMembersPageState createState() => _FamilyMembersPageState();
}

class _FamilyMembersPageState extends State<FamilyMembersPage> {
  List<dynamic> familyMembers = [];
  bool isLoading = false;

  String? selectedMemberId;
  bool isSelectionDisabled = false; // Controls whether selection is disabled

  @override
  void initState() {
    super.initState();
    loadSelectedMember();
    getFamilyMembers();
  }

  Future<void> loadSelectedMember() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedMemberId = prefs.getString('member_id');
    });
  }

  Future<void> getFamilyMembers() async {
    setState(() {
      isLoading = true;
    });

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(APIEndpoints.familyMember),
      onSuccess: (responseBody) {
        setState(() {
          familyMembers = responseBody['data'];
          isLoading = false;
        });

        final bool exists = familyMembers.any(
          (member) => member['_id'] == selectedMemberId,
        );
        if (!exists) {
          clearSelectedMember();
          setState(() {
            isSelectionDisabled = true;
          });
        }
      },
      showSuccessToast: false,
      onError: (error) {
        setState(() {
          isLoading = false;
        });
      },
    );
  }

  Future<void> updateFamilyMember(String id, String newName) async {
    final String endpoint = '${APIEndpoints.familyMember}/$id';
    var payload = {
      "name": newName,
    };
    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.post(endpoint, payload),
      onSuccess: (responseBody) {},
      onError: (error) {},
    );
  }

  Future<void> createNewFamilyMember(String name) async {
    // create api call
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? user = prefs.getString("user");
    var payload = {
      "user": jsonDecode(user!)["_id"],
      "name": name,
    };

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.post(APIEndpoints.familyMember, payload),
      onSuccess: (responseBody) {
        log(jsonEncode(responseBody));
      },
      onError: (error) {},
    );
  }

  Future<void> deleteFamilyMember(String id) async {
    final String endpoint = '${APIEndpoints.familyMember}/$id';

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.delete(endpoint),
      onSuccess: (responseBody) {},
      onError: (error) {},
    );
  }

  Future<void> saveSelectedMember(String memberId) async {
    // Prevent selection if switch is on
    if (isSelectionDisabled) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('member_id', memberId);
    setState(() {
      selectedMemberId = memberId;
    });
  }

  Future<void> clearSelectedMember() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('member_id');
    setState(() {
      selectedMemberId = null;
    });
  }

  Future<void> showAddMemberDialog() async {
    final TextEditingController nameController = TextEditingController();
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Member'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty) {
                  await createNewFamilyMember(nameController.text);
                  setState(() {
                    familyMembers.add({
                      '_id': DateTime.now().millisecondsSinceEpoch.toString(),
                      'name': nameController.text,
                    });
                  });
                }
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  Future<void> showEditMemberDialog(Map<String, dynamic> member) async {
    final TextEditingController nameController =
        TextEditingController(text: member['name']);
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Member'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  setState(() {
                    member['name'] = nameController.text;
                  });
                  updateFamilyMember(member['_id'], nameController.text);
                }
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void deleteMember(String memberId) {
    setState(() {
      familyMembers.removeWhere((member) => member['_id'] == memberId);
    });
    deleteFamilyMember(memberId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 85,
        title: const Text(
          'Family Members',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop(); // Example: Navigate back
          },
          child: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFDDE4EE),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.chevron_left,
              color: Colors.black,
            ),
          ),
        ),
        leadingWidth: 85,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: isLoading
          ? const Expanded(
              child: Center(child: CircularProgressIndicator()),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Switch to enable/disable selection
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Do not use Member Data',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Switch(
                          value: isSelectionDisabled,
                          onChanged: (value) {
                            setState(() {
                              isSelectionDisabled = value;
                              if (isSelectionDisabled) {
                                // Clear selection if switch is turned on
                                clearSelectedMember();
                              }
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: familyMembers.length,
                      itemBuilder: (context, index) {
                        final member = familyMembers[index];
                        final bool isSelected =
                            selectedMemberId == member['_id'];

                        return Dismissible(
                          key: ValueKey(member['_id']),
                          direction: DismissDirection.endToStart,
                          onDismissed: (direction) {
                            deleteMember(member['_id']);
                          },
                          background: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Container(
                              color: Colors.red,
                              alignment: Alignment.centerRight,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child:
                                  const Icon(Icons.delete, color: Colors.white),
                            ),
                          ),
                          child: GestureDetector(
                            onTap: () => saveSelectedMember(member['_id']),
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: isSelected
                                      ? primaryAppColor
                                      : Colors.grey.shade300,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(16),
                                leading: CircleAvatar(
                                  backgroundImage: const AssetImage(
                                    'assets/images/default_avatar.png',
                                  ),
                                  backgroundColor: Colors.grey.shade200,
                                  radius: 30,
                                ),
                                title: Text(
                                  member['name']!,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                trailing: IconButton(
                                  onPressed: () => showEditMemberDialog(member),
                                  icon: const Icon(Icons.edit),
                                  color: primaryAppColor,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: OutlinedButton.icon(
                      onPressed: showAddMemberDialog,
                      icon: const Icon(Icons.add),
                      label: const Text('Add New Member'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primaryAppColor,
                        side: const BorderSide(color: primaryAppColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
