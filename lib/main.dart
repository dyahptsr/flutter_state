// Bagian 1: Import package Flutter
import 'package:flutter/material.dart';
// Bagian 2: Fungsi utama (entry point aplikasi)
void main() => runApp(MyApp());
// Bagian 3: Widget utama aplikasi
class MyApp extends StatelessWidget {
@override
Widget build(BuildContext context) {
return MaterialApp(
home: CounterPage(), // Memanggil halaman utama
debugShowCheckedModeBanner: false,
);
}
}
// Bagian 4: Stateful widget (memiliki state yang bisa berubah)
class CounterPage extends StatefulWidget {
@override
_CounterPageState createState() => _CounterPageState();
}
// Bagian 5: State dari widget CounterPage
class _CounterPageState extends State<CounterPage> {
int _counter = 0; // Variabel untuk menyimpan nilai counter
// Fungsi untuk menambah nilai counter
void _incrementCounter() {
setState(() {
_counter++; // Mengubah nilai state
});
}
// Fungsi untuk mereset nilai counter
void _resetCounter() {
setState(() {
_counter = 0; // Mengembalikan nilai ke 0
});
}
// Bagian 6: Membangun tampilan UI
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text('Praktikum setState()')),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text('Nilai Counter Saat Ini:', style: TextStyle(fontSize: 20)),
Text('$_counter', style: TextStyle(fontSize: 40, fontWeight:
FontWeight.bold)),
SizedBox(height: 20),
ElevatedButton(
onPressed: _resetCounter,
child: Text('Reset Counter'),
),
],
),
),
floatingActionButton: FloatingActionButton(
onPressed: _incrementCounter, // Memanggil fungsi tambah
child: Icon(Icons.add),
),
);
}
}

// [Rest of classes with fixes: proper TextStyle, @override, formatting]
