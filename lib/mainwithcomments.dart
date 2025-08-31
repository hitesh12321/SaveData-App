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
  // this is the default selected RadioListTile.

  final _usernameController = TextEditingController();
  // this is the controller i used to edit the username in text field.

  final _currentLanguageset =
      <
        Language
      >{}; //The language i used here as a data type is the enum created in gender.dart file

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        // appBar: AppBar(
        //   centerTitle: true,
        //   backgroundColor: Colors.grey,
        //   title: Text(
        //     'SAVE DATA APP',
        //     style: TextStyle(
        //       fontWeight: FontWeight.bold,
        //       fontSize: 20.0,
        //       letterSpacing: 10.0,
        //       color: Colors.white,
        //     ),
        //   ),
        // ),
        body: ListView(
          children: [
            ListTile(
              title: TextField(
                controller:
                    _usernameController, //here TextEditingController is used
                decoration: InputDecoration(
                  labelText: 'USER NAME',
                  fillColor: Colors.yellow,
                ),
              ),
            ),
            /* RadioListTile(value: value, groupValue: groupValue, onChanged: onChanged) */
            RadioListTile(
              title: Text('Female'),
              value: Gender.FEMALE,
              groupValue: _currentSelection,

              onChanged: (_) {
                setState(() => _currentSelection = Gender.FEMALE);
              },
            ),
            Divider(color: const Color.fromARGB(255, 197, 87, 87), height: 2.0),
            RadioListTile(
              title: Text('Male'),
              value: Gender.MALE,
              groupValue: _currentSelection,

              onChanged: (_) {
                setState(() => _currentSelection = Gender.MALE);
              },
            ),
            Divider(color: const Color.fromARGB(255, 197, 87, 87), height: 2.0),
            RadioListTile(
              title: Text('Other'),
              value: Gender.OTHER,
              groupValue: _currentSelection,

              onChanged: (_) {
                setState(() => _currentSelection = Gender.OTHER);
              },
            ),
            Divider(height: 30.0, color: Colors.black),

            // CheckboxListTile(value: value, onChanged: onChanged),
            CheckboxListTile(
              title: Text("dart"),

              value: _currentLanguageset.contains(
                Language.DART,
              ), //current value
              controlAffinity:
                  ListTileControlAffinity.leading, //tick kha show hoga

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
              /*important step*/
              onChanged: (newValue) => setState(() => _IsEmployed = newValue),
            ),
            TextButton(onPressed: _saveSetting, child: Text("save data")),
          ],
        ),
      ),
    );
  }

  //implemented when save settings pressed
  void _saveSetting() {
    final newSettings = Settings(
      _usernameController.text,
      _currentSelection,
      _IsEmployed,
      currentLanguageset: _currentLanguageset,
    );
    _preferenceServices.saveSettings(
      newSettings,
    ); //now all the variables/characters of Settings are implemented to the _preferenceServices in saveSettings Function
  }
}
