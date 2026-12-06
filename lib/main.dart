import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class Warna {
  static const tinta = Color(0xFF101828);
  static const kertas = Color(0xFFF4F6F8);
  static const hati = Color(0xFFFF4D6D);
  static const abu = Color(0xFF667085);
  static const bintang = Color(0xFFF5B301);
}

class Tempat {
  const Tempat(this.nama, this.lokasi, this.kategori, this.deskripsi, this.ikon,
      this.w1, this.w2, this.rating, this.harga, this.waktu, this.fasilitas);
  final String nama, lokasi, kategori, deskripsi, harga, waktu;
  final IconData ikon;
  final Color w1, w2;
  final double rating;
  final List<String> fasilitas;

  LinearGradient get gradien => LinearGradient(
      colors: [w1, w2], begin: Alignment.topLeft, end: Alignment.bottomRight);
}

const kategoriList = ['Semua', 'Alam', 'Pantai', 'Budaya', 'Kota'];

// Rating, harga, dan waktu di bawah ini hanya data contoh.
const semuaTempat = <Tempat>[
  Tempat('Gunung Bromo', 'Jawa Timur', 'Alam',
      'Gunung berapi aktif dengan lautan pasir dan pemandangan matahari terbit yang terkenal.',
      Icons.terrain_rounded, Color(0xFF3B1F2B), Color(0xFFD1495B), 4.8,
      'Rp 35 rb', 'Subuh', ['Jeep wisata', 'Warung', 'Penginapan']),
  Tempat('Danau Toba', 'Sumatera Utara', 'Alam',
      'Danau vulkanik raksasa dengan Pulau Samosir di tengahnya.',
      Icons.water_rounded, Color(0xFF14532D), Color(0xFF4ADE80), 4.7,
      'Rp 25 rb', 'Pagi', ['Kapal wisata', 'Hotel', 'Kuliner lokal']),
  Tempat('Kawah Ijen', 'Jawa Timur', 'Alam',
      'Kawah belerang dengan api biru yang bisa dilihat saat dini hari.',
      Icons.local_fire_department_rounded, Color(0xFF0F172A), Color(0xFF38BDF8),
      4.7, 'Rp 50 rb', 'Dini hari', ['Pemandu', 'Masker gas', 'Pos istirahat']),
  Tempat('Raja Ampat', 'Papua Barat Daya', 'Pantai',
      'Gugusan pulau dengan terumbu karang dan biota laut yang sangat beragam.',
      Icons.waves_rounded, Color(0xFF0E7C86), Color(0xFF7BDFF2), 4.9,
      'Rp 1 jt', 'Okt – Apr', ['Homestay', 'Snorkeling', 'Diving']),
  Tempat('Pulau Komodo', 'Nusa Tenggara Timur', 'Pantai',
      'Habitat asli komodo, dengan salah satu pantai berpasir merah muda.',
      Icons.beach_access_rounded, Color(0xFF7C2D12), Color(0xFFFDBA74), 4.8,
      'Rp 300 rb', 'Musim kemarau', ['Ranger', 'Kapal', 'Snorkeling']),
  Tempat('Gili Trawangan', 'Nusa Tenggara Barat', 'Pantai',
      'Pulau kecil tanpa kendaraan bermotor, populer untuk snorkeling dan menikmati senja.',
      Icons.sailing_rounded, Color(0xFF0369A1), Color(0xFFFDE68A), 4.6,
      'Rp 150 rb', 'Sore', ['Sepeda', 'Sewa snorkel', 'Kafe']),
  Tempat('Candi Borobudur', 'Jawa Tengah', 'Budaya',
      'Candi Buddha dari abad ke-9 yang terkenal dengan ribuan panel relief.',
      Icons.account_balance_rounded, Color(0xFF2E4057), Color(0xFF8FB3B5), 4.8,
      'Rp 50 rb', 'Pagi', ['Pemandu', 'Museum', 'Area parkir']),
  Tempat('Ubud', 'Bali', 'Budaya',
      'Pusat seni dan budaya Bali, dikelilingi sawah terasering dan hutan.',
      Icons.spa_rounded, Color(0xFF1B263B), Color(0xFF3A86FF), 4.7,
      'Gratis', 'Siang', ['Galeri seni', 'Kafe', 'Pertunjukan tari']),
  Tempat('Tana Toraja', 'Sulawesi Selatan', 'Budaya',
      'Dataran tinggi dengan rumah adat tongkonan dan upacara adat yang khas.',
      Icons.home_work_rounded, Color(0xFF4A1D1D), Color(0xFFE9A23B), 4.6,
      'Rp 20 rb', 'Pagi', ['Pemandu lokal', 'Homestay', 'Warung']),
  Tempat('Kota Tua Jakarta', 'DKI Jakarta', 'Kota',
      'Kawasan bangunan kolonial dengan museum, kafe, dan lapangan yang ramai.',
      Icons.location_city_rounded, Color(0xFF334155), Color(0xFF94A3B8), 4.4,
      'Gratis', 'Sore', ['Museum', 'Sepeda ontel', 'Kafe']),
  Tempat('Kota Lama Semarang', 'Jawa Tengah', 'Kota',
      'Kawasan bangunan tua bergaya Eropa yang kini jadi tempat berfoto dan bersantai.',
      Icons.domain_rounded, Color(0xFF7F1D1D), Color(0xFFFCA5A5), 4.5,
      'Gratis', 'Sore', ['Kafe', 'Spot foto', 'Area pejalan kaki']),
  Tempat('Jalan Braga', 'Jawa Barat', 'Kota',
      'Jalan bersejarah di Bandung dengan kafe dan bangunan bergaya art deco.',
      Icons.storefront_rounded, Color(0xFF134E4A), Color(0xFF5EEAD4), 4.5,
      'Gratis', 'Malam', ['Kafe', 'Galeri', 'Restoran']),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jelajah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Warna.tinta,
        scaffoldBackgroundColor: Warna.kertas,
      ),
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {
          PointerDeviceKind.touch,
          PointerDeviceKind.mouse,
          PointerDeviceKind.trackpad,
          PointerDeviceKind.stylus,
        },
      ),
      builder: (context, child) => _BingkaiWeb(child: child),
      home: const HomeShell(),
    );
  }
}

