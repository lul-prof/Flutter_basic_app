import 'package:flutter/material.dart';
import 'package:flutter_basic_app/data/notifiers.dart';
import 'package:flutter_basic_app/views/pages/register_page.dart';

class SettinsPage extends StatefulWidget {
  const SettinsPage({super.key,
  required this.title});

  final String title;

  @override
  State<SettinsPage> createState() => _SettinsPageState();
}

class _SettinsPageState extends State<SettinsPage> {
  //variables
  bool? isChecked = false;
  bool isSwitched=false;
  double sliderVal=0.0;
  String ? menuItem='it2';
  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        //To disable the automatic back button created by flutter.
        automaticallyImplyLeading: false,
      ),
      
      body: ValueListenableBuilder(
        valueListenable: isDarkNotifier,
        builder: (context, isDark, child) {
          //!To allow page to be scrollable vertically
          return SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //TextField
                    Container(
                      width: 400.0,
                      child: TextField(
                        controller: controller,
                        onChanged: (value) {
                          setState(() {});
                        },
                        decoration: InputDecoration(border: OutlineInputBorder()),
                      ),
                    ),
            
                    //!To get text inside the input field
                    Text(
                      controller.text,
                      style: TextStyle(color: isDark ? Colors.white : Colors.black),
                    ),
            
                    //Checkbox
                    /*
                    Checkbox(
                      value: isChecked, 
                      onChanged: (bool ? value){
                        setState(() {
                          isChecked=value;
                        });
                  
                      },),
                      */
            
                    //Check box with title>>>ListTile
                    SizedBox(height: 10.0),
                    Container(
                      width: 400.0,
                      child: CheckboxListTile(
                        title: Text("Click Me"),
                        tristate: true,
                        value: isChecked,
                        onChanged: (bool? value) {
                          //alert
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Checkbox!'),
                              duration: Duration(seconds: 3),
                              backgroundColor: Colors.blue,
                              behavior: SnackBarBehavior.floating,
                              action: SnackBarAction(
                                label: "Close",
            
                                onPressed: () {
                                  // Handle action
                                },
                              ),
                            ),
                          );
                          setState(() {
                            isChecked = value;
                          });
                        },
                      ),
            
                    ),
            
                    //SwitchTile
                    Container(
                      width: 400.0,
                      child: SwitchListTile.adaptive(
                        title: Text("Turn On"),
                        value: isSwitched, 
                        onChanged: (bool value){
                          setState(() {
                            isSwitched=value;
                          });
                        }
                        ),
                    ),
            
                    //Slider
                    Container(
                      width: 400.0,
                      child: Slider.adaptive(
                        max: 10.0,
                        value:sliderVal, 
                        onChanged: (double value){
                          setState(() {
                            sliderVal=value;
                          });
                        }
                        ),
                    ),
                    //Elevated btn
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      
                        
                      ),
                      onPressed: (){
                        Navigator.push(
                          context, MaterialPageRoute(
                            builder: (context) {
                              return RegisterPage();
                            },),);
                        showDialog(
                          context: context, 
                          builder: (context) {
                          return AlertDialog.adaptive(
                            content: Text(
                              'Elevated Button clicked',
                              textAlign: TextAlign.center,
                              ),
                            title: Text(
                              "You clicked me",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                              fontSize: 22.0,
                              color: Colors.red,
                            ),),
                            actions: [
                              FilledButton(
                                style: FilledButton.styleFrom(
                                  
                                ),
                                onPressed: (){
                                  Navigator.pop(context);
                              }, 
                              child: Icon(Icons.close_sharp),
                              ),
                            ],
                          );
                        },);
                      }, 
                      child: Text("Click Me"),
                      ),
      
                      //DropDown
                      SizedBox(
                        height: 10.0,
                      ),
                      DropdownButton(
                        padding: EdgeInsets.all(20.0),
                        menuWidth: 400.0,
                        value: menuItem,
                        items: [
                          DropdownMenuItem(
                          
                            value: "it1",
                            child: Text("Item 1"),
                            ),
                            DropdownMenuItem(
                            value: "it2",
                            child: Text("Item 2"),
                            ),
                            DropdownMenuItem(
                            value: "it3",
                            child: Text("Item 3"),
                            ),
                            ], 
                        onChanged: (String? value){
                          setState(() {
                            menuItem=value;
                          });
                          //logic here
                        },
                        ),

                        Divider(
                          color: Colors.blue,
                          thickness: 3.0,
                          radius: BorderRadius.circular(10.0),

                        ),

                       Container(
                        width: 400.0,
                        child: 
                        InkWell(
                          splashColor: Colors.greenAccent,
                          borderRadius: BorderRadius.circular(50.0),
                    
                          onTap: () {
                            
                          },
                          child: Image.asset(
                            'assets/images/chat.png',
                            fit: BoxFit.cover,
                            ),
                        ),
                       ), 
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  //? to properly clean up the TextEditingController when the widget is removed from the tree
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
