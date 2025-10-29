import 'package:flutter/material.dart';
import 'live_vote_screen.dart';

const Color primaryTeal = Color(0xFF00ACC1);
const Color deepIndigoBlue = Color(0xFF3949AB); 
const Color backgroundWhite = Color(0xFFF5F5F5);
const Color statusRed = Color(0xFFE53935);
const Color submitButtonBlue = Color(0xFF4285F4);
const Color agreementButtonBlue = Color(0xFF90CAF9); 

class Candidate {
  final String id;
  final String name;
  final String position;
  final Color avatarColor; 

  Candidate({
    required this.id,
    required this.name,
    required this.position,
    required this.avatarColor,
  });
  
  String get initials {
    return name.split(' ').map((word) => word.isNotEmpty ? word[0] : '').join().toUpperCase();
  }
}

class ElectionPage extends StatefulWidget { 
  const ElectionPage({super.key});

  @override
  State<ElectionPage> createState() => _ElectionPageState(); 
}

class _ElectionPageState extends State<ElectionPage> { 
  bool _isAgreed = false;

  final String agreementText = """
Welcome to the School Council Vote election. By proceeding, you acknowledge and agree to the following terms and conditions:

1. **Eligibility**: You must be a currently enrolled student or faculty member of this institution to cast a vote. Your identification will be verified at the time of submission.

2. **Confidentiality**: All votes are confidential. While your eligibility is tracked, your individual vote will not be linked to your identity.

3. **One Vote Per Person**: Each eligible voter is permitted to cast one vote per election cycle. Any attempts to vote multiple times will result in disqualification and potential disciplinary action.

4. **Deadline**: All votes must be submitted before the official closing time (as indicated on the main election countdown). Votes cast after the deadline will not be counted.
""";

