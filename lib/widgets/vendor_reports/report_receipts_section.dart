import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../screens/fullscreen_image_screen.dart';

class ReportReceiptsSection extends StatefulWidget {
  final List<String> initialReceipts;
  final ValueChanged<List<String>> onChanged;

  const ReportReceiptsSection({
    super.key,
    required this.onChanged,
    this.initialReceipts = const [],
  });
  @override
  State<ReportReceiptsSection> createState() => _ReportReceiptsSectionState();
}

class _ReportReceiptsSectionState extends State<ReportReceiptsSection> {
  final List<String> receipts = [];
  final ImagePicker picker = ImagePicker();
  void addReceipt(String path) {
    receipts.add(path);

    widget.onChanged(receipts);

    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    receipts.clear();

    receipts.addAll(widget.initialReceipts);
  }

  @override
  void didUpdateWidget(covariant ReportReceiptsSection oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initialReceipts != widget.initialReceipts) {
      receipts.clear();

      receipts.addAll(widget.initialReceipts);

      setState(() {});
    }
  }

  Future<void> pickFromCamera() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (image == null) return;

    addReceipt(image.path);
  }

  Future<void> pickFromGallery() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    addReceipt(image.path);
  }

  void removeReceipt(int index) {
    receipts.removeAt(index);

    widget.onChanged(receipts);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFE5E7EB)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),

            blurRadius: 10,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,

                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444).withOpacity(.12),

                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Icon(Icons.receipt_long, color: Color(0xFFEF4444)),
              ),

              const SizedBox(width: 12),

              const Text(
                'Comprovativos',

                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: pickFromCamera,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),

                    minimumSize: const Size(double.infinity, 52),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  icon: const Icon(Icons.camera_alt, color: Colors.white),

                  label: const Text(
                    'Tirar Foto',

                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: OutlinedButton.icon(
                  onPressed: pickFromGallery,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 52),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  icon: const Icon(Icons.image_outlined),

                  label: const Text('Galeria'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          if (receipts.isEmpty)
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),

                borderRadius: BorderRadius.circular(14),
              ),

              child: const Column(
                children: [
                  Icon(
                    Icons.image_not_supported,

                    color: Color(0xFF9CA3AF),

                    size: 36,
                  ),

                  SizedBox(height: 10),

                  Text('Nenhum comprovativo adicionado.'),
                ],
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              itemCount: receipts.length,

              itemBuilder: (context, index) {
                final path = receipts[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),

                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              debugPrint(path);

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      FullscreenImageScreen(imagePath: path),
                                ),
                              );
                            },

                            child: Image.file(File(path)),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,

                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  receipts.remove(path);
                                });

                                widget.onChanged(receipts);
                              },

                              child: const CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.red,

                                child: Icon(
                                  Icons.close,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      /*child: Image.file(
                        File(path),

                        width: 50,
                        height: 50,

                        fit: BoxFit.cover,

                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 50,

                            height: 50,

                            color: Colors.grey.shade300,

                            child: const Icon(Icons.image),
                          );
                        },
                      ),*/
                    ),

                    title: Text(path.split('/').last),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
