import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(scaffoldBackgroundColor: Colors.white),
      home: TournamentDetailsPage(),
    );
  }
}
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: double.infinity,
          child: CupertinoButton(
              color: Colors.black,
              onPressed: () {},
              child: Text('Учавствовать')
          ),
        ),
        CupertinoTabScaffold(
          tabBar: CupertinoTabBar(
            items: [
              BottomNavigationBarItem(
                  icon: SizedBox.shrink(),
                  label: '')
            ],
          ),
          tabBuilder: (BuildContext context, int index) {
            return CupertinoTabView(
                builder: (BuildContext context) {
                  return CupertinoPageScaffold(
                      child: Text('', style: TextStyle(color: Colors.black),)
                  );
                }
                );
            },
        ),
      ]
    );
  }
}

class TournamentDetailsPage extends StatefulWidget {
  const TournamentDetailsPage({super.key});

  @override
  State<TournamentDetailsPage> createState() => _TournamentDetailsPage();
}

class _TournamentDetailsPage extends State<TournamentDetailsPage> {
  int selectedSegment = 1;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
              child: SafeArea(
                  child: ListView(
                    children: [
                      SizedBox(height: 27),
                      Container(
                          alignment: Alignment.center,
                          child: Text(
                            'Турниры', style: TextStyle(color: Colors.black),)
                      ),
                      SizedBox(height: 20),
                      Padding(padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Image.asset(
                          'assets/1738582738 1.png', fit: BoxFit.cover,),
                      ),
                      SizedBox(height: 20),
                      Padding(padding: EdgeInsets.symmetric(horizontal: 16),
                        child: CupertinoSlidingSegmentedControl<int>(
                            groupValue: selectedSegment,
                            children: {
                              1: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text('Информа...'),
                              ),
                              2: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text('Участники'),
                              ),
                              3: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text('Расписание'),
                              ),
                              4: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text('Результат'),
                              )
                            },
                            onValueChanged: (value) {
                              if (value == null) return;
                              setState(() {
                                selectedSegment = value;
                              });
                            }
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                          child:
                          Padding(padding: EdgeInsets.symmetric(horizontal: 18,vertical: 18),
                                child: Text.rich(
                              TextSpan(
                                  children: [
                                    TextSpan(text: 'Адрес:\n\n', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 20)),
                                    TextSpan(text: 'Чеченская Республика Грозный улица А.А. Аллауддина, 5 А\n\n', style: TextStyle(color: Colors.black)),
                                    TextSpan(text: 'Дни турнира:\n\n', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 20)),
                                    TextSpan(text: '26 апреля Начало 10:00\n\n', style: TextStyle(color: Colors.black)),
                                    TextSpan(text: 'Списки:\n\n', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 20)),
                                    TextSpan(text: 'KIDS I Gi / 2020-2021\n\n', style: TextStyle(color: Colors.black)),
                                    TextSpan(text: 'Вес: ', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20)),
                                    TextSpan(text: '17 кг, 19 кг, 21 кг, 23 кг, 23+ кг,\n', style: TextStyle(color:  Colors.black)),
                                    TextSpan(text: 'Пояс: ', style: TextStyle(color:Colors.black, fontWeight: FontWeight.bold, fontSize: 20)),
                                    TextSpan(text: 'Белый, Цветной,\n\n', style: TextStyle(color: Colors.black)),
                                    TextSpan(text: 'KIDS I Gi / 2020-2021\n\n', style: TextStyle(color: Colors.black)),
                                    TextSpan(text: 'Вес: ', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20)),
                                    TextSpan(text: '17 кг, 20 кг, 23 кг, 26 кг, 29 кг, 32 кг, 35+\n', style: TextStyle(color: Colors.black)),
                                    TextSpan(text: 'Пояс: ', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20)),
                                    TextSpan(text: 'Белый, Цветной,', style: TextStyle(color: Colors.black)),
                                  ]
                          )
                              ),
                          )
                      ),
                      Container(
                          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 27),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(20))
                      ),

                      )
                    ]
                  ),
              )
          );
  }
}