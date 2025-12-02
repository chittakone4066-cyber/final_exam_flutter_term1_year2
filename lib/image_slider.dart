import 'package:flutter/material.dart';

class ImageSlider extends StatefulWidget {
  const ImageSlider({super.key});

  @override
  State<ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;
  final List<String> imageAssets = [
    "assets/images/super_sentai_red.jpg",
    "assets/images/super_sentai_yellow.jpg",
    "assets/images/super_sentai_green.jpg",
    "assets/images/super_sentai_white.jpg",
    "assets/images/super_sentai_pink.jpg",
    "assets/images/super_sentai.jpg",
  ];

  void _nextPage() {
    if (_currentPage < imageAssets.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeIn,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeIn,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image Slider"),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "ເລື່ອນຊ້າຍ ຫຼື ເລື່ອນຂວາ",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.pinkAccent,
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 700,
                  width: 700,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (int index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemCount: imageAssets.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            imageAssets[index],
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, StackTrace) {
                              return Center(
                                child: Text(
                                  'Error',
                                  style: TextStyle(color: Colors.red),
                                  textAlign: TextAlign.center,
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _currentPage > 0 ? _previousPage : null,
                      icon: Icon(Icons.arrow_back),
                      label: Text("previous"),
                    ),
                    SizedBox(width: 16),
                    ElevatedButton.icon(
                      onPressed: _currentPage < imageAssets.length - 1
                          ? _nextPage
                          : null,
                      label: Text("Next"),
                    ),
                  ],
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