class _BingkaiWeb extends StatelessWidget {
  const _BingkaiWeb({required this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final isi = child ?? const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= 540) return isi;
        final pendek = constraints.maxHeight <= 680;
        final tinggi =
            pendek ? constraints.maxHeight : constraints.maxHeight - 32;
        return ColoredBox(
          color: const Color(0xFFE6EAF0),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 460),
              margin: pendek
                  ? EdgeInsets.zero
                  : const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Warna.kertas,
                borderRadius:
                    pendek ? BorderRadius.zero : BorderRadius.circular(28),
                boxShadow: pendek
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 32,
                          offset: const Offset(0, 12),
                        ),
                      ],
              ),
              clipBehavior: Clip.antiAlias,
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  size: Size(460, tinggi),
                ),
                child: isi,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Klik extends StatelessWidget {
  const _Klik({required this.onTap, required this.child});
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(onTap: onTap, child: child),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tab = 0;
  String _nama = 'Nanda Fauzi';
  bool _notif = true;
  final Set<String> _favorit = {};

  void _toggle(Tempat t) {
    HapticFeedback.lightImpact();
    setState(() {
      if (!_favorit.remove(t.nama)) _favorit.add(t.nama);
    });
  }

  void _buka(Tempat t) {
    Navigator.of(context).push(PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 450),
      reverseTransitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, a, b) => DetailPage(
        tempat: t,
        favorit: _favorit.contains(t.nama),
        onToggle: () => _toggle(t),
      ),
      transitionsBuilder: (context, anim, b, child) =>
          FadeTransition(opacity: anim, child: child),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final n = _favorit.length;
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          BerandaPage(
            nama: _nama,
            favorit: _favorit,
            onToggle: _toggle,
            onBuka: _buka,
            onProfil: () => setState(() => _tab = 2),
          ),
          FavoritPage(favorit: _favorit, onToggle: _toggle, onBuka: _buka),
          ProfilPage(
            nama: _nama,
            jumlahFavorit: n,
            notif: _notif,
            onNama: (v) => setState(() => _nama = v),
            onNotif: (v) => setState(() => _notif = v),
            onHapusFavorit: () => setState(_favorit.clear),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Jelajah',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: n > 0,
              label: Text('$n'),
              child: const Icon(Icons.favorite_border_rounded),
            ),
            selectedIcon: Badge(
              isLabelVisible: n > 0,
              label: Text('$n'),
              child: const Icon(Icons.favorite_rounded),
            ),
            label: 'Favorit',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- Beranda

class BerandaPage extends StatefulWidget {
  const BerandaPage({
    super.key,
    required this.nama,
    required this.favorit,
    required this.onToggle,
    required this.onBuka,
    required this.onProfil,
  });
  final String nama;
  final Set<String> favorit;
  final void Function(Tempat) onToggle;
  final void Function(Tempat) onBuka;
  final VoidCallback onProfil;

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final _ctrl = PageController(viewportFraction: 0.78);
  final _cari = TextEditingController();
  String _kategori = 'Semua';
  String _q = '';
  int _hal = 0;

  List<Tempat> get _daftar => semuaTempat
      .where((t) =>
          (_kategori == 'Semua' || t.kategori == _kategori) &&
          (_q.isEmpty ||
              '${t.nama} ${t.lokasi} ${t.kategori}'.toLowerCase().contains(_q)))
      .toList();

  @override
  void dispose() {
    _ctrl.dispose();
    _cari.dispose();
    super.dispose();
  }

  void _reset() {
    _hal = 0;
    if (_ctrl.hasClients) _ctrl.jumpToPage(0);
  }

  @override
  Widget build(BuildContext context) {
    final daftar = _daftar;
    final populer = ([...daftar]..sort((a, b) => b.rating.compareTo(a.rating)))
        .take(5)
        .toList();
    final mencari = _q.isNotEmpty;
    final inisial =
        widget.nama.isEmpty ? '?' : widget.nama.substring(0, 1).toUpperCase();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(top: 16, bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Halo, ${widget.nama}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Warna.abu)),
                      const SizedBox(height: 4),
                      const Text('Mau ke mana hari ini?',
                          style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.8,
                              color: Warna.tinta)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                _Klik(
                  onTap: widget.onProfil,
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor: Warna.tinta,
                    child: Text(inisial,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
            child: TextField(
              controller: _cari,
              onChanged: (v) => setState(() {
                _q = v.trim().toLowerCase();
                _reset();
              }),
              decoration: InputDecoration(
                hintText: 'Cari tempat atau daerah',
                filled: true,
                fillColor: Colors.white,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _q.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => setState(() {
                          _cari.clear();
                          _q = '';
                          _reset();
                        }),
                      ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: kategoriList.length,
              separatorBuilder: (context, i) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final k = kategoriList[i];
                final aktif = k == _kategori;
                return _Klik(
                  onTap: () => setState(() {
                    _kategori = k;
                    _reset();
                  }),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: aktif ? Warna.tinta : Colors.white,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 250),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: aktif ? Colors.white : Warna.tinta,
                      ),
                      child: Text(k),
                    ),
                  ),
                );
              },
            ),
          ),
          if (daftar.isEmpty)
            const Padding(
              padding: EdgeInsets.fromLTRB(40, 56, 40, 0),
              child: _Kosong(
                ikon: Icons.search_off_rounded,
                judul: 'Tempat tidak ditemukan',
                teks: 'Coba kata kunci lain atau pilih kategori Semua.',
              ),
            )
          else ...[
            if (!mencari) ...[
              const _Bagian('Populer', 'Geser untuk melihat'),
              SizedBox(
                height: 360,
                child: PageView.builder(
                  controller: _ctrl,
                  itemCount: populer.length,
                  onPageChanged: (i) => setState(() => _hal = i),
                  itemBuilder: (context, i) {
                    final t = populer[i];
                    return AnimatedBuilder(
                      animation: _ctrl,
                      builder: (context, child) {
                        var nilai = _hal.toDouble();
                        if (_ctrl.hasClients && _ctrl.position.haveDimensions) {
                          nilai = _ctrl.page ?? nilai;
                        }
                        final jarak =
                            (nilai - i).abs().clamp(0.0, 1.0).toDouble();
                        return Transform.scale(
                          scale: 1 - jarak * 0.1,
                          child: Opacity(
                              opacity: 1 - jarak * 0.35, child: child),
                        );
                      },
                      child: _KartuBesar(
                        tempat: t,
                        favorit: widget.favorit.contains(t.nama),
                        onTap: () => widget.onBuka(t),
                        onToggle: () => widget.onToggle(t),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(populer.length, (i) {
                  final aktif = i == _hal;
                  return _Klik(
                    onTap: () => _ctrl.animateToPage(
                      i,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 3, vertical: 6),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: aktif ? 22 : 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: aktif
                              ? Warna.tinta
                              : Warna.tinta.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
            _Bagian(mencari ? 'Hasil pencarian' : 'Semua tempat',
                '${daftar.length} tempat'),
            for (final t in daftar)
              _Tile(
                tempat: t,
                favorit: widget.favorit.contains(t.nama),
                onTap: () => widget.onBuka(t),
                onToggle: () => widget.onToggle(t),
              ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------- Komponen umum

class _Bagian extends StatelessWidget {
  const _Bagian(this.judul, this.info);
  final String judul, info;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(judul,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Warna.tinta)),
          Text(info, style: const TextStyle(fontSize: 13, color: Warna.abu)),
        ],
      ),
    );
  }
}

class _Kosong extends StatelessWidget {
  const _Kosong({required this.ikon, required this.judul, required this.teks});
  final IconData ikon;
  final String judul, teks;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, size: 80, color: Warna.tinta.withValues(alpha: 0.2)),
        const SizedBox(height: 12),
        Text(judul,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.w700, color: Warna.tinta)),
        const SizedBox(height: 6),
        Text(teks,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, color: Warna.abu)),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.tempat,
    required this.favorit,
    required this.onTap,
    required this.onToggle,
  });
  final Tempat tempat;
  final bool favorit;
  final VoidCallback onTap, onToggle;

  @override
  Widget build(BuildContext context) {
    final t = tempat;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: t.gradien,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(t.ikon, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.nama,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Warna.tinta)),
                      const SizedBox(height: 2),
                      Text(t.lokasi,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 13, color: Warna.abu)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded,
                              size: 16, color: Warna.bintang),
                          const SizedBox(width: 2),
                          Text('${t.rating}',
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Warna.tinta)),
                          const SizedBox(width: 10),
                          Text(t.kategori,
                              style: const TextStyle(
                                  fontSize: 13, color: Warna.abu)),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onToggle,
                  icon: Icon(
                    favorit
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: favorit ? Warna.hati : Warna.abu,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Bulat extends StatelessWidget {
  const _Bulat({required this.onTap, required this.child});
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return _Klik(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.22),
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _Hati extends StatelessWidget {
  const _Hati({required this.aktif, required this.onTap});
  final bool aktif;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _Bulat(
      onTap: onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
        child: Icon(
          aktif ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          key: ValueKey(aktif),
          size: 24,
          color: aktif ? Warna.hati : Colors.white,
        ),
      ),
    );
  }
}

