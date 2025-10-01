import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'BMI APP'),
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
  var weightcontroller = TextEditingController();
  var feetcontroller = TextEditingController();
  var inchcontroller = TextEditingController();
  var result = "";
  BoxDecoration bgColor = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Colors.indigo,
        Colors.blue,
        Colors.green,
        Colors.yellow,
        Colors.orange,
        Colors.red,
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
       title: Text(widget.title),
      ),
      body:Container(
        decoration:bgColor,

        child: Center(
          child: Container(
            width: 300,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('BMI Calculator',style:TextStyle(fontSize: 25,color:Colors.purple,)),
                TextField(
                  controller: weightcontroller,
                  decoration: InputDecoration(
                    label: Text('Enter your Weight in KGs.'),
                    prefixIcon: Icon(Icons.line_weight ),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(
                  height: 20,
                ),
                TextField(
                  controller: feetcontroller,
                  decoration: InputDecoration(
                    label: Text('Enter your height(in feets)'),
                    prefixIcon: Icon(Icons.height),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(
                  height: 20,
                ),
                TextField(
                  controller: inchcontroller,
                  decoration: InputDecoration(
                    label: Text('Enter you height(in inches)'),
                    prefixIcon: Icon(Icons.height),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(onPressed: (){
                  var wt = weightcontroller.text.toString();
                  var ft = feetcontroller.text.toString();
                  var inch = inchcontroller.text.toString();
                  if(wt!=""&& ft!="" && inch!=""){
                    // bmi calculation.
                    var iwt = int.parse(wt);
                    var ift = int.parse(ft);
                    var iinch = double.parse(inch);
                    var tinch = ift * 12 + iinch;
                    var tcm = tinch*2.54;
                    var tm = tcm/100;
                    var bmi = iwt/(tm*tm);
                    var msg = "";
                    if(bmi>25){
                      msg = "You're overweight!!!";
                      bgColor=BoxDecoration(color: Colors.orange.shade200);
                    }
                    else if(bmi<18){
                      msg = "You're underweight!!!";
                      bgColor=BoxDecoration(color: Colors.red.shade800);
                    }
                    else{
                      msg = "You're Healthy!";
                      bgColor=BoxDecoration(color: Colors.green.shade300);
                    }
                    setState(() {
                      result = "${msg} \n Your BMI is: ${bmi.toStringAsFixed(2)}";
                    });
                  }
                  else{
                    result = "Please fill all the required blanks.";
                  }
                }, child: Text('CALCULATE')),
                Text(result,style: TextStyle(fontSize: 25),),
              ],

            ),
          ),
        ),
      )
    );
  }
}
