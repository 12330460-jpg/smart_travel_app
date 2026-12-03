import 'package:material_ui/material_ui.dart';
import 'Trip.dart';
import 'Widgets.dart';

class Summary extends StatelessWidget {
  const Summary({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final trip = ModalRoute.of(context)!.settings.arguments as Trip;
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth * 0.92;

    List<Widget> content = [
      const SizedBox(height: 10.0),
      const Icon(Icons.checklist, size: 70, color: Colors.indigo),
      Text('Trip to ${trip.destination}', style: const TextStyle(
          fontSize: 24.0, fontWeight: FontWeight.bold, color: Colors.indigo)),
      const SizedBox(height: 15.0),
      MyCard(width: cardWidth,
        child: Column(children: [
          StatRow(icon: Icons.inventory_2, label: 'Total items', value: '${trip.totalCount()}'),
          const SizedBox(height: 12.0),
          StatRow(icon: Icons.check_circle, label: 'Packed items', value: '${trip.packedCount()}'),
          const SizedBox(height: 12.0),
          StatRow(icon: Icons.pending, label: 'Remaining items', value: '${trip.remainingCount()}'),
        ]),
      ),
      const SizedBox(height: 20.0),
      Text('${trip.percentage()}%', style: const TextStyle(
          fontSize: 56.0, fontWeight: FontWeight.bold, color: Colors.indigo)),
      const Text('Packing completed', style: TextStyle(fontSize: 18.0, color: Colors.lightBlue)),
      const SizedBox(height: 10.0),
      ProgressBar(width: cardWidth, fraction: trip.fraction()),
      const SizedBox(height: 12.0),
      Text(trip.remainingCount() == 0
          ? 'Everything is packed. Have a great trip!'
          : 'Keep going, you are almost ready!',
          style: const TextStyle(fontSize: 16.0, color: Colors.indigo)),
      const SizedBox(height: 20.0),
      MyButton(label: 'Back to Packing List', onPressed: () {
        Navigator.of(context).pop();
      }),
      const SizedBox(height: 20.0),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Packing Summary'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.white,
        child: ListView.builder(
          padding: const EdgeInsets.all(10.0),
          itemCount: content.length,
          itemBuilder: (context, index) {
            return Center(child: content[index]);
          },
        ),
      ),
    );
  }
}