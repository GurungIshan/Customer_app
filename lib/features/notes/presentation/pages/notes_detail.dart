import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/utils/audio_player.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class NotesDetailPage extends StatefulWidget {
  const NotesDetailPage({super.key, required this.notesEntity});
  final NotesEntity notesEntity;

  @override
  State<NotesDetailPage> createState() => _NotesDetailPageState();
}

class _NotesDetailPageState extends State<NotesDetailPage> {
  Future<void> openPdf(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Cannot open the PDF")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notes Details"), elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoCard(),
            const SizedBox(height: 16),
            _sectionCard(
              title: "शीर्षक",
              child: Text(
                widget.notesEntity.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            _sectionCard(
              title: "विवरण",
              child: Text(
                widget.notesEntity.description,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade800,
                  height: 1.4,
                ),
              ),
            ),

            _photoCard(),
            Row(
              children: [
                Expanded(child: _pdfCard()),
                Expanded(child: _audioCard()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ===================== Info Card (Date/Time) =====================
  Widget _infoCard() {
    return _sectionCard(
      title: "मिति / समय",
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _labelValue("मिति", widget.notesEntity.remainderDate),
          _labelValue("समय", widget.notesEntity.remainderTime),
        ],
      ),
    );
  }

  Widget _labelValue(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  // ===================== PDF Card =====================
  Widget _pdfCard() {
    return _sectionCard(
      title: "PDF",
      child: GestureDetector(
        onTap: () {
          if (widget.notesEntity.pdfLoc.isNotEmpty) {
            openPdf("${ApiConstants.baseUrl}${widget.notesEntity.pdfLoc}");
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("No PDF available")));
          }
        },
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.blue.shade50,
          ),
          child: Center(
            child: Image.asset("assets/logos/pdf.png", height: 120),
          ),
        ),
      ),
    );
  }

  // ===================== Photo Card =====================
  Widget _photoCard() {
    return _sectionCard(
      title: "Photo",
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.blue.shade50,
        ),
        child: Center(
          child: CachedNetworkImage(
            imageUrl:
                "${ApiConstants.baseUrl}${widget.notesEntity.photoLoc ?? ''}",
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) => const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Icon(Icons.photo, size: 40), Text("No Image Found")],
            ),
          ),
        ),
      ),
    );
  }

  // ===================== Audio Card =====================
  Widget _audioCard() {
    return _sectionCard(
      title: "Recording",
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Play Recording'),
              content: AudioPlayerScreen(
                url: "${ApiConstants.baseUrl}${widget.notesEntity.voiceDoc}",
              ),
            ),
          );
        },
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.blue.shade50,
          ),
          child: Center(
            child: Image.asset("assets/logos/sound.png", height: 120),
          ),
        ),
      ),
    );
  }

  // ===================== Generic Section Card =====================
  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
