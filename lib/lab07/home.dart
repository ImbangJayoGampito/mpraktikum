import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:appmob/lab07/icon_page.dart';
import 'package:appmob/lab07/image_page.dart';
import 'package:appmob/lab07/svg_image.dart';
import 'package:appmob/lab07/grid_view_page.dart';
import 'package:appmob/lab07/list_view_page.dart';
import 'package:appmob/lab07/list_tile_page.dart';
import 'package:appmob/lab07/single_scroll.dart';
import 'package:appmob/lab07/scroll_horizontal.dart';
import 'package:appmob/lab07/scroll_custom.dart';
import 'package:appmob/lab07/cache_image_page.dart';
import 'package:appmob/lab07/loading_error_page.dart';
import 'package:appmob/lab07/contacts.dart';
import 'package:appmob/lab07/gallery.dart';
import 'homepage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = <Map<String, Widget>>[
      {'Icon Page': const IconPage()},
      {'Image Page': const ImagePage()},
      {'SVG Image': const SvgImage()},
      {'GridView': const GridViewPage()},
      {'ListView': const ListViewPage()},
      {'ListTile': const ListTilePage()},
      {'Single Scroll': const SingleScroll()},
      {'Scroll Horizontal': const ScrollHorizontal()},
      {'Scroll Custom': const ScrollCustom()},
      {'Cache Image': const CacheImagePage()},
      {'Loading / Error': const LoadingErrorPage()},
      {'Contacts': ContactListView()},
      {'Gallery': SimpleGallery()},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Lab07 — Widgets')),
      body: ListView.separated(
        itemCount: pages.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final title = pages[index].keys.first;
          final page = pages[index].values.first;
          return ListTile(
            title: Text(title),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => page),
            ),
          );
        },
      ),
    );
  }
}
