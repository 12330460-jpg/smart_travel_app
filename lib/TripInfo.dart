import 'package:material_ui/material_ui.dart';
import 'Trip.dart';
import 'PackingList.dart';
import 'Widgets.dart';

class TripInfo extends StatefulWidget {
  const TripInfo({Key? key}) : super(key: key);

  @override
  State<TripInfo> createState() => _TripInfoState();
}

class _TripInfoState extends State<TripInfo> {
  final TextEditingController _controllerDestination = TextEditingController();
  final TextEditingController _controllerDays = TextEditingController();
  final TextEditingController _controllerTravelers = TextEditingController();
  String _weather = 'Sunny';
  String _type = 'Vacation';
  String _message = '';
  List<String> types = ['Vacation', 'Business', 'Adventure'];

  @override
  void dispose() {
    _controllerDestination.dispose();
    _controllerDays.dispose();
    _controllerTravelers.dispose();
    super.dispose();
  }

  void updateWeather(String weather) {
    setState(() {
      _weather = weather;
    });
  }

  void openPackingList() {
    try {
      int days = int.parse(_controllerDays.text);
      int travelers = int.parse(_controllerTravelers.text);
      Trip trip = Trip(_controllerDestination.text.trim(), days, _weather, _type, travelers);
      setState(() {
        _message = '';
      });
      Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const PackingList(),
              settings: RouteSettings(arguments: trip)
          )
      );
    }
    catch (e) {
      print(e);
      setState(() {
        _message = 'Please fill all fields with valid values';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth * 0.92;

    List<Widget> content = [
      Container(
        width: cardWidth,
        color: Colors.indigo,
        padding: const EdgeInsets.all(16.0),
        child: const Column(children: [
          Icon(Icons.flight_takeoff, size: 50, color: Colors.white),
          SizedBox(height: 5.0),
          Text('Tell us about your trip', style: TextStyle(
              fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.white)),
        ]),
      ),
      const SizedBox(height: 20.0),
      MyTextField(hint: 'Destination', controller: _controllerDestination,
          isNumber: false, icon: Icons.place),
      const SizedBox(height: 12.0),
      MyTextField(hint: 'Number of days', controller: _controllerDays,
          isNumber: true, icon: Icons.calendar_today),
      const SizedBox(height: 12.0),
      MyTextField(hint: 'Number of travelers', controller: _controllerTravelers,
          isNumber: true, icon: Icons.people),
      const SizedBox(height: 20.0),
      const Text('Weather', style: TextStyle(
          fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.indigo)),
      SizedBox(width: 300.0,
        child: Row(children: [
          const Icon(Icons.wb_sunny, color: Colors.lightBlue),
          Radio(value: 'Sunny', groupValue: _weather,
              onChanged: (val) { updateWeather(val as String); }),
          const Text('Sunny', style: TextStyle(fontSize: 18.0)),
        ]),
      ),
      SizedBox(width: 300.0,
        child: Row(children: [
          const Icon(Icons.ac_unit, color: Colors.lightBlue),
          Radio(value: 'Cold', groupValue: _weather,
              onChanged: (val) { updateWeather(val as String); }),
          const Text('Cold', style: TextStyle(fontSize: 18.0)),
        ]),
      ),
      SizedBox(width: 300.0,
        child: Row(children: [
          const Icon(Icons.umbrella, color: Colors.lightBlue),
          Radio(value: 'Rainy', groupValue: _weather,
              onChanged: (val) { updateWeather(val as String); }),
          const Text('Rainy', style: TextStyle(fontSize: 18.0)),
        ]),
      ),
      const SizedBox(height: 15.0),
      const Text('Trip Type', style: TextStyle(
          fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.indigo)),
      const SizedBox(height: 8.0),
      DropdownMenu(
          width: 300.0,
          initialSelection: types[0],
          onSelected: (value) {
            setState(() {
              _type = value as String;
            });
          },
          dropdownMenuEntries: types.map<DropdownMenuEntry<String>>((String t) {
            return DropdownMenuEntry(value: t, label: t);
          }).toList()),
      const SizedBox(height: 15.0),
      Text(_message, style: const TextStyle(fontSize: 16.0, color: Colors.red)),
      const SizedBox(height: 10.0),
      MyButton(label: 'Generate Packing List', onPressed: openPackingList),
      const SizedBox(height: 20.0),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Information'),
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