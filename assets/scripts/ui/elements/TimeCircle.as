package ui.elements
{
   import starling.core.Starling;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.Event;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.Events.DateTimeData;
   import system.Events.Events;
   import ui.game_ui;
   
   public class TimeCircle extends Sprite
   {
      
      private static var _txtr:Texture;
      
      private var _img:Image;
      
      public function TimeCircle()
      {
         super();
         if(_txtr == null)
         {
            _txtr = game_ui.atlas.getTexture("timeCircle");
         }
         this._img = new Image(_txtr);
         addChild(this._img);
         this._img.pivotX = this._img.width / 2;
         this._img.pivotY = this._img.height / 2;
         this._img.textureSmoothing = TextureSmoothing.NONE;
         Starling.current.stage.addEventListener(Events.DATE_TIME_CHANGED,this.OnDateTimeChanged);
      }
      
      public function Destroy() : void
      {
         Starling.current.stage.removeEventListener(Events.DATE_TIME_CHANGED,this.OnDateTimeChanged);
         if(this._img != null)
         {
            removeChild(this._img,true);
            this._img = null;
         }
         parent.removeChild(this,false);
      }
      
      private function OnDateTimeChanged(param1:Event, param2:DateTimeData) : *
      {
         this._img.rotation = param2._hour * Math.PI * 2 / 24 + Math.PI;
      }
   }
}

