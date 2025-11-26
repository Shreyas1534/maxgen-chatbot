import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'models/resume_data.dart';

class ResumePdfPage extends StatelessWidget {
  final ResumeData data;
  const ResumePdfPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final pdf = pw.Document();
    final titleColor = PdfColor.fromInt(0xFFF62A3C);
    final headingStyle = pw.TextStyle(
      color: titleColor,
      fontSize: 16,
      fontWeight: pw.FontWeight.bold,
    );
    final normalStyle = const pw.TextStyle(
      fontSize: 12,
      color: PdfColors.black,
    );

    pdf.addPage(
      pw.Page(
        margin: const pw.EdgeInsets.all(24),
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Container(
              color: titleColor,
              padding: const pw.EdgeInsets.all(16),
              width: double.infinity,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    data.fullName ?? "Your Name",
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    data.jobTitle ?? "",
                    style: pw.TextStyle(fontSize: 14, color: PdfColors.white),
                  ),
                  pw.SizedBox(height: 8),
                  pw.Text(
                    "Email: ${data.email ?? ''} | Phone: ${data.mobile ?? ''}",
                    style: pw.TextStyle(fontSize: 12, color: PdfColors.white),
                  ),
                  if (data.linkedIn?.isNotEmpty == true)
                    pw.Text(
                      "LinkedIn: ${data.linkedIn}",
                      style: pw.TextStyle(fontSize: 12, color: PdfColors.white),
                    ),
                  if (data.youtube?.isNotEmpty == true)
                    pw.Text(
                      "YouTube: ${data.youtube}",
                      style: pw.TextStyle(fontSize: 12, color: PdfColors.white),
                    ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),
            if (data.aboutMe?.isNotEmpty == true) ...[
              pw.Text("Summary", style: headingStyle),
              pw.Divider(),
              pw.Text(data.aboutMe!, style: normalStyle),
              pw.SizedBox(height: 10),
            ],
            if (data.education?.isNotEmpty == true) ...[
              pw.Text("Education", style: headingStyle),
              pw.Divider(),
              pw.Text(data.education!, style: normalStyle),
              pw.SizedBox(height: 10),
            ],
            if (data.achievements.isNotEmpty) ...[
              pw.Text("Achievements", style: headingStyle),
              pw.Divider(),
              for (final a in data.achievements)
                pw.Bullet(text: a, style: normalStyle),
              pw.SizedBox(height: 10),
            ],
            if (data.projects.isNotEmpty) ...[
              pw.Text("Projects", style: headingStyle),
              pw.Divider(),
              for (final p in data.projects)
                pw.Bullet(text: p, style: normalStyle),
              pw.SizedBox(height: 10),
            ],
            if (data.experiences.isNotEmpty) ...[
              pw.Text("Experience", style: headingStyle),
              pw.Divider(),
              for (final e in data.experiences)
                pw.Bullet(text: e, style: normalStyle),
              pw.SizedBox(height: 10),
            ],
            if (data.certifications.isNotEmpty) ...[
              pw.Text("Certifications", style: headingStyle),
              pw.Divider(),
              for (final c in data.certifications)
                pw.Bullet(text: c, style: normalStyle),
              pw.SizedBox(height: 10),
            ],
            if (data.skills?.isNotEmpty == true) ...[
              pw.Text("Skills", style: headingStyle),
              pw.Divider(),
              pw.Text(data.skills!, style: normalStyle),
            ],
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF62A3C),
        title: const Text(
          "Generated Resume",
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.download, color: Colors.white),
            onPressed: () async {
              await Printing.sharePdf(
                bytes: await pdf.save(),
                filename: "${data.fullName}_Resume.pdf",
              );
            },
          ),
        ],
      ),
      body: PdfPreview(
        build: (format) => pdf.save(),
        pdfFileName: "${data.fullName}_Resume.pdf",
        canChangeOrientation: false,
        canChangePageFormat: false,
      ),
    );
  }
}
