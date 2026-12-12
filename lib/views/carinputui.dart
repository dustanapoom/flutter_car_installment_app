import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const carNavy = Color(0xFF03192B);
const carImage = 'assets/images/car_payment.png';

class Carinputui extends StatefulWidget {
  const Carinputui({super.key});

  @override
  State<Carinputui> createState() => _CarinputuiState();
}

class _CarinputuiState extends State<Carinputui> {
  static const _terms = [24, 36, 48, 60, 72, 84];
  final _price = TextEditingController();
  final _downPayment = TextEditingController();
  final _interest = TextEditingController();
  final _resultKey = GlobalKey();
  int _months = _terms.first;
  double? _installment;

  @override
  void dispose() {
    _price.dispose();
    _downPayment.dispose();
    _interest.dispose();
    super.dispose();
  }

  double? _number(TextEditingController controller) {
    final value = controller.text.trim();
    if (!RegExp(r'^(?:[0-9]+|[0-9]{1,3}(?:,[0-9]{3})+)(?:\.[0-9]+)?$')
        .hasMatch(value)) {
      return null;
    }
    final number = double.tryParse(value.replaceAll(',', ''));
    return number != null && number.isFinite ? number : null;
  }

  void _warn(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
  }

  void _clearResult() {
    if (_installment != null) setState(() => _installment = null);
  }

  void _calculate() {
    FocusScope.of(context).unfocus();
    final price = _number(_price);
    final downPercent = _number(_downPayment);
    final annualRate = _number(_interest);

    if (price == null || price <= 0) {
      _warn('กรุณาป้อนราคารถให้ถูกต้อง');
      return;
    }
    if (downPercent == null || downPercent > 100) {
      _warn('กรุณาป้อนจำนวนเงินดาวน์ระหว่าง 0 ถึง 100');
      return;
    }
    if (annualRate == null) {
      _warn('กรุณาป้อนดอกเบี้ยให้ถูกต้อง');
      return;
    }

    final principal = price - price * (downPercent / 100);
    final interest = principal * (annualRate / 100) * (_months / 12);
    final installment = (principal + interest) / _months;
    if (!installment.isFinite) {
      _warn('กรุณาตรวจสอบราคารถและดอกเบี้ย');
      return;
    }

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() => _installment = installment);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final resultContext = _resultKey.currentContext;
      if (resultContext != null) {
        Scrollable.ensureVisible(
          resultContext,
          duration: const Duration(milliseconds: 250),
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        );
      }
    });
  }

  void _reset() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    _price.clear();
    _downPayment.clear();
    _interest.clear();
    setState(() {
      _months = _terms.first;
      _installment = null;
    });
  }

  Widget _field(
    String label,
    String hint,
    TextEditingController controller, {
    bool last = false,
    bool allowGrouping = false,
  }) {
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(5));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label(label),
        TextField(
          controller: controller,
          onChanged: (_) => _clearResult(),
          onSubmitted: last ? (_) => _calculate() : null,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: last ? TextInputAction.done : TextInputAction.next,
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              allowGrouping ? RegExp(r'[0-9.,]') : RegExp(r'[0-9.]'),
            ),
          ],
          decoration: InputDecoration(
            hintText: hint,
            border: border,
            enabledBorder: border.copyWith(
              borderSide: const BorderSide(color: Color(0xFF544E55)),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
      );

  Widget _termRow(Iterable<int> terms) => Row(
        children: [
          for (final term in terms)
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: term == terms.last ? 0 : 18),
                child: Semantics(
                  selected: _months == term,
                  child: ElevatedButton(
                    onPressed: () => setState(() {
                      _months = term;
                      _installment = null;
                    }),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          _months == term ? carNavy : const Color(0xFFEEEEEE),
                      foregroundColor: _months == term
                          ? Colors.white
                          : const Color(0xFF444444),
                      minimumSize: const Size(0, 42),
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('$term'),
                  ),
                ),
              ),
            ),
        ],
      );

  Widget _action(String label, Color color, VoidCallback onPressed) =>
      FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
        ),
        child: Text(label),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณงวดรถ'),
        centerTitle: true,
        backgroundColor: carNavy,
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(36, 34, 36, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'คำนวณงวดรถ',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 22),
                  Image.asset(carImage, height: 112),
                  const SizedBox(height: 22),
                  _field(
                    'ราคารถ (บาท)',
                    'เช่น 1,299,990.00  879,000.00',
                    _price,
                    allowGrouping: true,
                  ),
                  const SizedBox(height: 12),
                  _field('จำนวนเงินดาวน์ (%)', 'เช่น 15, 20', _downPayment),
                  const SizedBox(height: 12),
                  _label('ระยะเวลาผ่อน (เดือน)'),
                  _termRow(_terms.take(3)),
                  _termRow(_terms.skip(3)),
                  const SizedBox(height: 10),
                  _field(
                    'ดอกเบี้ย (ร้อยละต่อปี)',
                    'เช่น 1.99, 2.89',
                    _interest,
                    last: true,
                  ),
                  const SizedBox(height: 18),
                  _action('คำนวณ', carNavy, _calculate),
                  const SizedBox(height: 4),
                  _action('ยกเลิก', const Color(0xFFFF551F), _reset),
                  if (_installment case final installment?)
                    Padding(
                      key: _resultKey,
                      padding: const EdgeInsets.only(top: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'ผลการคำนวณ',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 18,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: carNavy,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DefaultTextStyle(
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(color: Colors.white),
                              textAlign: TextAlign.center,
                              child: Column(
                                children: [
                                  const Text('ค่างวดรถ'),
                                  Text(
                                    installment.toStringAsFixed(2),
                                    style: const TextStyle(
                                      fontSize: 34,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const Text('บาท/เดือน'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
