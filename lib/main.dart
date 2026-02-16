import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateful Widget',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // A widget that will be started on the application startup
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // Initial counter value
  int _counter = 0;
  int _maxLimit = 100;
  int _customIncrement = 1;

  final TextEditingController _controller = TextEditingController();

  //The history list
  List<int> _history = [];

  //Increment
  void _incrementCounter(){
    if (_counter + _customIncrement <= _maxLimit){
      setState(() {
        _history.add(_counter); // Add current counter value to history before incrementing
        _counter += _customIncrement;
      });
    } else {
      _showSnackBar("Max Limit Reached!");
    }
  }

  //Decrement
  void _decrementCounter(){
      if (_counter - _customIncrement >= 0) {
        setState(() {
          _history.add(_counter); // Add current counter value to history before decrementing
          _counter -= _customIncrement;
        });
      }
  }

  //Reset 
  void _resetCounter(){
    setState(() {
      _history.add(_counter);
      _counter = 0;
    });
  }

  //Custom Increment vlaidation 
  void _updateCustomIncrement(String value) {
    int? parsedValue = int.tryParse(value);
    if (parsedValue != null && parsedValue > 0){
      _customIncrement = parsedValue;
      _showSnackBar("Increment set to $parsedValue");
    } else {
      _showSnackBar("Please enter a valid positive integer");
    }
  }

  //Color Feedback 
  Color _getCounterColor(){
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.blue;
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateful Widget'),
      ),
      body: SingleChildScrollView( // Prevent overflow
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            
            //Counter visual feedback with color changes
            Container(
              padding: const EdgeInsets.all(20),
              color: _getCounterColor(),
              child: Text(
                '$_counter', // Displays the current number
                style: const TextStyle(fontSize: 50.0, color: Colors.white),
              ),
            ),

            const SizedBox(height:20),
            
            //The slider
            Slider(
              min: 0,
              max: 100,
              value: _counter.toDouble(),
              onChanged: (double value) {
                setState(() {
                  _counter = value.toInt();
                });
              },
            ),

            const SizedBox(height: 10),

            //Custom Increment TextField 
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:20),
              child: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Custom Increment Value",
                  border: OutlineInputBorder(),
                ),
                onSubmitted: _updateCustomIncrement,
              ),
            ),

            const SizedBox(height: 15),

            //Buttons for increment, decrement and reset
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: const Text('Increment'),
                ),
                ElevatedButton(
                  onPressed: _decrementCounter,
                  child: const Text('Decrement'),
                ),
                ElevatedButton(
                  onPressed: _resetCounter,
                  child: const Text('Reset'),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Counter History Title
            const Text(
              "Counter History",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // Display history list
            SizedBox(
              height: 200, // Fixed height for scrollable history
              child: ListView.builder(
                itemCount: _history.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text("Previous value: ${_history[index]}"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


//Hints and notes
//Inside the setstate use elevated button to increment the counter instead of floating action button
//Task 2 for custom increment this is where we allow the user to enter a value to say how much 
//they want to increment and we are goign to implement a textFields widget and TextEdit controller to read the values the users enter.