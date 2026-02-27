import 'package:flutter/material.dart';
import '../models/booking.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key, this.booking});

  final Booking? booking;

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  // ===== COUNTER =====
  int jumlahKamar = 1;
  int jumlahDewasa = 1;
  int jumlahAnak = 0;

  // ===== DATA HOTEL =====
  final Map<String, int> hotelSamarinda = {
    'FOX Lite Hotel Samarinda': 350000,
    'Bumi Senyiur Samarinda': 420000,
    'Hotel Diamond Samarinda': 300000,
    'Ibis Samarinda': 500000,
    'Harris Hotel Samarinda': 550000,
  };

  int hargaPerKamar = 0;
  DateTime? _checkInDate;
  DateTime? _checkOutDate;

  // ===== CONTROLLER =====
  final _hotelController = TextEditingController();
  final _checkInController = TextEditingController();
  final _checkOutController = TextEditingController();

@override
void initState() {
  super.initState();

  if (widget.booking != null) {
    _hotelController.text = widget.booking!.namaTamu;
    _checkInController.text = widget.booking!.checkIn;
    _checkOutController.text = widget.booking!.checkOut;

    // 🔥 set harga dari map hotel
    if (hotelSamarinda.containsKey(_hotelController.text)) {
      hargaPerKamar = hotelSamarinda[_hotelController.text]!;
    }

    // 🔥 parse counter dari text
    final text = widget.booking!.nomorKamar;

    if (text.contains('kamar')) {
      final parts = text.split('•');

      try {
        jumlahKamar = int.parse(parts[0].trim().split(' ')[0]);
        jumlahDewasa = int.parse(parts[1].trim().split(' ')[0]);
        jumlahAnak = int.parse(parts[2].trim().split(' ')[0]);
      } catch (_) {}
    }
  }
}

  // VALIDASI TAMU
  bool get _isValidGuest =>
      (jumlahDewasa + jumlahAnak) <= jumlahKamar;

  void _updateDewasa(int v) {
    if (v + jumlahAnak <= jumlahKamar) {
      setState(() => jumlahDewasa = v);
    }
  }

  void _updateAnak(int v) {
    if (jumlahDewasa + v <= jumlahKamar) {
      setState(() => jumlahAnak = v);
    }
  }

  void _updateKamar(int v) {
    setState(() {
      jumlahKamar = v;

      // auto adjust kalau tamu kebanyakan
      if (jumlahDewasa + jumlahAnak > jumlahKamar) {
        jumlahAnak = 0;
        jumlahDewasa = jumlahKamar;
      }
    });
  }

  // =====================================================
  // PILIH HOTEL
  // =====================================================
  void pilihHotel() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return ListView.builder(
          itemCount: hotelSamarinda.length,
          itemBuilder: (context, index) {
            final hotel = hotelSamarinda.keys.toList()[index];
            final harga = hotelSamarinda[hotel]!;

            return ListTile(
              leading: const Icon(Icons.hotel),
              title: Text(hotel),
              subtitle: Text('Rp ${harga.toString()} / malam'),
              onTap: () {
                setState(() {
                  _hotelController.text = hotel;
                  hargaPerKamar = harga;
                });
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }

  // tanggal
Future<void> pilihTanggal(TextEditingController controller) async {
  final picked = await showDatePicker(
    context: context,
    firstDate: DateTime(2020),
    lastDate: DateTime(2035),
    initialDate: DateTime.now(),
  );

  if (picked == null) return;

  // check in
  if (controller == _checkInController) {
    _checkInDate = picked;
    controller.text = "${picked.day}/${picked.month}/${picked.year}";

    if (_checkOutDate != null &&
        _checkOutDate!.isBefore(_checkInDate!)) {
      _checkOutDate = null;
      _checkOutController.clear();
    }
  }

  // check out
  if (controller == _checkOutController) {
    if (_checkInDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih check-in dulu')),
      );
      return;
    }

    if (picked.isBefore(_checkInDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Check-out tidak boleh sebelum check-in'),
        ),
      );
      return;
    }

    _checkOutDate = picked;
    controller.text = "${picked.day}/${picked.month}/${picked.year}";
  }
}

    void simpan() {
      if (_hotelController.text.isEmpty ||
          _checkInController.text.isEmpty ||
          hargaPerKamar == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Semua field wajib diisi')),
        );
        return;
      }

      if (!_isValidGuest) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Jumlah tamu melebihi jumlah kamar'),
          ),
        );
        return;
      }

      final data = Booking(
        namaTamu: _hotelController.text,
        nomorKamar:
            '$jumlahKamar kamar • $jumlahDewasa dewasa • $jumlahAnak anak',
        checkIn: _checkInController.text,
        checkOut: _checkOutController.text,
        harga: hargaPerKamar * jumlahKamar,
      );

      Navigator.pop(context, data);
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.booking == null
            ? 'Booking Hotel'
            : 'Edit Booking'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: _hotelController,
              readOnly: true,
              onTap: pilihHotel,
              decoration: InputDecoration(
                labelText: 'Pilih Hotel',
                prefixIcon: const Icon(Icons.hotel),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // check in
            TextField(
              controller: _checkInController,
              readOnly: true,
              onTap: () => pilihTanggal(_checkInController),
              decoration: InputDecoration(
                labelText: 'Check-in',
                prefixIcon: const Icon(Icons.calendar_today),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // check out
            TextField(
              controller: _checkOutController,
              readOnly: true,
              onTap: () => pilihTanggal(_checkOutController),
              decoration: InputDecoration(
                labelText: 'Check-out',
                prefixIcon: const Icon(Icons.calendar_month),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildCounter('Kamar', jumlahKamar, _updateKamar),
                  const Divider(),
                  _buildCounter('Dewasa', jumlahDewasa, _updateDewasa),
                  const Divider(),
                  _buildCounter('Anak', jumlahAnak, _updateAnak),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const SizedBox(height: 16),

            // harga
            if (hargaPerKamar > 0)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Total: Rp ${(hargaPerKamar * jumlahKamar)} / malam',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: simpan,
                child: const Text('Booking Sekarang'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCounter(
    String title,
    int value,
    Function(int) onChanged,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16)),
        Row(
          children: [
            IconButton(
              onPressed: value > 0 ? () => onChanged(value - 1) : null,
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text('$value', style: const TextStyle(fontSize: 18)),
            IconButton(
              onPressed: () => onChanged(value + 1),
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
      ],
    );
  }
}