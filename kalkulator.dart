import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ================= PALET WARNA FULL BIRU LANGIT SOFT =================
const Color skyBg = Color(0xFFEBF5FF);        // Latar utama biru langit sangat lembut
const Color skyCard = Color(0xFFF7FBFF);      // Latar kartu & tombol angka
const Color skySoft = Color(0xFFD4E9FF);      // Biru langit soft (tombol AC, hapus, %, 0, .)
const Color skyMedium = Color(0xFF8CC4FF);    // Biru langit cerah (tombol operator ÷ × − +)
const Color skyAccent = Color(0xFF4A9DEC);    // Biru langit tegas (tombol = dan hasil)
const Color skyDarkText = Color(0xFF1E3A5F);  // Biru navy tua (teks utama agar jelas dibaca)
const Color skyMutedText = Color(0xFF6B8BAE); // Biru keabuan lembut (label & ekspresi selesai)

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MY CALCULATOR',
      theme: ThemeData(
        scaffoldBackgroundColor: skyBg,
        fontFamily: 'sans-serif',
        useMaterial3: true,
      ),
      home: const IdentitasPage(),
    );
  }
}

// ================= HALAMAN IDENTITAS =================

class IdentitasPage extends StatelessWidget {
  const IdentitasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [skyMedium, skyAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.calculate_rounded,
                  size: 45,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'MY CALCULATOR',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: skyDarkText,
                  letterSpacing: 1.2,
                ),
              ),
              const Text(
                'Simple, Smart & Elegant',
                style: TextStyle(
                  fontSize: 15,
                  color: skyMutedText,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 45),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: skyCard,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: skySoft, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: skyAccent.withOpacity(0.10),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IdentityItem(
                      icon: Icons.person_outline,
                      label: 'Nama',
                      value: 'Suci Deswita Maharani',
                    ),
                    IdentityItem(
                      icon: Icons.badge_outlined,
                      label: 'NIM',
                      value: 'D0426303',
                      isLast: true,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: skyAccent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CalculatorPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'MULAI KALKULATOR  →',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class IdentityItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isLast;

  const IdentityItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: skySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: skyAccent, size: 22),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: skyMutedText, fontSize: 12),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: skyDarkText,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= HALAMAN KALKULATOR =================

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String expression = '';
  String result = '';
  bool finished = false;

  static const ops = ['+', '−', '×', '÷'];

  bool isOp(String s) => ops.contains(s);

  String fmt(double v) {
    if (v % 1 == 0) return v.toInt().toString();
    String s = v.toStringAsFixed(8);
    s = s.replaceAll(RegExp(r'0+$'), '');
    return s.replaceAll(RegExp(r'\.$'), '');
  }

  double? evaluate(String exp) {
    if (exp.isEmpty) return null;

    final nums = <double>[];
    final opList = <String>[];
    String buf = '';

    for (int i = 0; i < exp.length; i++) {
      final c = exp[i];
      if (isOp(c)) {
        if (buf.isEmpty && c == '−' && (i == 0)) {
          buf = '-';
          continue;
        }
        final n = double.tryParse(buf);
        if (n == null) return null;
        nums.add(n);
        opList.add(c);
        buf = '';
      } else {
        buf += c;
      }
    }
    final last = double.tryParse(buf);
    if (last == null) return null;
    nums.add(last);

    final n2 = <double>[nums[0]];
    final o2 = <String>[];
    for (int i = 0; i < opList.length; i++) {
      final op = opList[i];
      final next = nums[i + 1];
      if (op == '×') {
        n2[n2.length - 1] = n2.last * next;
      } else if (op == '÷') {
        if (next == 0) return null;
        n2[n2.length - 1] = n2.last / next;
      } else {
        o2.add(op);
        n2.add(next);
      }
    }

    double total = n2[0];
    for (int i = 0; i < o2.length; i++) {
      total = o2[i] == '+' ? total + n2[i + 1] : total - n2[i + 1];
    }
    return total;
  }

  void updatePreview() {
    final hasOp = expression.split('').any(isOp);
    if (!hasOp) {
      result = '';
      return;
    }
    final v = evaluate(expression);
    result = v == null ? '' : fmt(v);
  }

  String lastNumber() {
    int i = expression.length;
    while (i > 0 && !isOp(expression[i - 1])) {
      i--;
    }
    return expression.substring(i);
  }

  void inputNumber(String n) {
    setState(() {
      if (finished) {
        expression = '';
        result = '';
        finished = false;
      }
      if (lastNumber() == '0') {
        expression = expression.substring(0, expression.length - 1) + n;
      } else {
        expression += n;
      }
      updatePreview();
    });
  }

  void inputOperator(String op) {
    setState(() {
      if (finished) {
        if (result.isEmpty || result == 'Error') return;
        expression = result;
        finished = false;
      }
      if (expression.isEmpty) {
        if (op == '−') expression = '−';
        return;
      }
      final lastChar = expression[expression.length - 1];
      if (isOp(lastChar)) {
        if (expression.length == 1) return;
        expression = expression.substring(0, expression.length - 1) + op;
      } else {
        expression += op;
      }
      result = '';
    });
  }

  void decimal() {
    setState(() {
      if (finished) {
        expression = '';
        result = '';
        finished = false;
      }
      final ln = lastNumber();
      if (ln.contains('.')) return;
      expression += ln.isEmpty ? '0.' : '.';
    });
  }

  void percentage() {
    setState(() {
      if (finished) {
        finished = false;
      }
      final ln = lastNumber();
      final v = double.tryParse(ln);
      if (v == null) return;
      expression =
          expression.substring(0, expression.length - ln.length) + fmt(v / 100);
      updatePreview();
    });
  }

  void delete() {
    setState(() {
      if (finished) {
        clearAll();
        return;
      }
      if (expression.isNotEmpty) {
        expression = expression.substring(0, expression.length - 1);
      }
      updatePreview();
    });
  }

  void clearAll() {
    expression = '';
    result = '';
    finished = false;
  }

  void clear() {
    setState(clearAll);
  }

  void calculate() {
    if (expression.isEmpty) return;
    setState(() {
      final v = evaluate(expression);
      result = v == null ? 'Error' : fmt(v);
      finished = true;
    });
  }

  // Widget tombol yang mengisi ruang baris & kolom secara simetris tanpa terpotong
  Widget calcButton({
    String? text,
    IconData? icon,
    Color color = skyCard,
    Color textColor = skyDarkText,
    int flex = 1,
    VoidCallback? onTap,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: SizedBox.expand(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: textColor,
              elevation: 0,
              padding: EdgeInsets.zero, // Menghilangkan padding bawaan agar teks seperti "AC" tidak terpotong
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
                side: BorderSide(
                  color: skySoft.withOpacity(0.8),
                  width: 1,
                ),
              ),
            ),
            onPressed: onTap,
            child: icon != null
                ? Icon(icon, size: 24, color: textColor)
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      text ?? '',
                      maxLines: 1,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shownExpression = expression.isEmpty ? '0' : expression;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: skyBg,
        foregroundColor: skyDarkText,
        elevation: 0,
        title: const Text(
          'MY CALCULATOR',
          style: TextStyle(
            color: skyDarkText,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            children: [
              // ===== LAYAR KALKULATOR =====
              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: skyCard,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: skySoft, width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: skyAccent.withOpacity(0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  alignment: Alignment.bottomRight,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          shownExpression,
                          style: TextStyle(
                            fontSize: finished ? 26 : 50,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1.2,
                            color: finished ? skyMutedText : skyDarkText,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          result.isEmpty
                              ? ''
                              : (finished ? result : '= $result'),
                          style: TextStyle(
                            fontSize: finished ? 56 : 28,
                            fontWeight: finished
                                ? FontWeight.w600
                                : FontWeight.w400,
                            letterSpacing: 1,
                            color: finished
                                ? (result == 'Error'
                                    ? const Color(0xFFE05263)
                                    : skyAccent)
                                : skyMutedText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ===== TOMBOL KALKULATOR (GRID RAPI 5 BARIS) =====
              Expanded(
                flex: 5,
                child: Column(
                  children: [
                    // Baris 1: AC, Hapus, %, ÷
                    Expanded(
                      child: Row(
                        children: [
                          calcButton(
                            text: 'AC',
                            color: skySoft,
                            textColor: skyAccent,
                            onTap: clear,
                          ),
                          calcButton(
                            icon: Icons.backspace_outlined,
                            color: skySoft,
                            textColor: skyAccent,
                            onTap: delete,
                          ),
                          calcButton(
                            text: '%',
                            color: skySoft,
                            textColor: skyAccent,
                            onTap: percentage,
                          ),
                          calcButton(
                            text: '÷',
                            color: skyMedium,
                            textColor: Colors.white,
                            onTap: () => inputOperator('÷'),
                          ),
                        ],
                      ),
                    ),
                    // Baris 2: 7, 8, 9, ×
                    Expanded(
                      child: Row(
                        children: [
                          calcButton(text: '7', onTap: () => inputNumber('7')),
                          calcButton(text: '8', onTap: () => inputNumber('8')),
                          calcButton(text: '9', onTap: () => inputNumber('9')),
                          calcButton(
                            text: '×',
                            color: skyMedium,
                            textColor: Colors.white,
                            onTap: () => inputOperator('×'),
                          ),
                        ],
                      ),
                    ),
                    // Baris 3: 4, 5, 6, −
                    Expanded(
                      child: Row(
                        children: [
                          calcButton(text: '4', onTap: () => inputNumber('4')),
                          calcButton(text: '5', onTap: () => inputNumber('5')),
                          calcButton(text: '6', onTap: () => inputNumber('6')),
                          calcButton(
                            text: '−',
                            color: skyMedium,
                            textColor: Colors.white,
                            onTap: () => inputOperator('−'),
                          ),
                        ],
                      ),
                    ),
                    // Baris 4: 1, 2, 3, +
                    Expanded(
                      child: Row(
                        children: [
                          calcButton(text: '1', onTap: () => inputNumber('1')),
                          calcButton(text: '2', onTap: () => inputNumber('2')),
                          calcButton(text: '3', onTap: () => inputNumber('3')),
                          calcButton(
                            text: '+',
                            color: skyMedium,
                            textColor: Colors.white,
                            onTap: () => inputOperator('+'),
                          ),
                        ],
                      ),
                    ),
                    // Baris 5: 0, ., =
                    Expanded(
                      child: Row(
                        children: [
                          calcButton(
                            text: '0',
                            flex: 2,
                            color: skyCard,
                            onTap: () => inputNumber('0'),
                          ),
                          calcButton(
                            text: '.',
                            color: skyCard,
                            onTap: decimal,
                          ),
                          calcButton(
                            text: '=',
                            color: skyAccent,
                            textColor: Colors.white,
                            onTap: calculate,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}