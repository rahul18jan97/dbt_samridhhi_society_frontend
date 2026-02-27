import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/validators.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:flutter/material.dart';

class RequestNewShop extends StatefulWidget {
  const RequestNewShop({super.key});

  @override
  State<RequestNewShop> createState() => _RequestNewShopState();
}

class _RequestNewShopState extends State<RequestNewShop> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final pinCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final stateCtrl = TextEditingController();
  final teamCtrl = TextEditingController();
  final remarksCtrl = TextEditingController();

  String probability = "Hot";
  String callType = "Self";
  String leadStatus = "NEW";
  String product = "--select--";

  DateTime meetingDate = DateTime.now();
  TimeOfDay meetingTime = TimeOfDay.now();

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

  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;

    final meetingDateTime = DateTime(
      meetingDate.year,
      meetingDate.month,
      meetingDate.day,
      meetingTime.hour,
      meetingTime.minute,
    );
    final payload = {
      "name": nameCtrl.text.trim(),
      "mobile_number": mobileCtrl.text.trim(),
      "lead_status": leadStatus,
      "meeting_datetime": DateTime.now()
          .toIso8601String(), // meetingDateTime.toIso8601String(), // API currently not accepting datetime, so sending as string. Fix API later.
      "created_by": UserSession.user['mobile_number'], // ✅ FIX
      "location": {"lat": 0, "lng": 0},
      "object_data": {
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
        "name": nameCtrl.text.trim(),
        "mobile_number": mobileCtrl.text.trim(),
        "lead_status": leadStatus,
        "meeting_datetime": DateTime.now()
            .toIso8601String(), // meetingDateTime.toIso8601String(), // API currently not accepting datetime, so sending as string. Fix API later.
        "created_by": UserSession.user['mobile_number'], // ✅ FIX
        "location": {"lat": 0, "lng": 0},
      },
    };
    print("Payload: $payload");
    final res = await ApiService.createShopRequest(payload);
    print(res);
    if (res['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Shop request created successfully")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(res['message'] ?? "Failed")));
    }
  }

  Future<void> pickDOB() async {
    DateTime initialDate = DateTime.now().subtract(
      const Duration(days: 365 * 18),
    );

    // If DOB already filled, reuse it
    if (dobCtrl.text.isNotEmpty) {
      try {
        initialDate = DateTime.parse(dobCtrl.text);
      } catch (_) {}
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        dobCtrl.text = formatDate(picked);
      });
    }
  }

  String formatDate(DateTime d) {
    return "${d.year.toString().padLeft(4, '0')}-"
        "${d.month.toString().padLeft(2, '0')}-"
        "${d.day.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Shop Request")),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 12),
            TextFormField(
              controller: nameCtrl,
              validator: Validators.requiredField,
              decoration: const InputDecoration(labelText: "Shop Name"),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: mobileCtrl,
              validator: Validators.mobile,
              maxLength: 10,
              decoration: const InputDecoration(labelText: "Mobile Number"),
              keyboardType: TextInputType.phone,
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
              onChanged: (v) => probability = v!,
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
                const SizedBox(height: 12),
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
            if (callType == "Team")
              TextFormField(
                controller: teamCtrl,
                validator: Validators.requiredField,
                decoration: const InputDecoration(
                  labelText: "Team Member (ID + Name)",
                ),
              ),
            const SizedBox(height: 12),
            DropdownButtonFormField(
              value: leadStatus,
              decoration: const InputDecoration(labelText: "Call Status"),
              items: [
                "NEW",
                // "FOLLOW_UP",
                // "POSITIVE_CLOSURE",
                // "INVALID",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => leadStatus = v!,
            ),
            // TextFormField(
            //   controller: dobCtrl,
            //   decoration: const InputDecoration(labelText: "DOB"),
            // ),
            const SizedBox(height: 12),
            TextFormField(
              controller: dobCtrl,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Date of Birth",
                hintText: "YYYY-MM-DD",
                suffixIcon: Icon(Icons.calendar_today),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please select DOB";
                }

                try {
                  final dob = DateTime.parse(value);
                  final today = DateTime.now();

                  if (dob.isAfter(today)) {
                    return "DOB cannot be in future";
                  }

                  final age =
                      today.year -
                      dob.year -
                      ((today.month < dob.month ||
                              (today.month == dob.month && today.day < dob.day))
                          ? 1
                          : 0);

                  if (age < 5) {
                    return "Age must be at least 5 years";
                  }
                } catch (e) {
                  return "Invalid DOB format";
                }

                return null;
              },
              onTap: pickDOB,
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
            // ListTile(
            //   title: Text(
            //     "Meeting Date: ${meetingDate.toLocal().toString().split(' ')[0]}",
            //   ),
            //   trailing: const Icon(Icons.calendar_today),
            //   onTap: pickMeetingDate,
            // ),
            // const SizedBox(height: 12),
            // ListTile(
            //   title: Text("Meeting Time: ${meetingTime.format(context)}"),
            //   trailing: const Icon(Icons.access_time),
            //   onTap: pickMeetingTime,
            // ),
            const SizedBox(height: 12),
            DropdownButtonFormField(
              value: product,
              decoration: const InputDecoration(labelText: "Product"),
              items: [
                "--select--",
                // "Interested In Group",
                // "Interested as Member",
                "Interested as to open Shop",
                "Interested to be a courier partner",
                // "Interested to be others",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              validator: (v) =>
                  v == "--select--" ? "Please select product" : null,

              onChanged: (v) => product = v!,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: remarksCtrl,
              decoration: const InputDecoration(labelText: "Remarks"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: submit,
              child: const Text("Submit Request"),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
