import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  final homeCtrl = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Browse Games', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      body: Obx(() {
        if (homeCtrl.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: Colors.blue)); 
        }
        
        return ListView.builder(
          padding: EdgeInsets.all(8),
          itemCount: homeCtrl.showList.length,
          itemBuilder: (context, index) {
            final game = homeCtrl.showList[index];
            
            return InkWell(
              onTap: () => Get.to(() => DetailPage(showId: game.id)), 
              child: Card(
                color: Colors.grey[900],
                margin: EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    // Thumbnail
                    ClipRRect(
                      borderRadius: BorderRadius.horizontal(left: Radius.circular(12)),
                      child: Image.network(
                        game.thumbnail, 
                        width: 120,
                        height: 90,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 120, height: 90, color: Colors.grey[800],
                          child: Icon(Icons.broken_image, color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    // Info Game
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            game.title, 
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 6),
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.grey[800],
                                  borderRadius: BorderRadius.circular(4)
                                ),
                                child: Text(game.genre, style: TextStyle(color: Colors.white70, fontSize: 10)),
                              ),
                              SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  game.platform,
                                  style: TextStyle(color: Colors.white54, fontSize: 10),
                                  maxLines: 1, overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right, color: Colors.white54),
                    SizedBox(width: 8),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}