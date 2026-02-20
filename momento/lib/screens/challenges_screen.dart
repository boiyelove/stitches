import 'package:flutter/material.dart';
import 'create_challenge_screen.dart';
import 'profile_screen.dart';
import 'challenge_details_screen.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Challenges',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111418),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreateChallengeScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add, color: Color(0xFF111418)),
                  ),
                ],
              ),
            ),
            
            // Tab Bar
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xFFDBE0E6)),
                ),
              ),
              child: Row(
                children: [
                  _buildTab('All', true),
                  _buildTab('Group', false),
                  _buildTab('Self', false),
                ],
              ),
            ),
            
            // Challenge List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildChallengeCard(
                    'Group',
                    'Fitness Challenge',
                    '10000 steps a day',
                    'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400',
                  ),
                  const SizedBox(height: 16),
                  _buildChallengeCard(
                    'Self',
                    'Reading Challenge',
                    'Read 10 books this year',
                    'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=400',
                  ),
                  const SizedBox(height: 16),
                  _buildChallengeCard(
                    'Group',
                    'Meditation Challenge',
                    'Meditate for 15 minutes daily',
                    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
                  ),
                  const SizedBox(height: 16),
                  _buildChallengeCard(
                    'Self',
                    'Language Learning',
                    'Learn 5 new words a day',
                    'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=400',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  Widget _buildTab(String title, bool isActive) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? const Color(0xFF111418) : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isActive ? const Color(0xFF111418) : const Color(0xFF60758A),
          ),
        ),
      ),
    );
  }

  Widget _buildChallengeCard(String type, String title, String description, String imageUrl) {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ChallengeDetailsScreen(),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      type,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF60758A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111418),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF60758A),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 1,
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0xFFF0F2F5),
                  ),
                  child: const Icon(
                    Icons.image,
                    color: Color(0xFF60758A),
                    size: 32,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFF0F2F5))),
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF111418),
        unselectedItemColor: const Color(0xFF60758A),
        currentIndex: 1,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: 'Challenges',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfileScreen(),
              ),
            );
          }
        },
      ),
    );
  }
}
