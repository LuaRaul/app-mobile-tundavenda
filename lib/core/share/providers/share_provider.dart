import '../../../models/share/share_content.dart';

abstract class ShareProvider {
  Future<void> share(ShareContent content);
}
