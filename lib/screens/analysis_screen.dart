import 'dart:io';

import 'package:flutter/material.dart';
import 'package:real_or_fake/models/history_item.dart';
import 'package:real_or_fake/services/api_service.dart';
import 'package:real_or_fake/services/history_service.dart';

class AnalysisScreen extends StatefulWidget {
  final String imagePath;

  const AnalysisScreen({Key? key, required this.imagePath}) : super(key: key);

  @override
  _AnalysisScreenState createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  late Future<Map<String, dynamic>> _analysisResult;
  final HistoryService _historyService = HistoryService();

  @override
  void initState() {
    super.initState();
    _analysisResult = ApiService().analyzeImage(widget.imagePath);
    _analysisResult.then((data) {
      _historyService.addToHistory(
        HistoryItem(
          imagePath: widget.imagePath,
          status: data['status'],
          brand: data['brand'],
          description: data['description'],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Analysis Result'),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _analysisResult,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildAnalyzingWidget();
          } else if (snapshot.hasError) {
            return _buildErrorWidget(snapshot.error.toString());
          } else if (snapshot.hasData) {
            return _buildResultWidget(snapshot.data!);
          } else {
            return _buildErrorWidget('Something went wrong.');
          }
        },
      ),
    );
  }

  Widget _buildAnalyzingWidget() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image.file(File(widget.imagePath)),
        Container(
          color: Colors.black.withOpacity(0.5),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 20),
                Text(
                  'Analyzing...',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorWidget(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error, color: Colors.red, size: 50),
          SizedBox(height: 20),
          Text(
            'Error',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: 10),
          Text(error),
        ],
      ),
    );
  }

  Widget _buildResultWidget(Map<String, dynamic> data) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Image.file(File(widget.imagePath)),
        Card(
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Status: ${data['status']}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 10),
                Text(
                  'Brand: ${data['brand']}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(height: 10),
                Text(
                  'Description: ${data['description']}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
