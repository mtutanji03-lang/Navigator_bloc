import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:text/bloc/home_bloc.dart';
import 'package:text/home.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is !HomeActionState,
      listener: (context, state) {
        if(state is HomeNavToAnotherPage){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>const Home()));
        }
      },

      builder: (context, state) {
        return Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.red,
          child: Column(
            children: [
              ElevatedButton(onPressed: () {
                context.read<HomeBloc>().add(HomeNavigateButtonClickedEvent());
              }, child:const Text("GO TO HOME PAGE"))
            ],
          ),
        );
      },
    );
  }
}
