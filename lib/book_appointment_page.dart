import 'package:flutter/material.dart';

class BookAppointmentPage extends StatefulWidget {
  const BookAppointmentPage({super.key});

  @override
  State<BookAppointmentPage> createState() => _BookAppointmentPageState();
}

class _BookAppointmentPageState extends State<BookAppointmentPage> {
  DateTime? _selectedDate;          // stores chosen date
  String? _selectedTime;           // stores chosen time slot

  Future<void> _pickDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now, // cannot pick past dates
      lastDate: now.add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _onTimeSelected(String time) {
    setState(() {
      _selectedTime = time;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Appointment"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Doctor selection
            const Text(
              "Choose doctor",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Select a doctor",
              ),
              items: const [
                DropdownMenuItem(
                  value: "kumar",
                  child: Text("Dr. Kumar – General Physician"),
                ),
                DropdownMenuItem(
                  value: "sharma",
                  child: Text("Dr. Sharma – Cardiologist"),
                ),
                DropdownMenuItem(
                  value: "rao",
                  child: Text("Dr. Rao – Neurologist"),
                ),
              ],
              onChanged: (value) {
                // later connect to backend
              },
            ),

            const SizedBox(height: 20),

            // 2. Date
            const Text(
              "Preferred date",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextFormField(
              readOnly: true,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: _selectedDate == null
                    ? "Select date"
                    : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}",
                suffixIcon: const Icon(Icons.calendar_today),
              ),
              onTap: _pickDate,
            ),

            const SizedBox(height: 20),

            // 3. Time slot
            const Text(
              "Time slot",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _TimeChip(
                  label: "10:00 AM",
                  selected: _selectedTime == "10:00 AM",
                  onSelected: _onTimeSelected,
                ),
                _TimeChip(
                  label: "10:30 AM",
                  selected: _selectedTime == "10:30 AM",
                  onSelected: _onTimeSelected,
                ),
                _TimeChip(
                  label: "11:00 AM",
                  selected: _selectedTime == "11:00 AM",
                  onSelected: _onTimeSelected,
                ),
                _TimeChip(
                  label: "02:00 PM",
                  selected: _selectedTime == "02:00 PM",
                  onSelected: _onTimeSelected,
                ),
                _TimeChip(
                  label: "04:30 PM",
                  selected: _selectedTime == "04:30 PM",
                  onSelected: _onTimeSelected,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 4. Problem description
            const Text(
              "Describe your problem",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextFormField(
              maxLines: 4,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Ex: Fever, headache since 2 days…",
              ),
            ),

            const SizedBox(height: 24),

            // 5. Book button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_selectedDate == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select a date"),
                      ),
                    );
                    return;
                  }

                  if (_selectedTime == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select a time slot"),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Appointment requested on "
                        "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year} "
                        "at $_selectedTime (demo)",
                      ),
                    ),
                  );
                },
                child: const Text("Confirm Appointment"),
              ),
            ),

            const SizedBox(height: 8),
            const Text(
              "Prototype: This screen collects basic details for booking. "
              "In the full version, it will send the request to the hospital/clinic system.",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

// updated time chip
class _TimeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final void Function(String) onSelected;

  const _TimeChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (v) {
        if (v) {
          onSelected(label); // tell parent which time was selected
        }
      },
    );
  }
}

