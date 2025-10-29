import 'package:flutter/material.dart';

class PartylistPage extends StatefulWidget {
  const PartylistPage({super.key});

  @override
  State<PartylistPage> createState() => _PartylistPageState();
}

class _PartylistPageState extends State<PartylistPage> {
  final int _selectedIndex = 3; // Partylist tab

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: Text(
          'School Council Vote',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            children: [
              _buildPartyCard(
                title: 'The Innovators Alliance',
                imagePath: 'assets/innovators.jpg',
              ),
              SizedBox(height: 16),
              _buildPartyCard(
                title: 'Student Unity Front',
                imagePath: 'assets/unity.jpg',
              ),
              SizedBox(height: 16),
              _buildPartyCard(
                title: 'Future Leaders Coalition',
                imagePath: 'assets/leaders.jpg',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPartyCard({required String title, required String imagePath}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Container(
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black87],
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}