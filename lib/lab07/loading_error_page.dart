import 'package:flutter/material.dart';
class LoadingErrorPage extends StatelessWidget {
const LoadingErrorPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text('Loading Error Page')),
body: Center(
child: Column(
children: [
FutureBuilder(
future: Future.delayed(Duration(seconds: 2), () =>
'Selesai'),
builder: (context, snapshot) {
if (snapshot.connectionState == ConnectionState.waiting) {
return CircularProgressIndicator();
}
if (snapshot.hasError) {
return Text('Terjadi error');
}
return Text(snapshot.data.toString());
},
),
],
),
),
);
}
}