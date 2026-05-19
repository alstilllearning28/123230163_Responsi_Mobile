import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/library_controller.dart';
import 'detail_page.dart';

class LibraryPage extends StatelessWidget {

  final libCtrl = Get.put(LibraryController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      libCtrl.loadFavorites();
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Library Anda',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        // Tampilan jika library kosong
        if (libCtrl.favorites.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.library_books, size: 80, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'Belum ada library.',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ],
            ),
          );
        }

        // Tampilan list library
        return ListView.builder(
          itemCount: libCtrl.favorites.length,
          padding: EdgeInsets.symmetric(vertical: 10),
          itemBuilder: (context, index) {
            final item = libCtrl.favorites[index];
            
            return Card(
              color: Colors.grey[900],
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(10),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    item['imageUrl'] ?? '',
                    width: 60,
                    height: 90,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 60,
                      color: Colors.grey[800],
                      child: Icon(Icons.broken_image, color: Colors.white),
                    ),
                  ),
                ),
                title: Text(
                  item['name'] ?? 'Unknown Game',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      SizedBox(width: 4),
                      Text(
                        item['rating']?.toString() ?? '0.0',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () {
      
                   // libCtrl.removeLibrary(item['id']);
                    Get.snackbar(
                      'Dihapus',
                      '${item['name']} telah dihapus dari library',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                  },
                ),
                onTap: () {
      
                  Get.to(() => DetailPage(showId: item['id']));
                },
              ),
            );
          },
        );
      }),
    );
  }
}