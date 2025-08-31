import 'package:flutter/material.dart';
import 'package:savedataaapp/preferences.dart';

import 'models.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _preferenceServices = PreferencesService();
  bool _IsEmployed = false;

  var _currentSelection = Gender.FEMALE;

  final _usernameController = TextEditingController();

  final _currentLanguageset = <Language>{};
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _loadSettings();
  }

  void _loadSettings() async {
    final settings = await _preferenceServices.getSettings();
    if (settings != null) {
      setState(() {
        _usernameController.text = settings.username ?? '';
        _currentSelection = settings.gender ?? Gender.FEMALE;
        _IsEmployed = settings.isEmployed ?? false;
        _currentLanguageset.clear();
        _currentLanguageset.addAll(settings.currentLanguageset ?? {});
      });
    }
  }

 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Builder(
        builder: (context) {
          return Scaffold(
            body: ListView(
              children: [
                ListTile(
                  title: TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: 'USER NAME',
                      fillColor: Colors.yellow,
                    ),
                  ),
                ),
                RadioListTile(
                  secondary: Icon(Icons.abc_outlined),
                  title: Text('Female'),
                  value: Gender.FEMALE,
                  groupValue: _currentSelection,
                  onChanged: (_) {
                    setState(() => _currentSelection = Gender.FEMALE);
                  },
                ),
                Divider(
                  color: const Color.fromARGB(255, 197, 87, 87),
                  height: 2.0,
                ),
                RadioListTile(
                  title: Text('Male'),
                  value: Gender.MALE,
                  groupValue: _currentSelection,
                  onChanged: (_) {
                    setState(() => _currentSelection = Gender.MALE);
                  },
                ),
                Divider(
                  color: const Color.fromARGB(255, 197, 87, 87),
                  height: 2.0,
                ),
                RadioListTile(
                  title: Text('Other'),
                  value: Gender.OTHER,
                  groupValue: _currentSelection,
                  onChanged: (_) {
                    setState(() => _currentSelection = Gender.OTHER);
                  },
                ),
                Divider(height: 30.0, color: Colors.black),
                CheckboxListTile(
                  title: Text("dart"),
                  value: _currentLanguageset.contains(Language.DART),
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (_) {
                    setState(() {
                      _currentLanguageset.contains(Language.DART)
                          ? _currentLanguageset.remove(Language.DART)
                          : _currentLanguageset.add(Language.DART);
                    });
                  },
                ),
                CheckboxListTile(
                  title: Text("C++"),
                  value: _currentLanguageset.contains(Language.CPP),
                  controlAffinity: ListTileControlAffinity.leading,
                  checkColor: Colors.black,
                  activeColor: Colors.amber,
                  onChanged: (_) {
                    setState(() {
                      _currentLanguageset.contains(Language.CPP)
                          ? _currentLanguageset.remove(Language.CPP)
                          : _currentLanguageset.add(Language.CPP);
                    });
                  },
                ),
                CheckboxListTile(
                  title: Text("Kotlin"),
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _currentLanguageset.contains(Language.KOTLIN),
                  checkColor: Colors.black,
                  activeColor: Colors.amber,
                  onChanged: (_) {
                    setState(() {
                      _currentLanguageset.contains(Language.KOTLIN)
                          ? _currentLanguageset.remove(Language.KOTLIN)
                          : _currentLanguageset.add(Language.KOTLIN);
                    });
                  },
                ),
                CheckboxListTile(
                  title: Text("Java"),
                  value: _currentLanguageset.contains(Language.JAVA),
                  controlAffinity: ListTileControlAffinity.leading,
                  checkColor: Colors.black,
                  activeColor: Colors.amber,
                  onChanged: (_) {
                    setState(() {
                      _currentLanguageset.contains(Language.JAVA)
                          ? _currentLanguageset.remove(Language.JAVA)
                          : _currentLanguageset.add(Language.JAVA);
                    });
                  },
                ),
                SwitchListTile(
                  title: Text('Is Employed'),
                  value: _IsEmployed,
                  onChanged: (_) {
                    setState(() {
                      if (_IsEmployed == true) {
                        _IsEmployed = false;
                      } else {
                        _IsEmployed = true;
                      }
                    });
                    /*
                    onChange(newValue){
                    
                    setState((){
                    _isEmployed = newValue ;
                    })
                    
                    }*/
                  },
                ),
                TextButton(onPressed: _saveSetting, child: Text("save data")),
              ],
            ),
          );
        },
      ),
    );
  }

  void _saveSetting() {
    final newSettings = Settings(
      _usernameController.text,
      _currentSelection,
      _IsEmployed,
      currentLanguageset: _currentLanguageset,
    );

    _preferenceServices.saveSettings(newSettings);
  }
}
