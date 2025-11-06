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
      appBar: AppBar(title: Text('Home Menu')),
      body: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              ToggleButton(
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

class ToggleButton extends StatefulWidget {
  final String annotation;
  final bool isToggled;
  final ValueChanged<bool> toggleFunction;

  const ToggleButton({
    required this.annotation,
    super.key,
    required this.isToggled,
    required this.toggleFunction,
  });

  @override
  _ToggleButtonExampleState createState() => _ToggleButtonExampleState();
}

class _ToggleButtonExampleState extends State<ToggleButton> {
  bool _isToggled = false;

  @override
  void initState() {
    _isToggled = widget.isToggled;
    super.initState();
  }

  @override
  void didUpdateWidget(ToggleButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isToggled != widget.isToggled) {
      setState(() {
        _isToggled = widget.isToggled;
      });
    }
  }

  void _toggle() {
    setState(() {
      _isToggled = !_isToggled;
      widget.toggleFunction(_isToggled);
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
        ElevatedButton.icon(
          onPressed: _toggle,
          icon: Icon(
            _isToggled ? Icons.check_circle : Icons.cancel,
            color: Colors.white,
          ),
          label: Text(
            _isToggled ? 'ON' : 'OFF',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: _isToggled ? Colors.green : Colors.grey,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
}
