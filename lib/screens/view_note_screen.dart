import 'package:flutter/material.dart';
import 'package:note_app/model/note_model.dart';
import 'package:note_app/screens/add_edit_screen.dart';
import 'package:note_app/services/database_helper.dart';


class ViewNoteScreen extends StatelessWidget {
  final Note note;
  
  ViewNoteScreen({super.key, required this.note});


  final DatabaseHelper  _databaseHelper = DatabaseHelper();

  String _formatDateTime(String dateTime) {
    final DateTime dt = DateTime.parse(dateTime);
    final now = DateTime.now();

    if (dt.year == now.year && dt.month == now.month && dt.day == now.day) {
      return 'Today, ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } else {
      return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}, '
          '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(int.tryParse(note.color)?? 0xFF50C878),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading :IconButton(onPressed: ()=> Navigator.pop(context), icon : Icon(Icons.arrow_back,
        color:Colors.white,
        )),
        actions:[
            IconButton(onPressed: ()async{
              await Navigator.push(context, 
              MaterialPageRoute(
                builder: (context)=>AddEditNoteScreen(
                  note: note,
                  ),
                  ));
             
            },
             icon: Icon(
              Icons.edit,
              color:Colors.white,
              ),
              ),

            SizedBox(width : 8),

              IconButton(onPressed: ()=> _showDeleteDialog(context),
            
             icon: Icon(
              Icons.delete,
              color:Colors.white,
              ),
              ),
        ],
        
        
      ),

      body:SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24, 16, 24, 24),
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title,
                    style:TextStyle(
                    fontSize: 28,
                    fontWeight : FontWeight.bold,
                    color: Colors.white,
                    
                  ),
                  ),

                  SizedBox(height: 12),

                 Row(
                  children: [
                  Icon(Icons.access_time,
                  size : 16,
                  color : Colors.white,
                  
                  ),
                  SizedBox(width: 8),
                  Text(_formatDateTime(note.dateTime),
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  ),
                 ],
                 
                 ),

              ],)
              ),

          

              Expanded(child: Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(24, 32, 24, 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft : Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),

                child: SingleChildScrollView(
                  physics:BouncingScrollPhysics(),
                  child:Text(
                      note.content,
                      style: TextStyle(
                        fontSize: 16,
                        color : Colors.black.withOpacity(0.8),
                        height: 1.6,
                        letterSpacing: 0.2,

                      ),
                    ),
                  ),

                ),

              ),
          ],
              ),

              ),
             

        
        
        );
      
    
  }

  Future<void> _showDeleteDialog(BuildContext context) async{
    final confirm = await showDialog (context: context,
      builder : (context) => AlertDialog(
        shape : RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title : Text (
          'Supprimer une note', 
        style:TextStyle(
          fontWeight: FontWeight.bold,
        ),
        ),
        content : Text ("Êtes- vous sure de vouloir supprimer cette note ?",
        style:TextStyle(
          color:Colors.black54,
          fontSize: 16
        ),),

          actions:[
          TextButton(
            onPressed: ()=> Navigator.pop(context,false), 
          
          child: Text("Annuler",
          style:TextStyle(
          color:Colors.grey[600],
          fontWeight: FontWeight.w600,
          ),
          ),
          ),

          TextButton(
            onPressed: ()=> Navigator.pop(context,true), 
          
          child: Text("Supprimer",
          style:TextStyle(
          color:Colors.redAccent,
          fontWeight: FontWeight.w600,
          ),
          )),
        ],
        
      ));
    

    if(confirm == true ){
      await _databaseHelper.deleteNote(note.id!);
      Navigator.pop(context);
    }
  }
}