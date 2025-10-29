import 'package:flutter/material.dart';

enum UserStatus {
  notVoted, 
  voted, 
  admin,
}

class NavigationTopBar extends StatelessWidget {
  final UserStatus status; 

  const NavigationTopBar({
    super.key,
    this.status = UserStatus.notVoted, 
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const _ProfileAvatar(),
              const SizedBox(width: 10),
              _StatusBadge(status: status),
            ],
          ),
          IconButton(
            icon: const Icon(
              Icons.help_outline,
              color: Colors.blue,
              size: 36.0,
            ),
            onPressed: () {
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar();

  @override
  Widget build(BuildContext context) {
    return const CircleAvatar(
      radius: 25,
      backgroundImage: AssetImage('assets/profile_placeholder.png'),
      backgroundColor: Colors.grey,
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final UserStatus status; 

  const _StatusBadge({required this.status});

  // method dsplay
  String _getStatusText(UserStatus currentStatus) {
    switch (currentStatus) {
      case UserStatus.notVoted:
        return 'Status: Not Voted';
      case UserStatus.voted:
        return 'Status: Voted';
      case UserStatus.admin:
        return 'Status: Admin';
    }
  }

  // Based Status
  Color _getStatusColor(UserStatus currentStatus) {
    switch (currentStatus) {
      case UserStatus.notVoted:
        return const Color(0xFFC7433B); // di bumoto
      case UserStatus.voted:
        return const Color(0xFF66BB6A); // bumoto
      case UserStatus.admin:
        return const Color(0xFF263238); // admin
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: _getStatusColor(status), 
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Text(
        _getStatusText(status),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
