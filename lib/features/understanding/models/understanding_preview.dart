abstract final class UnderstandingPreview {
  static const question =
      'Mengapa dua perangkat dalam jaringan lokal yang sama tidak boleh menggunakan alamat IP yang identik?';
  static const answer =
      'IP yang sama memicu konflik: perangkat lain bisa mengirim paket ke MAC yang keliru dan koneksi terputus. Gunakan DHCP atau tetapkan alamat IP statis yang unik.';
}
