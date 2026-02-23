import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'package:block_provider/blocs/counter_block.dart';
import 'package:block_provider/blocs/counter_event.dart';
import 'package:block_provider/blocs/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => new _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final counterBlock = context.read<CounterBlock>();
    return new Scaffold(
      resizeToAvoidBottomInset: false,
      body: BlocBuilder<CounterBlock, CounterState>(
        builder: (context, state) {
          return SafeArea(
            child: Container(
              alignment: Alignment.center,
              child: Text(state.count.toString()),
            ),
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            onPressed: () {
              counterBlock.add(CounterIncrementPressed());
            },
            child: Icon(Icons.plus_one),
          ),
          FloatingActionButton(
            onPressed: () {
              counterBlock.add(CounterDecrementPressed());
            },
            child: Icon(Icons.exposure_minus_1),
          ),
        ],
      ),
    );
  }
}
