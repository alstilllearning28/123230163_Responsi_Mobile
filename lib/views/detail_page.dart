import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/detail_controller.dart';
import '../models/show_model.dart';

class DetailPage extends StatelessWidget {
  final int showId;
  final detailCtrl = Get.put(DetailController());

  DetailPage({required this.showId});

  @override
  Widget build(BuildContext context) {
    detailCtrl.fetchShowDetail(showId);

    return Scaffold(
      appBar: AppBar(
        title: Text('Show Detail'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        if (detailCtrl.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: Colors.blue),
          );
        }

        if (detailCtrl.error.isNotEmpty) {
          return Center(
            child: Text('Error: ${detailCtrl.error.value}'),
          );
        }

        if (detailCtrl.show.value == null) {
          return Center(
            child: Text('No data available'),
          );
        }

        final show = detailCtrl.show.value!;

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              show.imageUrl.isNotEmpty
                  ? Image.network(
                      show.imageUrl,
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      height: 300,
                      width: double.infinity,
                      color: Colors.grey[800],
                      child: Icon(Icons.image_not_supported),
                    ),
              SizedBox(height: 20),

              // Title
              Text(
                show.name,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),

              // Rating
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Rating: ${show.rating}',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              SizedBox(height: 15),

              // Genres
              if (show.genres.isNotEmpty) ...[
                Text(
                  'Genres',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: show.genres
                      .map(
                        (genre) => Chip(
                          label: Text(genre),
                          backgroundColor: Colors.grey[800],
                        ),
                      )
                      .toList(),
                ),
                SizedBox(height: 15),
              ],

              // Summary
              Text(
                'Summary',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                show.summary,
                style: TextStyle(fontSize: 14, height: 1.5),
              ),
              SizedBox(height: 30),

              // Action buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Implement add to library
                    Get.snackbar('Success', 'Added to library');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Add to Library'),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
