import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../controllers/detail_controller.dart';

class DetailPage extends StatelessWidget {
  final int showId;
  final detailCtrl = Get.put(DetailController());

  DetailPage({required this.showId});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      detailCtrl.fetchShowDetail(showId);
    });

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Detail', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: Obx(() {
        if (detailCtrl.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: Colors.blue));
        }

        if (detailCtrl.error.isNotEmpty) {
          return Center(child: Text('Error: ${detailCtrl.error.value}', style: TextStyle(color: Colors.white)));
        }

        if (detailCtrl.show.value == null) {
          return Center(child: Text('No data available', style: TextStyle(color: Colors.white)));
        }

        final game = detailCtrl.show.value!;
        final box = Hive.box('library');
        final isOwned = box.containsKey(game.id); 

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                game.thumbnail, 
                width: double.infinity, 
                height: 220, 
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => Container(height: 220, color: Colors.grey[900]),
              ),
              
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Genre & Platform
                    Row(
                      children: [
                        Text(game.genre, style: TextStyle(color: Colors.white70, fontSize: 12)),
                        SizedBox(width: 10),
                        Text(game.platform, style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                    SizedBox(height: 8),

                    // Judul
                    Text(
                      game.title, 
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildInfoColumn('Release Date', game.releaseDate ?? '-'),
                        _buildInfoColumn('Publisher', game.publisher ?? '-'),
                        _buildInfoColumn('Developer', game.developer ?? '-'),
                      ],
                    ),
                    SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isOwned ? Colors.grey[800] : Colors.blueAccent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: isOwned ? null : () {
                          final gameData = {
                            'id': game.id,
                            'name': game.title,
                            'platform': game.platform,
                            'genre': game.genre,
                            'imageUrl': game.thumbnail,
                          };
                          box.put(game.id, gameData);
                          
                          detailCtrl.show.refresh(); 

                          Get.snackbar(
                            'Berhasil', 
                            '${game.title} ditambahkan ke library',
                            backgroundColor: Colors.green,
                            colorText: Colors.white,
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                        child: Text(
                          isOwned ? 'Masuk ke dalam Library' : 'Tambahkan ke Library',
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    SizedBox(height: 24),

                    Text('Overview', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(
                      game.description ?? 'No description available.',
                      style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInfoColumn(String title, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.grey, fontSize: 10)),
          SizedBox(height: 4),
          Text(
            value, 
            style: TextStyle(color: Colors.white, fontSize: 12),
            maxLines: 1, 
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}