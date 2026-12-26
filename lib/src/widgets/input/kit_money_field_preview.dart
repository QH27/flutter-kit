import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_money_field.dart';

@KitPreview(group: 'KitMoneyField', name: 'mặc định')
Widget kitMoneyFieldDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitMoneyField(
      label: 'Số tiền thanh toán',
      hint: '0',
      helperText: 'Nhập số tiền theo đơn vị đồng.',
    ),
  ),
);

@KitPreview(group: 'KitMoneyField', name: 'có giá trị và nút xoá')
Widget kitMoneyFieldFilled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitMoneyField(
      initialAmount: 1250000,
      label: 'Tổng tiền',
      showClearButton: true,
      clearSemanticsLabel: 'Xoá số tiền',
    ),
  ),
);

@KitPreview(group: 'KitMoneyField', name: 'lỗi')
Widget kitMoneyFieldError() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitMoneyField(
      initialAmount: 5000,
      label: 'Số tiền nạp',
      errorText: 'Số tiền tối thiểu là 10.000 ₫.',
    ),
  ),
);

@KitPreview(group: 'KitMoneyField', name: 'vô hiệu')
Widget kitMoneyFieldDisabled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitMoneyField(
      initialAmount: 250000,
      label: 'Số tiền cố định',
      enabled: false,
    ),
  ),
);

@KitPreview(group: 'KitMoneyField', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitMoneyFieldLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitMoneyField(
      initialAmount: 150000,
      label: 'Số tiền chuyển khoản',
      helperText: 'Kiểm tra khi phóng to chữ.',
      showClearButton: true,
      clearSemanticsLabel: 'Xoá số tiền',
    ),
  ),
);
