package ui.elements
{
   import objects.resources.ResourceType;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.TargetTask;
   import system.text_fonts;
   
   public class Objective extends Sprite
   {
      
      private static var _starTexture:Texture;
      
      private var text_field:TextField;
      
      private var _img:Image;
      
      private var effect:BoomParticals;
      
      private var margin:int = 6;
      
      public function Objective(param1:int)
      {
         super();
         this.touchable = false;
         if(_starTexture == null)
         {
            _starTexture = ResourceType.atlas.getTexture("icon_Star");
         }
         this._img = new Image(_starTexture);
         this._img.x = this.margin + Main._SHIFT_LEFT;
         this._img.textureSmoothing = TextureSmoothing.NONE;
         this._img.y = 0;
         addChild(this._img);
         this._img.touchable = false;
         this.text_field = new TextField(param1,10,"");
         this.text_field.format.horizontalAlign = "left";
         this.text_field.format.verticalAlign = "top";
         if(lang.NonEnglish == false)
         {
            this.text_field.format.size = 8;
            this.text_field.format.font = "DS Pixel Cyr";
         }
         else
         {
            this.text_field.format.size = 5 + text_fonts.FontSizeExtra;
            this.text_field.format.font = text_fonts.Common_name;
         }
         this.text_field.format.color = 4294967295;
         this.text_field.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_field.x = this.margin * 2 + this._img.width + Main._SHIFT_LEFT;
         this.text_field.y = 0;
         this.text_field.touchable = false;
         addChild(this.text_field);
         if(Settings._showObjectives == 0)
         {
            this.visible = false;
         }
      }
      
      public function Destory() : void
      {
         if(this.text_field != null)
         {
            removeChild(this.text_field,true);
            this.text_field.dispose();
            this.text_field = null;
         }
         this.DestroyIMG();
         if(this.effect != null)
         {
            this.effect.Destroy();
            this.effect = null;
         }
         if(parent != null)
         {
            removeFromParent();
         }
      }
      
      private function DestroyIMG() : void
      {
         if(this._img != null)
         {
            removeChild(this._img,true);
            this._img.dispose();
            this._img = null;
         }
      }
      
      public function ChangeObjective(param1:TargetTask) : void
      {
         if(this._img != null)
         {
            this.text_field.x = this.margin * 2 + this._img.width + Main._SHIFT_LEFT;
            if(param1._discription == "")
            {
               this._img.alpha = 0;
            }
         }
         this.text_field.text = param1._discription.toUpperCase();
         if(this.effect == null)
         {
            this.effect = new BoomParticals(_starTexture,6);
            this.effect.x = this.margin + Main._SHIFT_LEFT;
            this.effect.y = 0;
            addChild(this.effect);
         }
      }
      
      public function Update(param1:Number) : void
      {
         if(this.effect != null)
         {
            if(this.effect.KillMe == true)
            {
               this.effect.Destroy();
               this.effect = null;
               return;
            }
            this.effect.Update(param1);
         }
      }
   }
}

