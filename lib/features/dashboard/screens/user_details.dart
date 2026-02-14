import 'dart:convert';
import 'dart:typed_data';

import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/model/rank_model.dart';
import 'package:flutter/material.dart';

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key});

  /// ✅ Rank List (MUST BE DEFINED)
  static final List<RankModel> ranks = [
    RankModel(
      title: "Group Leader",
      members: 10,
      icon: Icons.groups,
      color: Colors.green,
    ),
    RankModel(
      title: "Cluster Leader",
      members: 100,
      icon: Icons.hub,
      color: Colors.teal,
    ),
    RankModel(
      title: "Block Coordinator",
      members: 1000,
      icon: Icons.account_tree,
      color: Colors.blue,
    ),
    RankModel(
      title: "District Coordinator",
      members: 10000,
      icon: Icons.location_city,
      color: Colors.indigo,
    ),
    RankModel(
      title: "State Coordinator",
      members: 100000,
      icon: Icons.map,
      color: Colors.deepPurple,
    ),
    RankModel(
      title: "Regional Director",
      members: 1000000,
      icon: Icons.public,
      color: Colors.orange,
    ),
    RankModel(
      title: "National Director",
      members: 10000000,
      icon: Icons.flag,
      color: Colors.red,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final user = UserSession.userdetails ?? {};

    return Scaffold(
      appBar: AppBar(title: const Text("Profile"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildProfileHeader(user),
            const SizedBox(height: 20),
            buildRankCard(user),
            const SizedBox(height: 20),
            _buildBusinessCard(user),
            const SizedBox(height: 20),
            _buildContactCard(user),
            const SizedBox(height: 20),
            _buildPersonalCard(user),
          ],
        ),
      ),
    );
  }

  /// ✅ PROFILE HEADER (FIXED BASE64)
  Widget _buildProfileHeader(Map user) {
    Uint8List? imageBytes;

    if (user['profile_image_base64'] != null &&
        user['profile_image_base64'].toString().isNotEmpty) {
      try {
        imageBytes = base64Decode(user['profile_image_base64']);
      } catch (_) {}
    }

    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.grey.shade300,
          backgroundImage: imageBytes != null ? MemoryImage(imageBytes) : null,
          child: imageBytes == null
              ? const Icon(Icons.person, size: 60, color: Colors.grey)
              : null,
        ),
        const SizedBox(height: 12),
        Text(
          user['full_name'] ?? '',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            user['role'] ?? '',
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  /// ✅ RANK CARD
  Widget buildRankCard(Map user) {
    int teamCount =
        int.tryParse(user['total_team_purchase']?.toString() ?? '0') ?? 0;

    RankModel currentRank = ranks.first;

    for (var rank in ranks) {
      if (teamCount >= rank.members) {
        currentRank = rank;
      } else {
        break;
      }
    }

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [
              currentRank.color.withOpacity(0.15),
              currentRank.color.withOpacity(0.05),
            ],
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: currentRank.color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(currentRank.icon, color: currentRank.color, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentRank.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: currentRank.color,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Team Members: $teamCount",
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBusinessCard(Map user) {
    return _card("Business Summary", [
      _infoRow("Employee ID", user['employee_id']),
      _infoRow("Emp Code", user['emp_code']),
      _infoRow("Self Purchase", user['total_self_purchase']),
      _infoRow("Team Count", user['total_team_purchase']),
      _infoRow("Join Date", user['join_date']?.toString().split('T').first),
    ]);
  }

  Widget _buildContactCard(Map user) {
    return _card("Contact Information", [
      _infoRow("Mobile", user['mobile_number']),
      _infoRow("Email", user['email']),
      _infoRow("Area", user['area']),
      _infoRow("City", user['city']),
      _infoRow("State", user['state']),
      _infoRow("Pin Code", user['pin_code']),
      _infoRow("Address", user['address']),
    ]);
  }

  Widget _buildPersonalCard(Map user) {
    return _card("Personal Details", [
      _infoRow("Father Name", user['father_name']),
      _infoRow("Supervisor", user['supervisor_name']),
      _infoRow("ID Card", user['id_card']),
      _infoRow("Status", user['emp_status']),
    ]);
  }

  Widget _card(String title, List<Widget> children) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(
              value?.toString() ?? "-",
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