  void _continueToVoting() {
    if (_isAgreed) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const VotingPage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundWhite,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Election Terms', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black87)),
        centerTitle: true,
        backgroundColor: backgroundWhite,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Review Voting Agreement',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Text(
                    agreementText,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: _isAgreed,
                    onChanged: (bool? newValue) {
                      setState(() {
                        _isAgreed = newValue ?? false;
                      });
                    },
                    activeColor: submitButtonBlue,
                    checkColor: Colors.white,
                    side: BorderSide(
                      color: Colors.grey.shade400,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isAgreed = !_isAgreed;
                      });
                    },
                    child: const Padding(
                      padding: EdgeInsets.only(top: 2.0),
                      child: Text(
                        'I agree to the Election Terms and Conditions',
                        style: TextStyle(fontSize: 15, color: Colors.black87),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isAgreed ? _continueToVoting : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isAgreed ? submitButtonBlue : agreementButtonBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                  disabledBackgroundColor: agreementButtonBlue,
                  disabledForegroundColor: Colors.white70,
                ),
                child: const Text(
                  'Continue to Voting',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class VotingPage extends StatefulWidget { 
  const VotingPage({super.key});

  @override
  State<VotingPage> createState() => _VotingPageState(); 
}

class _VotingPageState extends State<VotingPage> { 
  final List<Candidate> candidates = [
    // President Candidates
    Candidate(id: 'p1', name: 'Emily Chen', position: 'President', avatarColor: Colors.red.shade400),
    
    // Vice President Candidates

    // Treasurer Candidates

    // Secretary Candidates

    // Student Representative Candidates
  ];

  String? selectedPresidentId;
  String? selectedVicePresidentId;
  String? selectedTreasurerId;
  String? selectedSecretaryId;
  String? selectedStudentRepresentativeId;
  
  int _selectedIndex = 1; 

  Map<String, List<Candidate>> get _candidatesByPosition {
    final Map<String, List<Candidate>> grouped = {};
    for (var candidate in candidates) {
      if (!grouped.containsKey(candidate.position)) {
        grouped[candidate.position] = [];
      }
      grouped[candidate.position]!.add(candidate);
    }
    return grouped;
  }

  // Check if all required positions are selected
  bool get _isVoteValid {

    return selectedPresidentId != null; // &&
    /* DISABLED OTHER SELECTION FOR NOW
           selectedVicePresidentId != null &&
           selectedTreasurerId != null &&
           selectedSecretaryId != null &&
           selectedStudentRepresentativeId != null;
    */
  }

  // Function to handle selection change
  void _handleSelection(String position, String candidateId) {
    setState(() {
      switch (position) {
        case 'President':
          selectedPresidentId = candidateId;
          break;
        case 'Vice President':
          selectedVicePresidentId = candidateId;
          break;
        case 'Treasurer':
          selectedTreasurerId = candidateId;
          break;
        case 'Secretary':
          selectedSecretaryId = candidateId;
          break;
        case 'Student Representative':
          selectedStudentRepresentativeId = candidateId;
          break;
      }
    });
  }

  // Helper to find candidate by ID
  Candidate? _findCandidate(String? id) {
    if (id == null) return null;
    return candidates.firstWhere((c) => c.id == id, orElse: () => throw Exception('Candidate not found'));
  }

  Widget _buildSelectedCandidateItem(String position, String candidateId) {
    final candidate = _findCandidate(candidateId);
    if (candidate == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Candidate Avatar 
          CircleAvatar(
            radius: 24,
            backgroundColor: candidate.avatarColor,
            child: Text(
              candidate.initials,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          const SizedBox(width: 16),
          // Position and Name
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                position,
                style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.normal),
              ),
              Text(
                candidate.name,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Function to show the final vote confirmation page
  void _showConfirmationScreen() {
    if (!_isVoteValid) {
       // Show incomplete selection warning
       showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Incomplete Selection'),
          content: const Text('Please select a candidate for all positions before submitting.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close', style: TextStyle(color: statusRed)),
            ),
          ],
        ),
      );
      return;
    }

    final Map<String, String?> currentSelections = {
      'President': selectedPresidentId,
      'Vice President': selectedVicePresidentId,
      'Treasurer': selectedTreasurerId,
      'Secretary': selectedSecretaryId,
      'Student Representative': selectedStudentRepresentativeId,
    };

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return Scaffold(
            backgroundColor: backgroundWhite,
            appBar: AppBar(
              title: const Text('Confirm Your Vote', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black87)),
              backgroundColor: backgroundWhite,
              elevation: 0,
              automaticallyImplyLeading: false, // Hide default back button
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Confirm Your Vote',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Please review your selections carefully before finalizing your vote. Once confirmed, changes cannot be made.',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your Selections',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Review your choices for each position below.',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),

                        ...currentSelections.entries.map((entry) {
                          if (entry.value != null) {
                            return _buildSelectedCandidateItem(entry.key, entry.value!);
                          }
                          return const SizedBox.shrink();
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
            // Bottom Buttons
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Confirm Vote Button
                  ElevatedButton(
                    onPressed: () {
                      // Close confirmation screen, then show success dialog
                      Navigator.of(context).pop(); 
                      _finalSubmitVote();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: submitButtonBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 5,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Confirm Vote', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 10),
                  // Edit Vote Button
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Go back to VotingPage for editing
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: submitButtonBlue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: submitButtonBlue, width: 2),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Edit Vote', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  void _finalSubmitVote() {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text('Vote Successfully Finalized!'),
      content: const Text(
        'Thank you for casting your vote. Your selection has been recorded.'
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // Dismiss alert
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const LiveVotePage()),
              (route) => false,
            );
          },
          child: const Text('OK', style: TextStyle(color: deepIndigoBlue)),
        ),
      ],
    ),
  );
}

  Widget _buildPositionVotingSection(String position, List<Candidate> candidates) {
    String? selectedId;
    switch (position) {
      case 'President':
        selectedId = selectedPresidentId;
        break;
      case 'Vice President':
        selectedId = selectedVicePresidentId;
        break;
      case 'Treasurer':
        selectedId = selectedTreasurerId;
        break;
      case 'Secretary':
        selectedId = selectedSecretaryId;
        break;
      case 'Student Representative':
        selectedId = selectedStudentRepresentativeId;
        break;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              position,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(width: 8),
            const Text(
              '*Please Select atleast one',
              style: TextStyle(fontSize: 12, color: statusRed, fontStyle: FontStyle.italic),
            ),
          ],
        ),
        const SizedBox(height: 12),
        
        // List of candidates for this position
        ...candidates.map((candidate) {
          final isSelected = selectedId == candidate.id;
          
          return GestureDetector(
            onTap: () => _handleSelection(position, candidate.id),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? deepIndigoBlue : Colors.grey.shade300, 
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Custom Radio Button
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? deepIndigoBlue : Colors.grey.shade500,
                        width: 2,
                      ),
                      color: isSelected ? deepIndigoBlue : Colors.transparent,
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, size: 16, color: Colors.white)
                        : null,
                  ),
                  const SizedBox(width: 16),
                  
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: candidate.avatarColor,
                    child: Text(
                      candidate.initials,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                  const SizedBox(width: 16),
                  
                  // Candidate Name
                  Text(
                    candidate.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      color: backgroundWhite, 
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: ElevatedButton(
        onPressed: _isVoteValid ? _showConfirmationScreen : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: submitButtonBlue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 5,
          minimumSize: const Size(double.infinity, 50),
        ),
        child: const Text(
          'Submit Votes',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundWhite,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(), 
        ), 
        title: const Text('Election Overview & Parties', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black87)),
        backgroundColor: backgroundWhite,
        elevation: 0,
        toolbarHeight: 50,
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Search candidates',
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Listing of Candidates',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Select the Candidate you want to vote',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      ..._candidatesByPosition.entries.map((entry) {
                        final position = entry.key;
                        final candidates = entry.value;
                        
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24.0),
                          child: _buildPositionVotingSection(position, candidates),
                        );
                      }),
                      
                      const SizedBox(height: 110), 
                    ],
                  ),
                ),
              ),
            ],
          ),
            Positioned(
            left: 0,
            right: 0,
            bottom: 0, 
            child: _buildSubmitButton(),
          ),
        ],
      ),
      
    );
  }
}
