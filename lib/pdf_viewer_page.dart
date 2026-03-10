import 'package:flutter/material.dart';
// import 'package:flutter_pdfview/flutter_pdfview.dart'; // Make sure to uncomment this after adding the package

class PdfViewerPage extends StatelessWidget {
  final String pdfPath;
  final String subjectName;

  const PdfViewerPage({super.key, required this.pdfPath, required this.subjectName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subjectName),
      ),
      body: const Center(
        child: Text("PDF viewer will be implemented here."),
        // Uncomment the following lines to enable the PDF viewer
        // PDFView(
        //   filePath: pdfPath,
        // ),
      ),
    );
  }
}
