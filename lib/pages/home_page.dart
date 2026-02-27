import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../pages/form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Booking> bookingList = [];

  void tambahBooking(Booking booking) {
    setState(() => bookingList.add(booking));
  }

  void hapusBooking(int index) {
    setState(() => bookingList.removeAt(index));
  }

  void updateBooking(int index, Booking baru) {
    setState(() => bookingList[index] = baru);
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
    title: Row(
      children: [
        Image.network(
          'https://cdn-icons-png.flaticon.com/512/235/235889.png',
          width: 28,
          height: 28,
        ),
        const SizedBox(width: 10),
        const Text(
          'RoomAja',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    ),
  ),
  
    body: Stack(
      children: [
        Positioned.fill(
          child: Image.network(
            'https://awsimages.detik.net.id/community/media/visual/2024/11/14/tempat-staycation-2.jpeg?w=800',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Center(child: Icon(Icons.broken_image, size: 60)),
          ),
        ),

        Positioned.fill(
          child: Container(
            color: Colors.black.withValues(alpha: 0.35),
          ),
        ),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FormPage(),
                      ),
                    );

                    if (result != null && result is Booking) {
                      tambahBooking(result);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    height: 58,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.hotel, color: Colors.blue),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Pilih hotel, kamar & tanggal',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                        Icon(Icons.search, color: Colors.blue),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: bookingList.isEmpty
                      ? const Center(
                          child: Text(
                            'Belum ada booking',
                            style: TextStyle(color: Colors.white),
                          ),
                        )
                      : ListView.builder(
                          itemCount: bookingList.length,
                          itemBuilder: (context, index) {
                            final data = bookingList[index];
                            return GestureDetector(
                              onTap: () async {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => FormPage(booking: data),
                                  ),
                                );

                                if (result != null && result is Booking) {
                                  updateBooking(index, result);
                                }
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.95),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Booking Nomor ${index + 1}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete, color: Colors.red),
                                          onPressed: () => hapusBooking(index),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 4),

                                    // nama hotel
                                    Text(
                                      data.namaTamu,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    // detail booking
                                    Text(
                                      'Kamar: ${data.nomorKamar}',
                                      style: const TextStyle(color: Colors.black54),
                                    ),
                                    Text(
                                      'In: ${data.checkIn} • Out: ${data.checkOut}',
                                      style: const TextStyle(color: Colors.black54),
                                    ),

                                    const SizedBox(height: 8),

                                    // harga
                                    Text(
                                      'Total: Rp ${data.harga}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                        fontSize: 16,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    // tombol edit
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: TextButton.icon(
                                        onPressed: () async {
                                          final result = await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => FormPage(booking: data),
                                            ),
                                          );

                                          if (result != null && result is Booking) {
                                            updateBooking(index, result);
                                          }
                                        },
                                        icon: const Icon(Icons.edit, size: 18),
                                        label: const Text('Edit'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
}