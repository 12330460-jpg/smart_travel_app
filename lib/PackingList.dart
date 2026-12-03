import 'package:material_ui/material_ui.dart';
import 'Trip.dart';
import 'Summary.dart';
import 'Widgets.dart';

class PackingList extends StatefulWidget {
  const PackingList({Key? key}) : super(key: key);

  @override
  State<PackingList> createState() => _PackingListState();
}

class _PackingListState extends State<PackingList> {
  @override
  Widget build(BuildContext context) {
    final trip = ModalRoute.of(context)!.settings.arguments as Trip;
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth * 0.92;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Packing List'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.white,
        child: ListView.builder(
          padding: const EdgeInsets.all(10.0),
          itemCount: trip.items.length + 2,
          itemBuilder: (context, index) {
            if (index == 0) {
              return Column(children: [
                MyCard(width: cardWidth,
                  child: Column(children: [
                    Text('Trip to ${trip.destination}', style: const TextStyle(
                        fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 6.0),
                    Text(trip.summaryLine(),
                        style: const TextStyle(fontSize: 14.0, color: Colors.lightBlue)),
                    const SizedBox(height: 10.0),
                    Text('Packed ${trip.packedCount()} of ${trip.totalCount()} items',
                        style: const TextStyle(fontSize: 16.0, color: Colors.white)),
                    const SizedBox(height: 8.0),
                    ProgressBar(width: cardWidth - 32.0, fraction: trip.fraction()),
                  ]),
                ),
                const SizedBox(height: 5.0),
              ]);
            }
            if (index == trip.items.length + 1) {
              return Column(children: [
                const SizedBox(height: 20.0),
                MyButton(label: 'View Summary', onPressed: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const Summary(),
                          settings: RouteSettings(arguments: trip)
                      )
                  );
                }),
                const SizedBox(height: 20.0),
              ]);
            }

            PackingItem item = trip.items[index - 1];
            List<Widget> parts = [];

            if (index == 1 || trip.items[index - 2].category != item.category) {
              parts.add(const SizedBox(height: 12.0));
              parts.add(Container(
                width: cardWidth,
                color: Colors.lightBlue,
                padding: const EdgeInsets.all(8.0),
                child: Text(item.category, style: const TextStyle(
                    fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.white)),
              ));
            }

            parts.add(SizedBox(width: cardWidth,
              child: Row(children: [
                Checkbox(value: item.packed, onChanged: (bool? value) {
                  setState(() {
                    item.packed = value as bool;
                  });
                }),
                Text(item.name, style: TextStyle(
                    fontSize: 17.0,
                    color: item.packed ? Colors.green : Colors.black)),
              ]),
            ));

            return Column(children: parts);
          },
        ),
      ),
    );
  }
}