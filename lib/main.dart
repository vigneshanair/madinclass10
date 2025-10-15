import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'database_helper.dart';

final db = DatabaseHelper();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await db.init();
  runApp(const MyApp());
}

/// Available palettes to cycle through
enum AppPalette { violet, gsuPanthers, emerald, sunset }

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  AppPalette _palette = AppPalette.violet;

  void _cyclePalette() {
    setState(() {
      final i = AppPalette.values.indexOf(_palette);
      _palette = AppPalette.values[(i + 1) % AppPalette.values.length];
    });
  }

  @override
  Widget build(BuildContext context) {
    final light = _buildColorScheme(_palette, Brightness.light);
    final dark = _buildColorScheme(_palette, Brightness.dark);

    return MaterialApp(
      title: 'SQLite + Images',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,

      // ---- LIGHT THEME ----
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: light.scheme,
        scaffoldBackgroundColor: light.background,
        appBarTheme: AppBarTheme(
          backgroundColor: light.surface,
          foregroundColor: light.onSurface,
          elevation: 0,
        ),
        cardTheme: const CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
        dataTableTheme: DataTableThemeData(
          headingRowColor: MaterialStatePropertyAll(light.surface),
          headingTextStyle: TextStyle(
            fontWeight: FontWeight.w700,
            color: light.onSurface,
          ),
          dataTextStyle: TextStyle(color: light.onSurface),
          dividerThickness: 0.6,
        ),
      ),

      // ---- DARK THEME ----
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: dark.scheme,
        scaffoldBackgroundColor: dark.background,
        appBarTheme: AppBarTheme(
          backgroundColor: dark.surface,
          foregroundColor: dark.onSurface,
          elevation: 0,
        ),
        cardTheme: const CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
        dataTableTheme: DataTableThemeData(
          headingRowColor: MaterialStatePropertyAll(dark.surface),
          headingTextStyle: TextStyle(
            fontWeight: FontWeight.w700,
            color: dark.onSurface,
          ),
          dataTextStyle: TextStyle(color: dark.onSurface),
          dividerThickness: 0.6,
        ),
      ),

      home: HomePage(
        onCyclePalette: _cyclePalette,
        paletteLabel: _palette.name,
      ),
    );
  }
}

/// Bundle for palette-derived values
class _SchemeBundle {
  final ColorScheme scheme;
  final Color surface;
  final Color background;
  final Color onSurface;
  const _SchemeBundle(
      this.scheme, this.surface, this.background, this.onSurface);
}

