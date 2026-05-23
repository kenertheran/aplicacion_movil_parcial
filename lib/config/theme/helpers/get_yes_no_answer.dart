import 'dart:math';

import 'package:dio/dio.dart';
import 'package:aplicacion_movil/domain/entities/message.dart';

class GetYesNoAnswer {

  final Dio _dio = Dio();

  final String apiKey = 'J4pEJEDctklunB1cVtMcjPz2hIzmIuCu';

  Future<Message> getAnswer() async {

    final random = Random();

    final isYes = random.nextBool();

    final answer = isYes ? 'Sí' : 'No';

    final searchTerm = isYes ? 'yes meme' : 'no meme';

    final response = await _dio.get(
      'https://api.giphy.com/v1/gifs/random',

      queryParameters: {
        'api_key': apiKey,
        'tag': searchTerm,
        'rating': 'g',
      },
    );

    final gifUrl =
        response.data['data']['images']['original']['url'];

    return Message(
      text: answer,
      imageUrl: gifUrl,
      fromWho: FromWho.hers,
    );
  }
}