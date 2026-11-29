package ui.elements
{
   import purchases.Purchases;
   import purchases.purchaseType;
   import starling.core.Starling;
   import starling.display.DisplayObject;
   import starling.display.Sprite;
   import starling.events.Event;
   import starling.text.TextField;
   import system.Events.*;
   import system.text_fonts;
   
   public class SettingsControl extends Sprite
   {
      
      public static var global_id:int = 0;
      
      public var _id:int = 0;
      
      public var _options:Vector.<Vector.<String>>;
      
      public var _selected:Vector.<int>;
      
      public var _elements:Vector.<DisplayObject>;
      
      public var _textfields:Vector.<TextField>;
      
      public var _width:int = 160;
      
      public var _purchaseT:purchaseType;
      
      internal var isEnabled:Boolean = true;
      
      public function SettingsControl(param1:Vector.<Vector.<String>>, param2:int, param3:purchaseType)
      {
         super();
         var _loc6_:int = int(global_id + 1);
         global_id = _loc6_;
         this._id = global_id;
         this._width = param2;
         this._options = param1;
         this._purchaseT = param3;
         this._selected = new Vector.<int>();
         var _loc4_:int = 0;
         while(_loc4_ < this._options.length)
         {
            this._selected.push(this._options[_loc4_].length - 1);
            _loc4_++;
         }
         this.DrawTextAndButtons();
         this.CheckEnable();
         Starling.current.stage.addEventListener(Events.BUTTON_END_TOUCH,this.OnButtonEndTouch);
      }
      
      private function CheckEnable() : void
      {
         if(this._purchaseT == null)
         {
            return;
         }
         if(Purchases.GetOffered(this._purchaseT) == 1)
         {
            if(Purchases.GetValue(this._purchaseT) == 1)
            {
               if(this.isEnabled == false)
               {
                  this.SetEnabled();
               }
               return;
            }
         }
         if(this.isEnabled == true)
         {
            this.SetDisabled();
         }
      }
      
      public function SetEnabled() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._elements.length)
         {
            this._elements[int(_loc1_)].alpha = 1;
            _loc1_++;
         }
         this.isEnabled = true;
      }
      
      public function SetDisabled() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._elements.length)
         {
            this._elements[int(_loc1_)].alpha = 0.5;
            _loc1_++;
         }
         this.isEnabled = false;
      }
      
      public function SetValue(param1:int, param2:int) : void
      {
         this._selected[param1] = param2;
         this._textfields[param1].text = this._options[param1][this._selected[param1]];
      }
      
      private function OnButtonEndTouch(param1:Event, param2:String) : *
      {
         this.CheckEnable();
         if(this.isEnabled == false)
         {
            return;
         }
         if(param2 == null)
         {
            return;
         }
         var _loc3_:Array = param2.split("_");
         if(_loc3_.length < 3)
         {
            return;
         }
         if(_loc3_[0] != "More" && _loc3_[0] != "Less")
         {
            return;
         }
         var _loc4_:int = int(_loc3_[1]);
         if(_loc4_ != this._id)
         {
            return;
         }
         var _loc5_:int = int(_loc3_[2]);
         var _loc6_:* = this._selected[_loc5_];
         switch(_loc3_[0])
         {
            case "More":
               if(_loc6_ >= this._options[_loc5_].length - 1)
               {
                  return;
               }
               ++this._selected[_loc5_];
               this._textfields[_loc5_].text = this._options[_loc5_][this._selected[_loc5_]];
               break;
            case "Less":
               if(_loc6_ <= 0)
               {
                  return;
               }
               --this._selected[_loc5_];
               this._textfields[_loc5_].text = this._options[_loc5_][this._selected[_loc5_]];
         }
         dispatchEventWith(Events.BUTTON_END_TOUCH,true,"Settings_" + this._id);
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._elements.length)
         {
            if(this._elements[_loc1_] is button)
            {
               (this._elements[_loc1_] as button).Destroy();
            }
            removeChild(this._elements[_loc1_],true);
            this._elements[_loc1_] = null;
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this._textfields.length)
         {
            this._textfields[_loc1_] = null;
            _loc1_++;
         }
         this._textfields = null;
         this._elements = null;
         Starling.current.stage.removeEventListener(Events.BUTTON_END_TOUCH,this.OnButtonEndTouch);
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function DrawTextAndButtons() : void
      {
         var _loc3_:button = null;
         var _loc4_:TextField = null;
         this._elements = new Vector.<DisplayObject>();
         this._textfields = new Vector.<TextField>();
         var _loc1_:int = 5;
         var _loc2_:int = 0;
         while(_loc2_ < this._options.length)
         {
            _loc3_ = new button(button.type_craft_item,button.icon_prev,"Less_" + this._id + "_" + _loc2_);
            this._elements.push(_loc3_);
            _loc3_.x = 0;
            _loc3_.y = (_loc1_ + _loc3_.height) * _loc2_;
            addChild(_loc3_);
            _loc3_ = new button(button.type_craft_item,button.icon_next,"More_" + this._id + "_" + _loc2_);
            _loc3_.x = this._width - _loc3_.width;
            _loc3_.y = (_loc1_ + _loc3_.height) * _loc2_;
            this._elements.push(_loc3_);
            addChild(_loc3_);
            _loc4_ = new TextField(this._width - _loc3_.width * 2 - _loc1_ * 2,_loc3_.height,"");
            _loc4_.text = this._options[_loc2_][this._options[_loc2_].length - 1];
            _loc4_.y = (_loc1_ + _loc3_.height) * _loc2_;
            _loc4_.x = _loc3_.width + _loc1_;
            _loc4_.format.horizontalAlign = "center";
            _loc4_.format.verticalAlign = "center";
            _loc4_.format.size = 8 + text_fonts.FontSizeExtra;
            _loc4_.format.font = text_fonts.Common_name;
            _loc4_.format.color = 16777215;
            _loc4_.touchable = false;
            addChild(_loc4_);
            this._textfields.push(_loc4_);
            this._elements.push(_loc4_);
            _loc2_++;
         }
         _loc4_ = null;
      }
      
      public function ReturnValues() : Vector.<int>
      {
         return this._selected;
      }
      
      public function ResetValues() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._selected.length)
         {
            this._selected[_loc1_] = 0;
            this._textfields[_loc1_].text = this._options[_loc1_][this._selected[_loc1_]];
            _loc1_++;
         }
      }
   }
}

