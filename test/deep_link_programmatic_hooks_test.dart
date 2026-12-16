import 'package:flutter_test/flutter_test.dart';
import 'package:trios/trios/deep_link/deep_link_parser.dart';

void main() {
  group('parseDeepLink programmatic hooks', () {
    test('parses launch with no query', () {
      final request = parseDeepLink('$deepLinkScheme://launch');
      expect(request, isNotNull);
      expect(request!.action, DeepLinkAction.launch);
      expect(request.mainMod, isNull);
      expect(request.modId, isNull);
    });

    test('parses enable with id', () {
      final request = parseDeepLink(
        '$deepLinkScheme://enable?id=starsector_llm_bridge',
      );
      expect(request, isNotNull);
      expect(request!.action, DeepLinkAction.enable);
      expect(request.modId, 'starsector_llm_bridge');
      expect(request.mainMod, isNull);
    });

    test('rejects enable without id', () {
      expect(parseDeepLink('$deepLinkScheme://enable'), isNull);
      expect(parseDeepLink('$deepLinkScheme://enable?id='), isNull);
    });

    test('rejects unknown host', () {
      expect(parseDeepLink('$deepLinkScheme://nope'), isNull);
    });

    test('install still requires mod entry', () {
      expect(parseDeepLink('$deepLinkScheme://install'), isNull);
      final request = parseDeepLink(
        '$deepLinkScheme://install?mod=https%3A%2F%2Fa.com%2FMod.version',
      );
      expect(request, isNotNull);
      expect(request!.action, DeepLinkAction.install);
      expect(request.mainMod, isNotNull);
      expect(request.mainMod!.url.toString(), 'https://a.com/Mod.version');
    });
  });
}
