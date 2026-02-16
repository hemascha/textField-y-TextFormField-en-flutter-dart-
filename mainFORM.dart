import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  
  @override
  Widget build(BuildContext c) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: false),
    home: const Home(),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});
  
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _k = GlobalKey<FormState>();
  String _txt = "";

  @override
  Widget build(BuildContext c) {
    return Scaffold(
      body: Form(
        key: _k,
        child: Column(
          children: [
            TextFormField(
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (v) => v!.isEmpty ? 'Vacio' : null,
              onSaved: (v) => _txt = v ?? "",
            ),
            ElevatedButton(
              onPressed: () {
                if (_k.currentState!.validate()) {
                  _k.currentState!.save();
                  setState(() {}); 
                }
              },
              child: const Text('Ok'),
            ),
            Text(_txt),
          ],
        ),
      ),
    );
  }
}