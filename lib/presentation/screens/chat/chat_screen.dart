import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';



class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _Appbar(),
      
      body: _ChatView(),
    );
  }
}

class _Appbar extends StatelessWidget implements PreferredSizeWidget {
 
  @override
  Widget build(BuildContext context) {


    return AppBar(
      leading: Padding(
        padding: const EdgeInsets.all(5.0),
        child: CircleAvatar(
          backgroundImage: NetworkImage(
            'https://media.vogue.mx/photos/5cfe891727998c247198c76d/master/pass/GettyImages-1153799667.jpg',
          ),
        ),
      ),
      title: Text('Mi amor'),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _ChatView extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {

    
  final chatProvider = context.watch<ChatProvider>();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            SizedBox (height: 30,),
            Expanded(
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length ,
                itemBuilder: (context, index) {
                final message = chatProvider.messageList[index];

                return (message.fromWho ==  FromWho.hers) ? HerMessageBubble(message:message) : MyMessageBubble(message: message);
                              
                // return MyMessageBubble();
                 
              },)),
        
            SizedBox(height: 10,),
            // Caja de texto de mensajes
            MessageFieldBox( 
              onValue: chatProvider.sendMessage,
            )

          ]
        ),
      ),
    );
  }
}