/// Build ColorScheme + key colors for the chosen palette / brightness
_SchemeBundle _buildColorScheme(AppPalette which, Brightness b) {
  switch (which) {
    case AppPalette.violet: // original vibe
      final primary = b == Brightness.light
          ? const Color(0xFF6C63FF)
          : const Color(0xFF9AA0FF);
      final secondary = b == Brightness.light
          ? const Color(0xFF00C2A8)
          : const Color(0xFF4DDDCB);
      final tertiary = b == Brightness.light
          ? const Color(0xFFFF6584)
          : const Color(0xFFFF8FA4);
      final surface = b == Brightness.light
          ? const Color(0xFFF7F7FB)
          : const Color(0xFF16181D);
      final bg = b == Brightness.light
          ? const Color(0xFFF2F4F8)
          : const Color(0xFF0F1115);
      final scheme = ColorScheme.fromSeed(seedColor: primary, brightness: b)
          .copyWith(
              secondary: secondary,
              tertiary: tertiary,
              surface: surface,
              background: bg);
      return _SchemeBundle(scheme, surface, bg, scheme.onSurface);

    case AppPalette.gsuPanthers: // GSU-inspired
      final primary = b == Brightness.light
          ? const Color(0xFF0039A6)
          : const Color(0xFF4D73C6);
      final secondary = b == Brightness.light
          ? const Color(0xFF111111)
          : const Color(0xFF1E1E1E);
      final tertiary = b == Brightness.light
          ? const Color(0xFFB3C7FF)
          : const Color(0xFF8EA9FF);
      final surface = b == Brightness.light
          ? const Color(0xFFFFFFFF)
          : const Color(0xFF17191E);
      final bg = b == Brightness.light
          ? const Color(0xFFF5F7FB)
          : const Color(0xFF101215);
      final scheme = ColorScheme.fromSeed(seedColor: primary, brightness: b)
          .copyWith(
              secondary: secondary,
              tertiary: tertiary,
              surface: surface,
              background: bg);
      return _SchemeBundle(scheme, surface, bg, scheme.onSurface);

    case AppPalette.emerald:
      final primary = b == Brightness.light
          ? const Color(0xFF0FA37F)
          : const Color(0xFF3DD6B6);
      final secondary = b == Brightness.light
          ? const Color(0xFF1F2937)
          : const Color(0xFF111827);
      final tertiary = b == Brightness.light
          ? const Color(0xFF94D3AC)
          : const Color(0xFFA7EFCB);
      final surface = b == Brightness.light
          ? const Color(0xFFF8FAF9)
          : const Color(0xFF141A18);
      final bg = b == Brightness.light
          ? const Color(0xFFF3F7F5)
          : const Color(0xFF0D1211);
      final scheme = ColorScheme.fromSeed(seedColor: primary, brightness: b)
          .copyWith(
              secondary: secondary,
              tertiary: tertiary,
              surface: surface,
              background: bg);
      return _SchemeBundle(scheme, surface, bg, scheme.onSurface);

    case AppPalette.sunset:
      final primary = b == Brightness.light
          ? const Color(0xFFFF6B3D)
          : const Color(0xFFFF8C66);
      final secondary = b == Brightness.light
          ? const Color(0xFF1E1B26)
          : const Color(0xFF0F0D13);
      final tertiary = b == Brightness.light
          ? const Color(0xFFFF9FB3)
          : const Color(0xFFFFB6C6);
      final surface = b == Brightness.light
          ? const Color(0xFFFEF6F3)
          : const Color(0xFF1B1412);
      final bg = b == Brightness.light
          ? const Color(0xFFFCF0EC)
          : const Color(0xFF140F0D);
      final scheme = ColorScheme.fromSeed(seedColor: primary, brightness: b)
          .copyWith(
              secondary: secondary,
              tertiary: tertiary,
              surface: surface,
              background: bg);
      return _SchemeBundle(scheme, surface, bg, scheme.onSurface);
  }
}

class HomePage extends StatefulWidget {
  const HomePage(
      {super.key, required this.onCyclePalette, required this.paletteLabel});
  final VoidCallback onCyclePalette;
  final String paletteLabel;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _nameCtrl = TextEditingController(text: 'Alice');
  final _ageCtrl = TextEditingController(text: '21');
  final _idCtrl = TextEditingController();

  List<Map<String, dynamic>> _rows = [];
  int? _selectedId;
  String? _photoPath;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  void _toast(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  Future<void> _refresh() async {
    final all = await db.queryAllRows();
    setState(() => _rows = all);
  }

  // ---------- IMAGE PICK ----------
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final x =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (x == null) return;

    final docs = await getApplicationDocumentsDirectory();
    final fileName =
        'img_${DateTime.now().millisecondsSinceEpoch}${p.extension(x.name)}';
    final destPath = p.join(docs.path, fileName);
    await File(x.path).copy(destPath);

    setState(() => _photoPath = destPath);
    _toast('Image selected.');
  }

  // ---------- CRUD ----------
  Future<void> _insert() async {
    final name = _nameCtrl.text.trim();
    final age = int.tryParse(_ageCtrl.text.trim());
    if (name.isEmpty || age == null || age <= 0) {
      _toast('Enter valid name and age.');
      return;
    }
    final id = await db.insert({
      DatabaseHelper.columnName: name,
      DatabaseHelper.columnAge: age,
      DatabaseHelper.columnPhotoPath: _photoPath,
    });
    _toast('Inserted (id=$id)');
    _clearSelection();
    await _refresh();
  }

