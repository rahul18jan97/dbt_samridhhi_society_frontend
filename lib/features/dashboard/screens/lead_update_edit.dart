import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/validators.dart';

class LeadEditScreen extends StatefulWidget {
  final Map lead;
  const LeadEditScreen({super.key, required this.lead});

  @override
  State<LeadEditScreen> createState() => _LeadEditScreenState();
}

class _LeadEditScreenState extends State<LeadEditScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late TextEditingController nameCtrl;
  late TextEditingController mobileCtrl;
  late TextEditingController dobCtrl;
  late TextEditingController pinCtrl;
  late TextEditingController addressCtrl;
  late TextEditingController cityCtrl;
  late TextEditingController stateCtrl;
  late TextEditingController teamCtrl;
  late TextEditingController remarksCtrl;

  String probability = "Hot";
  String callType = "Self";
  String leadStatus = "NEW";
  String product = "--select--";

  DateTime meetingDate = DateTime.now();
  TimeOfDay meetingTime = TimeOfDay.now();

  Map objectData = {};

  @override
  @override
  void initState() {
    super.initState();

    final rawObject = widget.lead['object_data'];

    if (rawObject is Map) {
      objectData = rawObject;
    } else if (rawObject is String && rawObject.isNotEmpty) {
      try {
        objectData = jsonDecode(rawObject);
      } catch (_) {
        objectData = {};
      }
    } else {
      objectData = {};
    }

    nameCtrl = TextEditingController(
      text: (widget.lead['name'] ?? "").toString(),
    );

    mobileCtrl = TextEditingController(
      text: (widget.lead['mobile_number'] ?? "").toString(),
    );

    dobCtrl = TextEditingController(text: (objectData['dob'] ?? "").toString());
    pinCtrl = TextEditingController(
      text: (objectData['pin_code'] ?? "").toString(),
    );
    addressCtrl = TextEditingController(
      text: (objectData['address'] ?? "").toString(),
    );
    cityCtrl = TextEditingController(
      text: (objectData['city'] ?? "").toString(),
    );
    stateCtrl = TextEditingController(
      text: (objectData['state'] ?? "").toString(),
    );
    teamCtrl = TextEditingController(
      text: (objectData['team_member'] ?? "").toString(),
    );
    remarksCtrl = TextEditingController(
      text: (objectData['remarks'] ?? "").toString(),
    );

    probability = objectData['probability'] ?? "Hot";
    callType = objectData['call_type'] ?? "Self";
    product = objectData['product'] ?? "--select--";
    leadStatus = widget.lead['lead_status'] ?? "NEW";

    final meetingRaw = widget.lead['meeting_datetime'];

    if (meetingRaw != null && meetingRaw.toString().isNotEmpty) {
      try {
        final dt = DateTime.parse(meetingRaw.toString());
        meetingDate = dt;
        meetingTime = TimeOfDay.fromDateTime(dt);
      } catch (_) {}
    }
  }

  /* ---------------- DATE PICKERS ---------------- */

  Future<void> pickDOB() async {
    DateTime initialDate = DateTime.now().subtract(
      const Duration(days: 365 * 18),
    );

    if (dobCtrl.text.isNotEmpty) {
      try {
        initialDate = DateTime.parse(dobCtrl.text);
      } catch (_) {}
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      dobCtrl.text = formatDate(picked);
      setState(() {});
    }
  }

  Future<void> pickMeetingDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: meetingDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (d != null) setState(() => meetingDate = d);
  }

  Future<void> pickMeetingTime() async {
    final t = await showTimePicker(context: context, initialTime: meetingTime);
    if (t != null) setState(() => meetingTime = t);
  }

  String formatDate(DateTime d) {
    return "${d.year.toString().padLeft(4, '0')}-"
        "${d.month.toString().padLeft(2, '0')}-"
        "${d.day.toString().padLeft(2, '0')}";
  }

  /* ---------------- SUBMIT ---------------- */

  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;

    final meetingDateTime = DateTime(
      meetingDate.year,
      meetingDate.month,
      meetingDate.day,
      meetingTime.hour,
      meetingTime.minute,
    );

    final updatedObjectData = {
      "lead_name": nameCtrl.text,
      "probability": probability,
      "call_type": callType,
      "team_member": callType == "Team" ? teamCtrl.text : "",
      "dob": dobCtrl.text,
      "pin_code": pinCtrl.text,
      "address": addressCtrl.text,
      "city": cityCtrl.text,
      "state": stateCtrl.text,
      "product": product,
      "remarks": remarksCtrl.text,
    };

    final res = await ApiService.updateLead({
      "lead_id": widget.lead['lead_id'],
      "lead_status": leadStatus,
      "meeting_datetime": meetingDateTime.toIso8601String(),
      "object_data": updatedObjectData,
    });

    if (res != null && res['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lead updated successfully")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res?['message'] ?? "Update failed")),
      );
    }
  }

  /* ---------------- UI ---------------- */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Update Lead")),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// 🔒 FROZEN
            const SizedBox(height: 12),
            TextFormField(
              controller: nameCtrl,
              enabled: false,
              decoration: const InputDecoration(labelText: "Lead Name"),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: mobileCtrl,
              enabled: false,
              decoration: const InputDecoration(labelText: "Mobile Number"),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField(
              value: probability,
              decoration: const InputDecoration(labelText: "Probability"),
              items: [
                "Hot",
                "Warm",
                "Cold",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => probability = v!),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: RadioListTile(
                    title: const Text("Self"),
                    value: "Self",
                    groupValue: callType,
                    onChanged: (v) => setState(() => callType = v!),
                  ),
                ),
                Expanded(
                  child: RadioListTile(
                    title: const Text("With Team"),
                    value: "Team",
                    groupValue: callType,
                    onChanged: (v) => setState(() => callType = v!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (callType == "Team")
              TextFormField(
                controller: teamCtrl,
                validator: Validators.requiredField,
                decoration: const InputDecoration(labelText: "Team Member"),
              ),
            const SizedBox(height: 12),
            DropdownButtonFormField(
              value: leadStatus,
              decoration: const InputDecoration(labelText: "Lead Status"),
              items: [
                "NEW",
                "FOLLOW_UP",
                "POSITIVE_CLOSURE",
                "INVALID",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => leadStatus = v!),
            ),
            const SizedBox(height: 12),

            /// 🎂 DOB
            TextFormField(
              controller: dobCtrl,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Date of Birth",
                hintText: "YYYY-MM-DD",
                suffixIcon: Icon(Icons.calendar_today),
              ),
              onTap: pickDOB,
              validator: (v) {
                if (v == null || v.isEmpty) return "Please select DOB";
                try {
                  final dob = DateTime.parse(v);
                  if (dob.isAfter(DateTime.now())) {
                    return "DOB cannot be future";
                  }
                } catch (_) {
                  return "Invalid DOB";
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: pinCtrl,
              decoration: const InputDecoration(labelText: "PIN Code"),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: addressCtrl,
              decoration: const InputDecoration(labelText: "Address"),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: cityCtrl,
              decoration: const InputDecoration(labelText: "City"),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: stateCtrl,
              decoration: const InputDecoration(labelText: "State"),
            ),
            const SizedBox(height: 12),
            ListTile(
              title: Text(
                "Next Meeting Date: ${meetingDate.toLocal().toString().split(' ')[0]}",
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: pickMeetingDate,
            ),
            const SizedBox(height: 12),
            ListTile(
              title: Text("Next Meeting Time: ${meetingTime.format(context)}"),
              trailing: const Icon(Icons.access_time),
              onTap: pickMeetingTime,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField(
              value: product,
              decoration: const InputDecoration(labelText: "Product"),
              items: [
                "--select--",
                "Interested In Group",
                "Interested as Member",
                "Interested as Shop",
                "Interested to be a courier partner",
                "Interested to be others",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => product = v!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: remarksCtrl,
              decoration: const InputDecoration(labelText: "Remarks"),
            ),

            const SizedBox(height: 20),
            ElevatedButton(onPressed: submit, child: const Text("Update Lead")),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
