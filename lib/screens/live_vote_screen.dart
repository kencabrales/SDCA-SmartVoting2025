import 'package:flutter/material.dart';
import 'dart:async'; 
import 'custom_app_bar.dart';  

class LiveVotePage extends StatefulWidget {
  const LiveVotePage({super.key});

  @override
  State<LiveVotePage> createState() => _LiveVotePageState();
}

class _LiveVotePageState extends State<LiveVotePage> {
  final Color primaryBlue = const Color.fromARGB(255, 25, 118, 210);

  final Map<String, List<Map<String, dynamic>>> roleCandidates = const {
    'President': [
      {
        'name': 'Emily Clark',
        'party': 'Youth For Change',
        'votes': 15480,
        'image': 'https://placehold.co/100x100/F0F0F0/000000/png?text=EC',
      },
      {
        'name': 'David Lee',
        'party': 'Progressive Alliance',
        'votes': 12100,
        'image': 'https://placehold.co/100x100/F0F0F0/000000/png?text=DL',
      },
    ],
    'Vice President': [
      {
        'name': 'Jessica Kim',
        'party': 'Campus Innovators',
        'votes': 7800,
        'image': 'https://placehold.co/100x100/F0F0F0/000000/png?text=JK',
      },
      {
        'name': 'Alex Rodriguez',
        'party': 'United Students',
        'votes': 6500,
        'image': 'https://placehold.co/100x100/F0F0F0/000000/png?text=AR',
      },
    ],
    'Secretary': [
      {
        'name': 'Sarah Khan',
        'party': 'Student Voice',
        'votes': 9870,
        'image': 'https://placehold.co/100x100/F0F0F0/000000/png?text=SK',
      },
      {
        'name': 'Michael Chen',
        'party': 'Future Leaders',
        'votes': 8550,
        'image': 'https://placehold.co/100x100/F0F0F0/000000/png?text=MC',
      },
    ]
  };

  @override
  Widget build(BuildContext context) {
    final List<String> roles = roleCandidates.keys.toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      
      body: Stack(
        children: [
          // Main content is scrollable
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
                    child: _LiveVoteCountdown(primaryBlue: primaryBlue),
                  ),
                ),

                const SizedBox(height: 32),

                const Text(
                  'Candidates',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),

                ...roles.expand((role) {
                  final candidates = roleCandidates[role]!;
                  return [
                    _RoleSectionHeader(role: role),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12.0,
                        mainAxisSpacing: 12.0,
                        childAspectRatio: 0.75, 
                      ),
                      itemCount: candidates.length,
                      itemBuilder: (context, index) {
                        final candidate = candidates[index];
                        return _CandidateCard(
                          name: candidate['name'],
                          party: candidate['party'],
                          votes: candidate['votes'],
                          imageUrl: candidate['image'],
                          primaryColor: primaryBlue,
                        );
                      },
                    ),
                    const SizedBox(height: 24), 
                  ];
                }),
                
                const SizedBox(height: 100),
              ],
            ),
          ),
          
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              color: Colors.white,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Starting the voting process...')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, 
                  backgroundColor: primaryBlue,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  'Vote Now',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
      
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text(
        'Election Day',
        style: TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: false, 
      automaticallyImplyLeading: false, 
      titleSpacing: 0,

      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: CircleAvatar(
          radius: 18,
          backgroundColor: Colors.grey.shade200,
          backgroundImage: const NetworkImage('https://placehold.co/100x100/F0F0F0/000000/png?text=JD'),
        ),
      ),

      actions: [
        IconButton(
          icon: Icon(Icons.help_outline, color: primaryBlue),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }
  
}

class _RoleSectionHeader extends StatelessWidget {
  final String role;
  const _RoleSectionHeader({required this.role});

  @override
  Widget build(BuildContext context) {
    return Text(
      role,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}

class _LiveVoteCountdown extends StatefulWidget {
  final Color primaryBlue;
  const _LiveVoteCountdown({required this.primaryBlue});

  @override
  State<_LiveVoteCountdown> createState() => _LiveVoteCountdownState();
}

class _LiveVoteCountdownState extends State<_LiveVoteCountdown> {
  late Duration _timeRemaining;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timeRemaining = const Duration(days: 4, hours: 23, minutes: 59, seconds: 58);
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeRemaining.inSeconds > 0) {
        if (mounted) {
          setState(() {
            _timeRemaining = _timeRemaining - const Duration(seconds: 1);
          });
        }
      } else {
        _timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final int days = _timeRemaining.inDays;
    final int hours = _timeRemaining.inHours.remainder(24);
    final int minutes = _timeRemaining.inMinutes.remainder(60);
    final int seconds = _timeRemaining.inSeconds.remainder(60);

    final countdownValues = [
      {'value': days.toString().padLeft(2, '0'), 'label': 'days'},
      {'value': hours.toString().padLeft(2, '0'), 'label': 'hours'},
      {'value': minutes.toString().padLeft(2, '0'), 'label': 'minutes'},
      {'value': seconds.toString().padLeft(2, '0'), 'label': 'seconds'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Voting Ends In',
          style: TextStyle(
            fontSize: 18, 
            fontWeight: FontWeight.w600,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: countdownValues.map((item) {
            return _CountdownSegment(
              value: item['value']!,
              label: item['label']!,
              color: widget.primaryBlue,
            );
          }).toList(),
        ),
      ],
    );
  }
}
class _CountdownSegment extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _CountdownSegment({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 40,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
class _CandidateCard extends StatelessWidget {
  final String name;
  final String party;
  final int votes;
  final String imageUrl;
  final Color primaryColor;

  const _CandidateCard({
    required this.name,
    required this.party,
    required this.votes,
    required this.imageUrl,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    final formattedVotes = votes.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Candidate Image
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: NetworkImage(imageUrl),
            ),
            const SizedBox(height: 10),
            
            // Candidate Name
            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            
            // Partylist
            Text(
              party,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 10),

            // Vote Count
            Text(
              formattedVotes,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primaryColor, 
              ),
            ),
            
            // Votes label
            const Text(
              'votes',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
