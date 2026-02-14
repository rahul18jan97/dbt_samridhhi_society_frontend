import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:flutter/material.dart';

enum MemberScope { team, all }

enum SearchType { name, mobile }

class MemberSelector extends StatefulWidget {
  final Function(String mobile) onSelected;

  const MemberSelector({super.key, required this.onSelected});

  @override
  State<MemberSelector> createState() => _MemberSelectorState();
}

class _MemberSelectorState extends State<MemberSelector> {
  MemberScope scope = MemberScope.team;
  SearchType searchType = SearchType.name;

  List members = [];
  bool loading = false;

  final TextEditingController searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadMembers(); // ✅ LOAD TEAM BY DEFAULT
  }

  /// LOAD MEMBERS WITHOUT SEARCH
  Future<void> loadMembers() async {
    setState(() => loading = true);

    final res = await ApiService.searchMembers(
      scope: scope == MemberScope.team ? "TEAM" : "ALL",
      searchType: searchType == SearchType.name ? "NAME" : "MOBILE",
      searchText: "", // empty search → backend returns team
    );

    setState(() {
      members = res.data['data'] ?? [];
      loading = false;
    });
  }

  /// SEARCH MEMBERS
  Future<void> search(String value) async {
    if (value.length < 2) {
      loadMembers(); // fallback
      return;
    }

    setState(() => loading = true);

    final res = await ApiService.searchMembers(
      scope: scope == MemberScope.team ? "TEAM" : "ALL",
      searchType: searchType == SearchType.name ? "NAME" : "MOBILE",
      searchText: value,
    );

    setState(() {
      members = res.data['data'] ?? [];
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Buy For",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        /// 🔘 TEAM
        RadioListTile(
          value: MemberScope.team,
          groupValue: scope,
          title: const Text("My Team Members"),
          onChanged: (v) {
            setState(() {
              scope = v!;
              members.clear();
            });
            loadMembers(); // ✅ AUTO LOAD
          },
        ),

        /// 🔘 ALL
        RadioListTile(
          value: MemberScope.all,
          groupValue: scope,
          title: const Text("All Members"),
          onChanged: (v) {
            setState(() {
              scope = v!;
              members.clear();
            });
            loadMembers(); // ✅ AUTO LOAD
          },
        ),

        /// SEARCH
        TextField(
          controller: searchCtrl,
          onChanged: search,
          keyboardType: searchType == SearchType.mobile
              ? TextInputType.phone
              : TextInputType.text,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: "Search member...",
          ),
        ),

        const SizedBox(height: 8),

        /// CONTENT
        if (loading)
          const Center(child: CircularProgressIndicator())
        else if (members.isEmpty)
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "No members found",
              style: TextStyle(color: Colors.grey),
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: members.length,
            itemBuilder: (context, index) {
              final m = members[index];
              return ListTile(
                leading: const Icon(Icons.person),
                title: Text(m['full_name']),
                subtitle: Text(m['mobile_number']),
                onTap: () {
                  widget.onSelected(m['mobile_number']);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Selected ${m['full_name']}")),
                  );
                },
              );
            },
          ),
      ],
    );
  }
}