class _Latar extends StatelessWidget {
  const _Latar({required this.tempat, required this.radius, this.ikon = 200});
  final Tempat tempat;
  final BorderRadius radius;
  final double ikon;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'tempat-${tempat.nama}',
      child: Container(
        decoration:
            BoxDecoration(gradient: tempat.gradien, borderRadius: radius),
        child: ClipRRect(
          borderRadius: radius,
          child: Stack(
            children: [
              Positioned(
                right: -30,
                bottom: -20,
                child: Icon(tempat.ikon,
                    size: ikon, color: Colors.white.withValues(alpha: 0.16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KartuBesar extends StatelessWidget {
  const _KartuBesar({
    required this.tempat,
    required this.favorit,
    required this.onTap,
    required this.onToggle,
  });
  final Tempat tempat;
  final bool favorit;
  final VoidCallback onTap, onToggle;

  @override
  Widget build(BuildContext context) {
    return _Klik(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Stack(
          children: [
            Positioned.fill(
              child: _Latar(tempat: tempat, radius: BorderRadius.circular(32)),
            ),
            Positioned(
              top: 18,
              left: 18,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(tempat.kategori,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13)),
              ),
            ),
            Positioned(
                top: 10,
                right: 10,
                child: _Hati(aktif: favorit, onTap: onToggle)),
            Positioned(
              left: 22,
              right: 22,
              bottom: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(tempat.nama,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.place_rounded,
                          size: 16, color: Colors.white70),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(tempat.lokasi,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 14)),
                      ),
                      const Icon(Icons.star_rounded,
                          size: 18, color: Warna.bintang),
                      const SizedBox(width: 2),
                      Text('${tempat.rating}',
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 14)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------- Detail

class _Stat extends StatelessWidget {
  const _Stat(this.ikon, this.label, this.nilai, this.warnaIkon);
  final IconData ikon;
  final String label, nilai;
  final Color warnaIkon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, size: 22, color: warnaIkon),
          const SizedBox(height: 10),
          Text(nilai,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Warna.tinta)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(fontSize: 12, color: Warna.abu)),
        ],
      ),
    );
  }
}

class DetailPage extends StatefulWidget {
  const DetailPage({
    super.key,
    required this.tempat,
    required this.favorit,
    required this.onToggle,
  });
  final Tempat tempat;
  final bool favorit;
  final VoidCallback onToggle;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late bool _aktif = widget.favorit;

  void _ubah() {
    widget.onToggle();
    setState(() => _aktif = !_aktif);
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tempat;
    final atas = MediaQuery.of(context).padding.top;
    const bawah = BorderRadius.vertical(bottom: Radius.circular(36));
    const judulBagian = TextStyle(
        fontSize: 18, fontWeight: FontWeight.w800, color: Warna.tinta);

    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 320,
            child: Stack(
              children: [
                Positioned.fill(
                    child: _Latar(tempat: t, radius: bawah, ikon: 260)),
                Positioned(
                  top: atas + 8,
                  left: 16,
                  child: _Bulat(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.arrow_back_rounded,
                        color: Colors.white),
                  ),
                ),
                Positioned(
                  top: atas + 8,
                  right: 16,
                  child: _Hati(aktif: _aktif, onTap: _ubah),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: t.w1.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(t.kategori,
                        style: TextStyle(
                            color: t.w1,
                            fontWeight: FontWeight.w700,
                            fontSize: 13)),
                  ),
                  const SizedBox(height: 12),
                  Text(t.nama,
                      style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.8,
                          color: Warna.tinta)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.place_rounded,
                          size: 18, color: Warna.abu),
                      const SizedBox(width: 4),
                      Text(t.lokasi,
                          style: const TextStyle(
                              fontSize: 15, color: Warna.abu)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                          child: _Stat(Icons.star_rounded, 'Rating',
                              '${t.rating}', Warna.bintang)),
                      const SizedBox(width: 12),
                      Expanded(
                          child: _Stat(Icons.schedule_rounded, 'Waktu terbaik',
                              t.waktu, t.w1)),
                      const SizedBox(width: 12),
                      Expanded(
                          child: _Stat(Icons.payments_rounded, 'Perkiraan biaya',
                              t.harga, t.w1)),
                    ],
                  ),
                  const SizedBox(height: 28),
                  const Text('Tentang', style: judulBagian),
                  const SizedBox(height: 8),
                  Text(t.deskripsi,
                      style: const TextStyle(
                          fontSize: 16, height: 1.6, color: Warna.tinta)),
                  const SizedBox(height: 28),
                  const Text('Fasilitas', style: judulBagian),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final f in t.fasilitas)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_circle_rounded,
                                  size: 16, color: t.w1),
                              const SizedBox(width: 6),
                              Text(f,
                                  style: const TextStyle(
                                      fontSize: 14, color: Warna.tinta)),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Perkiraan biaya',
                      style: TextStyle(fontSize: 12, color: Warna.abu)),
                  const SizedBox(height: 2),
                  Text(t.harga,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Warna.tinta)),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _ubah,
                  style: FilledButton.styleFrom(
                    backgroundColor: Warna.tinta,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(56),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28)),
                  ),
                  icon: Icon(_aktif
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded),
                  label: Text(_aktif ? 'Tersimpan' : 'Simpan ke favorit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------- Favorit

class FavoritPage extends StatelessWidget {
  const FavoritPage({
    super.key,
    required this.favorit,
    required this.onToggle,
    required this.onBuka,
  });
  final Set<String> favorit;
  final void Function(Tempat) onToggle;
  final void Function(Tempat) onBuka;

  @override
  Widget build(BuildContext context) {
    final daftar = semuaTempat.where((t) => favorit.contains(t.nama)).toList();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(top: 16, bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Favorit',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.8,
                        color: Warna.tinta)),
                const SizedBox(height: 4),
                Text('${daftar.length} tempat tersimpan',
                    style: const TextStyle(fontSize: 15, color: Warna.abu)),
                const SizedBox(height: 20),
              ],
            ),
          ),
          if (daftar.isEmpty)
            const Padding(
              padding: EdgeInsets.fromLTRB(40, 56, 40, 0),
              child: _Kosong(
                ikon: Icons.favorite_border_rounded,
                judul: 'Belum ada favorit',
                teks: 'Ketuk ikon hati pada tempat yang kamu suka.',
              ),
            )
          else
            for (final t in daftar)
              _Tile(
                tempat: t,
                favorit: true,
                onTap: () => onBuka(t),
                onToggle: () => onToggle(t),
              ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------ Profil

class ProfilPage extends StatelessWidget {
  const ProfilPage({
    super.key,
    required this.nama,
    required this.jumlahFavorit,
    required this.notif,
    required this.onNama,
    required this.onNotif,
    required this.onHapusFavorit,
  });
  final String nama;
  final int jumlahFavorit;
  final bool notif;
  final void Function(String) onNama;
  final void Function(bool) onNotif;
  final VoidCallback onHapusFavorit;

  Future<void> _ubahNama(BuildContext context) async {
    final c = TextEditingController(text: nama);
    final hasil = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ubah nama'),
        content: TextField(
          controller: c,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, c.text.trim()),
              child: const Text('Simpan')),
        ],
      ),
    );
    if (hasil != null && hasil.isNotEmpty) onNama(hasil);
  }

  Future<void> _hapusFavorit(BuildContext context) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus semua favorit?'),
        content: const Text('Semua tempat yang tersimpan akan dihapus.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Batal')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Hapus')),
        ],
      ),
    );
    if (ya == true) onHapusFavorit();
  }

  @override
  Widget build(BuildContext context) {
    final inisial = nama.isEmpty ? '?' : nama.substring(0, 1).toUpperCase();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          const Text('Profil',
              style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                  color: Warna.tinta)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Warna.tinta,
                  child: Text(inisial,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(nama,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Warna.tinta)),
                      const SizedBox(height: 2),
                      const Text('Pencinta wisata',
                          style: TextStyle(fontSize: 14, color: Warna.abu)),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _ubahNama(context),
                  icon: const Icon(Icons.edit_rounded),
                  tooltip: 'Ubah nama',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                  child: _Stat(Icons.favorite_rounded, 'Favorit',
                      '$jumlahFavorit', Warna.hati)),
              const SizedBox(width: 12),
              Expanded(
                  child: _Stat(Icons.explore_rounded, 'Tempat tersedia',
                      '${semuaTempat.length}', Warna.tinta)),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  value: notif,
                  onChanged: onNotif,
                  title: const Text('Notifikasi tempat baru'),
                  secondary: const Icon(Icons.notifications_rounded),
                ),
                ListTile(
                  leading: const Icon(Icons.delete_outline_rounded,
                      color: Warna.hati),
                  title: const Text('Hapus semua favorit'),
                  onTap: jumlahFavorit == 0
                      ? null
                      : () => _hapusFavorit(context),
                ),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text('Tentang aplikasi'),
                  onTap: () => showAboutDialog(
                    context: context,
                    applicationName: 'Jelajah',
                    applicationVersion: '1.0.0',
                    children: const [
                      Text('Contoh aplikasi Flutter. Rating dan harga hanya data contoh.'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class FadeMasuk extends StatefulWidget {
  const FadeMasuk({super.key, required this.child, this.delay = Duration.zero});
  final Widget child;
  final Duration delay;

  @override
  State<FadeMasuk> createState() => _FadeMasukState();
}

class _FadeMasukState extends State<FadeMasuk>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  );
  late final Animation<double> _a =
      CurvedAnimation(parent: _c, curve: Curves.easeOut);

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _a,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(_a),
        child: widget.child,
      ),
    );
  }
}



