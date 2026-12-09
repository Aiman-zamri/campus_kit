import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/item_model.dart';

class ItemCard extends StatelessWidget{
  final Item item;
  final VoidCallback onTap;
  const ItemCard({super.key, required this.item, required this.onTap});
  Color _getCategoryColor(String category){
    switch (category){
      case 'Gadget':
        return Colors.green;
      default:
        return Colors.orange;
    }
  }
  @override
  Widget build(BuildContext context){
    return Card(
      elevation :3,
      margin : const EdgeInsets.symmetric(horizontal : 12, vertical : 6),
      shape : RoundedRectangleBorder(borderRadius : BorderRadius.circular(12)),
      child: InkWell(
        borderRadius : BorderRadius.circular(12),
        onTap : onTap,
        child : Stack(
          children : [
            Padding(
              padding :const EdgeInsets.all(14),
              child : Row(
                children: [
                  CircleAvatar(
                    backgroundColor : _getCategoryColor(item.category).withValues(alpha : 0.15),
                    child : Icon(Icons.inventory_2, color : _getCategoryColor(item.category)),
                  ),
                  const SizedBox(width : 12),
                  Expanded(
                    child : Column(
                      crossAxisAlignment : CrossAxisAlignment.start,
                      children : [
                        Row(
                          children : [
                            Flexible(
                              child : Text(
                                item.name,
                                style : const TextStyle(fontWeight : FontWeight.bold, fontSize : 16),
                                overflow : TextOverflow.ellipsis,

                              ),
                            ),

                            if (item.isExpensive) ...[
                              const SizedBox(width: 4),
                              const Icon(Icons.star, size:16, color: Colors.amber),

                            ],
                          ],
                        ),
                        const SizedBox(height : 4),
                        Text(
                          DateFormat('dd MMM yyyy').format(item.createdAt),
                          style : TextStyle(color: Colors.grey[600], fontSize : 12),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'RM ${item.price.toStringAsFixed(2)}',
                    style : const TextStyle(fontWeight:FontWeight.bold, color: Colors.teal),
                  ),
                ],
            ),
        ),
      Positioned(
        top :6,
        right : 8,
        child : Container(
          padding: const EdgeInsets.symmetric(horizontal: 8 , vertical : 2),
          decoration : BoxDecoration(
            color: _getCategoryColor(item.category),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            item.category,
            style : const TextStyle(color : Colors.white, fontSize :10),
          ),
        ),
      ),
     ],
    ),
    ),

    );

  }
}
