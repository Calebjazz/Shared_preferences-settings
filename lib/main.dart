import 'package:flutter/material.dart';
import 'models.dart';
import 'preferences_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _preferencesService = PreferencesService();

  final _usernameController = TextEditingController();
  Gender _selectedGender = Gender.Female;
  var _selectedLanguages = <ProgrammingLanguage>{};
  var _isEmployed = false;

  @override
  void initState() {
    super.initState();
    _populatedFields();
  }

  void _populatedFields() async {
    final settings = await _preferencesService.getSettings();
    setState(() {
      _usernameController.text = settings.username;
      _selectedGender = settings.gender;
      _selectedLanguages = settings.programmingLanguages;
      _isEmployed = settings.isEmployed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue[700],
          title: const Text('User Settings'),
        ),
        body: ListView(
          children: [
            ListTile(
              title: TextField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: 'username'),
              ),
            ),
            RadioListTile<Gender>(
              title: const Text('Female'),
              value: Gender.Female,
              groupValue: _selectedGender,
              onChanged: (Gender? newValue) {
                setState(() {
                  _selectedGender = newValue!;
                });
              },
            ),
            RadioListTile<Gender>(
              title: const Text('Male'),
              value: Gender.Male,
              groupValue: _selectedGender,
              onChanged: (Gender? newValue) {
                setState(() {
                  _selectedGender = newValue!;
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Dart'),
              value: _selectedLanguages.contains(ProgrammingLanguage.Dart),
              onChanged: (_) {
                setState(() {
                  _selectedLanguages.contains(ProgrammingLanguage.Dart)
                      ? _selectedLanguages.remove(ProgrammingLanguage.Dart)
                      : _selectedLanguages.add(ProgrammingLanguage.Dart);
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Javascript'),
              value: _selectedLanguages.contains(ProgrammingLanguage.Javascript),
              onChanged: (_) {
                setState(() {
                  _selectedLanguages.contains(ProgrammingLanguage.Javascript)
                      ? _selectedLanguages.remove(ProgrammingLanguage.Javascript)
                      : _selectedLanguages.add(ProgrammingLanguage.Javascript);
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Kotlin'),
              value: _selectedLanguages.contains(ProgrammingLanguage.Kotlin),
              onChanged: (_) {
                setState(() {
                  _selectedLanguages.contains(ProgrammingLanguage.Kotlin)
                      ? _selectedLanguages.remove(ProgrammingLanguage.Kotlin)
                      : _selectedLanguages.add(ProgrammingLanguage.Kotlin);
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Swift'),
              value: _selectedLanguages.contains(ProgrammingLanguage.Swift),
              onChanged: (_) {
                setState(() {
                  _selectedLanguages.contains(ProgrammingLanguage.Swift)
                      ? _selectedLanguages.remove(ProgrammingLanguage.Swift)
                      : _selectedLanguages.add(ProgrammingLanguage.Swift);
                });
              },
            ),
            SwitchListTile(
              title: const Text('is Employed'),
              value: _isEmployed,
              onChanged: (newValue) => setState(() => _isEmployed = newValue),
            ),
            TextButton(
              onPressed: _saveSettings,
              child: const Text('Save Settings'),
            ),
          ],
        ),
      ),
    );
  }

  void _saveSettings() async {
    final newSettings = Settings(
      username: _usernameController.text,
      gender: _selectedGender,
      programmingLanguages: _selectedLanguages,
      isEmployed: _isEmployed,
    );
await _preferencesService.saveSettings(newSettings);
    print(newSettings);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved successfully!')),
    );
  }
}
