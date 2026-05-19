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
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        title: Text("Gotta Catch E'm All"),
        leading: Icon(Icons.catching_pokemon, color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Container(
                  margin: EdgeInsets.all(20),
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Username:", style: TextStyle(color: Colors.black)),
                      SizedBox(width: 5),
                      Container(
                        padding: EdgeInsets.fromLTRB(10, 4, 10, 4),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text("Rishu Babyyyyy"),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  //* Image pulled using network calls
                  child: Stack(
                    children: [
                      Image.network(
                        "https://cdn.tatyanadeniz.com/wp-content/uploads/2020/05/kawaii-kitty-tutorial-cover-1024x1024.jpg",
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        bottom: 10,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            padding: EdgeInsets.fromLTRB(20, 3, 20, 3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.black,
                            ),
                            child: Text(
                              "Kawaiiii Cat",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  //* Image pulled using assets
                  child: Stack(
                    children: [
                      Image.asset("assets/cat.jpg", fit: BoxFit.cover),
                      Positioned(
                        bottom: 10,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            padding: EdgeInsets.fromLTRB(20, 3, 20, 3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.black,
                            ),
                            child: Text(
                              "Lazyyyy Cat",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.book, color: Colors.white),
                    tileColor: Colors.amber,
                    title: Text("Book", style: TextStyle(color: Colors.white)),
                    trailing: Icon(Icons.book_online, color: Colors.white),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: Icon(Icons.online_prediction, color: Colors.white),
                    tileColor: Colors.red,
                    title: Text(
                      "Online",
                      style: TextStyle(color: Colors.white),
                    ),
                    trailing: Icon(Icons.one_k_outlined, color: Colors.white),
                    onTap: () {},
                  ),
                ],
              ),
              SizedBox(height: 20),
              Wrap(
                children: [
                  Text("Rawrrrrrrrrr"),
                  SizedBox(width: 10),
                  Text("Grrrrrrrrrrrrr"),
                  SizedBox(width: 10),
                  Text("Meowwwwwwwwww"),
                  SizedBox(width: 10),
                  Text("Hisssssssssss"),
                  SizedBox(width: 10),
                  Text("Purrr Purr Purr"),
                  SizedBox(width: 10),
                  Text("Miauuuuuuuuuuu"),
                  SizedBox(width: 10),
                  Text("Nyaaaaaaaaaaaa"),
                  SizedBox(width: 10),
                  Text("Chomp Chomp"),
                  SizedBox(width: 10),
                  Text("Roarrrrrrrrrrr"),
                  SizedBox(width: 10),
                  Text("Bork Bork"),
                  SizedBox(width: 10),
                  Text("Awoooooooooooo"),
                  SizedBox(width: 10),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: null,
        child: Icon(Icons.add),
      ),
    );
  }
}
