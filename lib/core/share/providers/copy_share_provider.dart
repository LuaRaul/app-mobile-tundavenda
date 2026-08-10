import 'package:flutter/services.dart';

import '../../../models/share/share_content.dart';

import 'share_provider.dart';

class CopyShareProvider implements ShareProvider {
  @override
  Future<void> share(ShareContent content) async {
    await Clipboard.setData(ClipboardData(text: content.toString()));
  }
}
