import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:text/page2.dart';

import 'bloc/home_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state is HomeNavToAnotherPage) {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) =>const Page2()));
        }
      },
      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is! HomeActionState,
      builder: (context, state) {
        return MaterialApp(
          home: Scaffold(
            backgroundColor: Colors.black,
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                    child: ElevatedButton(
                        onPressed: () {
                          context.read<HomeBloc>().add(HomeNavigateButtonClickedEvent());


                        }, child:const Text("GO TO TUTANJIKO PAGE")))
              ],
            ),
          ),
        );
      },
    );
  }
}
