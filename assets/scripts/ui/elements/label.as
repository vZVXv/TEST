package ui.elements
{
   import starling.display.Sprite;
   import starling.text.TextField;
   
   public class label extends Sprite
   {
      
      private var text_field:TextField;
      
      public function label(param1:String)
      {
         super();
         this.text_field = new TextField(16,10,"");
         this.text_field.format.horizontalAlign = "right";
         this.text_field.format.size = 8;
         this.text_field.format.font = "DS Pixel Cyr";
         this.text_field.format.color = 4294967295;
         this.text_field.x = 0;
         this.text_field.y = 0;
         addChild(this.text_field);
      }
      
      public function Destroy() : void
      {
         removeChild(this.text_field,true);
         this.text_field.dispose();
         this.text_field = null;
         if(parent != null)
         {
            removeFromParent();
         }
      }
      
      public function set text(param1:String) : *
      {
         this.text_field.text = param1;
      }
   }
}

