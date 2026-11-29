package ui.elements
{
   import objects.resources.Craft;
   import objects.resources.CraftReceipt;
   import objects.resources.ResourceType;
   import objects.resources.ResourceTypes;
   import purchases.Purchases;
   import purchases.purchaseType;
   import starling.display.DisplayObject;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import starling.textures.TextureSmoothing;
   import system.text_fonts;
   import ui.game_ui;
   
   public class panelCraftBook extends Sprite
   {
      
      public static var _btn_craftbook_cat_workbench_name:String = "CraftBook_Category_Workbench";
      
      public static var _btn_craftbook_cat_stove_name:String = "CraftBook_Category_Stove";
      
      public static var _btn_craftbook_cat_alchemy_name:String = "CraftBook_Category_Alchemy";
      
      public static var _btn_craftbook_cat_barehand_name:String = "CraftBook_Category_BareHand";
      
      public static var _btn_craftbook_cat_anvil_name:String = "CraftBook_Category_Anvil";
      
      public static var _btn_craftbook_cat_campfire_name:String = "CraftBook_Category_Campfire";
      
      public static var _btn_craftbook_cat_HELP_name:String = "CraftBook_Category_HELP";
      
      public static var _btn_craftbook_cat_Treasures_name:String = "CraftBook_Category_Treasures";
      
      public static var _btn_craftbook_back_name:String = "CraftBookBackBTN";
      
      public static var _btn_craftbook_forward_name:String = "CraftBookForwardBTN";
      
      public static var _btn_craftbook_return_name:String = "CraftBookReturnBTN";
      
      private var uiMode:uint = 0;
      
      private const uiMode_cat:uint = 0;
      
      private const uiMode_items:uint = 1;
      
      private const uiMode_help:uint = 2;
      
      private const uiMode_treasures:uint = 3;
      
      private var panel_img:Image;
      
      public var items_buttons:Vector.<button>;
      
      public var craft_buttons:Vector.<button>;
      
      public var ui_items:Vector.<DisplayObject>;
      
      public var ui_categories:Vector.<DisplayObject>;
      
      public var ui_help:Vector.<DisplayObject>;
      
      public var ui_treasures:Vector.<DisplayObject>;
      
      public var categories_texts:Vector.<TextField>;
      
      private var items_buttons_max:int = 15;
      
      private var items_buttons_max_in_row:int = 5;
      
      private var craft_buttons_max:int = 9;
      
      private var craft_buttons_max_in_row:int = 3;
      
      public var selection:Image;
      
      private var text_inventory:TextField;
      
      private var text_craft:TextField;
      
      private var text_pages:TextField;
      
      private var btn_back:button;
      
      private var btn_forward:button;
      
      private var btn_return:button;
      
      private var helpScreen:HelpScreen;
      
      public var _selectedCategory_:uint = 0;
      
      private var purchase_unlocked:Boolean = false;
      
      private var text_recipes:TextField;
      
      private var text_treasures:TextField;
      
      private var text_complite:TextField;
      
      private var text_treas_disc:TextField;
      
      private var categoryBTNS:Vector.<button>;
      
      private var category_campfire:button;
      
      private var category_anvil:button;
      
      private var category_bareHand:button;
      
      private var category_worckbench:button;
      
      private var category_stove:button;
      
      private var category_alchemy:button;
      
      private var category_help:button;
      
      private var category_treasure:button;
      
      public var _selectedPage:uint = 0;
      
      public var _selectedReceipts:Vector.<CraftReceipt>;
      
      public var _baseText:String = "";
      
      public var _itemText:String = "";
      
      public function panelCraftBook()
      {
         var _loc3_:button = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         super();
         if(Main.isIOS == false)
         {
            if(Purchases.GetOffered(purchaseType.AllRecipes) == 1)
            {
               if(Purchases.GetValue(purchaseType.AllRecipes) == 1)
               {
                  this.purchase_unlocked = true;
               }
            }
         }
         this.ui_categories = new Vector.<DisplayObject>();
         this.ui_items = new Vector.<DisplayObject>();
         this.ui_help = new Vector.<DisplayObject>();
         this.categories_texts = new Vector.<TextField>();
         this.ui_treasures = new Vector.<DisplayObject>();
         this.panel_img = new Image(game_ui.atlas.getTexture("panel_inventory"));
         this.panel_img.textureSmoothing = TextureSmoothing.NONE;
         addChild(this.panel_img);
         var _loc1_:int = 13;
         var _loc2_:int = 22;
         var _loc4_:int = 2;
         _loc5_ = 0;
         _loc6_ = 0;
         this.items_buttons = new Vector.<button>(this.items_buttons_max,true);
         this.craft_buttons = new Vector.<button>(this.craft_buttons_max,true);
         _loc7_ = 0;
         while(_loc7_ < this.items_buttons_max)
         {
            _loc3_ = new button(button.type_inventory_item,button.icon_none,"ItemReceipts_" + _loc7_,true);
            addChild(_loc3_);
            _loc6_ = _loc7_ / this.items_buttons_max_in_row;
            _loc5_ = _loc7_ % this.items_buttons_max_in_row;
            _loc3_.x = _loc5_ * _loc3_.width + _loc4_ * _loc5_ + _loc1_;
            _loc3_.y = _loc6_ * _loc3_.height + _loc4_ * _loc6_ + _loc2_;
            this.items_buttons[_loc7_] = _loc3_;
            this.ui_items.push(_loc3_);
            this.ui_treasures.push(_loc3_);
            _loc7_++;
         }
         this.text_inventory = new TextField(this.items_buttons_max_in_row * _loc3_.width + _loc4_ * this.items_buttons_max_in_row,14,lang.menu[15] + " > " + lang.menu[16]);
         this.text_inventory.format.horizontalAlign = "left";
         this.text_inventory.format.verticalAlign = "top";
         this.text_inventory.format.size = 6 + text_fonts.FontSizeExtra;
         this.text_inventory.format.font = text_fonts.Common_name;
         this.text_inventory.format.color = 7482412;
         this.text_inventory.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_inventory.x = _loc1_;
         this.text_inventory.y = this.panel_img.y + 8;
         this.text_inventory.touchable = false;
         addChild(this.text_inventory);
         this.text_craft = new TextField(100,14,lang.menu[23]);
         this.text_craft.format.horizontalAlign = "center";
         this.text_craft.format.verticalAlign = "top";
         this.text_craft.format.size = 6 + text_fonts.FontSizeExtra;
         this.text_craft.format.font = text_fonts.Common_name;
         this.text_craft.format.color = 7482412;
         this.text_craft.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_craft.x = this.panel_img.x + 149;
         this.text_craft.y = this.panel_img.y + 8;
         this.text_craft.touchable = false;
         addChild(this.text_craft);
         var _loc8_:int = this.panel_img.y + this.panel_img.height / 2;
         this.categoryBTNS = new Vector.<button>();
         this.category_bareHand = new button(button.type_inventory_item,button.icon_none,_btn_craftbook_cat_barehand_name);
         this.category_bareHand.InsertIcon(ResourceTypes.res_BareHand._texture,true);
         this.ui_categories.push(this.category_bareHand);
         this.category_bareHand._tag = "Bare Hands";
         this.category_campfire = new button(button.type_inventory_item,button.icon_none,_btn_craftbook_cat_campfire_name);
         this.category_campfire.InsertIcon(ResourceTypes.res_CampfireStones._texture,true);
         this.ui_categories.push(this.category_campfire);
         this.category_campfire._tag = "Campfire";
         this.category_worckbench = new button(button.type_inventory_item,button.icon_none,_btn_craftbook_cat_workbench_name);
         this.category_worckbench.InsertIcon(ResourceTypes.res_Workbench._texture,true);
         this.ui_categories.push(this.category_worckbench);
         this.category_worckbench._tag = "Workbench";
         this.category_stove = new button(button.type_inventory_item,button.icon_none,_btn_craftbook_cat_stove_name);
         this.category_stove.InsertIcon(ResourceTypes.res_Stove._texture,true);
         this.ui_categories.push(this.category_stove);
         this.category_stove._tag = "Stove";
         this.category_anvil = new button(button.type_inventory_item,button.icon_none,_btn_craftbook_cat_anvil_name);
         this.category_anvil.InsertIcon(ResourceTypes.res_Anvil._texture,true);
         this.ui_categories.push(this.category_anvil);
         this.category_anvil._tag = "Anvil";
         this.category_alchemy = new button(button.type_inventory_item,button.icon_none,_btn_craftbook_cat_alchemy_name);
         this.category_alchemy.InsertIcon(ResourceTypes.res_AlchemyTable._texture,true);
         this.ui_categories.push(this.category_alchemy);
         this.category_alchemy._tag = "Alchemy Table";
         this.category_treasure = new button(button.type_inventory_item,button.icon_none,_btn_craftbook_cat_Treasures_name);
         this.category_treasure.InsertIcon(game_ui.atlas.getTexture("treasure_tuki"),true);
         this.ui_categories.push(this.category_treasure);
         this.category_treasure._tag = "Treasures";
         this.category_help = new button(button.type_inventory_item,button.icon_none,_btn_craftbook_cat_HELP_name);
         this.category_help.InsertIcon(game_ui.atlas.getTexture("help_icon"),true);
         this.ui_categories.push(this.category_help);
         this.category_help._tag = "Help";
         var _loc9_:int = int(this.ui_categories.length);
         var _loc10_:int = 5;
         _loc6_ = 0;
         _loc5_ = 0;
         var _loc11_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc9_)
         {
            _loc6_ = _loc7_ / _loc10_;
            _loc5_ = _loc7_ % _loc10_;
            this.ui_categories[_loc7_].x = _loc5_ * this.ui_categories[_loc7_].width + _loc4_ * _loc5_ + _loc1_;
            this.ui_categories[_loc7_].y = _loc6_ * this.ui_categories[_loc7_].height + _loc4_ * _loc6_ + _loc2_;
            _loc11_ = this.ui_categories[_loc7_].y + this.ui_categories[_loc7_].height + _loc4_ * 2;
            addChild(this.ui_categories[_loc7_]);
            _loc7_++;
         }
         this.text_recipes = new TextField(140,11,lang.menu[95]);
         this.text_recipes.format.horizontalAlign = "left";
         this.text_recipes.format.verticalAlign = "top";
         this.text_recipes.format.size = 5 + text_fonts.FontSizeExtra;
         this.text_recipes.format.font = text_fonts.Common_name;
         this.text_recipes.format.color = 2768714;
         this.text_recipes.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_recipes.x = _loc1_;
         this.text_recipes.y = _loc11_;
         this.text_recipes.touchable = false;
         addChild(this.text_recipes);
         this.ui_categories.push(this.text_recipes);
         this.text_treasures = new TextField(140,11,lang.menu[95]);
         this.text_treasures.format.horizontalAlign = "left";
         this.text_treasures.format.verticalAlign = "top";
         this.text_treasures.format.size = 5 + text_fonts.FontSizeExtra;
         this.text_treasures.format.font = text_fonts.Common_name;
         this.text_treasures.format.color = 4139594;
         this.text_treasures.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_treasures.x = _loc1_;
         this.text_treasures.y = this.text_recipes.y + this.text_recipes.height + _loc4_;
         this.text_treasures.touchable = false;
         addChild(this.text_treasures);
         this.ui_categories.push(this.text_treasures);
         this.text_complite = new TextField(140,11,lang.menu[95]);
         this.text_complite.format.horizontalAlign = "left";
         this.text_complite.format.verticalAlign = "top";
         this.text_complite.format.size = 5 + text_fonts.FontSizeExtra;
         this.text_complite.format.font = text_fonts.Common_name;
         this.text_complite.format.color = 3815994;
         this.text_complite.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_complite.x = _loc1_;
         this.text_complite.y = this.text_treasures.y + this.text_treasures.height + _loc4_;
         this.text_complite.touchable = false;
         addChild(this.text_complite);
         this.ui_categories.push(this.text_complite);
         this.UpdateCompeteText();
         this.btn_back = new button(button.type_inventory_small_dark,button.icon_back,_btn_craftbook_back_name,false);
         this.btn_forward = new button(button.type_inventory_small_dark,button.icon_forward,_btn_craftbook_forward_name,false);
         this.btn_return = new button(button.type_inventory_small_dark,button.icon_return,_btn_craftbook_return_name,false);
         this.ui_items.push(this.btn_back);
         this.ui_items.push(this.btn_forward);
         this.ui_items.push(this.btn_return);
         this.ui_treasures.push(this.btn_back);
         this.ui_treasures.push(this.btn_forward);
         this.ui_treasures.push(this.btn_return);
         var _loc12_:int = 3 * _loc3_.height + _loc4_ * 3 + _loc2_;
         this.btn_return.x = _loc1_;
         this.btn_return.y = _loc12_;
         this.btn_back.x = _loc1_ + this.btn_return.width + _loc4_;
         this.btn_back.y = _loc12_;
         this.btn_forward.x = _loc3_.x;
         this.btn_forward.y = _loc12_;
         addChild(this.btn_back);
         addChild(this.btn_forward);
         addChild(this.btn_return);
         this.text_pages = new TextField(50,14,"1/1");
         this.text_pages.format.horizontalAlign = "center";
         this.text_pages.format.verticalAlign = "center";
         this.text_pages.format.size = 7 + text_fonts.FontSizeExtra;
         this.text_pages.format.font = text_fonts.Common_name;
         this.text_pages.format.color = 7482412;
         this.text_pages.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_pages.x = this.btn_back.x + (this.btn_forward.x - (this.btn_back.x + this.btn_back.width)) / 2;
         this.text_pages.y = _loc12_ + (this.btn_back.height - this.text_pages.height) / 2;
         this.text_pages.touchable = false;
         addChild(this.text_pages);
         this.ui_items.push(this.text_pages);
         this.ui_treasures.push(this.text_pages);
         _loc1_ = this.items_buttons_max_in_row * _loc3_.width + _loc4_ * this.items_buttons_max_in_row + _loc1_ + _loc4_ * 2;
         _loc7_ = 0;
         while(_loc7_ < this.craft_buttons_max)
         {
            _loc3_ = new button(button.type_craft_item,button.icon_none,"craftReceiptItem_" + _loc7_);
            addChild(_loc3_);
            _loc6_ = _loc7_ / this.craft_buttons_max_in_row;
            _loc5_ = _loc7_ % this.craft_buttons_max_in_row;
            _loc3_.x = _loc5_ * _loc3_.width + _loc4_ * _loc5_ + _loc1_;
            _loc3_.y = _loc6_ * _loc3_.height + _loc4_ * _loc6_ + _loc2_;
            this.craft_buttons[_loc7_] = _loc3_;
            this.ui_items.push(_loc3_);
            this.ui_categories.push(_loc3_);
            _loc7_++;
         }
         this.selection = new Image(game_ui.atlas.getTexture("btn_inventory_item_selection"));
         this.selection.textureSmoothing = TextureSmoothing.NONE;
         this.selection.touchable = false;
         addChild(this.selection);
         this.SetSelection(-1);
         this.text_treas_disc = new TextField(85,11,lang.menu[98]);
         this.text_treas_disc.format.horizontalAlign = "left";
         this.text_treas_disc.format.verticalAlign = "top";
         this.text_treas_disc.format.size = 5 + text_fonts.FontSizeExtra;
         this.text_treas_disc.format.font = text_fonts.Common_name;
         this.text_treas_disc.format.color = 3815994;
         this.text_treas_disc.autoSize = TextFieldAutoSize.VERTICAL;
         this.text_treas_disc.x = _loc1_;
         this.text_treas_disc.y = _loc2_;
         this.text_treas_disc.touchable = false;
         addChild(this.text_treas_disc);
         this.ui_treasures.push(this.text_treas_disc);
         this.ui_help.push(this.btn_back);
         this.ui_help.push(this.btn_forward);
         this.ui_help.push(this.btn_return);
         this.helpScreen = new HelpScreen(this.panel_img.width - 30,this.panel_img.height - 30 - this.btn_back.height);
         this.helpScreen.x = 13;
         this.helpScreen.y = 20;
         addChild(this.helpScreen);
         this.ui_help.push(this.helpScreen);
         this.ui_help.push(this.text_pages);
         this.ui_items.push(this.text_craft);
         this.ui_categories.push(this.text_craft);
         this.SetVisibilityCategoriesUI(true);
      }
      
      public function get _selectedCategory() : uint
      {
         return this._selectedCategory_;
      }
      
      public function set _selectedCategory(param1:uint) : void
      {
         this._selectedCategory_ = param1;
         this.CommandCategoryChanged();
      }
      
      private function UpdateCompeteText() : void
      {
         var _loc1_:int = Craft.RecipesDiscovered();
         var _loc2_:int = int(Craft._AllReceipts.length);
         var _loc3_:int = ResourceTypes.TreasuresFoundCount();
         var _loc4_:int = int(ResourceTypes.AllTreasuresTypes.length);
         this.text_recipes.text = lang.menu[95] + " " + _loc1_ + "/" + _loc2_;
         this.text_treasures.text = lang.menu[94] + " " + _loc3_ + "/" + _loc4_;
         var _loc5_:int = _loc1_ * 100 / (_loc2_ * 2) + _loc3_ * 100 / (_loc4_ * 2);
         this.text_complite.text = lang.menu[96] + " " + _loc5_ + "%";
      }
      
      public function SetVisibilityItemsUI(param1:Boolean, param2:Boolean = true) : *
      {
         var _loc3_:DisplayObject = null;
         if(param2)
         {
            this.SetVisibilityCategoriesUI(false,false);
            this.SetVisibilityHelpUI(false,false);
            this.SetVisibilityTreasuresUI(false,false);
         }
         this.SetSelection(-1,0);
         for each(_loc3_ in this.ui_items)
         {
            _loc3_.visible = param1;
         }
         if(param1 == true)
         {
            this.uiMode = this.uiMode_items;
         }
      }
      
      public function SetVisibilityCategoriesUI(param1:Boolean, param2:Boolean = true) : *
      {
         var _loc3_:DisplayObject = null;
         if(param2)
         {
            this.SetVisibilityItemsUI(false,false);
            this.SetVisibilityHelpUI(false,false);
            this.SetVisibilityTreasuresUI(false,false);
         }
         this.SetSelection(-1,0);
         for each(_loc3_ in this.ui_categories)
         {
            _loc3_.visible = param1;
         }
         if(param1 == true)
         {
            this.uiMode = this.uiMode_cat;
         }
         this.UpdateCompeteText();
      }
      
      public function SetVisibilityTreasuresUI(param1:Boolean, param2:Boolean = true) : void
      {
         var _loc3_:DisplayObject = null;
         if(param2)
         {
            this.SetVisibilityItemsUI(false,false);
            this.SetVisibilityCategoriesUI(false,false);
            this.SetVisibilityHelpUI(false,false);
         }
         this.SetSelection(-1,0);
         for each(_loc3_ in this.ui_treasures)
         {
            _loc3_.visible = param1;
         }
         if(param1 == true)
         {
            this.uiMode = this.uiMode_treasures;
            this._selectedPage = 1;
            this.SetSelection(-1,0);
            this._itemText = "";
            this._baseText = lang.menu[97];
            this.UpdateItemText();
            this.CommandBack();
         }
      }
      
      public function SetVisibilityHelpUI(param1:Boolean, param2:Boolean = true) : void
      {
         var _loc3_:DisplayObject = null;
         if(param2)
         {
            this.SetVisibilityItemsUI(false,false);
            this.SetVisibilityCategoriesUI(false,false);
            this.SetVisibilityTreasuresUI(false,false);
         }
         this.SetSelection(-1,0);
         for each(_loc3_ in this.ui_help)
         {
            _loc3_.visible = param1;
         }
         if(param1 == true)
         {
            this.uiMode = this.uiMode_help;
            this.SetHelpPageNum();
            this.text_inventory.text = lang.menu[53];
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
         else
         {
            --this.craft_buttons[int(param1)].x;
            --this.craft_buttons[int(param1)].y;
         }
      }
      
      private function SetHelpPageNum() : void
      {
         this.text_pages.text = this.helpScreen._selectedPage + 1 + "/" + this.helpScreen._pages.length;
      }
      
      public function Destroy() : void
      {
         var _loc1_:button = null;
         var _loc2_:button = null;
         var _loc3_:int = 0;
         this.helpScreen.Destroy();
         this._selectedReceipts = null;
         if(this.categories_texts != null)
         {
            _loc3_ = 0;
            while(_loc3_ < this.categories_texts.length)
            {
               removeChild(this.categories_texts[_loc3_],true);
               this.categories_texts[_loc3_] = null;
               _loc3_++;
            }
         }
         this.categories_texts = null;
         if(this.ui_categories != null)
         {
            _loc3_ = 0;
            while(_loc3_ < this.ui_categories.length)
            {
               if(this.ui_categories[_loc3_] is button)
               {
                  (this.ui_categories[_loc3_] as button).Destroy();
                  removeChild(this.ui_categories[_loc3_],true);
                  this.ui_categories[_loc3_] = null;
               }
               else
               {
                  removeChild(this.ui_categories[_loc3_],true);
                  this.ui_categories[_loc3_] = null;
               }
               _loc3_++;
            }
         }
         this.ui_categories = null;
         if(this.ui_items != null)
         {
            while(_loc3_ < this.ui_items.length)
            {
               this.ui_items[_loc3_] = null;
               _loc3_++;
            }
            this.ui_items = null;
         }
         if(this.ui_categories != null)
         {
            while(_loc3_ < this.ui_categories.length)
            {
               this.ui_categories[_loc3_] = null;
               _loc3_++;
            }
            this.ui_categories = null;
         }
         if(this.btn_back != null)
         {
            this.btn_back.Destroy();
            removeChild(this.btn_back,true);
            this.btn_back = null;
         }
         if(this.btn_forward != null)
         {
            this.btn_forward.Destroy();
            removeChild(this.btn_forward,true);
            this.btn_forward = null;
         }
         if(this.btn_return != null)
         {
            this.btn_return.Destroy();
            removeChild(this.btn_return,true);
            this.btn_return = null;
         }
         if(this.text_treas_disc != null)
         {
            removeChild(this.text_treas_disc,true);
            this.text_treas_disc = null;
         }
         if(this.text_recipes != null)
         {
            removeChild(this.text_recipes,true);
            this.text_recipes = null;
         }
         if(this.text_treasures != null)
         {
            removeChild(this.text_treasures,true);
            this.text_treasures = null;
         }
         if(this.text_complite != null)
         {
            removeChild(this.text_complite,true);
            this.text_complite = null;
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
         if(this.text_pages != null)
         {
            removeChild(this.text_pages,true);
            this.text_pages = null;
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
         for each(_loc1_ in this.items_buttons)
         {
            _loc1_.Destroy();
            removeChild(_loc1_,true);
            _loc1_ = null;
         }
         this.items_buttons = null;
         for each(_loc2_ in this.craft_buttons)
         {
            _loc2_.Destroy();
            removeChild(_loc2_,true);
            _loc2_ = null;
         }
         this.craft_buttons = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function CommandBack() : void
      {
         var _loc1_:* = undefined;
         if(this.uiMode == this.uiMode_items)
         {
            this.SetSelection(-1,0);
            if(this._selectedReceipts == null)
            {
               return;
            }
            if(this._selectedPage < 1)
            {
               return;
            }
            --this._selectedPage;
            _loc1_ = this.items_buttons_max * this._selectedPage;
            this.ShowItems(_loc1_);
            this.text_pages.text = this._selectedPage + 1 + "/" + int(Math.floor(this._selectedReceipts.length / this.items_buttons_max) + 1);
         }
         else if(this.uiMode == this.uiMode_treasures)
         {
            this.SetSelection(-1,0);
            if(ResourceTypes.AllTreasuresTypes == null)
            {
               return;
            }
            if(this._selectedPage < 1)
            {
               return;
            }
            --this._selectedPage;
            _loc1_ = this.items_buttons_max * this._selectedPage;
            this.ShowTreasures(_loc1_);
            this.text_pages.text = this._selectedPage + 1 + "/" + int(Math.floor(ResourceTypes.AllTreasuresTypes.length / this.items_buttons_max) + 1);
         }
         else if(this.uiMode == this.uiMode_help)
         {
            if(this.helpScreen._selectedPage > 0)
            {
               this.helpScreen.SetPage(this.helpScreen._selectedPage - 1);
               this.SetHelpPageNum();
            }
         }
      }
      
      public function CommandForward() : void
      {
         var _loc1_:* = undefined;
         if(this.uiMode == this.uiMode_items)
         {
            this.SetSelection(-1,0);
            if(this.items_buttons_max < 1 || this._selectedReceipts == null)
            {
               return;
            }
            if(this._selectedReceipts.length - this.items_buttons_max * (this._selectedPage + 2) <= -this.items_buttons_max)
            {
               return;
            }
            ++this._selectedPage;
            _loc1_ = this.items_buttons_max * this._selectedPage;
            this.ShowItems(_loc1_);
            this.text_pages.text = this._selectedPage + 1 + "/" + int(Math.floor(this._selectedReceipts.length / this.items_buttons_max) + 1);
         }
         else if(this.uiMode == this.uiMode_treasures)
         {
            this.SetSelection(-1,0);
            if(this.items_buttons_max < 1 || ResourceTypes.AllTreasuresTypes == null)
            {
               return;
            }
            if(ResourceTypes.AllTreasuresTypes.length - this.items_buttons_max * (this._selectedPage + 2) <= -this.items_buttons_max)
            {
               return;
            }
            ++this._selectedPage;
            _loc1_ = this.items_buttons_max * this._selectedPage;
            this.ShowTreasures(_loc1_);
            this.text_pages.text = this._selectedPage + 1 + "/" + int(Math.floor(ResourceTypes.AllTreasuresTypes.length / this.items_buttons_max) + 1);
         }
         else if(this.uiMode == this.uiMode_help)
         {
            if(this.helpScreen._selectedPage < this.helpScreen._pages.length - 1)
            {
               this.helpScreen.SetPage(this.helpScreen._selectedPage + 1);
               this.SetHelpPageNum();
            }
         }
      }
      
      private function ShowItems(param1:uint) : void
      {
         if(this._selectedReceipts == null)
         {
            return;
         }
         var _loc2_:Number = 1;
         var _loc3_:int = int(param1);
         while(_loc3_ < param1 + this.items_buttons_max)
         {
            if(this._selectedReceipts.length > _loc3_)
            {
               if(this._selectedReceipts[_loc3_]._visible || this.purchase_unlocked)
               {
                  _loc2_ = 1;
               }
               else
               {
                  _loc2_ = 0.3;
               }
               this.items_buttons[_loc3_ - param1].InsertIcon(this._selectedReceipts[_loc3_]._result_res._texture,true,_loc2_);
               if(Main.isDemo && this._selectedReceipts[_loc3_]._only_in_full_version == true)
               {
                  this.items_buttons[_loc3_ - param1].SetColor(16162462);
               }
               else
               {
                  this.items_buttons[_loc3_ - param1].SetColor(4294967295);
               }
            }
            else
            {
               this.items_buttons[_loc3_ - param1].ClearImageAndText();
            }
            _loc3_++;
         }
      }
      
      private function ShowTreasures(param1:uint) : void
      {
         if(ResourceTypes.AllTreasuresTypes == null)
         {
            return;
         }
         var _loc2_:Number = 1;
         var _loc3_:int = int(param1);
         while(_loc3_ < param1 + this.items_buttons_max)
         {
            if(ResourceTypes.AllTreasuresTypes.length > _loc3_)
            {
               if(ResourceTypes.AllTreasuresTypes[_loc3_]._treasure_founded)
               {
                  _loc2_ = 1;
               }
               else
               {
                  _loc2_ = 0.3;
               }
               this.items_buttons[_loc3_ - param1].InsertIcon(ResourceTypes.AllTreasuresTypes[int(_loc3_)]._texture,true,_loc2_);
               this.items_buttons[_loc3_ - param1].SetColor(4294967295);
            }
            else
            {
               this.items_buttons[_loc3_ - param1].ClearImageAndText();
            }
            _loc3_++;
         }
      }
      
      public function CommandReturn() : void
      {
         this.ClearRecipe();
         this._baseText = lang.menu[15];
         this._itemText = lang.menu[16];
         this.UpdateItemText();
         this.SetVisibilityItemsUI(false);
         this.SetVisibilityCategoriesUI(true);
      }
      
      private function UpdateItemText() : void
      {
         if(this._itemText != "")
         {
            this.text_inventory.text = this._baseText + " > " + this._itemText;
         }
         else
         {
            this.text_inventory.text = this._baseText;
         }
      }
      
      public function CommandCategoryChanged() : void
      {
         this.SetSelection(-1,0);
         this._selectedPage = 1;
         switch(this._selectedCategory)
         {
            case Craft._mode_hand:
               this._selectedReceipts = Craft._receipts_mode_hand;
               this._baseText = lang.menu[17];
               break;
            case Craft._mode_stove:
               this._selectedReceipts = Craft._receipts_mode_stove;
               this._baseText = lang.menu[18];
               break;
            case Craft._mode_workbench:
               this._selectedReceipts = Craft._receipts_mode_workbench;
               this._baseText = lang.menu[19];
               break;
            case Craft._mode_alchemy:
               this._selectedReceipts = Craft._receipts_mode_alchemy;
               this._baseText = lang.menu[20];
               break;
            case Craft._mode_camp:
               this._selectedReceipts = Craft._receipts_mode_camp;
               this._baseText = lang.menu[21];
               break;
            case Craft._mode_anvil:
               this._selectedReceipts = Craft._receipts_mode_anvil;
               this._baseText = lang.menu[22];
         }
         this._itemText = "";
         this.UpdateItemText();
         this.CommandBack();
      }
      
      public function ClearRecipe() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < 9)
         {
            this.craft_buttons[_loc1_].ClearImageAndText();
            this.craft_buttons[_loc1_]._tag = null;
            _loc1_++;
         }
      }
      
      public function ShowReceipt(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(this.uiMode == this.uiMode_treasures)
         {
            if(ResourceTypes.AllTreasuresTypes == null)
            {
               return;
            }
            _loc2_ = param1 + this._selectedPage * this.items_buttons_max;
            if(_loc2_ < 0 || ResourceTypes.AllTreasuresTypes.length <= _loc2_)
            {
               return;
            }
            this.SetSelection(param1,0);
            this._itemText = ResourceTypes.AllTreasuresTypes[_loc2_]._discription;
            this.UpdateItemText();
            return;
         }
         if(this._selectedReceipts == null)
         {
            return;
         }
         _loc2_ = param1 + this._selectedPage * this.items_buttons_max;
         if(_loc2_ < 0 || this._selectedReceipts.length <= _loc2_)
         {
            return;
         }
         this.SetSelection(param1,0);
         this._itemText = this._selectedReceipts[_loc2_]._result_res._discription;
         this.UpdateItemText();
         if(this._selectedReceipts[_loc2_]._visible == false && this.purchase_unlocked == false)
         {
            this.ClearRecipe();
            return;
         }
         if(ResourceTypes.AllResourceTypes == null)
         {
            return;
         }
         var _loc3_:Vector.<ResourceType> = new Vector.<ResourceType>(9,true);
         _loc4_ = 0;
         while(_loc4_ < 9)
         {
            if(this._selectedReceipts[_loc2_]._resource_ids.length > _loc4_)
            {
               if(this._selectedReceipts[_loc2_]._resource_ids[_loc4_] != -1)
               {
                  _loc3_[_loc4_] = ResourceTypes.GetResourceType(this._selectedReceipts[_loc2_]._resource_ids[_loc4_]);
               }
            }
            _loc4_++;
         }
         if(this.craft_buttons == null)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(this.craft_buttons[_loc4_] != null)
            {
               if(_loc3_[_loc4_] != null)
               {
                  this.craft_buttons[_loc4_].InsertIcon(_loc3_[_loc4_]._texture,true);
                  this.craft_buttons[_loc4_]._tag = _loc3_[_loc4_]._discription;
               }
               else
               {
                  this.craft_buttons[_loc4_].ClearImageAndText();
                  this.craft_buttons[_loc4_]._tag = null;
               }
            }
            _loc4_++;
         }
      }
   }
}

