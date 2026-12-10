import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katika World',
      theme: ThemeData(
      //fontFamily: 'maa',
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 183, 58, 131)),
      ),
      home: const MyHomePage(title: 'Katika Shop'),
      debugShowCheckedModeBanner: false, //remove debug banner
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var price = TextEditingController();
  var amount = TextEditingController();
  var change = TextEditingController();
  double _total = 0;
  double _change = 0;

  @override
  Widget build(BuildContext context) {
    List mydata = ['apple', 'banana', 'papaya'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView(
        children: [
          Center(
            child: Text(
              'Katika Shop',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "maa",
                fontSize: 50,
                fontWeight: FontWeight.bold,
                backgroundColor: Color.fromARGB(255, 244, 198, 233),
                fontStyle: FontStyle.italic,
                color: Color.fromARGB(255, 193, 58, 144),
              ),
            ),
          ),
          Image.asset('assets/lisa.PNG', height: 200),
          priceTextField("price per time", price),
          SizedBox(height: 20),
          priceTextField("amount of time", amount),
          SizedBox(height: 20),
          calculateButton(),
          showTotalText(),
          priceTextField("get money", change),
          calculateChangeButton(),
          showChangeText(),

          //activity 6 List tile : sliade 3
          ListTile(
            onTap: () {},
            leading: Icon(Icons.map),
            title: Text(mydata[0]),
          ),
          Text("Hello List tile"),
          Icon(Icons.movie),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.phone),
            title: Text(mydata[1]),
          ),
          ListTile(
            onTap: () {},
            leading: FlutterLogo(),
            title: Text(mydata[2]),
            subtitle: Text("Hello AJ"),
            trailing: Icon(Icons.delete, color: Colors.red),
          ),

          // slide 9
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                leading: FlutterLogo(),
                title: Text(mydata[index]),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailsPage()));
                },
              );
            },
            itemCount: mydata.length,
          ),
        ],
      )
    );
  }

  Widget priceTextField(String text, TextEditingController control) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        style: TextStyle(fontFamily: 'maa'),
        controller: control,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'price per time',
          labelStyle: TextStyle(fontFamily: 'maa'),
        ),
      ),
    );
  }

  Widget calculateButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          if (price.text.isNotEmpty && amount.text.isNotEmpty) {
            setState(() {
              _total = double.parse(price.text) * double.parse(amount.text);
            });
          }
        }, 
        child: Text("Calculate Total")),
    );
  }

  Widget showTotalText() {
    return Text('total: $_total Baht');
  }

Widget calculateChangeButton() {
  return ElevatedButton(onPressed: () {
    if (price.text.isNotEmpty && amount.text.isNotEmpty){
      _change = double.parse(change.text) - _total;
      if(_change < 0) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Money is not enough")));
      } else {
        setState(() {
          //_change;
        });
      }
    }
  }, child: Text("Calculate Change"));
}

  Widget showChangeText() {
  return Text('change: $_change Baht');
  }

}