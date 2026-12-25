import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('KitNumX.formatThousands', () {
    test('định dạng số nguyên với dấu chấm mặc định', () {
      expect(0.formatThousands(), '0');
      expect(5.formatThousands(), '5');
      expect(999.formatThousands(), '999');
      expect(1000.formatThousands(), '1.000');
      expect(150000.formatThousands(), '150.000');
      expect(1234567890.formatThousands(), '1.234.567.890');
    });

    test('định dạng số âm và số thực làm tròn về số nguyên gần nhất', () {
      expect((-150000).formatThousands(), '-150.000');
      expect((-999).formatThousands(), '-999');
      expect((-0.0).formatThousands(), '0');
      expect(150000.4.formatThousands(), '150.000');
      expect(150000.6.formatThousands(), '150.001');
      expect((-150000.6).formatThousands(), '-150.001');
    });

    test('hỗ trợ dấu phân cách tùy chỉnh', () {
      expect(1500000.formatThousands(separator: ','), '1,500,000');
    });

    test('ném ArgumentError với NaN và vô cực', () {
      expect(() => double.nan.formatThousands(), throwsArgumentError);
      expect(() => double.infinity.formatThousands(), throwsArgumentError);
      expect(
        () => double.negativeInfinity.formatThousands(),
        throwsArgumentError,
      );
    });
  });

  group('KitNumX.toVnd', () {
    test('định dạng tiền VND chuẩn theo contract', () {
      expect(0.toVnd(), '0 ₫');
      expect(150000.toVnd(), '150.000 ₫');
      expect((-150000).toVnd(), '-150.000 ₫');
      expect(25000000.toVnd(), '25.000.000 ₫');
    });

    test('hỗ trợ ký hiệu tùy chỉnh và ném lỗi với số không hữu hạn', () {
      expect(150000.toVnd(symbol: 'VND'), '150.000 VND');
      expect(150000.toVnd(symbol: ''), '150.000');
      expect(() => double.nan.toVnd(), throwsArgumentError);
      expect(() => double.infinity.toVnd(), throwsArgumentError);
    });
  });
}
