import 'package:appmob/lab06/model/settings.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  void toggleDarkMode() {}
  @override
  Widget build(BuildContext context) {
    Settings settings = Provider.of<Settings>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              ToggleCheckmark(
                annotation: "Dark Mode",
                isToggled: settings.themeMode == ThemeMode.dark,
                toggleFunction: (value) => {settings.toggleTheme(value)},
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Kembali ke home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ToggleCheckmark extends StatefulWidget {
  final String annotation;
  final bool isToggled;
  final ValueChanged<bool> toggleFunction;

  const ToggleCheckmark({
    required this.annotation,
    super.key,
    required this.isToggled,
    required this.toggleFunction,
  });

  @override
  _ToggleButtonExampleState createState() => _ToggleButtonExampleState();
}

class _ToggleButtonExampleState extends State<ToggleCheckmark> {
  bool _isToggled = false;

  @override
  void initState() {
    _isToggled = widget.isToggled;
    super.initState();
  }

  @override
  void didUpdateWidget(ToggleCheckmark oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isToggled != widget.isToggled) {
      setState(() {
        _isToggled = widget.isToggled;
      });
    }
  }

  void toggle(bool? newValue) {
    setState(() {
      _isToggled = newValue ?? false;
      widget.toggleFunction(newValue ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            '${widget.annotation}:',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        Checkbox(
          value: _isToggled,
          onChanged: toggle,
          activeColor: Colors.green,
          checkColor: Colors.white,
        ),
      ],
    );
  }
}
