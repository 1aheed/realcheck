import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:real_or_fake/main.dart';

class CameraScreen extends StatefulWidget {
  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CameraController(cameras[0], ResolutionPreset.max);
    _controller.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_controller.value.isInitialized) {
      return Container();
    }
    return Scaffold(
      body: Stack(
        children: [
          CameraPreview(_controller),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.only(bottom: 20),
              child: FloatingActionButton(
                onPressed: () async {
                  try {
                    final image = await _controller.takePicture();
                    Navigator.pop(context, image.path);
                  } catch (e) {
                    print(e);
                  }
                },
                child: Icon(Icons.camera),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
