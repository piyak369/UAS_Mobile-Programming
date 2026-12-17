import 'dart:io' show File, Platform;
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:gal/gal.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

class CapturedReceipt {
  final Uint8List png;
  final int width;
  final int height;
  CapturedReceipt(this.png, this.width, this.height);
}

class ReceiptExportService {
  static bool get _isMobile =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  static Future<CapturedReceipt> capture(GlobalKey key) async {
    final boundary =
    key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return CapturedReceipt(
      data!.buffer.asUint8List(),
      image.width,
      image.height,
    );
  }

  static Uint8List toJpg(Uint8List png) {
    final decoded = img.decodePng(png)!;
    return img.encodeJpg(decoded, quality: 92);
  }

  static Future<Uint8List> toPdf(CapturedReceipt c) async {
    const pageWidth = 400.0;
    final pageHeight = pageWidth * c.height / c.width;

    final doc = pw.Document();
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat(pageWidth, pageHeight),
        margin: pw.EdgeInsets.zero,
        build: (context) => pw.Image(
          pw.MemoryImage(c.png),
          fit: pw.BoxFit.fill,
        ),
      ),
    );
    return doc.save();
  }

  static Future<String> saveJpg(Uint8List jpg, String baseName) async {
    if (kIsWeb) throw 'Saving is not supported on web.';

    if (_isMobile) {
      await Gal.putImageBytes(jpg, album: 'Receipts');
      return 'Receipt saved to gallery (album "Receipts")';
    }

    final path = await _writeToDownloads('$baseName.jpg', jpg);
    return 'Receipt saved to $path';
  }

  static Future<String> savePdf(Uint8List pdf, String baseName) async {
    if (kIsWeb) throw 'Saving is not supported on web.';

    if (_isMobile) {
      final file = await _writeTemp('$baseName.pdf', pdf);
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'application/pdf')],
        subject: baseName,
      );
      return 'PDF ready. Choose where to save it.';
    }

    final path = await _writeToDownloads('$baseName.pdf', pdf);
    return 'PDF saved to $path';
  }

  static Future<String> shareJpg(Uint8List jpg, String baseName) async {
    if (kIsWeb) throw 'Sharing is not supported on web.';

    final file = await _writeTemp('$baseName.jpg', jpg);
    await Share.shareXFiles(
      [XFile(file.path, mimeType: 'image/jpeg')],
      subject: baseName,
    );
    return 'Receipt shared';
  }

  static Future<File> _writeTemp(String name, Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$name');
    return file.writeAsBytes(bytes, flush: true);
  }

  static Future<String> _writeToDownloads(String name, Uint8List bytes) async {
    final dir =
        await getDownloadsDirectory() ?? await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$name');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }
}
