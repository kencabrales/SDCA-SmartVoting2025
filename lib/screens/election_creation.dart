import 'package:flutter/material.dart';

const Color kPrimaryBlue = Color(0xFF1E88E5);
const Color kLightBluePurple = Color(0xFFDCEAF9);
const Color kSubmitRed = Color(0xFFF44336);
const Color kTextGray = Color(0xFF616161);
const Color kLightGray = Color(0xFFF0F0F0);


class ElectionCreationScreen extends StatefulWidget {
  const ElectionCreationScreen({super.key});

  @override
  State<ElectionCreationScreen> createState() => _ElectionCreationScreenState();
}

class _ElectionCreationScreenState extends State<ElectionCreationScreen> {
  
  final String electionName = "Municipal Elections 2024";
  
  DateTime? _startDate; 
  DateTime? _endDate; 

  // Controllers to display the date in the text fields
  late TextEditingController _startDateController; 
  late TextEditingController _endDateController; 
  // Data structure to hold all party information
  late List<Map<String, dynamic>> partyLists;
  late Map<String, bool> _partyVisibilityState;

  // Dummy data for available positions (roles) to choose from (Essential for functionality)
  final List<String> _availablePositions = ['President', 'Vice President', 'Secretary', 'Treasurer', 'Auditor'];
  
  // Dummy data for available candidates (Essential for functionality)
  final List<Map<String, String>> _availableCandidates = [
    {'name': 'Daniel Nadal', 'avatarUrl': 'https://placehold.co/100x100/A05128/ffffff?text=DN'},
    {'name': 'Edel Naag', 'avatarUrl': 'https://placehold.co/100x100/1E88E5/ffffff?text=EN'},
    {'name': 'Marlon Aguilar', 'avatarUrl': 'https://placehold.co/100x100/F44336/ffffff?text=MA'},
    {'name': 'Grace Lee', 'avatarUrl': 'https://placehold.co/100x100/4CAF50/ffffff?text=GL'},
    {'name': 'Mark Johnson', 'avatarUrl': 'https://placehold.co/100x100/FFC107/ffffff?text=MJ'},
  ];


  @override
  void initState() {
    super.initState();
    
    // Initial date strings (M/D/YYYY format)
    const String initialStartDateString = "6/1/2024"; 
    const String initialEndDateString = "6/15/2024"; 
    
    try {
      _startDate = _parseDate(initialStartDateString);
      _endDate = _parseDate(initialEndDateString);
    } catch (e) {
      _startDate = null;
      _endDate = null;
    }

    _startDateController = TextEditingController(text: initialStartDateString);
    _endDateController = TextEditingController(text: initialEndDateString);
    
    partyLists = [];
    _partyVisibilityState = {};
  }
  

