import 'dart:ui';
import 'package:flutter/material.dart';
import '../services/calculator_engine.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() =>
      _CalculatorScreenState();
}

class _CalculatorScreenState
    extends State<CalculatorScreen> {
  String expression = '';
  String result = '0';

  final List<String> buttons = [
    'C',
    '⌫',
    '÷',
    '×',
    '7',
    '8',
    '9',
    '-',
    '4',
    '5',
    '6',
    '+',
    '1',
    '2',
    '3',
    '=',
    '0',
    '.',
  ];

  void press(String value) {
    setState(() {
      if (value == 'C') {
        expression = '';
        result = '0';
      } else if (value == '⌫') {
        if (expression.isNotEmpty) {
          expression =
              expression.substring(
                0,
                expression.length - 1,
              );
        }
      } else if (value == '=') {
        if (expression.isNotEmpty) {
          result =
              CalculatorEngine
                  .evaluate(
                expression,
              );
        }
      } else {
        expression += value;
      }
    });
  }

  bool isOperator(
      String value,
      ) {
    return [
      '+',
      '-',
      '×',
      '÷',
      '=',
      'C',
    ].contains(value);
  }

  Widget buildButton(
      String text,
      ) {
    return GestureDetector(
      onTap: () => press(text),

      child: Container(
        margin:
        const EdgeInsets.all(
          8,
        ),

        child: ClipRRect(
          borderRadius:
          BorderRadius.circular(
            30,
          ),

          child:
          BackdropFilter(
            filter:
            ImageFilter.blur(
              sigmaX: 16,
              sigmaY: 16,
            ),

            child:
            AnimatedContainer(
              duration:
              const Duration(
                milliseconds:
                180,
              ),

              decoration:
              BoxDecoration(
                borderRadius:
                BorderRadius.circular(
                  30,
                ),

                border:
                Border.all(
                  color:
                  Colors
                      .white10,
                ),

                gradient:
                LinearGradient(
                  begin:
                  Alignment
                      .topLeft,

                  end:
                  Alignment
                      .bottomRight,

                  colors:
                  isOperator(
                    text,
                  )
                      ? [
                    const Color(
                        0xFF3BD8FF),
                    const Color(
                        0xFF476BFF),
                  ]
                      : [
                    Colors.white
                        .withOpacity(
                        .14),
                    Colors.white
                        .withOpacity(
                        .04),
                  ],
                ),

                boxShadow: [
                  BoxShadow(
                    blurRadius:
                    30,

                    color:
                    isOperator(
                      text,
                    )
                        ? Colors
                        .cyan
                        .withOpacity(
                        .18)
                        : Colors
                        .black38,
                  )
                ],
              ),

              child: Center(
                child: Text(
                  text,

                  style:
                  const TextStyle(
                    color:
                    Colors
                        .white,

                    fontSize:
                    30,

                    fontWeight:
                    FontWeight
                        .w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      body: Container(
        decoration:
        const BoxDecoration(
          gradient:
          LinearGradient(
            begin:
            Alignment
                .topLeft,

            end:
            Alignment
                .bottomRight,

            colors: [
              Color(
                  0xFF060816),
              Color(
                  0xFF0E1830),
              Color(
                  0xFF16305C),
            ],
          ),
        ),

        child:
        SafeArea(
          child:
          Column(
            children: [

              const SizedBox(
                height:
                16,
              ),

              Container(
                height:
                240,

                margin:
                const EdgeInsets
                    .symmetric(
                  horizontal:
                  18,
                ),

                child:
                Stack(
                  children: [

                    Positioned(
                      top:
                      20,

                      left:
                      40,

                      child:
                      Container(
                        width:
                        180,

                        height:
                        180,

                        decoration:
                        BoxDecoration(
                          shape:
                          BoxShape
                              .circle,

                          color:
                          Colors
                              .cyan
                              .withOpacity(
                              .10),
                        ),
                      ),
                    ),

                    ClipRRect(
                      borderRadius:
                      BorderRadius.circular(
                        42,
                      ),

                      child:
                      BackdropFilter(
                        filter:
                        ImageFilter.blur(
                          sigmaX:
                          40,

                          sigmaY:
                          40,
                        ),

                        child:
                        Container(
                          padding:
                          const EdgeInsets
                              .all(
                            30,
                          ),

                          decoration:
                          BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(
                              42,
                            ),

                            color:
                            Colors
                                .white
                                .withOpacity(
                                .05),

                            border:
                            Border.all(
                              color:
                              Colors
                                  .white
                                  .withOpacity(
                                  .16),
                            ),

                            boxShadow: [
                              BoxShadow(
                                blurRadius:
                                70,

                                color:
                                Colors
                                    .cyan
                                    .withOpacity(
                                    .08),
                              )
                            ],
                          ),

                          child:
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .end,

                            mainAxisAlignment:
                            MainAxisAlignment
                                .end,

                            children: [

                              Text(
                                expression
                                    .isEmpty
                                    ? '0'
                                    : expression,

                                style:
                                TextStyle(
                                  color:
                                  Colors
                                      .white
                                      .withOpacity(
                                      .90),

                                  fontSize:
                                  24,
                                ),
                              ),

                              const SizedBox(
                                height:
                                10,
                                width: 1600,
                              ),

                              FittedBox(
                                fit:
                                BoxFit
                                    .scaleDown,

                                child:
                                Text(
                                  result,

                                  style:
                                  const TextStyle(
                                    color:
                                    Colors
                                        .white,

                                    fontSize:
                                    92,

                                    fontWeight:
                                    FontWeight
                                        .w400,

                                    letterSpacing:
                                    -4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child:
                GridView.builder(
                  padding:
                  const EdgeInsets
                      .all(
                    12,
                  ),

                  itemCount:
                  buttons.length,

                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount:
                    4,

                    childAspectRatio:
                    .95,
                  ),

                  itemBuilder:
                      (
                      context,
                      index,
                      ) {
                    return buildButton(
                      buttons[
                      index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}