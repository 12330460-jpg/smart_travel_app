
import 'package:material_ui/material_ui.dart';
import 'Widgets.dart';

class About extends StatelessWidget {
  const About({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth * 0.92;

    List<Widget> content = [
      const SizedBox(height: 10.0),
      const Icon(Icons.luggage, size: 80, color: Colors.indigo),
      const Text('Smart Travel', style: TextStyle(
          fontSize: 28.0, fontWeight: FontWeight.bold, color: Colors.indigo)),
      const Text('Packing Assistant', style: TextStyle(
          fontSize: 24.0, fontWeight: FontWeight.bold, color: Colors.lightBlue)),
      const SizedBox(height: 20.0),
      MyCard(width: cardWidth,
        child: const Column(children: [
          Text('Description', style: TextStyle(
              fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.lightBlue)),
          SizedBox(height: 8.0),
          Text('Smart Travel Packing Assistant is a mobile application that creates '
              'a packing list for your trip. The list changes according to the '
              'weather, the type of the trip and the number of days and travelers.',
              style: TextStyle(fontSize: 16.0, color: Colors.white)),
        ]),
      ),
      const SizedBox(height: 15.0),
      MyCard(width: cardWidth,
        child: const Column(children: [
          Text('Main Purpose', style: TextStyle(
              fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.lightBlue)),
          SizedBox(height: 8.0),
          Text('The main purpose of the application is to help travelers prepare '
              'for their trips, organize their belongings and avoid forgetting '
              'important items.',
              style: TextStyle(fontSize: 16.0, color: Colors.white)),
        ]),
      ),
      const SizedBox(height: 15.0),
      MyCard(width: cardWidth,
        child: const Column(children: [
          Text('Features', style: TextStyle(
              fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.lightBlue)),
          SizedBox(height: 8.0),
          Text('- Smart packing list by category\n'
              '- Suggestions for sunny, cold and rainy weather\n'
              '- Different items for vacation, business and adventure\n'
              '- Check items as packed\n'
              '- Packing summary with progress',
              style: TextStyle(fontSize: 16.0, color: Colors.white)),
        ]),
      ),
      const SizedBox(height: 20.0),
      MyButton(label: 'Back', onPressed: () {
        Navigator.of(context).pop();
      }),
      const SizedBox(height: 20.0),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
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