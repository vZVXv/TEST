package ui
{
   import objects.chests.chestsHolder;
   import objects.resources.Craft;
   import objects.resources.CraftReceipt;
   import objects.resources.CraftResult;
   import objects.resources.EquipmentProperties;
   import objects.resources.EquipmentResultProprty;
   import objects.resources.EquipmentType;
   import objects.resources.ResourceEffect;
   import objects.resources.ResourceType;
   import objects.resources.ResourceTypes;
   import objects.resources.ToolType;
   import starling.core.Starling;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.Event;
   import starling.events.TouchEvent;
   import starling.events.TouchPhase;
   import starling.textures.Texture;
   import starling.textures.TextureAtlas;
   import starling.textures.TextureSmoothing;
   import system.Events.*;
   import system.TargetTask;
   import ui.elements.*;
   import visual.Render;
   import visual.screen;
   import world.Managers.TimeManager;
   import world.Universe;
   
   public class game_ui extends Sprite
   {
      
      private static var _texture_black_bg:Texture;
      
      public static const atlas:TextureAtlas = Game.AM.getTextureAtlas("icons_buttons");
      
      public static var _btn_inventory_name:String = "btn_inventory";
      
      public static var _btn_settings_name:String = "btn_settings";
      
      public static var _btn_zoom_name:String = "btn_zoom";
      
      public static var _btn_craftbook_name:String = "btn_craftbook";
      
      public static var _btn_equipment_name:String = "btn_equipment";
      
      public static var _btn_examine_name:String = "btn_examine";
      
      public static var _btn_delete_name:String = "btn_delete";
      
      private var btn_inventory:button;
      
      private var btn_settings:button;
      
      private var btn_zoom:button;
      
      private var btn_craft_book:button;
      
      private var btn_equipment:button;
      
      private var btn_examine:button;
      
      private var btn_delete:button;
      
      private var _difficulty_icon:Image;
      
      private var _compass_arrow:Image;
      
      private var progress_bar_life:progress_bar;
      
      private var progress_bar_food:progress_bar;
      
      private var panel_inventory:panelInventory;
      
      private var panel_craftbook:panelCraftBook;
      
      private var _inventory:inventory;
      
      private var _chests:chestsHolder;
      
      private var QuickBTNs:Vector.<button>;
      
      private var quick_btn_selection:Image;
      
      private var _cursor:cursor;
      
      public var PopUps:PopUpHolder;
      
      public var Notifications:NotificationsHolder;
      
      public var _gameMenu:GameMenu;
      
      public var _map:MapControl;
      
      public var objectiveState:Objective;
      
      private var _black_bg:Image;
      
      private var _timeCircle:TimeCircle;
      
      internal var _notification_food_need:Boolean = true;
      
      internal var _notification_food_lose_hp_need:Boolean = true;
      
      internal var _food:Number = 100;
      
      private var _selected_item_inventory:int = -1;
      
      internal var _mouse_moved:Boolean = false;
      
      private var _prevQuickResID:int = -1;
      
      private var _preQuickSlot:int = -1;
      
      private var _prevInventResID:int = -1;
      
      private var _preInventSlot:int = -1;
      
      internal var sleepLock:LockScreen;
      
      internal var sleepState:int = 0;
      
      internal var moveHold:Number = 0;
      
      internal var moveHoldMax:Number = 3;
      
      internal var HeroLight:uint = 0;
      
      internal var HeroToolEquiped:Boolean = false;
      
      public function game_ui(param1:inventory)
      {
         var _loc5_:button = null;
         super();
         this._inventory = param1;
         this._timeCircle = new TimeCircle();
         addChild(this._timeCircle);
         this._timeCircle.x = screen.width / 2;
         this._timeCircle.y = -this._timeCircle.height / 3 - Main._SHIFT_TOP;
         if(_texture_black_bg == null)
         {
            _texture_black_bg = game_ui.atlas.getTexture("black_dot");
         }
         this._black_bg = new Image(_texture_black_bg);
         this._black_bg.width = screen.width;
         this._black_bg.height = screen.height;
         this._black_bg.x = 0;
         this._black_bg.y = 0;
         this._black_bg.alpha = 0.6;
         this._black_bg.visible = false;
         addChild(this._black_bg);
         var _loc2_:int = Main._SHIFT_LEFT;
         var _loc3_:int = 5;
         var _loc4_:int = screen.height - _loc3_ - 32 - Main._SHIFT_BOTTOM;
         this.btn_settings = new button(button.type_small,button.icon_settings,_btn_settings_name);
         addChild(this.btn_settings);
         this.btn_settings.x = _loc3_ + Main._SHIFT_LEFT;
         this.btn_settings.y = _loc4_ - _loc3_ - this.btn_settings.height;
         this.btn_zoom = new button(button.type_small,button.icon_map,_btn_zoom_name);
         addChild(this.btn_zoom);
         this.btn_zoom.x = _loc3_ + Main._SHIFT_LEFT;
         this.btn_zoom.y = this.btn_settings.y - _loc3_ - this.btn_zoom.height;
         this.btn_inventory = new button(button.type_small,button.icon_inventory,_btn_inventory_name);
         addChild(this.btn_inventory);
         _loc2_ += _loc3_;
         this.btn_inventory.x = _loc2_;
         this.btn_inventory.y = _loc4_;
         _loc2_ += this.btn_inventory.width;
         this.btn_craft_book = new button(button.type_small,button.icon_craft_book,_btn_craftbook_name);
         addChild(this.btn_craft_book);
         _loc2_ += _loc3_;
         this.btn_craft_book.x = _loc2_;
         this.btn_craft_book.y = _loc4_;
         _loc2_ += this.btn_craft_book.width;
         this.btn_equipment = new button(button.type_small,button.icon_equipment,_btn_equipment_name);
         addChild(this.btn_equipment);
         _loc2_ += _loc3_;
         this.btn_equipment.x = _loc2_;
         this.btn_equipment.y = _loc4_;
         _loc2_ += this.btn_equipment.width;
         this.btn_delete = new button(button.type_small,button.icon_delete,_btn_delete_name);
         addChild(this.btn_delete);
         _loc2_ += _loc3_;
         this.btn_delete.x = _loc2_;
         this.btn_delete.y = _loc4_;
         _loc2_ += this.btn_delete.width;
         this.btn_delete.visible = false;
         this.btn_examine = new button(button.type_small,button.icon_examine,_btn_examine_name);
         addChild(this.btn_examine);
         _loc2_ += _loc3_;
         this.btn_examine.x = _loc2_;
         this.btn_examine.y = _loc4_;
         _loc2_ += this.btn_examine.width;
         this.btn_examine.visible = false;
         this.QuickBTNs = new Vector.<button>(5);
         var _loc6_:int = screen.width - _loc3_ - 32 - Main._SHIFT_RIGHT;
         var _loc7_:int = _loc3_ + Main._SHIFT_TOP;
         var _loc8_:int = 0;
         while(_loc8_ < 5)
         {
            _loc5_ = new button(button.type_small,button.icon_none,"quickbtn_" + _loc8_,true);
            addChild(_loc5_);
            _loc5_.x = _loc6_;
            _loc5_.y = _loc7_;
            _loc7_ += _loc5_.height + _loc3_;
            this.QuickBTNs[_loc8_] = _loc5_;
            _loc8_++;
         }
         this.progress_bar_life = new progress_bar(progress_bar.icon_heart,5);
         addChild(this.progress_bar_life);
         this.progress_bar_life.x = _loc3_ + Main._SHIFT_LEFT;
         this.progress_bar_life.y = _loc3_ + Main._SHIFT_TOP;
         this.progress_bar_food = new progress_bar(progress_bar.icon_food,5);
         addChild(this.progress_bar_food);
         this.progress_bar_food.x = _loc3_ + Main._SHIFT_LEFT;
         this.progress_bar_food.y = this.progress_bar_life.height + _loc3_ + Main._SHIFT_TOP;
         this.objectiveState = new Objective(screen.width / 4);
         this.objectiveState.y = this.progress_bar_food.y + this.progress_bar_food.height + _loc3_;
         addChild(this.objectiveState);
         this.quick_btn_selection = new Image(atlas.getTexture("btn_small_selection"));
         this.quick_btn_selection.textureSmoothing = TextureSmoothing.NONE;
         this.quick_btn_selection.x = 1000;
         this.quick_btn_selection.y = 1000;
         this.quick_btn_selection.touchable = false;
         addChild(this.quick_btn_selection);
         this.panel_inventory = new panelInventory();
         addChild(this.panel_inventory);
         this.panel_inventory.y = this.btn_inventory.y - _loc3_ - this.panel_inventory.height;
         this.panel_inventory.x = _loc3_ + Main._SHIFT_LEFT;
         this.panel_inventory.visible = false;
         this.panel_craftbook = new panelCraftBook();
         addChild(this.panel_craftbook);
         this.panel_craftbook.y = this.btn_inventory.y - _loc3_ - this.panel_craftbook.height;
         this.panel_craftbook.x = _loc3_ + Main._SHIFT_LEFT;
         this.panel_craftbook.visible = false;
         this.Notifications = new NotificationsHolder();
         addChild(this.Notifications);
         this.PopUps = new PopUpHolder();
         addChild(this.PopUps);
         this._cursor = new cursor();
         this._cursor.visible = false;
         addChild(this._cursor);
         this._gameMenu = new GameMenu();
         this._gameMenu.visible = false;
         addChild(this._gameMenu);
         Starling.current.stage.addEventListener(Events.BUTTON_START_TOUCH,this.OnButtonStartTouch);
         Starling.current.stage.addEventListener(Events.BUTTON_END_TOUCH,this.OnButtonEndTouch);
         Starling.current.stage.addEventListener(Events.BUTTON_MOVE_TOUCH,this.OnButtonMoveTouch);
         Starling.current.stage.addEventListener(Events.HP_FOOD_CHANGED,this.OnHP_Food_Changed);
         Starling.current.stage.addEventListener(Events.NOTIFICATION_REQUEST,this.OnNotificationRequest);
         Starling.current.stage.addEventListener(Events.NOTIFICATION_ANSWER,this.OnNotificationAnswer);
         Starling.current.stage.addEventListener(Events.FISHING_REQUEST,this.OnFishingRequest);
         Starling.current.stage.addEventListener(Events.OBJECTIVE_CHANGED,this.OnObjectiveChange);
         Starling.current.stage.addEventListener(Events.EQUIPMENT_CHECK,this.OnEquipmentCheck);
         this._black_bg.addEventListener(TouchEvent.TOUCH,this.onTouch);
         this._compass_arrow = new Image(atlas.getTexture("compass_arrow"));
         addChild(this._compass_arrow);
         this._compass_arrow.alpha = 0;
         this._compass_arrow.touchable = false;
         this._compass_arrow.textureSmoothing = TextureSmoothing.NONE;
         this._compass_arrow.pivotX = this._compass_arrow.width / 2;
         this._compass_arrow.pivotY = this._compass_arrow.height + Settings.tile_size;
         this._compass_arrow.x = screen.width / 2 - this._compass_arrow.width / 2;
         this._compass_arrow.y = screen.height / 2;
         this._map = new MapControl();
         addChild(this._map);
      }
      
      public function Unload() : void
      {
         var _loc1_:button = null;
         if(this._timeCircle != null)
         {
            this._timeCircle.Destroy();
         }
         if(this._black_bg != null)
         {
            this._black_bg.removeEventListener(TouchEvent.TOUCH,this.onTouch);
            removeChild(this._black_bg,true);
         }
         if(this._compass_arrow != null)
         {
            removeChild(this._compass_arrow,true);
            this._compass_arrow = null;
         }
         this.progress_bar_life.Destroy();
         this.progress_bar_life = null;
         this.progress_bar_food.Destroy();
         this.progress_bar_food = null;
         for each(_loc1_ in this.QuickBTNs)
         {
            _loc1_.Destroy();
            _loc1_ = null;
         }
         this.QuickBTNs = null;
         this.btn_settings.Destroy();
         this.btn_settings = null;
         this.btn_inventory.Destroy();
         this.btn_inventory = null;
         this.btn_craft_book.Destroy();
         this.btn_craft_book = null;
         this.btn_examine.Destroy();
         this.btn_examine = null;
         this.btn_delete.Destroy();
         this.btn_delete = null;
         this.btn_equipment.Destroy();
         this.btn_equipment = null;
         this.btn_zoom.Destroy();
         this.btn_zoom = null;
         this._cursor.Destroy();
         this._cursor = null;
         this.objectiveState.Destory();
         this.objectiveState = null;
         this.panel_inventory.Destroy();
         this.panel_inventory = null;
         this.panel_craftbook.Destroy();
         this.panel_craftbook = null;
         this.PopUps.Destroy();
         this.PopUps = null;
         this._map.Destroy();
         this._map = null;
         this.Notifications.Destroy();
         this.Notifications = null;
         removeChild(this.quick_btn_selection,true);
         this.quick_btn_selection = null;
         removeEventListeners();
         this._inventory = null;
         this._gameMenu.Destroy();
         this._gameMenu = null;
         this._chests = null;
         Starling.current.stage.removeEventListeners();
      }
      
      public function ShowMap(param1:int, param2:int) : void
      {
         if(this._map != null)
         {
            this._map.Show(param1,param2);
         }
      }
      
      public function SetCompasArrow(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(this._compass_arrow == null)
         {
            return;
         }
         this._compass_arrow.alpha = 2;
         var _loc5_:int = param3 - param1;
         var _loc6_:int = param4 - param2;
         this._compass_arrow.rotation = 2 * Math.PI - Math.atan2(-(param2 - param4),param1 - param3) - Math.PI / 2;
      }
      
      public function ShowSomeHelp() : void
      {
         this.PopUps.Add(this.btn_craft_book.x + this.btn_craft_book.width / 2,this.btn_craft_book.y,0,lang.help[9],5);
      }
      
      private function onTouch(param1:TouchEvent) : void
      {
         param1.stopPropagation();
         if(param1.touches[0].phase == TouchPhase.ENDED)
         {
            if(this.panel_inventory.visible)
            {
               this.OnButtonEndTouch(null,_btn_inventory_name);
            }
            if(this.panel_craftbook.visible)
            {
               this.OnButtonEndTouch(null,_btn_craftbook_name);
            }
         }
      }
      
      private function CalcProgressBarValue(param1:Number, param2:Number, param3:int) : int
      {
         if(param1 == 0)
         {
            return 0;
         }
         return param1 * param3 / param2 + 1;
      }
      
      private function OnObjectiveChange(param1:Event, param2:TargetTask) : *
      {
         this.objectiveState.ChangeObjective(param2);
      }
      
      private function OnEquipmentCheck(param1:Event) : *
      {
         this.HeroLight = 1;
         inventoryItem._redraw_request_global = true;
      }
      
      private function OnFishingRequest(param1:Event, param2:Object) : *
      {
         this.Notifications.ShowZoneBanner();
      }
      
      private function OnNotificationAnswer(param1:Event, param2:NotificationAnswer) : *
      {
         var _loc3_:Array = null;
         if(param2._answer == NotificationAnswer._type_ok)
         {
            _loc3_ = param2._id.split("_");
            if(_loc3_.length > 1 && _loc3_[0] == "UseQuickItemRequest")
            {
               this._inventory.UseQuickItem(-1,param2._id);
               Game.SoundManager.play_animalEat();
            }
            else if(_loc3_.length > 1 && _loc3_[0] == "UseInvItemRequest")
            {
               this._inventory.UseInvItem(-1,param2._id);
               Game.SoundManager.play_animalEat();
            }
            else if(param2._id == "CRAFT")
            {
               this.Craft(true);
               Game.SoundManager.play_quickItem();
            }
         }
      }
      
      private function OnNotificationRequest(param1:Event, param2:NotificationRequest) : *
      {
         var _loc3_:NotificationParams = null;
         if(param2._id == "NoID")
         {
            _loc3_ = new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_no_buttons,param2._text,param2._header,param2._texture,2,param2._id);
         }
         else
         {
            _loc3_ = new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_ok_cancel_buttons,param2._text,param2._header,param2._texture,99999,param2._id);
         }
         this.Notifications.Add(_loc3_);
      }
      
      private function OnHP_Food_Changed(param1:Event, param2:Food_HP_Changed) : *
      {
         var _loc3_:Number = NaN;
         var _loc4_:NotificationParams = null;
         if(param2._type == Food_HP_Changed._type_food)
         {
            if(param2._value == 0 && this._food > 0)
            {
               _loc4_ = new NotificationParams(screen.width / 2,0,screen.width / 3,Notification._type_no_buttons,lang.notifications[2],lang.notifications[5],ResourceTypes.res_Meat._texture,3);
               this.Notifications.Add(_loc4_);
            }
            this._food = param2._value;
            _loc3_ = this.CalcProgressBarValue(param2._value,param2._valueMax,this.progress_bar_food._maxValue);
            this.progress_bar_food.SetValue(_loc3_);
            if(param2._value < param2._valueMax * 0.3 && this._notification_food_need)
            {
               _loc4_ = new NotificationParams(screen.width / 2,0,screen.width / 3,Notification._type_no_buttons,lang.notifications[3],lang.notifications[5],ResourceTypes.res_Meat._texture,3);
               this.Notifications.Add(_loc4_);
               this._notification_food_need = false;
            }
            if(param2._value > param2._valueMax * 0.3)
            {
               this._notification_food_need = true;
            }
            return;
         }
         if(param2._type == Food_HP_Changed._type_hp)
         {
            if(param2._value < param2._valueMax * 0.3 && this._notification_food_lose_hp_need && this._food == 0)
            {
               _loc4_ = new NotificationParams(screen.width / 2,0,screen.width / 3,Notification._type_no_buttons,lang.notifications[4],lang.notifications[5],ResourceTypes.res_Meat._texture,3);
               this.Notifications.Add(_loc4_);
               this._notification_food_lose_hp_need = false;
            }
            if(param2._value > param2._valueMax * 0.3)
            {
               this._notification_food_lose_hp_need = true;
            }
            _loc3_ = this.CalcProgressBarValue(param2._value,param2._valueMax,this.progress_bar_life._maxValue);
            this.progress_bar_life.SetValue(_loc3_);
            return;
         }
      }
      
      private function OnButtonMoveTouch(param1:Event, param2:Object) : *
      {
         if(this._mouse_moved == false)
         {
            this._cursor.visible = true;
         }
         this._mouse_moved = true;
         this._cursor.x = param2.x;
         this._cursor.y = param2.y;
         var _loc3_:int = -1;
         _loc3_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.items_buttons);
         if(_loc3_ >= 0)
         {
            this.panel_inventory.SetSelection(int(_loc3_),0);
         }
         _loc3_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.craft_buttons);
         if(_loc3_ >= 0)
         {
            if(_loc3_ != 9)
            {
               this.panel_inventory.SetSelection(int(_loc3_),1);
            }
         }
         _loc3_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.chest_buttons);
         if(_loc3_ >= 0)
         {
            this.panel_inventory.SetSelection(int(_loc3_),2);
         }
      }
      
      private function OnHover(param1:Event, param2:String) : *
      {
      }
      
      private function OnButtonStartTouch(param1:Event, param2:String) : *
      {
         this._mouse_moved = false;
         var _loc3_:Array = param2.split("_");
         if(_loc3_.length < 2)
         {
            return;
         }
         var _loc4_:int = int(_loc3_[1]);
         switch(_loc3_[0])
         {
            case "inventoryItem":
               if(this._inventory.items[int(_loc4_)]._count > 0)
               {
                  this.panel_inventory.SetSelection(int(_loc4_));
                  this._selected_item_inventory = int(_loc4_);
                  this.panel_inventory.selection.visible = true;
                  this._cursor.SetResource(this._inventory.items[int(_loc4_)]._res_type);
               }
               else
               {
                  this._cursor.UnsetResource();
               }
               this._cursor.x = this.panel_inventory.items_buttons[int(_loc4_)].x + this.panel_inventory.x + 2;
               this._cursor.y = this.panel_inventory.items_buttons[int(_loc4_)].y + this.panel_inventory.y + 2;
               break;
            case "quickbtn":
               if(this._inventory.items_quick[int(_loc4_)]._count > 0)
               {
                  this._cursor.SetResource(this._inventory.items_quick[int(_loc4_)]._res_type);
               }
               else
               {
                  this._cursor.UnsetResource();
               }
               this._cursor.x = this.QuickBTNs[int(_loc4_)].x + this.QuickBTNs[int(_loc4_)]._width / 2;
               this._cursor.y = this.QuickBTNs[int(_loc4_)].y + this.QuickBTNs[int(_loc4_)]._height / 2;
               this.ResetSelection();
               break;
            case "craftItem":
               if(this._inventory.items_craft[int(_loc4_)]._count > 0)
               {
                  this.panel_inventory.selection.visible = true;
                  this._cursor.SetResource(this._inventory.items_craft[int(_loc4_)]._res_type);
               }
               else
               {
                  this._cursor.UnsetResource();
               }
               this.ResetSelection();
               break;
            case "chestItem":
               if(this._chests._chest_active._items[_loc4_] != null && this._chests._chest_active._items[_loc4_]._count > 0)
               {
                  this.panel_inventory.selection.visible = true;
                  this._cursor.SetResource(this._chests._chest_active._items[_loc4_]._res_type);
               }
               break;
            case "equipItem":
               if(this._inventory.items_equip[int(_loc4_)]._count > 0)
               {
                  this.panel_inventory.selection.visible = true;
                  this._cursor.SetResource(this._inventory.items_equip[int(_loc4_)]._res_type);
               }
               else
               {
                  this._cursor.UnsetResource();
               }
               this.ResetSelection();
               break;
            default:
               this._cursor.UnsetResource();
         }
      }
      
      private function CheckHover(param1:int, param2:int, param3:Vector.<button>) : int
      {
         var _loc4_:Boolean = false;
         var _loc5_:int = int(param3.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            if(param3[_loc6_].x < param1 && param3[_loc6_].x + param3[_loc6_]._width > param1 && param3[_loc6_].y < param2 && param3[_loc6_].y + param3[_loc6_]._height > param2 && param3[_loc6_].visible == true)
            {
               _loc4_ = true;
               break;
            }
            _loc6_++;
         }
         if(_loc4_)
         {
            return _loc6_;
         }
         return -1;
      }
      
      private function PreCraft() : void
      {
         var _loc1_:CraftResult = this._inventory.TryCraft();
         this._inventory.SetCrafted(_loc1_,true);
         this.ResetSelection();
      }
      
      private function Craft(param1:Boolean = false) : CraftResult
      {
         var _loc3_:NotificationParams = null;
         var _loc2_:CraftResult = this._inventory.TryCraft();
         if(_loc2_ == null)
         {
            return null;
         }
         if(Main.isDemo)
         {
            if(_loc2_._recipe._only_in_full_version)
            {
               _loc3_ = new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_no_buttons,lang.menu[103],lang.menu[103]);
               this.Notifications.Add(_loc3_);
               return null;
            }
         }
         if(_loc2_._recipe._CraftTime > 0 && param1 == false)
         {
            _loc3_ = new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_cancel_button,lang.notifications[11],lang.notifications[10],ResourceTypes.tool_Hammer_wood._texture,_loc2_._recipe._CraftTime,"CRAFT");
            this.Notifications.Add(_loc3_);
            return null;
         }
         if(_loc2_ != null)
         {
            this._inventory.SetCrafted(_loc2_,false);
            this._inventory.RemoveForCraft();
            this._inventory.CheckCraftItems();
            if(_loc2_._recipe._visible == false)
            {
               _loc2_._recipe._visible = true;
               this.NotificateNewRecipe(_loc2_._recipe);
               if(this.panel_craftbook != null)
               {
                  this.panel_craftbook.CommandReturn();
               }
            }
            Universe.instance.objectives.CheckCraftItem(_loc2_._resource);
         }
         this.ResetSelection();
         return _loc2_;
      }
      
      public function NotificateNewRecipe(param1:CraftReceipt) : void
      {
         var _loc2_:String = lang.notifications[6] + param1._result_res._discription;
         var _loc3_:NotificationParams = new NotificationParams(screen.width / 2,0,screen.width / 3,Notification._type_no_buttons,_loc2_,lang.notifications[7],param1._result_res._texture,2);
         this.Notifications.Add(_loc3_);
      }
      
      public function ResetSelection() : void
      {
         this._selected_item_inventory = -1;
         if(this.panel_inventory != null)
         {
            this.panel_inventory.selection.x = 1000;
         }
      }
      
      private function HideInventoryPanel() : void
      {
         this._black_bg.visible = false;
         this.panel_inventory.visible = false;
         this.btn_examine.visible = false;
         this.btn_delete.visible = false;
      }
      
      private function HideCraftBookPanel() : void
      {
         this._black_bg.visible = false;
         this.panel_craftbook.visible = false;
      }
      
      public function OpenChestInventory(param1:chestsHolder) : void
      {
         this.OnButtonEndTouch(null,_btn_inventory_name);
         this.panel_inventory.SetChestVisible();
         this.panel_inventory.text_craft.text = lang.menu[54];
         this.panel_inventory.text_craft.format.color = 4294967295;
         this.panel_inventory.SetBG(this.panel_inventory.bg_craft_workbench_name);
         this._chests = param1;
      }
      
      public function OpenInventory() : void
      {
         this.OnButtonEndTouch(null,_btn_inventory_name);
      }
      
      private function SetCraftHeader(param1:String = "", param2:uint = 0) : void
      {
         if(param1 == "")
         {
            if(this.panel_inventory != null && this._inventory != null)
            {
               switch(this._inventory._craftMode)
               {
                  case objects.resources.Craft._mode_hand:
                     this.panel_inventory.text_craft.text = lang.menu[25] + " (" + lang.menu[17] + ")";
                     this.panel_inventory.text_craft.format.color = 4283782485;
                     this.panel_inventory.SetBG(this.panel_inventory.bg_craft_hands_name);
                     break;
                  case objects.resources.Craft._mode_workbench:
                     this.panel_inventory.text_craft.text = lang.menu[25] + " (" + lang.menu[19] + ")";
                     this.panel_inventory.text_craft.format.color = 4294967295;
                     this.panel_inventory.SetBG(this.panel_inventory.bg_craft_workbench_name);
                     break;
                  case objects.resources.Craft._mode_stove:
                     this.panel_inventory.text_craft.text = lang.menu[25] + " (" + lang.menu[18] + ")";
                     this.panel_inventory.text_craft.format.color = 4294967295;
                     this.panel_inventory.SetBG(this.panel_inventory.bg_craft_stove_name);
                     break;
                  case objects.resources.Craft._mode_alchemy:
                     this.panel_inventory.text_craft.text = lang.menu[25] + " (" + lang.menu[20] + ")";
                     this.panel_inventory.text_craft.format.color = 4281545523;
                     this.panel_inventory.SetBG(this.panel_inventory.bg_craft_cookingtable_name);
                     break;
                  case objects.resources.Craft._mode_camp:
                     this.panel_inventory.text_craft.text = lang.menu[25] + " (" + lang.menu[21] + ")";
                     this.panel_inventory.text_craft.format.color = 4279308561;
                     this.panel_inventory.SetBG(this.panel_inventory.bg_craft_campfire_name);
                     break;
                  case objects.resources.Craft._mode_anvil:
                     this.panel_inventory.text_craft.text = lang.menu[25] + " (" + lang.menu[22] + ")";
                     this.panel_inventory.text_craft.format.color = 4280427042;
                     this.panel_inventory.SetBG(this.panel_inventory.bg_craft_anvil_name);
               }
            }
         }
         else
         {
            this.panel_inventory.text_craft.text = param1;
            this.panel_inventory.text_craft.format.color = param2;
         }
      }
      
      private function CollectCraftedItems() : void
      {
         var _loc1_:DropInventoryItem = null;
         this._inventory.CollectCrafted();
         if(this._inventory.items_craft[this._inventory._items_craft_count - 1]._count > 0)
         {
            _loc1_ = new DropInventoryItem(this._inventory.items_craft[this._inventory._items_craft_count - 1]._res_type,this._inventory.items_craft[this._inventory._items_craft_count - 1]._count,this._inventory.items_craft[this._inventory._items_craft_count - 1]._durability,false,this._inventory.items_craft[this._inventory._items_craft_count - 1]._seed);
            dispatchEventWith(Events.DROP_INVENTORY_ITEM,true,_loc1_);
            this._inventory.items_craft[this._inventory._items_craft_count - 1].Drop();
            Game.SoundManager.play_quickItem();
         }
      }
      
      private function OnButtonEndTouch(param1:Event, param2:String) : void
      {
         var _loc6_:CraftResult = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:DropInventoryItem = null;
         var _loc10_:Boolean = false;
         var _loc11_:EquipmentProperties = null;
         var _loc12_:Vector.<EquipmentResultProprty> = null;
         var _loc13_:EquipmentResultProprty = null;
         var _loc14_:ResourceType = null;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         this._cursor.visible = false;
         this.panel_inventory.selection.visible = false;
         switch(param2)
         {
            case _btn_inventory_name:
               if(param1 != null)
               {
                  this.PreCraft();
               }
               this.HideCraftBookPanel();
               this.panel_inventory.SetCraftVisible();
               if(this.panel_inventory._inventoryMode == panelInventory._inventory_mode_craft || this.panel_inventory._inventoryMode == 0)
               {
                  this.panel_inventory.visible = !this.panel_inventory.visible;
               }
               if(this.panel_inventory.visible == false)
               {
                  this.panel_inventory._inventoryMode = 0;
               }
               else
               {
                  this.panel_inventory._inventoryMode = panelInventory._inventory_mode_craft;
               }
               this._black_bg.visible = this.panel_inventory.visible;
               this.btn_examine.visible = this.panel_inventory.visible;
               this.btn_delete.visible = this.panel_inventory.visible;
               this.panel_inventory.SetSelection(-1);
               Game.SoundManager.play_inventory();
               if(this.panel_inventory.visible == false || param1 != null)
               {
                  this.CollectCraftedItems();
               }
               if(this.panel_inventory.visible)
               {
                  Render._paused_menu = true;
               }
               else
               {
                  Render._paused_menu = false;
               }
               if(param1 != null)
               {
                  if(this._inventory != null)
                  {
                     this._inventory._craftMode = 0;
                  }
               }
               this.SetCraftHeader();
               return;
            case _btn_equipment_name:
               this.panel_inventory.SetBG(this.panel_inventory.bg_craft_hands_name);
               Game.SoundManager.play_inventory();
               if(this.panel_inventory._inventoryMode == panelInventory._inventory_mode_equip)
               {
                  this.panel_inventory.SetStatsVisible();
                  this.panel_inventory._inventoryMode = panelInventory._inventory_mode_equip2;
                  return;
               }
               if(this.panel_inventory._inventoryMode == panelInventory._inventory_mode_equip2)
               {
                  this.panel_inventory._inventoryMode = panelInventory._inventory_mode_equip;
               }
               this.HideCraftBookPanel();
               this.panel_inventory.SetEquipVisible();
               if(this.panel_inventory._inventoryMode == panelInventory._inventory_mode_equip)
               {
                  this.panel_inventory.visible = false;
               }
               else
               {
                  this.panel_inventory.visible = true;
               }
               if(this.panel_inventory.visible == false)
               {
                  this.panel_inventory._inventoryMode = 0;
               }
               else
               {
                  this.panel_inventory._inventoryMode = panelInventory._inventory_mode_equip;
               }
               this._black_bg.visible = this.panel_inventory.visible;
               this.btn_examine.visible = this.panel_inventory.visible;
               this.btn_delete.visible = this.panel_inventory.visible;
               if(this.panel_inventory.visible)
               {
                  Render._paused_menu = true;
               }
               else
               {
                  Render._paused_menu = false;
               }
               this.panel_inventory.SetSelection(-1);
               this.SetCraftHeader(lang.menu[58],3355443);
               break;
            case _btn_craftbook_name:
               Game.SoundManager.play_open_book();
               this.HideInventoryPanel();
               this.panel_craftbook.visible = !this.panel_craftbook.visible;
               this._black_bg.visible = this.panel_craftbook.visible;
               this.panel_craftbook.SetSelection(-1);
               if(this.panel_craftbook.visible)
               {
                  Render._paused_menu = true;
               }
               else
               {
                  Render._paused_menu = false;
               }
               return;
            case "do_craft":
               _loc6_ = this.Craft();
               return;
            case _btn_examine_name:
               if(this._selected_item_inventory < 0)
               {
                  return;
               }
               if(this._inventory.items[this._selected_item_inventory]._count < 1)
               {
                  return;
               }
               if(this._selected_item_inventory < 0 || this._selected_item_inventory >= this._inventory.items.length || this.panel_inventory.visible == false)
               {
                  return;
               }
               _loc7_ = 0;
               _loc8_ = this._inventory.items[this._selected_item_inventory]._res_type._discription;
               if(this._inventory.items[this._selected_item_inventory]._res_type._equipmentType != EquipmentType.NOT_EQUIPMENT)
               {
                  _loc11_ = this._inventory.items[this._selected_item_inventory]._res_type._equipmentProperties;
                  _loc12_ = _loc11_.getRandom(this._inventory.items[this._selected_item_inventory]._seed);
                  for each(_loc13_ in _loc12_)
                  {
                     _loc8_ += "/n" + _loc13_._type._name + ": " + _loc13_._value;
                  }
               }
               this.PopUps.Add(this.panel_inventory.items_buttons[this._selected_item_inventory].x + this.panel_inventory.x + this.panel_inventory.items_buttons[this._selected_item_inventory].width / 2,this.panel_inventory.items_buttons[this._selected_item_inventory].y + this.panel_inventory.y + this.panel_inventory.items_buttons[this._selected_item_inventory].height / 2,_loc7_,_loc8_);
               Game.SoundManager.play_quickItem();
               return;
            case _btn_delete_name:
               if(this._selected_item_inventory < 0)
               {
                  return;
               }
               if(this._inventory.items[this._selected_item_inventory]._count < 1)
               {
                  return;
               }
               if(this._selected_item_inventory < 0 || this._selected_item_inventory >= this._inventory.items.length || this.panel_inventory.visible == false)
               {
                  return;
               }
               _loc9_ = new DropInventoryItem(this._inventory.items[this._selected_item_inventory]._res_type,this._inventory.items[this._selected_item_inventory]._count,this._inventory.items[this._selected_item_inventory]._durability,true,this._inventory.items[this._selected_item_inventory]._seed);
               dispatchEventWith(Events.DROP_INVENTORY_ITEM,true,_loc9_);
               this._inventory.items[this._selected_item_inventory].Drop();
               Game.SoundManager.play_quickItem();
               Game.SoundManager.play_inventory();
               break;
            case _btn_settings_name:
               if(this._gameMenu != null)
               {
                  this._gameMenu.SHOW();
                  Game.SoundManager.play_inventory();
               }
               break;
            case _btn_zoom_name:
               dispatchEventWith(Events.RENDER_ZOOM_MAP,true,null);
               break;
            case panelCraftBook._btn_craftbook_back_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.CommandBack();
               }
               return;
            case panelCraftBook._btn_craftbook_forward_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.CommandForward();
               }
               return;
            case panelCraftBook._btn_craftbook_return_name:
               if(this.panel_craftbook != null)
               {
                  this.panel_craftbook.CommandReturn();
               }
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.SetVisibilityCategoriesUI(true);
               }
               return;
            case panelCraftBook._btn_craftbook_cat_alchemy_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.SetVisibilityItemsUI(true);
                  this.panel_craftbook._selectedCategory = objects.resources.Craft._mode_alchemy;
               }
               return;
            case panelCraftBook._btn_craftbook_cat_campfire_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.SetVisibilityItemsUI(true);
                  this.panel_craftbook._selectedCategory = objects.resources.Craft._mode_camp;
               }
               return;
            case panelCraftBook._btn_craftbook_cat_anvil_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.SetVisibilityItemsUI(true);
                  this.panel_craftbook._selectedCategory = objects.resources.Craft._mode_anvil;
               }
               return;
            case panelCraftBook._btn_craftbook_cat_stove_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.SetVisibilityItemsUI(true);
                  this.panel_craftbook._selectedCategory = objects.resources.Craft._mode_stove;
               }
               return;
            case panelCraftBook._btn_craftbook_cat_barehand_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.SetVisibilityItemsUI(true);
                  this.panel_craftbook._selectedCategory = objects.resources.Craft._mode_hand;
               }
               return;
            case panelCraftBook._btn_craftbook_cat_workbench_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.SetVisibilityItemsUI(true);
                  this.panel_craftbook._selectedCategory = objects.resources.Craft._mode_workbench;
               }
               return;
            case panelCraftBook._btn_craftbook_cat_HELP_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.SetVisibilityHelpUI(true);
               }
               break;
            case panelCraftBook._btn_craftbook_cat_Treasures_name:
               if(this.panel_craftbook != null)
               {
                  Game.SoundManager.play_open_book();
                  this.panel_craftbook.SetVisibilityTreasuresUI(true);
               }
               break;
            case GameMenu._btn_exit_name:
               if(Universe.instance == null)
               {
                  return;
               }
               Universe.instance.Unload();
               break;
            case GameMenu._btn_save_name:
               if(this.progress_bar_life._value > 0)
               {
                  if(Universe.instance == null)
                  {
                     return;
                  }
                  Universe.instance.SaveUniverse();
                  this.Notifications.Add(new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_no_buttons,lang.notifications[17],"",null,2));
                  Game.SoundManager.play_inventory();
               }
               else
               {
                  this.Notifications.Add(new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_no_buttons,lang.notifications[18],"",null,2));
               }
               this._gameMenu.HIDE();
               break;
            case "CatchBTN":
               _loc10_ = this.Notifications.HideZoneBanner();
               dispatchEventWith(Events.FISHING_ANSWER,true,_loc10_);
         }
         var _loc3_:Array = param2.split("_");
         var _loc4_:int = int(_loc3_[1]);
         var _loc5_:int = -1;
         if(_loc3_.length < 2)
         {
            return;
         }
         switch(_loc3_[0])
         {
            case "equipItem":
               if(this._mouse_moved)
               {
                  if(_loc4_ > -1)
                  {
                     _loc5_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.items_buttons);
                     if(_loc5_ != -1)
                     {
                        if(this._inventory.PutIn(this._inventory.items_equip[_loc4_],_loc5_))
                        {
                           this._inventory.RemoveFromEquip(_loc4_);
                           Game.SoundManager.play_quickItem();
                        }
                     }
                  }
               }
               else if(_loc4_ > -1)
               {
                  if(this._inventory.PutIn(this._inventory.items_equip[_loc4_]))
                  {
                     this._inventory.RemoveFromEquip(_loc4_);
                     Game.SoundManager.play_quickItem();
                  }
               }
               break;
            case "inventoryItem":
               if(this._mouse_moved && (_loc5_ = this.CheckHover(this._cursor.x,this._cursor.y,this.QuickBTNs)) >= 0)
               {
                  this._prevInventResID = -1;
                  this._preInventSlot = -1;
                  if(_loc4_ > -1)
                  {
                     this._inventory.SetQuick(int(_loc4_),_loc5_);
                     Game.SoundManager.play_quickItem();
                     if(this._inventory.selected_quick >= 0 && this._inventory.selected_quick == _loc5_)
                     {
                        if(this._inventory.items_quick[_loc5_]._count > 0)
                        {
                           dispatchEventWith(Events.SET_HERO_ITEM,true,_loc5_);
                           this.HeroToolEquiped = true;
                        }
                     }
                  }
               }
               else if(this._mouse_moved && (_loc5_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.items_buttons)) >= 0)
               {
                  this._prevInventResID = -1;
                  this._preInventSlot = -1;
                  if(!(_loc4_ > -1 && _loc5_ != int(_loc4_)))
                  {
                     this.panel_inventory.selection.visible = true;
                     return;
                  }
                  this._inventory.SwapInInventory(_loc5_,int(_loc4_));
                  this.panel_inventory.selection.x = 1000;
                  this.panel_inventory.selection.y = 1000;
                  Game.SoundManager.play_quickItem();
               }
               else if(this._mouse_moved && (_loc5_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.craft_buttons)) >= 0)
               {
                  this._prevInventResID = -1;
                  this._preInventSlot = -1;
                  if(_loc4_ > -1 && _loc5_ < 9)
                  {
                     this._inventory.SetCraft(int(_loc4_),_loc5_);
                     this.PreCraft();
                     Game.SoundManager.play_quickItem();
                  }
               }
               else if(this._mouse_moved && (_loc5_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.equip_buttons)) >= 0)
               {
                  this._prevInventResID = -1;
                  this._preInventSlot = -1;
                  if(_loc4_ > -1)
                  {
                     if(this._inventory.items[_loc4_]._count <= 0)
                     {
                        return;
                     }
                     _loc14_ = this._inventory.items[_loc4_]._res_type;
                     if(_loc14_._equipmentType == EquipmentType.NOT_EQUIPMENT)
                     {
                        return;
                     }
                     if(_loc14_._equipmentType == EquipmentType.HAT && _loc5_ != 0)
                     {
                        return;
                     }
                     if(_loc14_._equipmentType == EquipmentType.ARMOR && _loc5_ != 1)
                     {
                        return;
                     }
                     if(_loc14_._equipmentType == EquipmentType.RING && _loc5_ != 2 && _loc5_ != 3)
                     {
                        return;
                     }
                     if(this._inventory.SetEquip(int(_loc4_),_loc5_))
                     {
                        Game.SoundManager.play_quickItem();
                     }
                  }
               }
               else if(this._mouse_moved && (_loc5_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.chest_buttons)) >= 0)
               {
                  this._prevInventResID = -1;
                  this._preInventSlot = -1;
                  if(_loc4_ > -1 && _loc5_ < 12)
                  {
                     if(this._chests._chest_active.PutIn(this._inventory.items[_loc4_],_loc5_))
                     {
                        _loc15_ = 0;
                        while(_loc15_ < this._inventory._items_craft_count)
                        {
                           if(this._inventory.items_craft[int(_loc15_)]._id == this._inventory.items[_loc4_]._id)
                           {
                              this._inventory.RemoveFromCraft(int(_loc15_));
                           }
                           _loc15_++;
                        }
                        _loc15_ = 0;
                        while(_loc15_ < this._inventory._items_quick_count)
                        {
                           if(this._inventory.items_quick[int(_loc15_)]._id == this._inventory.items[_loc4_]._id)
                           {
                              this._inventory.RemoveFromQuick(int(_loc15_));
                           }
                           _loc15_++;
                        }
                        this._inventory.RemoveFromInventoryComplete(_loc4_);
                        Game.SoundManager.play_quickItem();
                     }
                  }
               }
               else if(this._mouse_moved)
               {
                  this._prevInventResID = -1;
                  this._preInventSlot = -1;
                  this.ResetSelection();
                  return;
               }
               if(this._prevInventResID == this._inventory.items[_loc4_]._res_type._id && this._preInventSlot == _loc4_)
               {
                  this._prevInventResID = -1;
                  this._preInventSlot = -1;
                  this._inventory.UseInvItem(_loc4_);
                  break;
               }
               this._prevInventResID = this._inventory.items[_loc4_]._res_type._id;
               this._preInventSlot = _loc4_;
               this.panel_inventory.selection.visible = true;
               return;
            case "chestItem":
               if(this._mouse_moved)
               {
                  _loc5_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.items_buttons);
                  if(_loc5_ >= 0)
                  {
                     if(this._chests._chest_active._items[_loc4_] == null || this._chests._chest_active._items[_loc4_]._count < 1)
                     {
                        return;
                     }
                     if(this._inventory.PutIn(this._chests._chest_active._items[_loc4_],_loc5_))
                     {
                        this._chests._chest_active._items[_loc4_] = null;
                     }
                     Game.SoundManager.play_quickItem();
                  }
               }
               break;
            case "craftItem":
               if(this._mouse_moved)
               {
                  if(_loc4_ != 9)
                  {
                     _loc5_ = this.CheckHover(this._cursor.x - this.panel_inventory.x,this._cursor.y - this.panel_inventory.y,this.panel_inventory.craft_buttons);
                     if(_loc5_ >= 0)
                     {
                        if(_loc5_ != int(_loc4_) && _loc5_ != 9)
                        {
                           this._inventory.SwapInCraft(_loc5_,int(_loc4_));
                           this.PreCraft();
                           Game.SoundManager.play_quickItem();
                        }
                        else if(_loc5_ == int(_loc4_))
                        {
                           this._inventory.RemoveFromCraft(_loc4_);
                           this.PreCraft();
                           Game.SoundManager.play_quickItem();
                        }
                     }
                     else
                     {
                        this._inventory.RemoveFromCraft(_loc4_);
                        this.PreCraft();
                        Game.SoundManager.play_quickItem();
                     }
                  }
                  else
                  {
                     this._inventory.CollectCrafted();
                     this.PreCraft();
                     Game.SoundManager.play_quickItem();
                  }
               }
               else if(_loc4_ != 9)
               {
                  this._inventory.RemoveFromCraft(_loc4_);
                  this.PreCraft();
                  Game.SoundManager.play_quickItem();
               }
               else
               {
                  this._inventory.CollectCrafted();
                  this.PreCraft();
                  Game.SoundManager.play_quickItem();
               }
               break;
            case "quickbtn":
               _loc5_ = this.CheckHover(this._cursor.x,this._cursor.y,this.QuickBTNs);
               if(_loc5_ >= 0)
               {
                  Game.SoundManager.play_quickItem();
                  if(_loc5_ == _loc4_)
                  {
                     if(this._inventory.items_quick[_loc4_]._count > 0)
                     {
                        dispatchEventWith(Events.SET_HERO_ITEM,true,_loc4_);
                        this.HeroToolEquiped = true;
                        if(this._prevQuickResID == this._inventory.items_quick[_loc4_]._res_type._id && this._preQuickSlot == _loc4_)
                        {
                           this._prevQuickResID = -1;
                           this._preQuickSlot = -1;
                           if(this._inventory.items_quick[_loc4_]._res_type._id == ResourceTypes.resource_compass._id)
                           {
                              dispatchEventWith(Events.USE_COMPASS,true,null);
                           }
                           else if(this._inventory.items_quick[_loc4_]._res_type._id == ResourceTypes.resource_map._id)
                           {
                              dispatchEventWith(Events.USE_MAP,true,null);
                           }
                           else
                           {
                              this._inventory.UseQuickItem(_loc4_);
                           }
                        }
                        this._prevQuickResID = this._inventory.items_quick[_loc4_]._res_type._id;
                        this._preQuickSlot = _loc4_;
                     }
                     else
                     {
                        this.HeroToolEquiped = false;
                        dispatchEventWith(Events.HERO_PULL_OFF_TOOL,true,null);
                     }
                     this.quick_btn_selection.x = this.QuickBTNs[_loc4_].x;
                     this.quick_btn_selection.y = this.QuickBTNs[_loc4_].y;
                     this._inventory.selected_quick = _loc4_;
                  }
                  else if(this._mouse_moved && this._inventory.items_quick[_loc4_]._count > 0)
                  {
                     this._inventory.SwapInQuick(_loc5_,int(_loc4_));
                     dispatchEventWith(Events.SET_HERO_ITEM,true,_loc5_);
                     this.quick_btn_selection.x = this.QuickBTNs[_loc5_].x;
                     this.quick_btn_selection.y = this.QuickBTNs[_loc5_].y;
                     this._inventory.selected_quick = _loc5_;
                     Game.SoundManager.play_quickItem();
                  }
               }
               else if(this._mouse_moved)
               {
                  this._inventory.RemoveFromQuick(_loc4_);
                  Game.SoundManager.play_quickItem();
               }
               break;
            case "ItemReceipts":
               if(this.panel_craftbook != null)
               {
                  this.panel_craftbook.ShowReceipt(_loc4_);
               }
               break;
            case "craftReceiptItem":
               if(this.panel_craftbook != null)
               {
                  if(this.panel_craftbook.craft_buttons[_loc4_]._tag != null)
                  {
                     _loc16_ = this.panel_craftbook.craft_buttons[_loc4_]._tag as String;
                     this.panel_craftbook.SetSelection(_loc4_,1);
                     this.PopUps.Add(this.panel_craftbook.craft_buttons[_loc4_].x + this.panel_craftbook.x + this.panel_craftbook.craft_buttons[_loc4_].width / 2,this.panel_craftbook.craft_buttons[_loc4_].y + this.panel_craftbook.y + this.panel_craftbook.items_buttons[_loc4_].height / 2,1,_loc16_);
                  }
               }
         }
         this.ResetSelection();
      }
      
      private function OnSlotUpdate(param1:Event, param2:int) : *
      {
         if(this._inventory.items[param2] == null)
         {
            return;
         }
         var _loc3_:String = this._inventory.items[param2]._count.toString();
         this.panel_inventory.items_buttons[param2].InsertIcon(this._inventory.items[param2]._res_type._texture,false);
         this.panel_inventory.items_buttons[param2].SetText(_loc3_,true);
      }
      
      public function LockToSleep(param1:String, param2:Boolean = false) : void
      {
         this.sleepLock = new LockScreen(param1);
         this.sleepLock.alpha = 0;
         this.sleepState = 1;
         if(param2)
         {
            this.sleepLock.alpha = 1;
            this.sleepState = 2;
         }
         addChild(this.sleepLock);
      }
      
      public function Update(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:uint = 0;
         var _loc5_:Vector.<String> = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(this.sleepState != 0)
         {
            if(this.sleepState == 1)
            {
               this.sleepLock.alpha += param1 / 2;
               if(this.sleepLock.alpha >= 1)
               {
                  this.sleepState = 2;
                  TimeManager.SetTime(7);
                  Starling.current.stage.dispatchEventWith(Events.RESOURCE_EFFECT_ADD_REQUEST,true,new ResourceEffect(ResourceEffect._e_hp,15,0));
                  Starling.current.stage.dispatchEventWith(Events.RESOURCE_EFFECT_ADD_REQUEST,true,new ResourceEffect(ResourceEffect._e_food,-30,0));
               }
            }
            else if(this.sleepState == 2)
            {
               this.sleepLock.alpha -= param1;
               if(this.sleepLock.alpha <= 0)
               {
                  this.sleepState = 0;
                  this.sleepLock.Destroy();
                  this.sleepLock = null;
               }
            }
         }
         this.PopUps.Update(param1);
         this.Notifications.Update(param1);
         this.objectiveState.Update(param1);
         if(inventoryItem._redraw_request_global)
         {
            _loc2_ = 0;
            _loc3_ = 0;
            _loc4_ = 0;
            _loc2_ = 0;
            while(_loc2_ < this._inventory._items_quick_count)
            {
               if(this._inventory.items_quick[_loc2_]._count > 0 && this._inventory.items_quick[_loc2_]._res_type._light > 0 && _loc4_ == 0)
               {
                  _loc4_ = this._inventory.items_quick[_loc2_]._res_type._light;
               }
               if(this._inventory.items_quick[_loc2_]._redraw_request)
               {
                  if(this._inventory.items_quick[_loc2_]._count > 0)
                  {
                     this.QuickBTNs[_loc2_].InsertIcon(this._inventory.items_quick[_loc2_]._res_type._texture,false);
                     this.QuickBTNs[_loc2_].SetText(this._inventory.items_quick[_loc2_]._count.toString(),true);
                     if(this._inventory.items_quick[_loc2_]._res_type._toolType != ToolType.NOT_A_TOOL)
                     {
                        this.QuickBTNs[_loc2_].SetDurability(this._inventory.items_quick[_loc2_]._durability,this._inventory.items_quick[_loc2_]._res_type._tool_durability);
                     }
                     else
                     {
                        this.QuickBTNs[_loc2_].SetDurability(-1,100);
                     }
                  }
                  else
                  {
                     this.QuickBTNs[_loc2_].ClearImageAndText();
                     this.QuickBTNs[_loc2_].SetDurability(-1,100);
                  }
               }
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < this._inventory._items_equip_count)
            {
               if(this._inventory.items_equip[_loc2_]._redraw_request)
               {
                  if(this._inventory.items_equip[_loc2_]._count > 0)
                  {
                     this.panel_inventory.equip_buttons[_loc2_].InsertIcon(this._inventory.items_equip[_loc2_]._res_type._texture,false);
                     this.panel_inventory.equip_buttons[_loc2_].SetText(this._inventory.items_equip[_loc2_]._count.toString(),true);
                     if(this._inventory.items_equip[_loc2_]._res_type._toolType != ToolType.NOT_A_TOOL)
                     {
                        this.panel_inventory.equip_buttons[_loc2_].SetDurability(this._inventory.items_equip[_loc2_]._durability,this._inventory.items_equip[_loc2_]._res_type._tool_durability);
                     }
                     else
                     {
                        this.panel_inventory.equip_buttons[_loc2_].SetDurability(-1,100);
                     }
                  }
                  else
                  {
                     this.panel_inventory.equip_buttons[_loc2_].ClearImageAndText();
                     this.panel_inventory.equip_buttons[_loc2_].SetDurability(-1,100);
                     this.panel_inventory.SetDefaultIconEquipment(_loc2_);
                  }
               }
               _loc2_++;
            }
            if(this._chests != null && this._chests._chest_active != null)
            {
               _loc2_ = 0;
               while(_loc2_ < 12)
               {
                  if(this._chests._chest_active._items[_loc2_] == null)
                  {
                     this.panel_inventory.chest_buttons[_loc2_].ClearImageAndText();
                  }
                  else if(this._chests._chest_active._items[_loc2_]._redraw_request)
                  {
                     if(this._chests._chest_active._items[_loc2_]._count > 0 || this._chests._chest_active._items[_loc2_]._count < 0)
                     {
                        this.panel_inventory.chest_buttons[_loc2_].InsertIcon(this._chests._chest_active._items[_loc2_]._res_type._texture,false);
                        this.panel_inventory.chest_buttons[_loc2_].SetText(this._chests._chest_active._items[_loc2_]._count.toString(),true);
                     }
                     else
                     {
                        this.panel_inventory.chest_buttons[_loc2_].ClearImageAndText();
                     }
                  }
                  _loc2_++;
               }
            }
            _loc2_ = 0;
            while(_loc2_ < this._inventory._items_craft_count)
            {
               if(this._inventory.items_craft[_loc2_]._redraw_request)
               {
                  if(this._inventory.items_craft[_loc2_]._count > 0 || this._inventory.items_craft[_loc2_]._count < 0)
                  {
                     if(this._inventory.items_craft[_loc2_]._count < 0)
                     {
                        _loc3_ = 0.6;
                     }
                     else
                     {
                        _loc3_ = 1;
                     }
                     this.panel_inventory.craft_buttons[_loc2_].InsertIcon(this._inventory.items_craft[_loc2_]._res_type._texture,false,_loc3_);
                     this.panel_inventory.craft_buttons[_loc2_].SetText(this._inventory.items_craft[_loc2_]._count.toString(),true);
                  }
                  else
                  {
                     this.panel_inventory.craft_buttons[_loc2_].ClearImageAndText();
                  }
               }
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < this._inventory._items_count)
            {
               if(this._inventory.items[_loc2_]._redraw_request)
               {
                  if(this._inventory.items[_loc2_]._count > 0)
                  {
                     this.panel_inventory.items_buttons[_loc2_].InsertIcon(this._inventory.items[_loc2_]._res_type._texture,false);
                     this.panel_inventory.items_buttons[_loc2_].SetText(this._inventory.items[_loc2_]._count.toString(),true);
                     if(this._inventory.items[_loc2_]._res_type._effects != null && this._inventory.items[_loc2_]._res_type._effects.length > 0)
                     {
                        this.panel_inventory.items_buttons[_loc2_].SetColor(268369860);
                     }
                     else if(this._inventory.items[_loc2_]._res_type._toolType != ToolType.NOT_A_TOOL)
                     {
                        this.panel_inventory.items_buttons[_loc2_].SetColor(4292538879);
                     }
                     else if(this._inventory.items[_loc2_]._res_type._treasure)
                     {
                        this.panel_inventory.items_buttons[_loc2_].SetColor(4294238975);
                     }
                     else if(this._inventory.items[_loc2_]._res_type._equipmentType != EquipmentType.NOT_EQUIPMENT)
                     {
                        this.panel_inventory.items_buttons[_loc2_].SetColor(4294949048);
                     }
                     else if(this._inventory.items[_loc2_]._res_type._rebuild_block >= 0)
                     {
                        this.panel_inventory.items_buttons[_loc2_].SetColor(4294959800);
                     }
                     else
                     {
                        this.panel_inventory.items_buttons[_loc2_].SetColor(16777215);
                     }
                     if(this._inventory.items[_loc2_]._res_type._toolType != ToolType.NOT_A_TOOL)
                     {
                        this.panel_inventory.items_buttons[_loc2_].SetDurability(this._inventory.items[_loc2_]._durability,this._inventory.items[_loc2_]._res_type._tool_durability);
                     }
                     else
                     {
                        this.panel_inventory.items_buttons[_loc2_].SetDurability(-1,100);
                     }
                  }
                  else
                  {
                     this.panel_inventory.items_buttons[_loc2_].ClearImageAndText();
                     this.panel_inventory.items_buttons[_loc2_].SetDurability(-1,100);
                  }
                  this._inventory.items[_loc2_]._redraw_request = false;
               }
               _loc2_++;
            }
            if(this.HeroLight != _loc4_)
            {
               this.HeroLight = _loc4_;
               dispatchEventWith(Events.HERO_LIGHT_CHANGED,true,this.HeroLight);
            }
            if(this.HeroToolEquiped == true)
            {
               if(this._inventory.selected_quick < 0 || this._inventory.items_quick[this._inventory.selected_quick]._count < 1)
               {
                  this.HeroToolEquiped = false;
                  dispatchEventWith(Events.HERO_PULL_OFF_TOOL,true);
               }
            }
         }
         if(this._inventory.equipment_properties_updated)
         {
            _loc5_ = inventory.equipment_properties.GetDiscription();
            _loc6_ = int(this.panel_inventory.equip_text.length);
            _loc7_ = int(_loc5_.length);
            _loc2_ = 0;
            while(_loc2_ < _loc6_)
            {
               if(_loc2_ < _loc7_)
               {
                  this.panel_inventory.equip_text[int(_loc2_)].text = _loc5_[int(_loc2_)];
               }
               else
               {
                  this.panel_inventory.equip_text[int(_loc2_)].text = "";
               }
               _loc2_++;
            }
            if(_loc7_ == 0)
            {
               this.panel_inventory.equip_text[0].text = lang.menu[80];
            }
            this._inventory.equipment_properties_updated = false;
            _loc6_ = int(this.panel_inventory.equip_buttons.length);
            _loc8_ = 0;
            _loc2_ = 0;
            while(_loc2_ < _loc6_)
            {
               if(this._inventory.items_equip[int(_loc2_)]._res_type._equipmentType != EquipmentType.NOT_EQUIPMENT)
               {
                  this.panel_inventory.equip_text_dscr1[int(_loc2_)].text = this._inventory.items_equip[int(_loc2_)]._res_type._discription;
                  this.panel_inventory.equip_text_dscr1[int(_loc2_)].format.color = 3355443;
                  _loc8_ = int(this._inventory.items_equip[int(_loc2_)]._res_type._equipmentProperties.getRandom(this._inventory.items_equip[int(_loc2_)]._seed).length);
                  if(_loc8_ == 1)
                  {
                     this.panel_inventory.equip_text_dscr2[int(_loc2_)].text = lang.menu[77];
                     this.panel_inventory.equip_text_dscr2[int(_loc2_)].format.color = 4281545523;
                  }
                  else if(_loc8_ == 2)
                  {
                     this.panel_inventory.equip_text_dscr2[int(_loc2_)].text = lang.menu[78];
                     this.panel_inventory.equip_text_dscr2[int(_loc2_)].format.color = 4282876835;
                  }
                  else if(_loc8_ > 2)
                  {
                     this.panel_inventory.equip_text_dscr2[int(_loc2_)].text = lang.menu[79];
                     this.panel_inventory.equip_text_dscr2[int(_loc2_)].format.color = 4292312328;
                  }
               }
               else
               {
                  if(_loc2_ == 0)
                  {
                     this.panel_inventory.equip_text_dscr1[int(_loc2_)].text = lang.menu[81];
                  }
                  else if(_loc2_ == 1)
                  {
                     this.panel_inventory.equip_text_dscr1[int(_loc2_)].text = lang.menu[82];
                  }
                  else if(_loc2_ == 2 || _loc2_ == 3)
                  {
                     this.panel_inventory.equip_text_dscr1[int(_loc2_)].text = lang.menu[83];
                  }
                  this.panel_inventory.equip_text_dscr1[int(_loc2_)].format.color = 8947848;
                  this.panel_inventory.equip_text_dscr2[int(_loc2_)].text = "";
               }
               _loc2_++;
            }
         }
         inventoryItem._redraw_request_global = false;
         if(this._compass_arrow != null && this._compass_arrow.alpha > 0)
         {
            this._compass_arrow.alpha -= param1 / 2;
         }
      }
   }
}

