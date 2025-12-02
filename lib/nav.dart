import 'package:flutter/material.dart';

class Nav extends StatelessWidget {
  const Nav({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.all(8.0),
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Colors.deepPurple),
            accountName: Text('Chittakone'),
            accountEmail: Text('chittakone@gmail.com'),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage("assets/images/chittakone.jpg"),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () {
              Navigator.pushNamed(context, '/');
            },
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text('About'),
            onTap: () {
              Navigator.pushNamed(context, '/about');
            },
          ),
          ListTile(
            leading: Icon(Icons.contact_page),
            title: Text('Contact'),
            onTap: () {
              Navigator.pushNamed(context, '/contact');
            },
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('User'),
            onTap: () {
              Navigator.pushNamed(context, '/user');
            },
          ),
          ListTile(
            leading: Icon(Icons.change_circle),
            title: Text('Change Colors'),
            onTap: () {
              Navigator.pushNamed(context, '/changecolor');
            },
          ),
          ListTile(
            leading: Icon(Icons.slideshow),
            title: Text('Image Slider'),
            onTap: () {
              Navigator.pushNamed(context, '/imageslide');
            },
          ),
          ListTile(
            leading: Icon(Icons.slideshow),
            title: Text('Restaurant'),
            onTap: () {
              Navigator.pushNamed(context, '/restaurant');
            },
          ),
          ListTile(
            leading: Icon(Icons.add),
            title: Text('Add Screen'),
            onTap: () {
              Navigator.pushNamed(context, '/addScreen');
            },
          ),
        ],
      ),
    );
  }
}
