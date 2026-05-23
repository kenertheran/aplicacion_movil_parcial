import 'package:aplicacion_movil/config/theme/helpers/get_yes_no_answer.dart';
import 'package:aplicacion_movil/domain/entities/message.dart';
import 'package:flutter/material.dart';


class ChatProvider extends ChangeNotifier {


  final  chatScrollController = ScrollController();
  final  getYesNoAnswer = GetYesNoAnswer();

List<Message> messagesList = [
  Message(text: 'buenas, estas vivo?', fromWho: FromWho.me),
  Message(text: 'hoy se juega?', fromWho: FromWho.me),
];


Future <void> sendMessage (String text) async{
  if (text.isEmpty) return;

  final newMessage = Message(text: text, fromWho: FromWho.me);
  messagesList.add(newMessage);

  if (text.endsWith('?')) {
    herReply();
  }

  notifyListeners();
  moveScrollToBottom();



  }

  Future <void> herReply() async {
    final herMessage = await getYesNoAnswer.getAnswer();
    messagesList.add(herMessage);
    notifyListeners();
    
    moveScrollToBottom(); 
  }

  Future <void> moveScrollToBottom() async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent, 
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut
    );
  }
  


}
