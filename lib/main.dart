
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());

}

class MyApp extends StatelessWidget{
   const MyApp({super.key});

   //This widgets is the root of your application...

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.green),
      darkTheme: ThemeData(primarySwatch: Colors.blue),
      color: Colors.green,
      debugShowCheckedModeBanner: false,
      home: const HomeActivity(),
    );
  }

}

class HomeActivity extends StatelessWidget {
  const HomeActivity({super.key});

  MySnackBar(message,context){
    return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message))
    );
  }

  @override
  Widget build(BuildContext context) {
    ButtonStyle buttonStyle=ElevatedButton.styleFrom(
      minimumSize: Size(double.infinity, 60),
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20),)
      ),
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('Practice App'),
        titleSpacing: 20,
        toolbarHeight: 50,
        toolbarOpacity: 1,
        elevation: 0,
        backgroundColor: Colors.green,

        actions: [
          IconButton(onPressed: (){MySnackBar("This is search", context);}, icon: Icon(Icons.search)),
          IconButton(onPressed: (){MySnackBar("This is comment", context);}, icon: Icon(Icons.comment)),
          IconButton(onPressed: (){MySnackBar("This is email", context);}, icon: Icon(Icons.email)),
          IconButton(onPressed: (){MySnackBar("This is settings", context);}, icon: Icon(Icons.settings)),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        elevation: 10,
        child: Icon(Icons.add),
        backgroundColor: Colors.green,
        onPressed: (){
          MySnackBar("FloatingActionButton",context);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.message),label: "Contact"),
            BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
          ],
        onTap: (int index){
            if(index==0){
              MySnackBar("floationgNavigationBar Home",context);
            }
            if(index==1){
              MySnackBar("floationgNavigationBar Contact",context);
            }
            if(index==2){
              MySnackBar("floationgNavigationBar Profile",context);
            }
        },

      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.all(0),
                child: UserAccountsDrawerHeader(
        decoration: BoxDecoration(color: Colors.black),
        accountName: Text("Firoj Ahmed"),
        accountEmail: Text("info@firoj.com"),
        currentAccountPicture: Image.network("https://dn721606.ca.archive.org/0/items/github.com-flutter-flutter_-_2022-02-08_11-18-30/cover.jpg"),
                ),
      ),
            ListTile(leading: Icon(Icons.home),  title: Text("Home"), onTap:() { MySnackBar("This is my home",context);},),
            ListTile(leading: Icon(Icons.person), title: Text("Profile"), onTap:() { MySnackBar("This is my profile",context);},),
            ListTile(leading: Icon(Icons.contact_mail), title: Text("Contact"), onTap: (){ MySnackBar("This my contact",context);},),
            ListTile(leading: Icon(Icons.phone), title: Text("Phone"), onTap:() { MySnackBar("This is my phone number",context);}),
          ],
        ),
      ), //


      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(padding: EdgeInsets.all(10), child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'First Name')),),
          Padding(padding: EdgeInsets.all(10), child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Last Name')),),
          Padding(padding: EdgeInsets.all(10), child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Email Address')),),
          Padding(padding: EdgeInsets.all(10), child: ElevatedButton(onPressed: () {}, child:Text('Submit'), style: buttonStyle,),),

        ],

      ),


    );
  }
}
