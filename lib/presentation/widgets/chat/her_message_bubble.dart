import 'dart:html' as html;
import 'dart:ui_web' as ui;

import 'package:aplicacion_movil/domain/entities/message.dart';
import 'package:flutter/material.dart';

class HerMessageBubble extends StatelessWidget {

  final Message message;

  const HerMessageBubble({
    super.key,
    required this.message
  });

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Container(
          decoration: BoxDecoration(
            color: colors.secondary,
            borderRadius: BorderRadius.circular(20.0)
          ),

          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 10.0
            ),

            child: Text(
              message.text,
              style: const TextStyle(
                color: Colors.white
              ),
            ),
          ),
        ),

        const SizedBox(height: 5.0),

        if (message.imageUrl != null)
          _ImageBubble(message.imageUrl!),

        const SizedBox(height: 10.0),

      ],
    );
  }
}

class _ImageBubble extends StatelessWidget {

  final String imageUrl;

  const _ImageBubble(this.imageUrl);

  @override
  Widget build(BuildContext context) {

    final uniqueId = imageUrl;

    ui.platformViewRegistry.registerViewFactory(
      uniqueId,
      (int viewId) {

        return html.ImageElement()
          ..src = imageUrl
          ..style.width = '100%'
          ..style.height = '100%'
          ..style.objectFit = 'cover';
      },
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),

      child: SizedBox(
        width: 250,
        height: 150,

        child: HtmlElementView(
          viewType: uniqueId,
        ),
      ),
    );
  }
}