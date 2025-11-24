import 'package:flutter/material.dart';
import '../../domain/entities/dua.dart';

class DuaCardWidget extends StatelessWidget {
  final Dua dua;
  final bool isLoading;
  final bool isPlaying;
  final Function(int, String) onPlay;

  const DuaCardWidget({
    super.key,
    required this.dua,
    required this.isLoading,
    required this.isPlaying,
    required this.onPlay,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 6,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.primary,
              width: 4,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _header(context),
            const Divider(height: 16, thickness: 1),
            _arabicRow(context),
            const SizedBox(height: 12),
            _transliterationBox(),
            const SizedBox(height: 12),
            _translationBox(context),
            const SizedBox(height: 16),
            _guidanceText(context),
            const SizedBox(height: 8),
            Text(
              "Keywords: ${dua.keywords.join(', ')}",
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          dua.situation,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            dua.category,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ),
      ],
    );
  }

  Widget _arabicRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            dua.arabic,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
              fontFamily: 'Noto Naskh Arabic',
              height: 1.5,
            ),
          ),
        ),
        const SizedBox(width: 16),
        InkWell(
          onTap: isLoading ? null : () => onPlay(dua.id, dua.arabic),
          borderRadius: BorderRadius.circular(50),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isLoading
                  ? Colors.grey
                  : isPlaying
                  ? Colors.red.shade600
                  : Theme.of(context).colorScheme.primary,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: isLoading
                ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.volume_up, color: Colors.white, size: 24),
          ),
        ),
      ],
    );
  }

  Widget _transliterationBox() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Text(
        dua.transliteration,
        style: TextStyle(
          fontSize: 16,
          color: Colors.teal.shade800,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _translationBox(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: Colors.teal.shade300, width: 4)),
      ),
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        '"${dua.translation}"',
        style: const TextStyle(
          fontSize: 16,
          fontStyle: FontStyle.italic,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _guidanceText(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: "Guidance: ",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          TextSpan(
            text: dua.guideline,
            style: const TextStyle(color: Colors.black87, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
