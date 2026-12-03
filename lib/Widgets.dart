import 'package:material_ui/material_ui.dart';

class MyTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final bool isNumber;
  final IconData icon;

  const MyTextField({required this.hint, required this.controller,
    required this.isNumber, required this.icon, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: Colors.indigo, size: 30),
      const SizedBox(width: 10.0),
      SizedBox(width: 260.0, height: 50.0,
        child: TextField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          style: const TextStyle(fontSize: 18.0),
          decoration: InputDecoration(
              border: const OutlineInputBorder(), hintText: hint
          ),
        ),
      ),
    ]);
  }
}

class MyButton extends StatelessWidget {
  final String label;
  final Function() onPressed;

  const MyButton({required this.label, required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 280.0, height: 55.0,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(label,
            style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
class MyCard extends StatelessWidget {
  final double width;
  final Widget child;

  const MyCard({required this.width, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      color: Colors.indigo,
      padding: const EdgeInsets.all(16.0),
      child: child,
    );
  }
}
class StatRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const StatRow({required this.icon, required this.label,
    required this.value, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, color: Colors.lightBlue, size: 28),
      const SizedBox(width: 12.0),
      SizedBox(width: 150.0,
        child: Text(label, style: const TextStyle(fontSize: 18.0, color: Colors.white)),
      ),
      Text(value, style: const TextStyle(
          fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.white)),
    ]);
  }
}
class ProgressBar extends StatelessWidget {
  final double width;
  final double fraction;

  const ProgressBar({required this.width, required this.fraction, super.key});

  @override
  Widget build(BuildContext context) {
    double done = width * fraction;
    return SizedBox(width: width, height: 22.0,
      child: Row(children: [
        Container(width: done, height: 22.0, color: Colors.lightGreen),
        Container(width: width - done, height: 22.0, color: Colors.grey),
      ]),
    );
  }
}