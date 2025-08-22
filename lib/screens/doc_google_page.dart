import 'dart:io';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

import 'package:first_aid_app/controllers/first_aid_controller.dart';
import 'package:get/get.dart';

class WebViewApp extends StatefulWidget {
  const WebViewApp({super.key});

  @override
  State<WebViewApp> createState() => _WebViewAppState();
}

class _WebViewAppState extends State<WebViewApp> {
  String pathPDF = "";
  final Completer<PDFViewController> _controller =
      Completer<PDFViewController>();
  int? pages = 0;
  int? currentPage = 0;
  bool isReady = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadPDF();
  }

  Future<void> _loadPDF() async {
    try {
      final file = await fromAsset('assets/ASTHMA.pdf', 'ASTHMA.pdf');
      if (mounted) {
        setState(() {
          pathPDF = file.path;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          errorMessage = 'Error loading PDF: $e';
        });
      }
    }
  }

  Future<File> fromAsset(String asset, String filename) async {
    try {
      // Use getTemporaryDirectory() which is more reliable for temporary files
      var dir = await getTemporaryDirectory();
      File file = File("${dir.path}/$filename");

      // Check if file already exists to avoid unnecessary copying
      if (await file.exists()) {
        return file;
      }

      var data = await rootBundle.load(asset);
      var bytes = data.buffer.asUint8List();

      // Ensure the directory exists
      await file.parent.create(recursive: true);

      await file.writeAsBytes(bytes, flush: true);

      // Verify the file was created and has content
      if (await file.exists() && await file.length() > 0) {
        return file;
      } else {
        throw Exception('Failed to create PDF file');
      }
    } catch (e) {
      print('Error in fromAsset: $e');
      throw Exception('Error parsing asset file: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final FirstAidController firstAidController = Get.find();
    final injury = firstAidController.selectedInjury;

    if (injury == null) {
      return Scaffold(
        appBar: AppBar(title: Text('Error')),
        body: Center(child: Text('No injury selected')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(injury.title)),
      body: Stack(
        children: [
          if (pathPDF.isNotEmpty)
            PDFView(
              filePath: pathPDF,
              enableSwipe: true,
              swipeHorizontal: false,
              autoSpacing: false,
              pageFling: true,
              pageSnap: true,
              defaultPage: currentPage!,
              fitPolicy: FitPolicy.BOTH,
              preventLinkNavigation: false,
              backgroundColor: Color(0xFFFEF7FF),
              onRender: (_pages) {
                setState(() {
                  pages = _pages;
                  isReady = true;
                });
              },
              onError: (error) {
                setState(() {
                  errorMessage = error.toString();
                });
                print('PDF Error: $error');
              },
              onPageError: (page, error) {
                setState(() {
                  errorMessage = 'Page $page: ${error.toString()}';
                });
                print('Page Error $page: $error');
              },
              onViewCreated: (PDFViewController pdfViewController) {
                _controller.complete(pdfViewController);
              },
              onLinkHandler: (String? uri) {
                print('goto uri: $uri');
              },
              onPageChanged: (int? page, int? total) {
                print('page change: ${(page ?? 0) + 1}/$total');
                setState(() {
                  currentPage = page;
                });
              },
            ),
          if (errorMessage.isNotEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error, size: 64, color: Colors.red),
                    SizedBox(height: 16),
                    Text(
                      'Error loading PDF',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    SizedBox(height: 8),
                    Text(
                      errorMessage,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              ),
            )
          else if (!isReady && pathPDF.isNotEmpty)
            Center(child: CircularProgressIndicator())
          else if (pathPDF.isEmpty && errorMessage.isEmpty)
            Center(child: CircularProgressIndicator()),
        ],
      ),
      // floatingActionButton: FutureBuilder<PDFViewController>(
      //   future: _controller.future,
      //   builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
      //     if (snapshot.hasData && pages != null && pages! > 0) {
      //       return FloatingActionButton.extended(
      //         label: Text("Go to ${pages! ~/ 2}"),
      //         onPressed: () async {
      //           await snapshot.data!.setPage(pages! ~/ 2);
      //         },
      //       );
      //     }
      //     return Container();
      //   },
      // ),
    );
  }
}
