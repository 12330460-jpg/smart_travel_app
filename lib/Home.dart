
import 'package:material_ui/material_ui.dart';
import 'TripInfo.dart';
import 'About.dart';
import 'Widgets.dart';

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth * 0.92;

    List<Widget> content = [
      Container(
        width: cardWidth,
        color: Colors.indigo,
        padding: const EdgeInsets.all(20.0),
        child: const Column(children: [
          Icon(Icons.luggage, size: 90, color: Colors.white),
          SizedBox(height: 10.0),
          Text('Smart Travel', style: TextStyle(
              fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.white)),
          Text('Packing Assistant', style: TextStyle(
              fontSize: 28.0, fontWeight: FontWeight.bold, color: Colors.lightBlue)),
        ]),
      ),
      const SizedBox(height: 20.0),
      const Text('Welcome, traveler!', style: TextStyle(
          fontSize: 26.0, fontWeight: FontWeight.bold, color: Colors.indigo)),
      const SizedBox(height: 10.0),
      MyCard(width: cardWidth,
        child: const Text(
            'Planning a trip? Tell us where you are going, how long you will stay '
                'and what the weather will be like. We will create a smart packing '
                'list for you, so you never forget the essentials.',
            style: TextStyle(fontSize: 16.0, color: Colors.white)),
      ),
      const SizedBox(height: 15.0),
      SizedBox(width: cardWidth,
        child: const Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          Column(children: [
            Icon(Icons.wb_sunny, size: 40, color: Colors.lightBlue),
            Text('Sunny', style: TextStyle(fontSize: 16.0, color: Colors.indigo)),
          ]),
          Column(children: [
            Icon(Icons.ac_unit, size: 40, color: Colors.lightBlue),
            Text('Cold', style: TextStyle(fontSize: 16.0, color: Colors.indigo)),
          ]),
          Column(children: [
            Icon(Icons.umbrella, size: 40, color: Colors.lightBlue),
            Text('Rainy', style: TextStyle(fontSize: 16.0, color: Colors.indigo)),
          ]),
        ]),
      ),
      const SizedBox(height: 20.0),
      MyButton(label: 'Start Planning a Trip', onPressed: () {
        Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const TripInfo())
        );
      }),
      const SizedBox(height: 10.0),
      MyButton(label: 'About', onPressed: () {
        Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const About())
        );
      }),
      const SizedBox(height: 20.0),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Travel Packing Assistant'),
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