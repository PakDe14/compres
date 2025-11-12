import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _guestController = TextEditingController(text: "2");
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  int _selectedTable = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pilih Tanggal & Meja")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text("Pilih Tanggal"),
              const SizedBox(height: 8),
              ListTile(
                title: Text(
                    "${_selectedDate.day}-${_selectedDate.month}-${_selectedDate.year}"),
                trailing: const Icon(Icons.calendar_today_outlined),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 30)),
                    initialDate: _selectedDate,
                  );
                  if (picked != null) setState(() => _selectedDate = picked);
                },
              ),
              const SizedBox(height: 12),
              const Text("Pilih Jam"),
              ListTile(
                title: Text("${_selectedTime.format(context)}"),
                trailing: const Icon(Icons.access_time_outlined),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: _selectedTime,
                  );
                  if (picked != null) setState(() => _selectedTime = picked);
                },
              ),
              const SizedBox(height: 12),
              const Text("Pilih Nomor Meja"),
              DropdownButtonFormField<int>(
                value: _selectedTable,
                items: List.generate(10, (i) {
                  final id = i + 1;
                  return DropdownMenuItem(value: id, child: Text('Meja $id'));
                }),
                onChanged: (v) => setState(() => _selectedTable = v ?? 1),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _guestController,
                decoration: const InputDecoration(
                  labelText: "Jumlah Tamu",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  context.push('/booking_summary', extra: {
                    'table': _selectedTable,
                    'date': _selectedDate,
                    'time': _selectedTime,
                    'guests': int.parse(_guestController.text),
                  });
                },
                child: const Text("Lanjut ke Konfirmasi"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