  Future<void> _update() async {
    final id = int.tryParse(_idCtrl.text.trim());
    final name = _nameCtrl.text.trim();
    final age = int.tryParse(_ageCtrl.text.trim());
    if (id == null || id <= 0) return _toast('Enter a valid ID to update.');
    if (name.isEmpty || age == null || age <= 0)
      return _toast('Enter valid name and age.');
    final ok = await db.exists(id);
    if (!ok) return _toast('Row id=$id not found.');
    final changed = await db.update({
      DatabaseHelper.columnId: id,
      DatabaseHelper.columnName: name,
      DatabaseHelper.columnAge: age,
      DatabaseHelper.columnPhotoPath: _photoPath,
    });
    _toast(changed == 1 ? 'Updated id=$id' : 'Nothing updated.');
    await _refresh();
  }

  Future<void> _delete() async {
    final id = int.tryParse(_idCtrl.text.trim());
    if (id == null || id <= 0) return _toast('Enter a valid ID to delete.');
    final ok = await db.exists(id);
    if (!ok) return _toast('Row id=$id not found.');
    final deleted = await db.delete(id);
    _toast(deleted == 1 ? 'Deleted id=$id' : 'Nothing deleted.');
    _clearSelection();
    await _refresh();
  }

  Future<void> _deleteAll() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete all rows?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          FilledButton.tonal(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Delete All')),
        ],
      ),
    );
    if (confirm != true) return;
    final n = await db.deleteAll();
    _toast('Deleted $n row(s).');
    _clearSelection();
    await _refresh();
  }

  Future<void> _queryById() async {
    final id = int.tryParse(_idCtrl.text.trim());
    if (id == null || id <= 0) return _toast('Enter a valid ID to query.');
    final row = await db.getById(id);
    if (row == null) return _toast('No row with id=$id.');
    _onRowTap(row);
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Query by ID'),
        content: Text('Found:\n${row.toString()}'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text('OK'))
        ],
      ),
    );
  }

  void _clearSelection() {
    setState(() {
      _selectedId = null;
      _idCtrl.clear();
      _photoPath = null;
    });
  }

  void _onRowTap(Map<String, dynamic> row) {
    setState(() {
      _selectedId = row[DatabaseHelper.columnId] as int;
      _idCtrl.text = _selectedId.toString();
      _nameCtrl.text = row[DatabaseHelper.columnName].toString();
      _ageCtrl.text = row[DatabaseHelper.columnAge].toString();
      _photoPath = row[DatabaseHelper.columnPhotoPath] as String?;
    });
  }

  // ---------- VERIFY HELPERS ----------
  Future<void> _verifySelectedImagePath() async {
    final path = _photoPath;
    if (path == null || path.isEmpty) {
      _toast('No image selected for current form/row.');
      return;
    }
    final exists = await File(path).exists();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Image Path Check'),
        content: Text(
            'Path:\n$path\n\nExists on disk: ${exists ? "YES ✅" : "NO ❌"}'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text('OK'))
        ],
      ),
    );
  }

  Future<void> _showDbDump() async {
    final rows = await db.queryAllRows();
    final text = rows.isEmpty
        ? 'No rows.'
        : rows
            .map((r) => 'id=${r[DatabaseHelper.columnId]}, '
                'name=${r[DatabaseHelper.columnName]}, '
                'age=${r[DatabaseHelper.columnAge]}, '
                'photoPath=${r[DatabaseHelper.columnPhotoPath]}')
            .join('\n');
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('DB Dump'),
        content: SingleChildScrollView(child: Text(text)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SQLite (sqflite) Demo'),
        actions: [
          Tooltip(
            message: 'Change color tone',
            child: IconButton(
              icon: const Icon(Icons.palette_outlined),
              onPressed: widget.onCyclePalette,
            ),
          ),
          IconButton(
              onPressed: _refresh,
              icon: const Icon(Icons.refresh),
              tooltip: 'Refresh'),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // ---------- Input + Image ----------
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Inputs
                        Expanded(
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: _nameCtrl,
                                      decoration: const InputDecoration(
                                          labelText: 'Name'),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  SizedBox(
                                    width: 140,
                                    child: TextField(
                                      controller: _ageCtrl,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                          labelText: 'Age'),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  SizedBox(
                                    width: 150,
                                    child: TextField(
                                      controller: _idCtrl,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                          labelText:
                                              'ID (update/delete/query)'),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: [
                                  FilledButton.icon(
                                    onPressed: _insert,
                                    icon: const Icon(Icons.add),
                                    label: const Text('Insert'),
                                  ),
                                  FilledButton.tonalIcon(
                                    onPressed: _update,
                                    icon: const Icon(Icons.save_as),
                                    label: const Text('Update'),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: _delete,
                                    icon: const Icon(Icons.delete_outline),
                                    label: const Text('Delete by ID'),
                                  ),
                                  TextButton.icon(
                                    onPressed: _deleteAll,
                                    icon: const Icon(Icons.delete_forever),
                                    label: const Text('Delete All'),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: _pickImage,
                                    icon: const Icon(Icons.image),
                                    label: const Text('Pick Image'),
                                  ),
                                  // === Verify + Query by ID ===
                                  OutlinedButton.icon(
                                    onPressed: _queryById,
                                    icon: const Icon(Icons.search),
                                    label: const Text('Query by ID'),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: _verifySelectedImagePath,
                                    icon: const Icon(Icons.verified_outlined),
                                    label: const Text('Verify Image Path'),
                                  ),
                                  TextButton.icon(
                                    onPressed: _showDbDump,
                                    icon: const Icon(Icons.list_alt_outlined),
                                    label: const Text('Show DB Rows'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              const Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Tip: Tap a row in the table to load its values here.',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Image preview
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: cs.surface,
                            border: Border.all(color: cs.outlineVariant),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: _photoPath == null
                              ? const Center(
                                  child: Text('No Image',
                                      style: TextStyle(fontSize: 12)))
                              : Image.file(File(_photoPath!),
                                  fit: BoxFit.cover),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // ---------- Table ----------
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.table_chart, color: cs.primary),
                              const SizedBox(width: 8),
                              const Text('Rows',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              const Spacer(),
                              Text('${_rows.length} item(s)'),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Expanded(
                            child: _rows.isEmpty
                                ? const Center(
                                    child:
                                        Text('No rows yet. Insert some data.'))
                                : SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: DataTable(
                                      columns: const [
                                        DataColumn(label: Text('ID')),
                                        DataColumn(label: Text('Photo')),
                                        DataColumn(label: Text('Name')),
                                        DataColumn(label: Text('Age')),
                                        DataColumn(label: Text('Actions')),
                                      ],
                                      rows: _rows.map((r) {
                                        final id =
                                            r[DatabaseHelper.columnId] as int;
                                        final path =
                                            r[DatabaseHelper.columnPhotoPath]
                                                as String?;
                                        return DataRow(
                                          selected: _selectedId == id,
                                          onSelectChanged: (_) => _onRowTap(r),
                                          cells: [
                                            DataCell(Text('$id')),
                                            DataCell(
                                              // Full-screen preview on tap
                                              GestureDetector(
                                                onTap: () {
                                                  if (path == null) return;
                                                  showDialog(
                                                    context: context,
                                                    builder: (_) => Dialog(
                                                      insetPadding:
                                                          const EdgeInsets.all(
                                                              16),
                                                      child: InteractiveViewer(
                                                        child: Image.file(
                                                          File(path),
                                                          fit: BoxFit.contain,
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                                child: SizedBox(
                                                  width: 44,
                                                  height: 44,
                                                  child: path == null
                                                      ? const Icon(Icons.person,
                                                          size: 24)
                                                      : ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          child: Image.file(
                                                            File(path),
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                ),
                                              ),
                                            ),
                                            DataCell(Text(
                                                r[DatabaseHelper.columnName]
                                                    .toString())),
                                            DataCell(Text(
                                                r[DatabaseHelper.columnAge]
                                                    .toString())),
                                            DataCell(
                                              Row(
                                                children: [
                                                  IconButton(
                                                    tooltip: 'Load',
                                                    onPressed: () =>
                                                        _onRowTap(r),
                                                    icon:
                                                        const Icon(Icons.input),
                                                  ),
                                                  IconButton(
                                                    tooltip: 'Delete',
                                                    onPressed: () async {
                                                      _idCtrl.text =
                                                          id.toString();
                                                      await _delete();
                                                    },
                                                    icon: const Icon(
                                                        Icons.delete_outline),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        );
                                      }).toList(),
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ),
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
