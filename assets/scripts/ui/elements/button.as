package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.TouchEvent;
   import starling.events.TouchPhase;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.Events.Events;
   import system.text_fonts;
   import ui.game_ui;
   
   public class button extends Sprite
   {
      
      public static var type_red:String = "btn_red";
      
      public static var type_small:String = "btn_small";
      
      public static var type_small_light:String = "btn_small_light";
      
      public static var type_inventory_item:String = "btn_inventory_item";
      
      public static var type_craft_item:String = "btn_craft_item";
      
      public static var type_crafted_item:String = "btn_crafted_item";
      
      public static var type_do_craft:String = "btn_do_craft";
      
      public static var type_inventory_small_light:String = "btn_inventory_small_light";
      
      public static var type_inventory_small_dark:String = "btn_inventory_small_dark";
      
      public static var type_menu_long_btn:String = "btn_long_light";
      
      public static var type_menu_long_grey_btn:String = "btn_long_grey";
      
      public static var type_menu_long_blue_btn:String = "btn_long_blue";
      
      public static var type_facebook:String = "facebook";
      
      public static var type_twitter:String = "twitter";
      
      public static var type_forum:String = "forum";
      
      public static var type_ok:String = "btn_ok";
      
      public static var type_cancel:String = "btn_cancel";
      
      public static var icon_none:int = -1;
      
      public static var icon_inventory:int = 0;
      
      public static var icon_craft_book:int = 1;
      
      public static var icon_examine:int = 2;
      
      public static var icon_delete:int = 3;
      
      public static var icon_back:int = 4;
      
      public static var icon_forward:int = 5;
      
      public static var icon_return:int = 6;
      
      public static var icon_settings:int = 7;
      
      public static var icon_map:int = 11;
      
      public static var icon_prev:int = 8;
      
      public static var icon_next:int = 9;
      
      public static var icon_equipment:int = 10;
      
      private var btn_img:Image;
      
      private var btn_texture:Texture;
      
      private var icon_img:Image;
      
      private var icon_texture:Texture;
      
      public var _btn_name:String = "";
      
      private var lbl:label;
      
      public var _width:int = 0;
      
      public var _height:int = 0;
      
      public var durabilityBar:progress_bar_2;
      
      public var _tag:Object;
      
      private var _btn_main_text:TextField;
      
      internal var colored:uint = 4294967295;
      
      public function button(param1:String, param2:int, param3:String, param4:Boolean = false)
      {
         super();
         this._btn_name = param3;
         this.btn_texture = game_ui.atlas.getTexture(param1);
         this.btn_img = new Image(this.btn_texture);
         this.btn_img.textureSmoothing = TextureSmoothing.NONE;
         addChild(this.btn_img);
         if(param2 != -1)
         {
            switch(param2)
            {
               case icon_inventory:
                  param1 = "icon_inventory";
                  break;
               case icon_craft_book:
                  param1 = "icon_craftbook";
                  break;
               case icon_examine:
                  param1 = "icon_examine";
                  break;
               case icon_delete:
                  param1 = "icon_delete";
                  break;
               case icon_back:
                  param1 = "icon_inventory_back";
                  break;
               case icon_forward:
                  param1 = "icon_inventory_forward";
                  break;
               case icon_return:
                  param1 = "icon_inventory_return";
                  break;
               case icon_settings:
                  param1 = "icon_settings";
                  break;
               case icon_equipment:
                  param1 = "icon_equipment";
                  break;
               case icon_prev:
                  param1 = "icon_prev";
                  break;
               case icon_next:
                  param1 = "icon_next";
                  break;
               case icon_map:
                  param1 = "icon_map";
            }
            this.icon_texture = game_ui.atlas.getTexture(param1);
            this.icon_img = new Image(this.icon_texture);
            this.icon_img.textureSmoothing = TextureSmoothing.NONE;
            addChild(this.icon_img);
         }
         if(this.icon_img != null)
         {
            if(this.icon_img.width != this.btn_img.width)
            {
               this.icon_img.x += (this.btn_img.width - this.icon_img.width) / 2;
            }
            if(this.icon_img.height != this.btn_img.height)
            {
               this.icon_img.y += (this.btn_img.height - this.icon_img.height) / 2;
            }
         }
         this.lbl = new label("");
         this.lbl.x = this.btn_img.width - this.lbl.width;
         this.lbl.y = this.btn_img.height - this.lbl.height;
         addChild(this.lbl);
         this._width = this.width;
         this._height = this.height;
         if(param4)
         {
            this.durabilityBar = new progress_bar_2(Vector.<String>(["itembar_l","itembar_lm","itembar_hm","itembar_h"]));
            this.durabilityBar.x = 3;
            this.durabilityBar.y = this._height / 2 - this.durabilityBar.height / 2;
            addChild(this.durabilityBar);
         }
         addEventListener(TouchEvent.TOUCH,this.onTouch);
      }
      
      public function SetColor(param1:uint) : void
      {
         this.colored = param1;
         if(this.btn_img != null)
         {
            this.btn_img.color = param1;
         }
      }
      
      public function ShowText(param1:String, param2:int, param3:uint = 5063484) : void
      {
         if(this._btn_main_text != null)
         {
            removeChild(this._btn_main_text,true);
         }
         this._btn_main_text = null;
         this._btn_main_text = new TextField(this.btn_img.width,this.btn_img.height,param1);
         this._btn_main_text.format.horizontalAlign = "center";
         this._btn_main_text.format.verticalAlign = "center";
         this._btn_main_text.format.size = param2 + text_fonts.FontSizeExtra;
         this._btn_main_text.format.font = text_fonts.Common_name;
         this._btn_main_text.format.color = param3;
         this._btn_main_text.autoSize = TextFieldAutoSize.VERTICAL;
         this._btn_main_text.x = 0;
         this._btn_main_text.y = 4;
         addChild(this._btn_main_text);
      }
      
      public function SetDurability(param1:int, param2:int) : void
      {
         if(this.durabilityBar != null)
         {
            this.durabilityBar.Set(param1,param2);
         }
      }
      
      public function SetText(param1:String, param2:Boolean) : void
      {
         if(param1 == "1" || param1 == "0" || param1 == "-1")
         {
            this.lbl.text = "";
            this.lbl.visible = false;
         }
         else
         {
            this.lbl.visible = true;
            this.lbl.text = param1;
         }
      }
      
      private function onTouch(param1:TouchEvent) : void
      {
         if(param1.touches[0].phase == TouchPhase.ENDED)
         {
            dispatchEventWith(Events.BUTTON_END_TOUCH,true,this._btn_name);
            if(this.btn_img != null)
            {
               this.btn_img.color = this.colored;
            }
         }
         else if(param1.touches[0].phase == TouchPhase.BEGAN)
         {
            dispatchEventWith(Events.BUTTON_START_TOUCH,true,this._btn_name);
            if(this.btn_img != null)
            {
               this.btn_img.color = 1436129689;
            }
         }
         else if(param1.touches[0].phase == TouchPhase.MOVED)
         {
            dispatchEventWith(Events.BUTTON_MOVE_TOUCH,true,{
               "x":param1.touches[0].globalX,
               "y":param1.touches[0].globalY
            });
         }
         else if(param1.touches[0].phase == TouchPhase.HOVER)
         {
         }
      }
      
      public function InsertIcon(param1:Texture, param2:Boolean, param3:Number = 1) : void
      {
         if(this.icon_img != null)
         {
            removeChild(this.icon_img,true);
            this.icon_img = null;
         }
         this.icon_texture = param1;
         this.icon_img = new Image(this.icon_texture);
         this.icon_img.textureSmoothing = TextureSmoothing.NONE;
         if(param3 != 1)
         {
            this.icon_img.alpha = param3;
         }
         var _loc4_:int = this.btn_img.width / 2 - this.icon_img.width / 2;
         var _loc5_:int = this.btn_img.height / 2 - this.icon_img.height / 2;
         this.icon_img.x = _loc4_;
         this.icon_img.y = _loc5_;
         addChild(this.icon_img);
         swapChildren(this.icon_img,this.lbl);
         this._width = this.width;
         this._height = this.height;
      }
      
      public function ClearImageAndText() : void
      {
         this.colored = 4294967295;
         if(this.btn_img != null)
         {
            this.btn_img.color = this.colored;
         }
         if(this.lbl != null)
         {
            this.lbl.text = "";
         }
         if(this.icon_img != null)
         {
            this.icon_texture.dispose();
            this.icon_texture = null;
            removeChild(this.icon_img,true);
            this.icon_img = null;
         }
      }
      
      public function Destroy() : void
      {
         removeEventListeners();
         if(this._btn_main_text != null)
         {
            removeChild(this._btn_main_text,true);
            this._btn_main_text = null;
         }
         if(this.durabilityBar != null)
         {
            this.durabilityBar.Destroy();
            this.durabilityBar = null;
         }
         if(this.icon_texture != null)
         {
            this.icon_texture.dispose();
            this.icon_texture = null;
         }
         if(this.icon_img != null)
         {
            removeChild(this.icon_img);
            this.icon_img.dispose();
            this.icon_img = null;
         }
         if(this.btn_texture != null)
         {
            this.btn_texture.dispose();
            this.btn_texture = null;
         }
         if(this.btn_img != null)
         {
            removeChild(this.btn_img);
            this.btn_img.dispose();
            this.btn_img = null;
         }
         if(this.lbl != null)
         {
            removeChild(this.lbl);
            this.lbl.Destroy();
            this.lbl.dispose();
            this.lbl = null;
         }
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
   }
}

