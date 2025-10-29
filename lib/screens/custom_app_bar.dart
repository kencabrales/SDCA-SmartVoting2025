import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onItemTapped,
  });

  final int currentIndex;
  
  final ValueChanged<int> onItemTapped;

  static const Color primaryAppColor = Color(0xFF3949AB);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex, 
      type: BottomNavigationBarType.fixed, 
      selectedItemColor: const Color.fromARGB(255, 0, 153, 255), 
      unselectedItemColor: Colors.grey.shade600,
      showUnselectedLabels: true, 
      
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_filled),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart),
          label: 'Election',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.sensors_sharp),
          label: 'Live Vote',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.groups_2),
          label: 'Partylist',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
      onTap: onItemTapped,
    );
  }
}
