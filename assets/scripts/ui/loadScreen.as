package ui
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.text.TextField;
   import starling.textures.TextureSmoothing;
   import visual.screen;
   
   public class loadScreen extends Sprite
   {
      
      public var loadText:TextField;
      
      private var background:Image;
      
      public function loadScreen()
      {
         super();
         this.background = new Image(game_ui.atlas.getTexture("menu_bg"));
         this.background.width = screen.width;
         this.background.height = screen.height;
         this.background.textureSmoothing = TextureSmoothing.NONE;
         addChild(this.background);
         this.loadText = new TextField(screen.width,10,"");
         this.loadText.format.horizontalAlign = "left";
         this.loadText.format.size = 8;
         this.loadText.format.font = "DS Pixel Cyr";
         this.loadText.format.color = 4294967295;
         this.loadText.x = 5;
         this.loadText.y = -12 + screen.height;
         addChild(this.loadText);
      }
      
      public function SetPercent(param1:int) : void
      {
         if(this.loadText != null)
         {
            this.loadText.text = this.AddZeros(param1.toString(),3) + " %";
         }
      }
      
      public function SetText(param1:String) : void
      {
         if(this.loadText != null)
         {
            this.loadText.text = param1;
         }
      }
      
      private function AddZeros(param1:String, param2:int) : String
      {
         if(param1.length < param2)
         {
            param1 = this.AddZeros("0" + param1,3);
         }
         return param1;
      }
      
      public function Destroy() : void
      {
         if(this.background != null)
         {
            removeChild(this.background,true);
         }
         this.background = null;
         removeChild(this.loadText);
         this.loadText.dispose();
         this.loadText = null;
         if(parent != null)
         {
            removeFromParent(true);
         }
      }
   }
}

