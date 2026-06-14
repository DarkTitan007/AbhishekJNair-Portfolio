import 'package:flutter/material.dart';

import '../models/experience_model.dart';
import 'glass_card.dart';

class TimelineTileWidget
    extends StatelessWidget {

  final ExperienceModel item;

  const TimelineTileWidget({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        Column(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration:
                  const BoxDecoration(
                shape: BoxShape.circle,
                color:
                    Color(0xff00E5FF),
              ),
            ),

            Container(
              width: 2,
              height: 220,
              color: Colors.white24,
            )
          ],
        ),

        const SizedBox(width: 30),

        Expanded(
          child: GlassCard(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [

                Text(
                  item.role,
                  style:
                      const TextStyle(
                    fontSize: 28,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),

                Text(
                  item.duration,
                ),

                const SizedBox(
                    height: 20),

                ...item.points.map(
                  (e) => Padding(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      vertical: 5,
                    ),
                    child:
                        Text("• $e"),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
} 