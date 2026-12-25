import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('KitStringX.withoutVietnameseDiacritics', () {
    test('bỏ dấu đầy đủ nguyên âm thường và hoa, gồm cả đ và Đ', () {
      expect(
        'àáạảãâầấậẩẫăằắặẳẵ'.withoutVietnameseDiacritics,
        'aaaaaaaaaaaaaaaaa',
      );
      expect(
        'ÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴ'.withoutVietnameseDiacritics,
        'AAAAAAAAAAAAAAAAA',
      );
      expect('èéẹẻẽêềếệểễ'.withoutVietnameseDiacritics, 'eeeeeeeeeee');
      expect('ÈÉẸẺẼÊỀẾỆỂỄ'.withoutVietnameseDiacritics, 'EEEEEEEEEEE');
      expect('ìíịỉĩÌÍỊỈĨ'.withoutVietnameseDiacritics, 'iiiiiIIIII');
      expect(
        'òóọỏõôồốộổỗơờớợởỡ'.withoutVietnameseDiacritics,
        'ooooooooooooooooo',
      );
      expect(
        'ÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠ'.withoutVietnameseDiacritics,
        'OOOOOOOOOOOOOOOOO',
      );
      expect('ùúụủũưừứựửữ'.withoutVietnameseDiacritics, 'uuuuuuuuuuu');
      expect('ÙÚỤỦŨƯỪỨỰỬỮ'.withoutVietnameseDiacritics, 'UUUUUUUUUUU');
      expect('ỳýỵỷỹỲÝỴỶỸ'.withoutVietnameseDiacritics, 'yyyyyYYYYY');
      expect('đĐ'.withoutVietnameseDiacritics, 'dD');
    });

    test('xử lý chuỗi câu tiếng Việt, ký tự đặc biệt và chuỗi tổ hợp NFD', () {
      expect(
        'Đường Nguyễn Huệ, Quận 1 - TP. Hồ Chí Minh!'
            .withoutVietnameseDiacritics,
        'Duong Nguyen Hue, Quan 1 - TP. Ho Chi Minh!',
      );
      expect(''.withoutVietnameseDiacritics, '');
      // Tổ hợp NFD: 'a' + dấu huyền (\u0300), 'o' + móc (\u031B) + sắc (\u0301).
      expect('Ha\u0300 No\u0302\u0323i'.withoutVietnameseDiacritics, 'Ha Noi');
    });
  });

  group('KitStringX.containsNormalized', () {
    test('tìm kiếm không phân biệt dấu và chữ hoa/thường', () {
      expect('Thành phố Hồ Chí Minh'.containsNormalized('ho chi minh'), isTrue);
      expect('Đà Nẵng'.containsNormalized('da nang'), isTrue);
      expect('Đà Nẵng'.containsNormalized('ĐÀ NẴNG'), isTrue);
      expect('Hà Nội'.containsNormalized('  ha noi  '), isTrue);
      expect('Hà Nội'.containsNormalized('sai gon'), isFalse);
      expect('Hà Nội'.containsNormalized(''), isTrue);
    });
  });
}
