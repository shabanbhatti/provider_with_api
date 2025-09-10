import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider_with_api/models/post_api_model.dart';

class HomeDataWidget extends StatelessWidget {
  const HomeDataWidget({super.key, required this.postModel});
final PostModel postModel;
  @override
  Widget build(BuildContext context) {
    return Slidable(
                      key: ValueKey(postModel.id),
                      startActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (context) => '',
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            icon: Icons.pin,
                            label: 'pin',
                          ),
                        ],
                      ),
                      endActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (context) => '',
                            backgroundColor: Color(0xFFFE4A49),
                            foregroundColor: Colors.white,
                            icon: Icons.delete,
                            label: 'Delete',
                          ),
                          SlidableAction(
                            onPressed: (context) => '',
                            backgroundColor: Color(0xFF21B7CA),
                            foregroundColor: Colors.white,
                            icon: Icons.share,
                            label: 'Share',
                          ),
                        ],
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(postModel.id.toString()),
                        ),
                        title: Text(postModel.title ?? ''),
                        subtitle: Text(postModel.body ?? ''),
                        trailing: Text(postModel.userId.toString()),
                      ),
                    );
  }
}