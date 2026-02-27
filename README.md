# Minpro 1 PAB

## Nur Ihsan
## 2409116051

## Deskripsi Aplikasi

RoomAja merupakan aplikasi mobile berbasis Flutter yang dirancang untuk memudahkan pengguna dalam melakukan pemesanan kamar hotel secara digital. Aplikasi ini menyediakan antarmuka yang sederhana, modern, dan interaktif sehingga pengguna dapat memilih hotel, menentukan jumlah kamar, mengatur jumlah tamu (dewasa dan anak), memilih tanggal check-in dan check-out, serta melihat ringkasan booking yang telah dibuat.

Aplikasi RoomAja juga mendukung pengelolaan data booking seperti menambah dan mengedit pemesanan. Dengan adanya validasi input seperti batas jumlah tamu dan pengecekan tanggal, aplikasi ini membantu meminimalkan kesalahan saat proses pemesanan berlangsung.

## Fitur Aplikasi

1. Menampilkan Daftar Booking

Aplikasi menampilkan daftar booking kamar hotel yang telah dibuat oleh pengguna dalam bentuk list yang dapat di-scroll.

2. Menambah Booking Kamar

Pengguna dapat melakukan pemesanan kamar dengan mengisi form yang berisi:

Pilihan hotel

Jumlah kamar (dengan tombol + dan -)

Jumlah dewasa dan anak

Tanggal check-in

Tanggal check-out

3. Validasi Jumlah Tamu

Aplikasi membatasi jumlah tamu sesuai jumlah kamar yang dipesan.

4. Validasi Tanggal Menginap

Aplikasi memastikan tanggal check-out tidak boleh lebih awal dari tanggal check-in untuk mencegah kesalahan input.

5. Perhitungan Harga Otomatis

Total harga booking dihitung otomatis berdasarkan harga per kamar pada hotel yang dipilih dikalikan jumlah kamar yang dipesan.

6. Edit Booking

Pengguna dapat menekan item booking pada daftar untuk membuka kembali form dan mengedit data yang sudah dibuat.

7. Penomoran Booking Otomatis

Setiap data booking yang ditampilkan memiliki label seperti Booking Nomor 1, 2, 3 untuk memudahkan identifikasi.

## Widget yang Digunakan

1. StatelessWidget

Digunakan untuk halaman yang tidak memerlukan perubahan state, seperti komponen tampilan statis (misalnya header atau card sederhana).

2. StatefulWidget

Digunakan pada halaman form booking karena halaman ini memerlukan perubahan data secara dinamis, seperti saat menambah jumlah kamar, memilih tanggal, dan menghitung harga.

3. Scaffold

Digunakan sebagai kerangka utama setiap halaman yang menyediakan struktur dasar seperti AppBar dan body.

4. AppBar

Digunakan untuk menampilkan judul aplikasi RoomAja beserta logo di bagian atas layar.

5. TextField

Digunakan untuk menerima input pengguna, seperti nama tamu.

6. DropdownButton / DropdownButtonFormField

Digunakan untuk memilih hotel yang tersedia.

7. ElevatedButton

Digunakan sebagai tombol aksi seperti tombol Booking dan tombol untuk memilih tanggal.

8. IconButton

Digunakan pada tombol + dan - untuk mengatur jumlah kamar, dewasa, dan anak.

9. ListView.builder

Digunakan untuk menampilkan daftar booking secara dinamis dan dapat di-scroll.

10. Card

Digunakan sebagai pembungkus tampilan setiap item booking agar terlihat rapi dan terpisah.

11. showDatePicker

Digunakan untuk memilih tanggal check-in dan check-out melalui kalender.
