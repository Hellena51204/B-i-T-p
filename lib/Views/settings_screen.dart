import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isSoundOn = true;    // Âm thanh
  int _highScore = 3500;     // Điểm cao nhất
  bool _autoSave = true;     // Tự động lưu game
  double _volume = 0.5;      // Volume

  @override
  void initState() {
    super.initState();
    _loadSettings(); // Tải lại dữ liệu đã lưu khi mở app
  }

  // Hàm lấy dữ liệu từ bộ nhớ máy
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isSoundOn = prefs.getBool('isSoundOn') ?? true;
      _autoSave = prefs.getBool('autoSave') ?? true;
      _volume = prefs.getDouble('volume') ?? 0.5;
    });
  }

  // Hàm lưu dữ liệu vào bộ nhớ máy
  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isSoundOn', _isSoundOn);
    await prefs.setBool('autoSave', _autoSave);
    await prefs.setDouble('volume', _volume);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Đã lưu cấu hình thành công!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cấu hình game đố vui"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            // Dòng 1: Âm thanh
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Âm thanh", style: TextStyle(fontSize: 18)),
                Row(
                  children: [
                    Checkbox(value: _isSoundOn, onChanged: (v) => setState(() => _isSoundOn = v!)),
                    const Text("Bật"),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),
            // Dòng 2: Điểm cao nhất
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Điểm cao nhất", style: TextStyle(fontSize: 18)),
                Text("$_highScore", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 15),
            // Dòng 3: Tự động lưu game
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Tự động lưu game", style: TextStyle(fontSize: 18)),
                Row(
                  children: [
                    Checkbox(value: _autoSave, onChanged: (v) => setState(() => _autoSave = v!)),
                    const Text("Bật"),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 30),
            // Dòng 4: Volume
            const Align(alignment: Alignment.centerLeft, child: Text("Volume", style: TextStyle(fontSize: 18))),
            Slider(value: _volume, onChanged: (v) => setState(() => _volume = v)),

            const Spacer(),
            // Nút Lưu để nộp bài
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _saveSettings,
                child: const Text("GHI LẠI CẤU HÌNH"),
              ),
            )
          ],
        ),
      ),
    );
  }
}