import 'package:aplicacion_movil/domain/entities/message.dart';
import 'package:aplicacion_movil/presentation/providers/chat_provider.dart';
import 'package:aplicacion_movil/presentation/widgets/chat/her_message_bubble.dart';
import 'package:aplicacion_movil/presentation/widgets/chat/my_message_bubble.dart';
import 'package:aplicacion_movil/presentation/widgets/shared/message_field_box.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://static.wikia.nocookie.net/memes-pedia/images/7/73/Trollface.png/revision/latest?cb=20160129185618&path-prefix=es'),
          ),
        ),
        title: const Text('Memes Random'),
        centerTitle: false,
      ),

      body: _ChatView(),


    );
  }
}

class _ChatView extends StatelessWidget {
  
  

  @override
  Widget build(BuildContext context) {

    final chatProvider = context.watch<ChatProvider>();


    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller:chatProvider.chatScrollController,

              itemCount: chatProvider.messagesList.length,
              itemBuilder:(context, index) {
                final message = chatProvider.messagesList[index];
                
                return (message.fromWho == FromWho.hers)
                ? HerMessageBubble(message: message)
                : MyMessageBubble(message: message);

              })),
          
        
        
        /// caja de texto
          MessageFieldBox(
            //onValue: (value)=> chatProvider.sendMessage(value),
            onValue: chatProvider.sendMessage,
          ),
        
          ],
        ),
      ),
    );
  }
}