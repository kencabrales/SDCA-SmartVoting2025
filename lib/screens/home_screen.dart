import 'package:flutter/material.dart';

import 'election_screen.dart';  
import 'live_vote_screen.dart';  
import 'partylist_screen.dart'; 
import 'profile_screen.dart'; 
import 'custom_app_bar.dart'; 

class HomeDashboardContent extends StatelessWidget {
  final VoidCallback onVoteNow;
  const HomeDashboardContent({super.key, required this.onVoteNow});

  Widget _buildPageContent() {
    return SingleChildScrollView( 
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: 16),
          // --- Main Title for Countdown ---
          const Center(
            child: Text(
              'Election Countdown',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          // --- INSERTED Live Vote Count / Countdown Widget ---
          _ElectionCountdownSection(onVoteNow: onVoteNow),
          
          const SizedBox(height: 24),
          const _PartiesAndCandidatesSection(),
          const SizedBox(height: 24),
          const _ThingsToKnowSection(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildPageContent();
  }
}

// --- Live Vote Count ---

// Helper widget for a single time unit (e.g., "04" and "days")
class _TimeCard extends StatelessWidget {
  final String value;
  final String label;

  const _TimeCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w900,
            color: const Color.fromARGB(255, 25, 118, 210), 
            height: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Colors.black54,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

// The main countdown widget
class _ElectionCountdownSection extends StatelessWidget {
  final VoidCallback onVoteNow;
  const _ElectionCountdownSection({required this.onVoteNow});

  @override
  Widget build(BuildContext context) {
    // Mock countdown values
    final List<Map<String, String>> countdownData = [
      {'value': '04', 'label': 'days'},
      {'value': '23', 'label': 'hours'},
      {'value': '59', 'label': 'minutes'},
      {'value': '58', 'label': 'seconds'},
    ];

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              'Voting Ends In',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            
            // Countdown Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: countdownData.map((data) {
                return _TimeCard(
                  value: data['value']!,
                  label: data['label']!,
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            // Reminder Text
            Text(
              "You have 3 days left to vote. Don't miss your chance!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.red.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
            
            const SizedBox(height: 24),

            // Vote Now Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: onVoteNow,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 25, 118, 210), // Primary Blue
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  'Vote Now',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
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

// --- Parties & Candidates ---
class _PartiesAndCandidatesSection extends StatelessWidget {
  const _PartiesAndCandidatesSection(); 

  final List<Color> partyColors = const [
    Colors.black,
    Color(0xFF3F51B5), 
    Color(0xFFE57373), 
  ];
  
  Widget _CandidateTile(Color color) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300, width: 1),
      ),
      child: Center(
        child: Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: color == const Color(0xFF3F51B5) ? const Icon(Icons.gavel, color: Colors.white, size: 20) : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Parties & Candidates',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _CandidateTile(partyColors[0])),
            const SizedBox(width: 16),
            Expanded(child: _CandidateTile(partyColors[1])),
            const SizedBox(width: 16),
            Expanded(child: _CandidateTile(partyColors[2])),
          ],
        ),
      ],
    );
  }
}

// --- Things to know Section ---
class _ThingsToKnowSection extends StatelessWidget {
  const _ThingsToKnowSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Things to know',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _InfoCard(
                text: 'Get to know our Partylist!',
                color: const Color(0xFF4FC3F7), 
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _InfoCard(
                text: 'FAQs & Voter Education',
                color: const Color(0xFF4DB6AC), 
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _InfoCard(
                text: 'Worried about Transparency?',
                color: const Color(0xFF3949AB), 
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Information card for the 'Things to know'
class _InfoCard extends StatelessWidget {
  final String text;
  final Color color;

  const _InfoCard({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

// --- Main HomePage Widget ---
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0; 

 void _onItemTapped(int index) {
  // If the user taps the Vote Now button on the dashboard (index 1), 
  // we navigate to the election screen and the Bottom NavBar reflects it.
  if (index == _currentIndex) return;
  setState(() {
    _currentIndex = index;
  });
}

  Widget _buildPageContent() {
    switch (_currentIndex) {
      case 0:
        // Pass the navigation function to the dashboard content
        return HomeDashboardContent(onVoteNow: () => _onItemTapped(1)); 
      case 1:
        return ElectionPage();
      case 2:
        return LiveVotePage();
      case 3:
        return PartylistPage();
      case 4:
        return ProfilePage();
      default:
        return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Assuming CustomBottomNavBar is imported and available
    final CustomBottomNavBar navBar = CustomBottomNavBar(
        currentIndex: _currentIndex,
        onItemTapped: _onItemTapped,
      );

    return Scaffold(
      // Only show the custom AppBar on the Home tab
      appBar: _currentIndex == 0 ? _buildHomeAppBar(context) : null,
      body: _buildPageContent(),
      bottomNavigationBar: navBar,
    );
  }

  // Extracted and retained the home AppBar implementation
  PreferredSizeWidget _buildHomeAppBar(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage('https://placehold.co/100x100/3949AB/FFFFFF/png?text=JD'),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red.shade600,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Status: Not Voted',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.help_outline, color: Color(0xFF3949AB)),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}