  @override
  void dispose() {
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  // parse date from M/D/YYYY string
  DateTime? _parseDate(String dateString) {
    final parts = dateString.split('/');
    if (parts.length == 3) {
      try {
        final month = int.parse(parts[0]);
        final day = int.parse(parts[1]);
        final year = int.parse(parts[2]);
        return DateTime(year, month, day);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  // show the Date Picker and update state
  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final initialDate = isStartDate ? _startDate : _endDate;
    final firstDate = DateTime(2000);
    final lastDate = DateTime(2030);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: kPrimaryBlue, 
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != initialDate) {
      setState(() {
        final formattedDate = "${picked.month}/${picked.day}/${picked.year}";
        if (isStartDate) {
          _startDate = picked;
          _startDateController.text = formattedDate;
        } else {
          _endDate = picked;
          _endDateController.text = formattedDate;
        }
      });
    }
  }

  Future<void> _showCreatePartyDialog() async {
    TextEditingController partyNameController = TextEditingController();
    List<Map<String, dynamic>> newPartyPositions = []; 

    await showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Create Party List Dialog',
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (context, animation, secondaryAnimation) {
        
        final double screenWidth = MediaQuery.of(context).size.width;
        const double maxWidth = 800;
        final double calculatedWidth = screenWidth > maxWidth ? maxWidth : screenWidth * 0.95; 

        return Center(
          child: Container(
            width: calculatedWidth, 
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 24),
            child: StatefulBuilder( 
              builder: (BuildContext dialogContext, StateSetter setDialogState) {
                return Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --- DIALOG TITLE BAR ---
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: const BoxDecoration(
                          color: kPrimaryBlue,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Create New Party List', style: TextStyle(color: Colors.white, fontSize: 18)),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.white),
                              onPressed: () => Navigator.of(dialogContext).pop(),
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Party List Name', style: TextStyle(color: kTextGray, fontSize: 13)),
                              const SizedBox(height: 5),
                              TextFormField(
                                controller: partyNameController,
                                decoration: InputDecoration(
                                  hintText: 'Partylist name here',
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                ),
                              ),
                              const SizedBox(height: 15),
                              Center(
                                child: TextButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Simulating: Uploading banner...'), duration: Duration(milliseconds: 700)),
                                    );
                                  },
                                  icon: const Icon(Icons.cloud_upload_outlined, color: kPrimaryBlue),
                                  label: const Text('Upload Banner', style: TextStyle(color: kPrimaryBlue)),
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text('Positions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              const Divider(),
                              
                              if (newPartyPositions.isEmpty)
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  child: Text('No positions added yet.', style: TextStyle(color: kTextGray)),
                                )
                              else
                                Column(
                                  children: newPartyPositions.map((pos) => ListTile(
                                    title: Text(pos['role'] as String),
                                    subtitle: Text(pos['candidate'] != null ? 'Candidate: ${pos['candidate']}' : 'No candidate assigned yet.'),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.remove_circle_outline, color: kSubmitRed),
                                      onPressed: () {
                                        setDialogState(() {
                                          newPartyPositions.remove(pos);
                                        });
                                      },
                                    ),
                                  )).toList(),
                                ),
                              
                              const SizedBox(height: 10),
                              Center(
                                child: TextButton.icon(
                                  onPressed: () async {
                                    final selectedPosition = await _showAddPositionDialog(context);
                                    if (selectedPosition != null) {
                                      setDialogState(() {
                                        newPartyPositions.add({
                                          'role': selectedPosition,
                                          'candidate': null,
                                          'motto': 'No candidate assigned yet.',
                                          'avatarUrl': null,
                                        });
                                      });
                                    }
                                  },
                                  icon: const Icon(Icons.add, color: kPrimaryBlue),
                                  label: const Text('Add Another Position', style: TextStyle(color: kPrimaryBlue, fontWeight: FontWeight.w600)),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (partyNameController.text.isNotEmpty) {
                                      setState(() {
                                        partyLists.add({
                                          'name': partyNameController.text,
                                          'bannerColors': [Colors.grey.withOpacity(0.9), Colors.blueGrey.withOpacity(0.9)],
                                          'positions': newPartyPositions,
                                        });
                                        _partyVisibilityState[partyNameController.text] = false;
                                      });
                                      Navigator.of(dialogContext).pop();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Party "${partyNameController.text}" created!'), duration: const Duration(seconds: 1)),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Party name cannot be empty!'), duration: Duration(seconds: 1)),
                                      );
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(backgroundColor: kPrimaryBlue, foregroundColor: Colors.white),
                                  child: const Text('Create Party'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _showEditPartyDialog(Map<String, dynamic> partyData, String originalName) async {
    TextEditingController partyNameController = TextEditingController(text: partyData['name']);
    List<Map<String, dynamic>> editedPositions = partyData['positions'].map<Map<String, dynamic>>(
      (pos) => Map<String, dynamic>.from(pos as Map<String, dynamic>)
    ).toList(); 

    await showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Edit Party List Dialog',
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (context, animation, secondaryAnimation) {
        
        final double screenWidth = MediaQuery.of(context).size.width;
        const double maxWidth = 800;
        final double calculatedWidth = screenWidth > maxWidth ? maxWidth : screenWidth * 0.95; 

        return Center(
          child: Container(
            width: calculatedWidth, 
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 24),
            child: StatefulBuilder( 
              builder: (BuildContext dialogContext, StateSetter setDialogState) {
                return Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: const BoxDecoration(
                          color: kPrimaryBlue,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Edit Party List', style: TextStyle(color: Colors.white, fontSize: 18)),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.white),
                              onPressed: () => Navigator.of(dialogContext).pop(),
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Party List Name', style: TextStyle(color: kTextGray, fontSize: 13)),
                              const SizedBox(height: 5),
                              TextFormField(
                                controller: partyNameController,
                                decoration: InputDecoration(
                                  hintText: 'Partylist name here',
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                ),
                              ),
                              const SizedBox(height: 15),
                              Center(
                                child: TextButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Simulating: Changing banner...'), duration: Duration(milliseconds: 700)),
                                    );
                                  },
                                  icon: const Icon(Icons.cloud_upload_outlined, color: kPrimaryBlue),
                                  label: const Text('Change Banner', style: TextStyle(color: kPrimaryBlue)),
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text('Positions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              const Divider(),
                              
                              if (editedPositions.isEmpty)
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  child: Text('No positions added yet.', style: TextStyle(color: kTextGray)),
                                )
                              else
                                Column(
                                  children: editedPositions.map((pos) => ListTile(
                                    title: Text(pos['role'] as String),
                                    subtitle: Text(pos['candidate'] != null ? 'Candidate: ${pos['candidate']}' : 'No candidate assigned yet.'),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.remove_circle_outline, color: kSubmitRed),
                                      onPressed: () {
                                        setDialogState(() {
                                          editedPositions.remove(pos);
                                        });
                                      },
                                    ),
                                  )).toList(),
                                ),
                              
                              const SizedBox(height: 10),
                              Center(
                                child: TextButton.icon(
                                  onPressed: () async {
                                    final selectedPosition = await _showAddPositionDialog(context);
                                    if (selectedPosition != null) {
                                      setDialogState(() {
                                        editedPositions.add({
                                          'role': selectedPosition,
                                          'candidate': null,
                                          'motto': 'No candidate assigned yet.',
                                          'avatarUrl': null,
                                        });
                                      });
                                    }
                                  },
                                  icon: const Icon(Icons.add, color: kPrimaryBlue),
                                  label: const Text('Add Another Position', style: TextStyle(color: kPrimaryBlue, fontWeight: FontWeight.w600)),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton(
                                  onPressed: () {
                                    final newName = partyNameController.text.trim();
                                    if (newName.isNotEmpty) {
                                      final index = partyLists.indexWhere((p) => p['name'] == originalName);
                                      if (index != -1) {
                                        setState(() {
                                          partyLists[index]['positions'] = editedPositions; 
                                          
                                          if (newName != originalName) {
                                            partyLists[index]['name'] = newName;
                                            final isVisible = _partyVisibilityState[originalName] ?? false;
                                            _partyVisibilityState.remove(originalName);
                                            _partyVisibilityState[newName] = isVisible;
                                          }
                                        });
                                        Navigator.of(dialogContext).pop();
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Party "$newName" updated successfully!'), duration: const Duration(seconds: 2)),
                                        );
                                      }
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Party name cannot be empty!'), duration: Duration(seconds: 1)),
                                      );
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(backgroundColor: kPrimaryBlue, foregroundColor: Colors.white),
                                  child: const Text('Save Changes'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  // show "Available Position" 
  Future<String?> _showAddPositionDialog(BuildContext context) async {
    return await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.75,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, controller) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Available Positions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: controller,
                    itemCount: _availablePositions.length,
                    itemBuilder: (context, index) {
                      final position = _availablePositions[index];
                      return Column(
                        children: [
                          ListTile(
                            title: Text(position),
                            trailing: IconButton(
                              icon: const Icon(Icons.add, color: kPrimaryBlue),
                              onPressed: () {
                                Navigator.pop(context, position);
                              },
                            ),
                          ),
                          const Divider(height: 1),
                        ],
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Fshow "Add Candidate"aa
  Future<Map<String, String>?> _showAddCandidateDialog(BuildContext context) async {
    TextEditingController searchController = TextEditingController();
    List<Map<String, String>> filteredCandidates = List.from(_availableCandidates);

    return await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return DraggableScrollableSheet(
              initialChildSize: 0.75,
              minChildSize: 0.5,
              maxChildSize: 0.95,
              expand: false,
              builder: (_, controller) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Select Candidate', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8.0),
                      child: TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: 'Search existing student',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          contentPadding: EdgeInsets.zero,
                        ),
                        onChanged: (query) {
                          setModalState(() {
                            filteredCandidates = _availableCandidates.where((candidate) {
                              return candidate['name']!.toLowerCase().contains(query.toLowerCase());
                            }).toList();
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: controller,
                        itemCount: filteredCandidates.length,
                        itemBuilder: (context, index) {
                          final candidate = filteredCandidates[index];
                          return Column(
                            children: [
                              ListTile(
                                leading: CircleAvatar(
                                  radius: 15,
                                  backgroundImage: NetworkImage(candidate['avatarUrl']!),
                                ),
                                title: Text(candidate['name']!),
                                trailing: IconButton(
                                  icon: const Icon(Icons.add, color: kPrimaryBlue),
                                  onPressed: () {
                                    Navigator.pop(context, candidate);
                                  },
                                ),
                              ),
                              const Divider(height: 1),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
  
  // PARTY LIST ACTION IMPLEMENTATIONS

  /// Handles the actual logic for deleting a party, with confirmation dialog.
  void _deleteParty(String partyName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content: Text('Are you sure you want to delete the party list "$partyName"? This action cannot be undone.'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(), // Cancel
              child: const Text('Cancel', style: TextStyle(color: kPrimaryBlue)),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  partyLists.removeWhere((party) => party['name'] == partyName);
                  _partyVisibilityState.remove(partyName);
                });
                Navigator.of(context).pop(); 
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Party "$partyName" deleted successfully.'),
                    duration: const Duration(milliseconds: 1500),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: kSubmitRed, foregroundColor: Colors.white),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
  
  void _editParty(String partyName) {
    final partyToEdit = partyLists.firstWhere(
      (party) => party['name'] == partyName,
      orElse: () => {}, 
    );

    if (partyToEdit.isNotEmpty) {
      _showEditPartyDialog(partyToEdit, partyName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Election Creation'),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                const Text(
                  'Election Events',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                const Text(
                  'Election Dates',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Set up the core parameters for the election event. Tap the fields to select dates.',
                  style: TextStyle(fontSize: 14, color: kTextGray),
                ),
                const SizedBox(height: 15),

                // Election Name Field (Non-interactive)
                const Text('Election Name', style: TextStyle(color: kTextGray, fontSize: 13)),
                const SizedBox(height: 5),
                _buildDateField(
                  initialValue: electionName,
                  hintText: 'Municipal Elections 2024',
                  isDate: false,
                ),
                const SizedBox(height: 15),

                const Text('Voting Start Date', style: TextStyle(color: kTextGray, fontSize: 13)),
                const SizedBox(height: 5),
                _buildDateField(
                  controller: _startDateController,
                  hintText: 'Select Start Date',
                  icon: Icons.calendar_today,
                  isDate: true,
                  onTap: () => _selectDate(context, true),
                ),
                const SizedBox(height: 15),

                const Text('Voting End Date', style: TextStyle(color: kTextGray, fontSize: 13)),
                const SizedBox(height: 5),
                _buildDateField(
                  controller: _endDateController,
                  hintText: 'Select End Date',
                  icon: Icons.calendar_today,
                  isDate: true,
                  onTap: () => _selectDate(context, false),
                ),
                const SizedBox(height: 30),

                const Text(
                  'Party Lists',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // Create New Party List Card 
                _buildCreateNewPartyListCard(),
                const SizedBox(height: 20),

                ...partyLists.map((party) {
                  final partyName = party['name'] as String;
                  final positions = party['positions'] as List<Map<String, dynamic>>;
                  final isVisible = _partyVisibilityState[partyName] ?? false;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildPartyListCard(party),
                        if (isVisible) ...[
                          const SizedBox(height: 20),
                          ...positions.map((pos) => _buildPositionTile(pos, party)).toList(),

                          Center(
                            child: TextButton.icon(
                              onPressed: () async {
                                final selectedPosition = await _showAddPositionDialog(context);
                                if (selectedPosition != null) {
                                  setState(() {
                                    party['positions'].add({
                                      'role': selectedPosition,
                                      'candidate': null,
                                      'motto': 'No candidate assigned yet.',
                                      'avatarUrl': null,
                                    });
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Added "$selectedPosition" to $partyName'),
                                      duration: const Duration(milliseconds: 700),
                                    ),
                                  );
                                }
                              },
                              icon: const Icon(Icons.add, color: kPrimaryBlue),
                              label: Text(
                                'Add Another Position for $partyName',
                                style: const TextStyle(
                                  color: kPrimaryBlue,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                }).toList(),

                if (partyLists.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 40.0),
                    child: Center(
                      child: Text(
                        'No party lists created yet. Tap "Create New Party List" above to get started.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: kTextGray, fontSize: 16, fontStyle: FontStyle.italic),
                      ),
                    ),
                  ),

                const SizedBox(height: 20), 
                _buildSubmitButton(),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
        },
        backgroundColor: kPrimaryBlue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildDateField({
    TextEditingController? controller,
    String? initialValue,
    required String hintText,
    required bool isDate,
    IconData? icon,
    VoidCallback? onTap,
  }) {
    return TextFormField(
      controller: controller,
      initialValue: controller == null ? initialValue : null,
      onTap: onTap,
      readOnly: onTap != null || initialValue != null, 
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
        hintText: hintText,
        suffixIcon: isDate && icon != null
            ? IconButton(
                icon: Icon(icon, color: Colors.black),
                onPressed: onTap,
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: kLightGray, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: kLightGray, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: kPrimaryBlue, width: 2),
        ),
      ),
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
    );
  }

  Widget _buildCreateNewPartyListCard() {
    return InkWell(
      onTap: _showCreatePartyDialog,
      child: Container( 
        height: 150,
        decoration: BoxDecoration(
          color: kLightBluePurple,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.add, size: 40, color: kPrimaryBlue),
              SizedBox(height: 10),
              Text(
                'Create New Party List',
                style: TextStyle(
                  color: kPrimaryBlue,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPartyListCard(Map<String, dynamic> partyData) {
    final partyName = partyData['name'] as String;
    final bannerColors = partyData['bannerColors'] as List<Color>;
    final isVisible = _partyVisibilityState[partyName] ?? false;

    return Column(
      children: [
        // Banner Section
        Container(
          height: 120,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: bannerColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
          ),
          alignment: Alignment.bottomLeft,
          padding: const EdgeInsets.all(15),
          child: Text(
            partyName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        // Actions Section
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(15)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    _partyVisibilityState[partyName] = !isVisible;
                  });
                },
                child: Text(
                  isVisible ? 'Hide Details' : 'View Details',
                  style: const TextStyle(color: kTextGray, fontWeight: FontWeight.w600),
                ),
              ),
              
              PopupMenuButton<String>(
                onSelected: (String result) {
                  if (result == 'edit') {
                    _editParty(partyName);
                  } else if (result == 'delete') {
                    _deleteParty(partyName);
                  }
                },
                icon: const Icon(Icons.more_vert, color: kTextGray),
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  const PopupMenuItem<String>(
                    value: 'edit',
                    child: Text('Edit Party'),
                  ),
                  const PopupMenuItem<String>(
                    value: 'delete',
                    child: Text('Delete Party'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }


  Widget _buildPositionTile(Map<String, dynamic> position, Map<String, dynamic> party) {
    bool hasCandidate = position['candidate'] != null;
    int partyIndex = partyLists.indexOf(party);
    int positionIndex = party['positions'].indexOf(position);


    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: kLightGray, width: 1),
          ),
        ),
        child: Row(
          children: [
            // Left Content (Avatar and Text)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    position['role'] as String,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      if (hasCandidate)
                        CircleAvatar(
                          radius: 15,
                          backgroundImage: NetworkImage(position['avatarUrl'] as String),
                        )
                      else
                        const SizedBox(width: 30),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (hasCandidate)
                            Text(
                              position['candidate'] as String,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          Text(
                            position['motto'] as String,
                            style: TextStyle(
                              color: hasCandidate ? kTextGray : kSubmitRed,
                              fontSize: 12,
                              fontStyle: hasCandidate ? FontStyle.normal : FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Right Icon Button
            IconButton(
              onPressed: () async {
                final selectedCandidate = await _showAddCandidateDialog(context);
                if (selectedCandidate != null) {
                  setState(() {
                    partyLists[partyIndex]['positions'][positionIndex]['candidate'] = selectedCandidate['name'];
                    partyLists[partyIndex]['positions'][positionIndex]['avatarUrl'] = selectedCandidate['avatarUrl'];
                    partyLists[partyIndex]['positions'][positionIndex]['motto'] = 'Candidate: ${selectedCandidate['name']}';
                  });
                   ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Assigned ${selectedCandidate['name']} to ${position['role']}'),
                      duration: const Duration(milliseconds: 700),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.add, color: kPrimaryBlue),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: kSubmitRed,
      ),
      child: TextButton(
        onPressed: () {
           ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Simulating: Submitting Election (Start: ${_startDateController.text}, End: ${_endDateController.text})'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        child: const Text(
          'Submit',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
