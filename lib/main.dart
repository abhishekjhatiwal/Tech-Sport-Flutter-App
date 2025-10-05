import 'package:flutter/material.dart';

import 'dart:convert';

void main() {
  runApp(const SportsSkillsApp());
}

class SportsSkillsApp extends StatelessWidget {
  const SportsSkillsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sports Skills',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        fontFamily: 'Poppins',
      ),
      home: const SkillsHomePage(),
    );
  }
}

// Model class for Skill
class Skill {
  final String name;
  final String level;
  final String image;

  Skill({
    required this.name,
    required this.level,
    required this.image,
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] as String,
      level: json['level'] as String,
      image: json['image'] as String,
    );
  }
}

class SkillsHomePage extends StatefulWidget {
  const SkillsHomePage({Key? key}) : super(key: key);

  @override
  State<SkillsHomePage> createState() => _SkillsHomePageState();
}

class _SkillsHomePageState extends State<SkillsHomePage> {
  List<Skill> allSkills = [];
  Map<String, List<Skill>> groupedSkills = {};
  final List<String> levelOrder = ['Basic', 'Intermediate', 'Advanced'];

  @override
  void initState() {
    super.initState();
    _loadSkills();
  }

  void _loadSkills() {
    // Sample JSON data - Replace with your actual data source
    const String jsonData = '''
    [
      {"name": "Dribbling", "level": "Basic", "image": "https://images.unsplash.com/photo-1579952363873-27f3bade9f55?w=400"},
      {"name": "Passing", "level": "Basic", "image": "https://images.unsplash.com/photo-1511886929837-354d827aae26?w=400"},
      {"name": "Ball Control", "level": "Basic", "image": "https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=400"},
      {"name": "Vault", "level": "Intermediate", "image": "https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=400"},
      {"name": "Sprinting", "level": "Intermediate", "image": "https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=400"},
      {"name": "Footwork", "level": "Intermediate", "image": "https://images.unsplash.com/photo-1571902943202-507ec2618e8f?w=400"},
      {"name": "Agility", "level": "Advanced", "image": "https://images.unsplash.com/photo-1517838277536-f5f99be501cd?w=400"},
      {"name": "Tactical Play", "level": "Advanced", "image": "https://images.unsplash.com/photo-1489944440615-453fc2b6a9a9?w=400"},
      {"name": "Power Training", "level": "Advanced", "image": "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=400"}
    ]
    ''';

    final List<dynamic> jsonList = json.decode(jsonData);
    allSkills = jsonList.map((json) => Skill.fromJson(json)).toList();

    // Group skills by level
    groupedSkills = {};
    for (var skill in allSkills) {
      if (!groupedSkills.containsKey(skill.level)) {
        groupedSkills[skill.level] = [];
      }
      groupedSkills[skill.level]!.add(skill);
    }

    setState(() {});
  }

  Color _getLevelColor(String level) {
    switch (level) {
      case 'Basic':
        return const Color(0xFF4CAF50);
      case 'Intermediate':
        return const Color(0xFFFF9800);
      case 'Advanced':
        return const Color(0xFFF44336);
      default:
        return Colors.grey;
    }
  }

  IconData _getLevelIcon(String level) {
    switch (level) {
      case 'Basic':
        return Icons.play_circle_outline;
      case 'Intermediate':
        return Icons.trending_up;
      case 'Advanced':
        return Icons.emoji_events;
      default:
        return Icons.star;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Skills Training',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Master your abilities level by level',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Skills grouped by level
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 20),
                itemCount: levelOrder.length,
                itemBuilder: (context, index) {
                  final level = levelOrder[index];
                  final skills = groupedSkills[level] ?? [];

                  if (skills.isEmpty) return const SizedBox.shrink();

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: _getLevelColor(level).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                _getLevelIcon(level),
                                color: _getLevelColor(level),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              level,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: _getLevelColor(level),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _getLevelColor(level).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${skills.length} skills',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _getLevelColor(level),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 200,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: skills.length,
                          itemBuilder: (context, skillIndex) {
                            return SkillCard(
                              skill: skills[skillIndex],
                              levelColor: _getLevelColor(level),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SkillCard extends StatelessWidget {
  final Skill skill;
  final Color levelColor;

  const SkillCard({
    Key? key,
    required this.skill,
    required this.levelColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        elevation: 2,
        shadowColor: Colors.black12,
        child: InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${skill.name} selected'),
                duration: const Duration(seconds: 1),
              ),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image container
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: levelColor.withOpacity(0.1),
                  ),
                  child: Image.network(
                    skill.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: levelColor.withOpacity(0.1),
                        child: Icon(
                          Icons.sports,
                          size: 48,
                          color: levelColor.withOpacity(0.5),
                        ),
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(levelColor),
                          strokeWidth: 2,
                        ),
                      );
                    },
                  ),
                ),
              ),
              // Skill name
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        skill.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1A1A),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 3,
                        width: 30,
                        decoration: BoxDecoration(
                          color: levelColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
