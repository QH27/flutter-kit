import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import 'kit_quantity_stepper.dart';

@KitPreview(group: 'KitQuantityStepper', name: 'mặc định')
Widget kitQuantityStepperDefault() => KitQuantityStepper(
  value: 3,
  onChanged: (_) {},
  decrementSemanticsLabel: 'Giảm số lượng',
  incrementSemanticsLabel: 'Tăng số lượng',
);

@KitPreview(group: 'KitQuantityStepper', name: 'ở mức tối thiểu')
Widget kitQuantityStepperAtMin() => KitQuantityStepper(
  value: 0,
  min: 0,
  max: 10,
  onChanged: (_) {},
  decrementSemanticsLabel: 'Giảm số lượng',
  incrementSemanticsLabel: 'Tăng số lượng',
);

@KitPreview(group: 'KitQuantityStepper', name: 'ở mức tối đa')
Widget kitQuantityStepperAtMax() => KitQuantityStepper(
  value: 10,
  min: 0,
  max: 10,
  onChanged: (_) {},
  decrementSemanticsLabel: 'Giảm số lượng',
  incrementSemanticsLabel: 'Tăng số lượng',
);

@KitPreview(group: 'KitQuantityStepper', name: 'vô hiệu')
Widget kitQuantityStepperDisabled() => KitQuantityStepper(
  value: 3,
  enabled: false,
  onChanged: (_) {},
  decrementSemanticsLabel: 'Giảm số lượng',
  incrementSemanticsLabel: 'Tăng số lượng',
);

@KitPreview(group: 'KitQuantityStepper', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitQuantityStepperLargeText() => KitQuantityStepper(
  value: 12,
  onChanged: (_) {},
  decrementSemanticsLabel: 'Giảm số lượng',
  incrementSemanticsLabel: 'Tăng số lượng',
);
