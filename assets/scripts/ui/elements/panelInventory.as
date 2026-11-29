package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.text_fonts;
   import ui.game_ui;
   
   public class panelInventory extends Sprite
   {
      
      public static var _inventory_mode_craft:uint = 1;
      
      public static var _inventory_mode_equip:uint = 2;
      
      public static var _inventory_mode_equip2:uint = 3;
      
      public var _inventoryMode:uint = 0;
      
      private var panel_img:Image;
      
      public var items_buttons:Vector.<button>;
      
      public var equip_buttons:Vector.<button>;
      
      public var equip_text:Vector.<TextField>;
      
      public var equip_text_dscr1:Vector.<TextField>;
      
      public var equip_text_dscr2:Vector.<TextField>;
      
      public var craft_buttons:Vector.<button>;
      
      public var chest_buttons:Vector.<button>;
      
      private var items_buttons_max:int = 20;
      
      private var items_buttons_max_in_row:int = 5;
      
      private var craft_buttons_max:int = 10;
      
      private var craft_buttons_max_in_row:int = 3;
      
      private var chest_buttons_max:int = 12;
      
      private var craft_btn:button;
      
      public var selection:Image;
      
      private var text_inventory:TextField;
      
      public var text_craft:TextField;
      
      private var bg_craft_workbench:Image;
      
      private var bg_craft_anvil:Image;
      
      private var bg_craft_campfire:Image;
      
      private var bg_craft_stove:Image;
      
      private var bg_craft_cookingtable:Image;
      
      public var bg_craft_hands_name:int = -1;
      
      public var bg_craft_workbench_name:int = 0;
      
      public var bg_craft_anvil_name:int = 1;
      
      public var bg_craft_campfire_name:int = 2;
      
      public var bg_craft_stove_name:int = 3;
      
      public var bg_craft_cookingtable_name:int = 4;
      
      internal var bgs:Vector.<Image> = new Vector.<Image>();
      
      public function panelInventory()
      {
         var _loc2_:int = 0;
         var _loc3_:button = null;
         var _loc7_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:TextField = null;
         var _loc14_:TextField = null;
         var _loc15_:TextField = null;
         var _loc16_:String = null;
         super();
         this.panel_img = new Image(game_ui.atlas.getTexture("panel_inventory"));
         this.panel_img.textureSmoothing = TextureSmoothing.NONE;
         addChild(this.panel_img);
         this.LoadCraftBGs();
         this.items_buttons = new Vector.<button>(this.items_buttons_max,true);
         this.craft_buttons = new Vector.<button>(this.craft_buttons_max,true);
         this.chest_buttons = new Vector.<button>(this.chest_buttons_max,true);
         var _loc1_:int = 13;
         _loc2_ = 22;
         var _loc4_:int = 2;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < this.items_buttons_max)
         {
            _loc3_ = new button(button.type_inventory_item,button.icon_none,"inventoryItem_" + _loc7_,true);
            addChild(_loc3_);
            _loc6_ = _loc7_ / this.items_buttons_max_in_row;
            _loc5_ = _loc7_ % this.items_buttons_max_in_row;
            _loc3_.x = _loc5_ * _loc3_.width + _loc4_ * _loc5_ + _loc1_;
            _loc3_.y = _loc6_ * _loc3_.height + _loc4_ * _loc6_ + _loc2_;
            this.items_buttons[_loc7_] = _loc3_;
            _loc7_++;
         }
         _loc1_ = this.items_buttons_max_in_row * _loc3_.width + _loc4_ * this.items_buttons_max_in_row + _loc1_ + _loc4_ * 2;
         _loc7_ = 0;
         while(_loc7_ < this.craft_buttons_max)
         {
            _loc16_ = button.type_craft_item;
            if(_loc7_ == this.craft_buttons_max - 1)
            {
               _loc16_ = button.type_crafted_item;
            }
            _loc3_ = new button(_loc16_,button.icon_none,"craftItem_" + _loc7_);
            addChild(_loc3_);
            _loc6_ = _loc7_ / this.craft_buttons_max_in_row;
            _loc5_ = _loc7_ % this.craft_buttons_max_in_row;
            _loc3_.x = _loc5_ * _loc3_.width + _loc4_ * _loc5_ + _loc1_;
            _loc3_.y = _loc6_ * _loc3_.height + _loc4_ * _loc6_ + _loc2_;
            this.craft_buttons[_loc7_] = _loc3_;
            _loc7_++;
         }
         this.craft_btn = new button(button.type_do_craft,button.icon_none,"do_craft");
         this.craft_btn.y = _loc3_.y;
         this.craft_btn.x = _loc3_.x + _loc4_ + _loc3_.width;
         addChild(this.craft_btn);
         _loc7_ = 0;
         while(_loc7_ < this.chest_buttons_max)
         {
            _loc3_ = new button(button.type_craft_item,button.icon_none,"chestItem_" + _loc7_);
            addChild(_loc3_);
            _loc6_ = _loc7_ / this.craft_buttons_max_in_row;
            _loc5_ = _loc7_ % this.craft_buttons_max_in_row;
            _loc3_.x = _loc5_ * _loc3_.width + _loc4_ * _loc5_ + _loc1_;
            _loc3_.y = _loc6_ * _loc3_.height + _loc4_ * _loc6_ + _loc2_;
            this.chest_buttons[_loc7_] = _loc3_;
            _loc7_++;
         }
         this.equip_buttons = new Vector.<button>();
         var _loc8_:* = new button(button.type_craft_item,button.icon_none,"equipItem_" + 0);
         this.equip_buttons.push(_loc8_);
         var _loc9_:* = new button(button.type_craft_item,button.icon_none,"equipItem_" + 1);
         this.equip_buttons.push(_loc9_);
         var _loc10_:* = new button(button.type_craft_item,button.icon_none,"equipItem_" + 2);
         this.equip_buttons.push(_loc10_);
         var _loc11_:* = new button(button.type_craft_item,button.icon_none,"equipItem_" + 3);
         this.equip_buttons.push(_loc11_);
         this.equip_text_dscr1 = new Vector.<TextField>();
         this.equip_text_dscr2 = new Vector.<TextField>();
         _loc12_ = int(this.equip_buttons.length);
         _loc7_ = 0;
         while(_loc7_ < _loc12_)
         {
            this.equip_buttons[int(_loc7_)].x = _loc4_ + _loc1_ - 2;
            this.equip_buttons[int(_loc7_)].y = _loc3_.height * _loc7_ + _loc4_ * _loc7_ + _loc2_;
            addChild(this.equip_buttons[int(_loc7_)]);
            this.SetDefaultIconEquipment(_loc7_);
            _loc13_ = new TextField(100,10,"");
            _loc13_.format.font = text_fonts.Common_name;
            _loc13_.format.horizontalAlign = "left";
            _loc13_.format.size = 5 + text_fonts.FontSizeExtra;
            _loc13_.touchable = false;
            _loc13_.format.color = 4281545523;
            _loc13_.autoSize = TextFieldAutoSize.VERTICAL;
            _loc13_.x = this.equip_buttons[int(_loc7_)].x + this.equip_buttons[int(_loc7_)].width + _loc4_;
            _loc13_.y = this.equip_buttons[int(_loc7_)].y;
            _loc14_ = new TextField(100,10,"");
            _loc14_.format.font = text_fonts.Common_name;
            _loc14_.format.horizontalAlign = "left";
            _loc14_.format.size = 5 + text_fonts.FontSizeExtra;
            _loc14_.touchable = false;
            _loc14_.format.color = 4281545523;
            _loc14_.autoSize = TextFieldAutoSize.VERTICAL;
            _loc14_.x = this.equip_buttons[int(_loc7_)].x + this.equip_buttons[int(_loc7_)].width + _loc4_;
            _loc14_.y = this.equip_buttons[int(_loc7_)].y + 10;
            addChild(_loc13_);
            addChild(_loc14_);
            this.equip_text_dscr1.push(_loc13_);
            this.equip_text_dscr2.push(_loc14_);
            _loc7_++;
         }
         _loc12_ = 10;
         this.equip_text = new Vector.<TextField>();
         _loc7_ = 0;
         while(_loc7_ < _loc12_)
         {
            _loc15_ = new TextField(100,10,"");
            _loc15_.format.font = text_fonts.Common_name;
            _loc15_.format.horizontalAlign = "left";
            _loc15_.format.size = 5 + text_fonts.FontSizeExtra;
            _loc15_.touchable = false;
            _loc15_.format.color = 4281545523;
            _loc15_.autoSize = TextFieldAutoSize.VERTICAL;
            _loc15_.y = _loc2_ + 10 * _loc7_;
            _loc15_.x = _loc8_.x - 1;
            _loc15_.visible = false;
            addChild(_loc15_);
            this.equip_text.push(_loc15_);
            _loc7_++;
         }
         _loc15_ = null;
         this.selection = new Image(game_ui.atlas.getTexture("btn_inventory_item_selection"));
         this.selection.textureSmoothing = TextureSmoothing.NONE;
         this.selection.touchable = false;
         addChild(this.selection);
         this.SetSelection(-1);
         this.text_inventory = new TextField(100,14,lang.menu[24]);
         this.text_inventory.format.horizontalAlign = "center";
         this.text_inventory.format.verticalAlign = "top";
         this.text_inventory.format.size = 6 + text_fonts.FontSizeExtra;
         this.text_inventory.format.font = text_fonts.Common_name;
         this.text_inventory.format.color = 5256225;
         this.text_inventory.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_inventory.x = this.panel_img.x + 32;
         this.text_inventory.y = this.panel_img.y + 8;
         this.text_inventory.touchable = false;
         addChild(this.text_inventory);
         this.text_craft = new TextField(100,14,"Craft");
         this.text_craft.format.horizontalAlign = "center";
         this.text_craft.format.verticalAlign = "top";
         this.text_craft.format.size = 6 + text_fonts.FontSizeExtra;
         this.text_craft.format.font = text_fonts.Common_name;
         this.text_craft.format.color = 5592405;
         this.text_craft.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_craft.x = this.panel_img.x + 149;
         this.text_craft.y = this.panel_img.y + 8;
         this.text_craft.touchable = false;
         addChild(this.text_craft);
      }
      
      public function SetBG(param1:int) : void
      {
         var _loc2_:int = int(this.bgs.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.bgs[int(_loc3_)].visible = false;
            _loc3_++;
         }
         if(param1 != -1)
         {
            this.bgs[int(param1)].visible = true;
         }
      }
      
      private function LoadCraftBGs() : void
      {
         this.bg_craft_workbench = new Image(Game.AM.getTexture("bg_workbench"));
         this.bg_craft_anvil = new Image(Game.AM.getTexture("bg_anvil"));
         this.bg_craft_campfire = new Image(Game.AM.getTexture("bg_campfire"));
         this.bg_craft_stove = new Image(Game.AM.getTexture("bg_stove"));
         this.bg_craft_cookingtable = new Image(Game.AM.getTexture("bg_cookingtable"));
         this.bgs = new Vector.<Image>();
         this.bgs.push(this.bg_craft_workbench);
         this.bgs.push(this.bg_craft_anvil);
         this.bgs.push(this.bg_craft_campfire);
         this.bgs.push(this.bg_craft_stove);
         this.bgs.push(this.bg_craft_cookingtable);
         var _loc1_:int = int(this.bgs.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            addChild(this.bgs[_loc2_]);
            this.bgs[_loc2_].textureSmoothing = TextureSmoothing.NONE;
            this.bgs[_loc2_].visible = false;
            this.bgs[_loc2_].x = 153;
            this.bgs[_loc2_].y = 7;
            _loc2_++;
         }
      }
      
      private function UnLoadCraftBGs() : void
      {
         var _loc1_:int = int(this.bgs.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            removeChild(this.bgs[_loc2_],true);
            this.bgs[_loc2_] = null;
            _loc2_++;
         }
         this.bgs = null;
         removeChild(this.bg_craft_workbench,true);
         removeChild(this.bg_craft_anvil,true);
         removeChild(this.bg_craft_campfire,true);
         removeChild(this.bg_craft_stove,true);
         removeChild(this.bg_craft_cookingtable,true);
         this.bg_craft_workbench = null;
         this.bg_craft_anvil = null;
         this.bg_craft_campfire = null;
         this.bg_craft_stove = null;
         this.bg_craft_cookingtable = null;
      }
      
      public function SetDefaultIconEquipment(param1:int) : void
      {
         var _loc2_:Texture = null;
         switch(param1)
         {
            case 0:
               _loc2_ = Game.AM.getTexture("icon_default_hat");
               break;
            case 1:
               _loc2_ = Game.AM.getTexture("icon_default_armor");
               break;
            case 2:
            case 3:
               _loc2_ = Game.AM.getTexture("icon_default_ring");
         }
         this.equip_buttons[int(param1)].ClearImageAndText();
         if(_loc2_ != null)
         {
            this.equip_buttons[int(param1)].InsertIcon(_loc2_,true,1);
         }
      }
      
      public function SetChestVisible() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = true;
         this.craft_btn.visible = !_loc1_;
         _loc2_ = 0;
         while(_loc2_ < this.craft_buttons_max)
         {
            this.craft_buttons[int(_loc2_)].visible = !_loc1_;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.equip_buttons.length)
         {
            this.equip_buttons[int(_loc2_)].visible = !_loc1_;
            this.equip_text_dscr1[int(_loc2_)].visible = !_loc1_;
            this.equip_text_dscr2[int(_loc2_)].visible = !_loc1_;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.equip_text.length)
         {
            this.equip_text[int(_loc2_)].visible = false;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.chest_buttons_max)
         {
            this.chest_buttons[int(_loc2_)].visible = _loc1_;
            _loc2_++;
         }
      }
      
      public function SetStatsVisible() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = true;
         this.craft_btn.visible = !_loc1_;
         _loc2_ = 0;
         while(_loc2_ < this.craft_buttons_max)
         {
            this.craft_buttons[int(_loc2_)].visible = !_loc1_;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.equip_buttons.length)
         {
            this.equip_buttons[int(_loc2_)].visible = !_loc1_;
            this.equip_text_dscr1[int(_loc2_)].visible = !_loc1_;
            this.equip_text_dscr2[int(_loc2_)].visible = !_loc1_;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.equip_text.length)
         {
            this.equip_text[int(_loc2_)].visible = _loc1_;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.chest_buttons_max)
         {
            this.chest_buttons[int(_loc2_)].visible = !_loc1_;
            _loc2_++;
         }
      }
      
      public function SetEquipVisible() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = true;
         this.craft_btn.visible = !_loc1_;
         _loc2_ = 0;
         while(_loc2_ < this.craft_buttons_max)
         {
            this.craft_buttons[int(_loc2_)].visible = !_loc1_;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.equip_buttons.length)
         {
            this.equip_buttons[int(_loc2_)].visible = _loc1_;
            this.equip_text_dscr1[int(_loc2_)].visible = _loc1_;
            this.equip_text_dscr2[int(_loc2_)].visible = _loc1_;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.equip_text.length)
         {
            this.equip_text[int(_loc2_)].visible = false;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.chest_buttons_max)
         {
            this.chest_buttons[int(_loc2_)].visible = !_loc1_;
            _loc2_++;
         }
      }
      
      public function SetCraftVisible() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = true;
         this.craft_btn.visible = _loc1_;
         _loc2_ = 0;
         while(_loc2_ < this.craft_buttons_max)
         {
            this.craft_buttons[int(_loc2_)].visible = _loc1_;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.equip_buttons.length)
         {
            this.equip_buttons[int(_loc2_)].visible = !_loc1_;
            this.equip_text_dscr1[int(_loc2_)].visible = !_loc1_;
            this.equip_text_dscr2[int(_loc2_)].visible = !_loc1_;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.equip_text.length)
         {
            this.equip_text[int(_loc2_)].visible = false;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.chest_buttons_max)
         {
            this.chest_buttons[int(_loc2_)].visible = !_loc1_;
            _loc2_++;
         }
      }
      
      public function SetSelection(param1:int, param2:int = 0) : void
      {
         if(param1 == -1)
         {
            this.selection.visible = false;
            return;
         }
         this.selection.visible = true;
         if(param2 == 0)
         {
            --this.items_buttons[int(param1)].x;
            --this.items_buttons[int(param1)].y;
         }
         else if(param2 == 1)
         {
            --this.craft_buttons[int(param1)].x;
            --this.craft_buttons[int(param1)].y;
         }
         else if(param2 == 2)
         {
            --this.chest_buttons[int(param1)].x;
            --this.chest_buttons[int(param1)].y;
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:button = null;
         var _loc4_:button = null;
         var _loc5_:button = null;
         var _loc6_:button = null;
         this.UnLoadCraftBGs();
         _loc1_ = int(this.equip_text.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            removeChild(this.equip_text[int(_loc2_)],true);
            this.equip_text[int(_loc2_)] = null;
            _loc2_++;
         }
         _loc1_ = int(this.equip_text_dscr1.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            removeChild(this.equip_text_dscr1[int(_loc2_)],true);
            removeChild(this.equip_text_dscr2[int(_loc2_)],true);
            this.equip_text_dscr1[int(_loc2_)] = null;
            this.equip_text_dscr2[int(_loc2_)] = null;
            _loc2_++;
         }
         if(this.text_inventory != null)
         {
            removeChild(this.text_inventory,true);
            this.text_inventory = null;
         }
         if(this.text_craft != null)
         {
            removeChild(this.text_craft,true);
            this.text_craft = null;
         }
         if(this.craft_btn != null)
         {
            this.craft_btn.Destroy();
            removeChild(this.craft_btn,true);
            this.craft_btn = null;
         }
         if(this.selection != null)
         {
            removeChild(this.selection,true);
            this.selection = null;
         }
         if(this.panel_img != null)
         {
            removeChild(this.panel_img,true);
            this.panel_img = null;
         }
         for each(_loc3_ in this.items_buttons)
         {
            _loc3_.Destroy();
            removeChild(_loc3_,true);
            _loc3_ = null;
         }
         for each(_loc4_ in this.craft_buttons)
         {
            _loc4_.Destroy();
            removeChild(_loc4_,true);
            _loc4_ = null;
         }
         for each(_loc5_ in this.chest_buttons)
         {
            _loc5_.Destroy();
            removeChild(_loc5_,true);
            _loc5_ = null;
         }
         for each(_loc6_ in this.equip_buttons)
         {
            _loc6_.Destroy();
            removeChild(_loc6_,true);
            _loc6_ = null;
         }
         this.equip_buttons = null;
         this.items_buttons = null;
         this.craft_buttons = null;
         this.chest_buttons = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
   }
}

