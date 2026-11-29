package ui
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.utils.getTimer;
   import objects.creatures.CreatureBehavior;
   import objects.creatures.CreatureType;
   import objects.creatures.HeroCreature;
   import purchases.Purchases;
   import purchases.purchaseType;
   import ru.InputPanel;
   import starling.core.Starling;
   import starling.display.DisplayObject;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.EnterFrameEvent;
   import starling.events.Event;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.Events.*;
   import system.Rndm;
   import system.SaveGame.HeroSave;
   import system.SaveGame.SaveSlot;
   import system.SaveGame.Saver;
   import system.text_fonts;
   import ui.elements.FlagButton;
   import ui.elements.LockScreen;
   import ui.elements.MenuParticals;
   import ui.elements.Notification;
   import ui.elements.NotificationParams;
   import ui.elements.NotificationsHolder;
   import ui.elements.PurchasePanel;
   import ui.elements.SettingsControl;
   import ui.elements.TextBox;
   import ui.elements.button;
   import ui.elements.purchaseObject;
   import visual.Effects.Livitation;
   import visual.screen;
   import world.Map;
   import world.Universe;
   import world.WorldSettings;
   
   public class mainMenu extends Sprite
   {
      
      private static const _m_menu_x:int = 0;
      
      private static const _m_settings_x:int = -screen.width;
      
      private static const _m_load_mode_x:int = screen.width;
      
      private static const _m_character_x:int = screen.width * 2;
      
      private static const _m_generator_x:int = screen.width * 3;
      
      private static const _m_store_x:int = 0;
      
      private static const _m_store_y:int = screen.height;
      
      private static const _notification_id_slot_delete:int = 0;
      
      private static const _notification_id_settings_apply:int = 1;
      
      public var ui_elements:Vector.<DisplayObject>;
      
      public var Layers:Vector.<DisplayObject>;
      
      public var _btn_facebook:String = "Menu_Facebook";
      
      public var _btn_twitter:String = "Menu_Twitter";
      
      public var _btn_forum:String = "Menu_Forum";
      
      public var _btn_name_play:String = "Menu_PlayBTN";
      
      public var _btn_name_purchases:String = "Menu_PurchasesBTN";
      
      public var _btn_name_settings:String = "Menu_SettingsBTN";
      
      public var _btn_name_buyFull:String = "Menu_BuyFullBTN";
      
      public var _btn_name_character_back:String = "Menu_CharacterBackBTN";
      
      public var _btn_name_character_apply:String = "Menu_CharacterNextBTN";
      
      public var _btn_name_generator_back:String = "Menu_GeneratorBackBTN";
      
      public var _btn_name_generator_process:String = "Menu_GeneratorProcessBTN";
      
      public var _btn_name_generator_start:String = "Menu_GeneratorStartBTN";
      
      public var _btn_name_generator_name:String = "Menu_GeneratorNameBTN";
      
      public var _btn_name_generator_seed:String = "Menu_GeneratorSeedBTN";
      
      public var _input_name_generator_name:String = "Menu_GeneratorNameInput";
      
      public var _input_name_generator_seed:String = "Menu_GeneratorSeedInput";
      
      public var _btn_name_loader_back:String = "Menu_LoaderBackBTN";
      
      public var _btn_name_loader_delete:String = "Menu_LoaderDeleteBTN";
      
      public var _btn_name_loader_next:String = "Menu_LoaderNextBTN";
      
      public var _btn_name_settings_back:String = "Menu_SettingsBackBTN";
      
      public var _btn_name_settings_apply:String = "Menu_SettingsApplyBTN";
      
      public var _btn_name_store_back:String = "Menu_StoreBackBTN";
      
      public var _btn_name_store_buy:String = "Menu_StoreBuyBTN";
      
      public var mainLayer:Sprite;
      
      public var _map_preview:Sprite;
      
      public var _map_preview_img:Image;
      
      public var logo:Image;
      
      public var logo_livitation:Livitation;
      
      public var settings_control:SettingsControl;
      
      public var character_control:SettingsControl;
      
      public var generator_control:SettingsControl;
      
      public var generator_lock_screen:LockScreen;
      
      public var generator_name:TextBox;
      
      public var generator_seed:TextBox;
      
      public var purchases_panel:PurchasePanel;
      
      private var _m_currentDestinationX:int = 0;
      
      private var _m_currentDestinationY:int = 0;
      
      private var _loader_slot_selected:int = -1;
      
      private var _loader_slot_selection:Image;
      
      private var _loader_slot_btns:Vector.<button>;
      
      private var background:Image;
      
      private var particals:MenuParticals;
      
      private var InitGeneration:Boolean = false;
      
      private var FlagsTextureNames:Vector.<String>;
      
      private var FlagsAvaible:Vector.<Boolean>;
      
      private var FlagsNames:Vector.<String>;
      
      private var FlagsTextures:Vector.<Texture>;
      
      private var FlagsBTNS:Vector.<FlagButton>;
      
      internal var slot_name:TextField;
      
      internal var slot_Time:TextField;
      
      internal var slot_seed:TextField;
      
      internal var slot_version:TextField;
      
      private var _notifications:NotificationsHolder;
      
      private var heroModel:HeroCreature;
      
      internal var seed:uint = 0;
      
      private var SEED_PLAYER:uint = 0;
      
      public var _deltaTime:Number = 0;
      
      public var _lastTick:int = 0;
      
      private var _speedX:Number = 0;
      
      private var _speedY:Number = 0;
      
      private var hero_runningTimeMax:Number = 3;
      
      private var hero_idleTimeMax:Number = 3;
      
      private var hero_time:Number = 0;
      
      public function mainMenu(param1:Boolean = false)
      {
         super();
         Game.SoundManager.playMusicMenu();
         this.background = new Image(game_ui.atlas.getTexture("menu_bg"));
         this.background.width = screen.width;
         this.background.height = screen.height;
         this.background.textureSmoothing = TextureSmoothing.NONE;
         addChild(this.background);
         this.particals = new MenuParticals(38);
         addChild(this.particals);
         if(param1)
         {
            this.CreateLangSelection();
         }
         else
         {
            this.CreateMenu();
         }
         Starling.current.stage.addEventListener(Events.BUTTON_END_TOUCH,this.OnButtonEndTouch);
         Starling.current.stage.addEventListener(Events.STORE_ERROR,this.OnStoreError);
         Starling.current.stage.addEventListener(Events.NOTIFICATION_ANSWER,this.OnNotificationAnswer);
         addEventListener(EnterFrameEvent.ENTER_FRAME,this.enterFrameHandler);
      }
      
      private function OnStoreError(param1:Event, param2:String) : *
      {
         this._notifications.Add(new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_cancel_button,param2,"StoreInfo",null,99999,"9999999"));
      }
      
      private function DestroyLangSelection() : void
      {
         var _loc1_:int = int(this.FlagsTextureNames.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.FlagsBTNS[int(_loc2_)].Destory();
            this.FlagsBTNS[int(_loc2_)] = null;
            _loc2_++;
         }
         this.FlagsBTNS = null;
      }
      
      private function CreateLangSelection() : void
      {
         var _loc5_:FlagButton = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         this.FlagsTextureNames = new Vector.<String>();
         this.FlagsTextureNames.push("flag_china","flag_english","flag_france","flag_german","flag_russia","flag_spain");
         this.FlagsAvaible = new Vector.<Boolean>();
         this.FlagsAvaible.push(true,true,false,false,true,false);
         this.FlagsNames = new Vector.<String>();
         this.FlagsNames.push("Chinese","English","French","German","Russian","Spanish");
         this.FlagsTextures = new Vector.<Texture>();
         var _loc1_:int = int(this.FlagsTextureNames.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.FlagsTextures.push(game_ui.atlas.getTexture(this.FlagsTextureNames[int(_loc2_)]));
            _loc2_++;
         }
         this.FlagsBTNS = new Vector.<FlagButton>();
         var _loc3_:int = 3;
         var _loc4_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            _loc5_ = new FlagButton(this.FlagsTextures[int(_loc2_)],this.FlagsNames[int(_loc2_)]);
            _loc6_ = _loc1_ / _loc3_ * _loc5_.height / 2;
            _loc7_ = screen.width / 2 - _loc3_ * _loc5_.width / 2;
            while((_loc4_ + 1) * _loc3_ <= _loc2_)
            {
               _loc4_++;
            }
            this.FlagsBTNS.push(_loc5_);
            addChild(_loc5_);
            _loc5_.x = (_loc5_.width + 5) * (_loc2_ % _loc3_) + _loc7_;
            _loc5_.y = _loc4_ * (_loc5_.height + 10) + screen.height / 2 - _loc6_;
            if(this.FlagsAvaible[int(_loc2_)] == false)
            {
               _loc5_.alpha = 0.3;
            }
            _loc2_++;
         }
      }
      
      private function HideShowMenus(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:int = int(this.Layers.length);
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_)
         {
            if(this.Layers[int(_loc6_)].x == -param1 && this.Layers[int(_loc6_)].y == -param2)
            {
               this.Layers[int(_loc6_)].visible = true;
            }
            if(this.Layers[int(_loc6_)].x == param3 && this.Layers[int(_loc6_)].y == param4)
            {
               this.Layers[int(_loc6_)].visible = false;
            }
            _loc6_++;
         }
      }
      
      private function CreateMenu() : void
      {
         var _loc2_:int = 0;
         this.ui_elements = new Vector.<DisplayObject>();
         this.Layers = new Vector.<DisplayObject>();
         this.mainLayer = new Sprite();
         addChild(this.mainLayer);
         this.Layers.push(this.CreateMain());
         this.Layers.push(this.CreateLoadSlots());
         this.Layers.push(this.CreateCharacterMenu());
         this.Layers.push(this.CreateGenerator());
         this.Layers.push(this.CreateSettings());
         var _loc1_:int = int(this.Layers.length);
         _loc2_ = 1;
         while(_loc2_ < _loc1_)
         {
            this.Layers[int(_loc2_)].visible = false;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.Layers.length)
         {
            this.mainLayer.addChild(this.Layers[_loc2_]);
            _loc2_++;
         }
         this._notifications = new NotificationsHolder();
         addChild(this._notifications);
      }
      
      private function CreateStore() : Sprite
      {
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = _m_store_x;
         _loc1_.y = _m_store_y;
         var _loc2_:Vector.<button> = new Vector.<button>();
         var _loc3_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_store_back);
         _loc3_.ShowText(lang.menu[6],9);
         this.ui_elements.push(_loc3_);
         _loc2_.push(_loc3_);
         _loc2_.push(null);
         var _loc4_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_store_buy);
         _loc4_.ShowText(lang.menu[52],9);
         this.ui_elements.push(_loc4_);
         _loc2_.push(_loc4_);
         var _loc5_:int = 5;
         var _loc6_:int = (screen.width - _loc2_.length * _loc3_.width - _loc5_ * _loc2_.length) / 2;
         var _loc7_:int = screen.height - _loc3_.height - _loc5_;
         var _loc8_:int = 0;
         while(_loc8_ < _loc2_.length)
         {
            if(_loc2_[_loc8_] != null)
            {
               _loc1_.addChild(_loc2_[_loc8_]);
               _loc2_[_loc8_].x = _loc6_ + _loc8_ * _loc3_.width + _loc8_ * _loc5_;
               _loc2_[_loc8_].y = _loc7_;
               _loc2_[_loc8_] = null;
            }
            _loc8_++;
         }
         _loc2_ = null;
         var _loc9_:Purchases = new Purchases();
         var _loc10_:Vector.<purchaseObject> = new Vector.<purchaseObject>();
         var _loc11_:purchaseObject = new purchaseObject(Game.AM.getTexture("icon_craftbook"),lang.store[0],lang.store[1],purchaseType.AllRecipes);
         _loc10_.push(_loc11_);
         var _loc12_:purchaseObject = new purchaseObject(Game.AM.getTexture("icon_settings"),lang.store[4],lang.store[5],purchaseType.UnlockedSettings);
         var _loc13_:purchaseObject = new purchaseObject(Game.AM.getTexture("icon_inventory"),lang.store[6],lang.store[7],purchaseType.StartKit);
         _loc10_.push(_loc13_);
         var _loc14_:purchaseObject = new purchaseObject(Game.AM.getTexture("icon_sun"),lang.store[2],lang.store[3],purchaseType.LongDay);
         _loc10_.push(_loc14_);
         var _loc15_:purchaseObject = new purchaseObject(Game.AM.getTexture("icon_logo"),lang.store[8],lang.store[9],purchaseType.Support);
         this.purchases_panel = new PurchasePanel(_loc10_,_loc6_,_loc6_ + 2 * _loc3_.width + 2 * _loc5_);
         _loc1_.addChild(this.purchases_panel);
         return _loc1_;
      }
      
      private function CreateCharacterMenu() : Sprite
      {
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = _m_character_x;
         var _loc2_:Vector.<button> = new Vector.<button>();
         var _loc3_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_character_back);
         _loc3_.ShowText(lang.menu[6],9);
         this.ui_elements.push(_loc3_);
         _loc2_.push(_loc3_);
         _loc2_.push(null);
         var _loc4_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_character_apply);
         _loc4_.ShowText(lang.menu[89],9);
         this.ui_elements.push(_loc4_);
         _loc2_.push(_loc4_);
         var _loc5_:int = 5;
         var _loc6_:int = (screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT - _loc2_.length * _loc3_.width - _loc5_ * _loc2_.length) / 2 + Main._SHIFT_LEFT;
         var _loc7_:int = screen.height - _loc3_.height - _loc5_ - Main._SHIFT_BOTTOM;
         var _loc8_:int = 0;
         while(_loc8_ < _loc2_.length)
         {
            if(_loc2_[_loc8_] != null)
            {
               _loc1_.addChild(_loc2_[_loc8_]);
               _loc2_[_loc8_].x = _loc6_ + _loc8_ * _loc3_.width + _loc8_ * _loc5_;
               _loc2_[_loc8_].y = _loc7_;
               _loc2_[_loc8_] = null;
            }
            _loc8_++;
         }
         _loc2_ = null;
         var _loc9_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>();
         _loc9_.push(Vector.<String>([lang.menu[84],lang.menu[85]]));
         _loc9_.push(Vector.<String>([lang.menu[86] + "1",lang.menu[86] + "2",lang.menu[86] + "3",lang.menu[86] + "4",lang.menu[86] + "5"]));
         _loc9_.push(Vector.<String>([lang.menu[87] + "1",lang.menu[87] + "2",lang.menu[87] + "3",lang.menu[87] + "4",lang.menu[87] + "5"]));
         _loc9_.push(Vector.<String>([lang.menu[88] + "1",lang.menu[88] + "2",lang.menu[88] + "3",lang.menu[88] + "4",lang.menu[88] + "5",lang.menu[88] + "6",lang.menu[88] + "7",lang.menu[88] + "8",lang.menu[88] + "9",lang.menu[88] + "10"]));
         this.character_control = new SettingsControl(_loc9_,(screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT) / 2 - _loc5_ * 2,null);
         this.character_control.SetValue(0,0);
         this.character_control.SetValue(1,0);
         this.character_control.SetValue(2,0);
         this.character_control.SetValue(3,0);
         this.character_control.x = (screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT) / 2 + _loc5_ + Main._SHIFT_LEFT;
         this.character_control.y = _loc5_ + Main._SHIFT_TOP;
         _loc1_.addChild(this.character_control);
         var _loc10_:CreatureType = new CreatureType("hero",CreatureBehavior._Manual,100,1,6,1);
         _loc10_.ground_water_type = CreatureType._type_ground_water;
         _loc10_.animFPS = Settings.sprite_fps / 1.5;
         _loc10_.ManualControl = true;
         this.heroModel = new HeroCreature(_loc10_);
         this.heroModel.scaleX = 2.5;
         this.heroModel.scaleY = 2.5;
         this.heroModel.x = (screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT) / 4 + Main._SHIFT_LEFT;
         this.heroModel.y = (screen.height - Main._SHIFT_TOP - Main._SHIFT_BOTTOM) / 4 + Main._SHIFT_TOP;
         this.heroModel.Running = true;
         var _loc11_:TextField = new TextField((screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT) / 2,10,lang.menu[90]);
         _loc11_.format.horizontalAlign = "center";
         _loc11_.format.verticalAlign = "center";
         _loc11_.format.size = 10 + text_fonts.FontSizeExtra;
         _loc11_.format.font = text_fonts.Common_name;
         _loc11_.format.color = 4292796126;
         _loc11_.autoSize = TextFieldAutoSize.VERTICAL;
         _loc11_.x = Main._SHIFT_LEFT;
         _loc11_.y = 8 + Main._SHIFT_TOP;
         _loc1_.addChild(_loc11_);
         _loc1_.addChild(this.heroModel);
         return _loc1_;
      }
      
      private function CreateSettings() : Sprite
      {
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = _m_settings_x;
         var _loc2_:Vector.<button> = new Vector.<button>();
         var _loc3_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_settings_back);
         _loc3_.ShowText(lang.menu[6],9);
         this.ui_elements.push(_loc3_);
         _loc2_.push(_loc3_);
         _loc2_.push(null);
         var _loc4_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_settings_apply);
         _loc4_.ShowText(lang.menu[14],9);
         this.ui_elements.push(_loc4_);
         _loc2_.push(_loc4_);
         var _loc5_:int = 5;
         var _loc6_:int = (screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT - _loc2_.length * _loc3_.width - _loc5_ * _loc2_.length) / 2 + Main._SHIFT_LEFT;
         var _loc7_:int = screen.height - _loc3_.height - _loc5_ - Main._SHIFT_BOTTOM;
         var _loc8_:int = 0;
         while(_loc8_ < _loc2_.length)
         {
            if(_loc2_[_loc8_] != null)
            {
               _loc1_.addChild(_loc2_[_loc8_]);
               _loc2_[_loc8_].x = _loc6_ + _loc8_ * _loc3_.width + _loc8_ * _loc5_;
               _loc2_[_loc8_].y = _loc7_;
               _loc2_[_loc8_] = null;
            }
            _loc8_++;
         }
         _loc2_ = null;
         var _loc9_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>();
         _loc9_.push(Vector.<String>([lang.menu[31],lang.menu[32]]));
         _loc9_.push(Vector.<String>([lang.menu[33],lang.menu[34]]));
         _loc9_.push(Vector.<String>([lang.menu[35],"20% " + lang.menu[36],"40% " + lang.menu[36],"60% " + lang.menu[36],"80% " + lang.menu[36],"100% " + lang.menu[36]]));
         _loc9_.push(Vector.<String>([lang.menu[37],"20% " + lang.menu[38],"40% " + lang.menu[38],"60% " + lang.menu[38],"80% " + lang.menu[38],"100% " + lang.menu[38]]));
         _loc9_.push(Vector.<String>([lang.menu[56],lang.menu[57]]));
         this.settings_control = new SettingsControl(_loc9_,(screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT) / 2,null);
         this.settings_control.SetValue(0,Settings._showObjectives);
         this.settings_control.SetValue(1,Settings._tilesFade);
         this.settings_control.SetValue(2,Settings._musicVolume * 5);
         this.settings_control.SetValue(3,Settings._effectsVolume * 5);
         this.settings_control.SetValue(4,Settings._game_speed);
         this.settings_control.x = (screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT) / 2 - this.settings_control.width / 2 + Main._SHIFT_LEFT;
         this.settings_control.y = _loc5_ + Main._SHIFT_TOP;
         _loc1_.addChild(this.settings_control);
         return _loc1_;
      }
      
      private function CreateLoadSlots() : Sprite
      {
         var _loc6_:int = 0;
         var _loc12_:button = null;
         var _loc13_:Boolean = false;
         var _loc14_:int = 0;
         var _loc15_:String = null;
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = _m_load_mode_x;
         this._loader_slot_btns = new Vector.<button>();
         var _loc2_:Vector.<button> = new Vector.<button>();
         Saver.GetSlots();
         var _loc3_:int = 5;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < 5)
         {
            _loc12_ = new button(button.type_menu_long_blue_btn,-1,"Slot_" + _loc6_);
            _loc13_ = true;
            _loc14_ = 0;
            while(_loc14_ < Saver.Slots.length)
            {
               if(Saver.Slots[_loc14_]._save_slot == _loc6_)
               {
                  _loc15_ = Saver.Slots[_loc14_]._name;
                  if(_loc15_.length > 10)
                  {
                     _loc15_ = _loc15_.substr(0,10) + "...";
                  }
                  _loc12_.ShowText(_loc15_,8);
                  _loc13_ = false;
                  break;
               }
               _loc14_++;
            }
            if(_loc13_)
            {
               _loc12_.ShowText(lang.menu[9] + " " + (_loc6_ + 1),8,4286287247);
            }
            this.ui_elements.push(_loc12_);
            _loc2_.push(_loc12_);
            _loc4_ = (screen.width - 3 * _loc12_.width - _loc3_ * 3) / 2;
            _loc5_ = (screen.height - Main._SHIFT_BOTTOM - Main._SHIFT_TOP - (_loc3_ + _loc12_.height)) / 5 - _loc12_.height / 2 + Main._SHIFT_TOP;
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc1_.addChild(_loc2_[_loc6_]);
            _loc2_[_loc6_].x = _loc4_;
            _loc2_[_loc6_].y = _loc5_ + (_loc2_[_loc6_].height + _loc3_) * _loc6_ - Main._SHIFT_BOTTOM;
            _loc2_[_loc6_]._btn_name += "_" + _loc2_[_loc6_].x + "_" + _loc2_[_loc6_].y;
            _loc6_++;
         }
         this._loader_slot_btns = _loc2_.concat();
         _loc2_ = null;
         var _loc7_:Vector.<TextField> = new Vector.<TextField>();
         _loc7_.push(new TextField(screen.width / 2,14,lang.menu[59]));
         _loc7_.push(new TextField(screen.width / 2,14,lang.menu[60]));
         _loc7_.push(new TextField(screen.width / 2,14,lang.menu[61]));
         _loc7_.push(new TextField(screen.width / 2,14,lang.menu[62]));
         var _loc8_:Vector.<TextField> = new Vector.<TextField>();
         this.slot_name = new TextField(screen.width / 2 - _loc3_,14,"-");
         _loc8_.push(this.slot_name);
         this.slot_Time = new TextField(screen.width / 2 - _loc3_,14,"-");
         _loc8_.push(this.slot_Time);
         this.slot_seed = new TextField(screen.width / 2 - _loc3_,14,"-");
         _loc8_.push(this.slot_seed);
         this.slot_version = new TextField(screen.width / 2 - _loc3_,14,"-");
         _loc8_.push(this.slot_version);
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            _loc8_[_loc6_].format.color = 4289777884;
            _loc8_[_loc6_].format.size = 9;
            _loc1_.addChild(_loc8_[_loc6_]);
            _loc8_[_loc6_].x = screen.width / 2;
            _loc8_[_loc6_].y = _loc5_ + (this.slot_name.height + _loc3_) * _loc6_;
            _loc8_[_loc6_].format.horizontalAlign = "right";
            _loc8_[_loc6_] = null;
            _loc7_[_loc6_].format.horizontalAlign = "left";
            _loc7_[_loc6_].x = screen.width / 2;
            _loc1_.addChild(_loc7_[_loc6_]);
            _loc7_[_loc6_].y = _loc5_ + (this.slot_name.height + _loc3_) * _loc6_;
            _loc7_[_loc6_].format.color = 4280336120;
            _loc7_[_loc6_].format.size = 9;
            this.ui_elements.push(_loc7_[_loc6_]);
            _loc7_[_loc6_] = null;
            _loc6_++;
         }
         _loc7_ = null;
         _loc8_ = null;
         _loc2_ = new Vector.<button>();
         var _loc9_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_loader_back);
         _loc9_.ShowText(lang.menu[6],9);
         this.ui_elements.push(_loc9_);
         _loc2_.push(_loc9_);
         var _loc10_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_loader_delete);
         _loc10_.ShowText(lang.menu[11],9);
         this.ui_elements.push(_loc10_);
         _loc2_.push(_loc10_);
         var _loc11_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_loader_next);
         _loc11_.ShowText(lang.menu[10],9);
         this.ui_elements.push(_loc11_);
         _loc2_.push(_loc11_);
         _loc4_ = (screen.width - _loc2_.length * _loc11_.width - _loc3_ * _loc2_.length) / 2;
         _loc5_ = screen.height - _loc9_.height - _loc3_ - Main._SHIFT_BOTTOM;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            if(_loc2_[_loc6_] != null)
            {
               _loc1_.addChild(_loc2_[_loc6_]);
               _loc2_[_loc6_].x = _loc4_ + _loc6_ * _loc11_.width + _loc6_ * _loc3_;
               _loc2_[_loc6_].y = _loc5_;
               _loc2_[_loc6_] = null;
            }
            _loc6_++;
         }
         _loc2_ = null;
         this._loader_slot_selection = new Image(game_ui.atlas.getTexture("btn_long_grey_select"));
         this._loader_slot_selection.visible = false;
         this._loader_slot_selection.textureSmoothing = TextureSmoothing.NONE;
         _loc1_.addChild(this._loader_slot_selection);
         this.ui_elements.push(this._loader_slot_selection);
         return _loc1_;
      }
      
      private function SetSaveSlotInfo(param1:SaveSlot) : void
      {
         if(param1 == null)
         {
            this.slot_name.text = "-";
            this.slot_Time.text = "-";
            this.slot_seed.text = "-";
            this.slot_version.text = "-";
         }
         else
         {
            this.slot_name.text = param1._name;
            this.slot_Time.text = param1._date;
            this.slot_seed.text = param1._seed;
            this.slot_version.text = param1._version.toString();
         }
      }
      
      private function CreateGenerator() : Sprite
      {
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = _m_generator_x;
         var _loc2_:int = int(screen.width);
         var _loc3_:int = 0;
         var _loc4_:Vector.<button> = new Vector.<button>();
         var _loc5_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_generator_back);
         _loc5_.ShowText(lang.menu[6],9);
         this.ui_elements.push(_loc5_);
         _loc4_.push(_loc5_);
         var _loc6_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_generator_process);
         _loc6_.ShowText(lang.menu[7],8);
         this.ui_elements.push(_loc6_);
         _loc4_.push(_loc6_);
         var _loc7_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_generator_start);
         _loc7_.ShowText(lang.menu[8],9);
         this.ui_elements.push(_loc7_);
         _loc4_.push(_loc7_);
         var _loc8_:int = 5;
         var _loc9_:int = (screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT - _loc4_.length * _loc7_.width - _loc8_ * _loc4_.length) / 2 + Main._SHIFT_LEFT;
         var _loc10_:int = screen.height - _loc7_.height - _loc8_ - Main._SHIFT_BOTTOM;
         var _loc11_:int = 0;
         while(_loc11_ < _loc4_.length)
         {
            _loc1_.addChild(_loc4_[_loc11_]);
            _loc4_[_loc11_].x = _loc9_ + _loc11_ * _loc7_.width + _loc11_ * _loc8_;
            _loc4_[_loc11_].y = _loc10_;
            _loc4_[_loc11_] = null;
            _loc11_++;
         }
         _loc4_ = null;
         var _loc12_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>();
         _loc12_.push(Vector.<String>([lang.menu[39],lang.menu[40],lang.menu[41]]));
         _loc12_.push(Vector.<String>([lang.menu[42],lang.menu[43],lang.menu[44]]));
         _loc12_.push(Vector.<String>([lang.menu[46],lang.menu[47],lang.menu[48]]));
         _loc12_.push(Vector.<String>([lang.menu[49],lang.menu[50]]));
         this.generator_control = new SettingsControl(_loc12_,(screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT) / 2 - _loc8_ * 2,null);
         if(Main.isDemo)
         {
            this.generator_control.SetDisabled();
         }
         this.generator_control.x = (screen.width - Main._SHIFT_LEFT - Main._SHIFT_RIGHT) / 2 + _loc8_ + Main._SHIFT_LEFT;
         this.generator_control.y = _loc8_ + Main._SHIFT_TOP;
         this.generator_lock_screen = new LockScreen(lang.menu[55]);
         this.generator_lock_screen.alpha = 0.9;
         this.generator_lock_screen.visible = false;
         this.generator_name = new TextBox(this.generator_control.width,lang.menu[27] + ":","Game #" + this._loader_slot_selected,this._btn_name_generator_name);
         this.generator_name.x = this.generator_control.x;
         this.generator_name.y = this.generator_control.y + this.generator_control.height + _loc8_;
         _loc1_.addChild(this.generator_name);
         this.generator_seed = new TextBox(this.generator_control.width,lang.menu[28] + ":","---",this._btn_name_generator_seed);
         this.generator_seed.x = _loc8_ + Main._SHIFT_LEFT;
         this.generator_seed.y = _loc8_ + Main._SHIFT_TOP;
         _loc1_.addChild(this.generator_seed);
         this._map_preview = new Sprite();
         this._map_preview.x = _loc8_ + Main._SHIFT_LEFT;
         this._map_preview.y = this.generator_seed.y + this.generator_seed.height;
         _loc1_.addChild(this._map_preview);
         this.ui_elements.push(this._map_preview_img);
         this.ui_elements.push(this._map_preview);
         _loc1_.addChild(this.generator_control);
         _loc1_.addChild(this.generator_lock_screen);
         return _loc1_;
      }
      
      public function GenerateMap() : void
      {
         var _loc10_:Vector.<int> = null;
         var _loc11_:* = undefined;
         if(this.generator_lock_screen != null)
         {
            this.generator_lock_screen.visible = true;
            Starling.current.nextFrame();
         }
         if(this.generator_control != null)
         {
            _loc10_ = this.generator_control.ReturnValues();
            if(_loc10_[0] == 0)
            {
               Map.river_count = 0;
            }
            else if(_loc10_[0] == 1)
            {
               Map.river_count = 5;
            }
            else if(_loc10_[0] == 2)
            {
               Map.river_count = 10;
            }
            if(_loc10_[1] == 0)
            {
               Map.rocky = 0;
            }
            else if(_loc10_[1] == 1)
            {
               Map.rocky = 10;
            }
            else if(_loc10_[1] == 2)
            {
               Map.rocky = 20;
            }
            Map.difficulty = _loc10_[2];
         }
         Rndm.reset();
         var _loc1_:Date = new Date();
         this.seed = uint(_loc1_.getMilliseconds() + _loc1_.getSeconds() * 1000 + _loc1_.getMinutes() * 100000);
         if(this.SEED_PLAYER != 0)
         {
            this.seed = this.SEED_PLAYER;
         }
         Rndm.seed = this.seed;
         this.generator_seed.text.text = this.seed.toString();
         var _loc2_:Map = new Map();
         var _loc3_:int = 160;
         var _loc4_:int = 160;
         _loc2_.MakeNew(_loc3_,_loc4_,true);
         var _loc5_:BitmapData = new BitmapData(_loc3_,_loc4_,true);
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc4_)
            {
               _loc5_.setPixel32(int(_loc6_),int(_loc11_),_loc2_.preview[int(_loc6_)][int(_loc11_)]);
               _loc11_++;
            }
            _loc6_++;
         }
         var _loc7_:Bitmap = new Bitmap(_loc5_);
         var _loc8_:Texture = Texture.fromBitmap(_loc7_,false);
         var _loc9_:Image = new Image(_loc8_);
         _loc8_ = null;
         if(this._map_preview_img != null)
         {
            if(this._map_preview_img.parent != null)
            {
               this._map_preview_img.parent.removeChild(this._map_preview_img,true);
            }
            this._map_preview_img = null;
         }
         _loc9_.textureSmoothing = TextureSmoothing.NONE;
         this._map_preview.addChild(_loc9_);
         this._map_preview_img = _loc9_;
         if(this.generator_lock_screen != null)
         {
            this.generator_lock_screen.visible = false;
         }
      }
      
      private function CreateMain() : Sprite
      {
         var _loc5_:int = 0;
         var _loc12_:* = undefined;
         var _loc1_:Sprite = new Sprite();
         var _loc2_:int = 5;
         this.logo = new Image(game_ui.atlas.getTexture("menu_game_logo"));
         this.logo.textureSmoothing = TextureSmoothing.NONE;
         this.logo.x = screen.width / 2 - this.logo.width / 2;
         this.logo.y += 10 + Main._SHIFT_TOP;
         _loc1_.addChild(this.logo);
         this.ui_elements.push(this.logo);
         this.logo_livitation = new Livitation(this.logo);
         var _loc3_:Vector.<button> = new Vector.<button>();
         var _loc4_:button = new button(button.type_twitter,-1,this._btn_twitter);
         _loc3_.push(_loc4_);
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc1_.addChild(_loc3_[_loc5_]);
            _loc3_[_loc5_].x = _loc2_ * 2 + _loc2_ * _loc5_ + _loc3_[_loc5_].width * _loc5_ + Main._SHIFT_LEFT;
            _loc3_[_loc5_].y = screen.height - _loc2_ * 2 - _loc3_[_loc5_].height - Main._SHIFT_BOTTOM;
            this.ui_elements.push(_loc3_[_loc5_]);
            _loc5_++;
         }
         var _loc6_:Vector.<button> = new Vector.<button>();
         var _loc7_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_play);
         _loc7_.ShowText(lang.menu[3],9);
         _loc6_.push(_loc7_);
         if(Main.isIOS == false && Main.isDemo == false)
         {
         }
         var _loc8_:* = new button(button.type_menu_long_grey_btn,-1,this._btn_name_settings);
         _loc8_.ShowText(lang.menu[5],9);
         _loc6_.push(_loc8_);
         if(Main.isDemo)
         {
            _loc12_ = new button(button.type_menu_long_grey_btn,-1,this._btn_name_buyFull);
            _loc12_.ShowText(lang.menu[104],7);
            _loc6_.push(_loc12_);
         }
         var _loc9_:int = (screen.height - _loc6_.length * _loc7_.height - _loc2_ * _loc6_.length + this.logo.y + this.logo.height) / 2;
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc1_.addChild(_loc6_[_loc5_]);
            this.ui_elements.push(_loc6_[_loc5_]);
            _loc6_[_loc5_].x = screen.width / 2 - _loc7_.width / 2;
            _loc6_[_loc5_].y = _loc9_ + _loc5_ * _loc7_.height + _loc5_ * _loc2_;
            _loc6_[_loc5_] = null;
            _loc5_++;
         }
         _loc6_ = null;
         var _loc10_:String = "";
         if(Main.isIOS)
         {
            _loc10_ += "ios";
         }
         if(Main.isDemo)
         {
            _loc10_ += " DEMO";
         }
         var _loc11_:TextField = new TextField(screen.width / 2,6,"SKVGames 2024 Ver 1.2.13" + _loc10_);
         _loc11_.alpha = 0.5;
         _loc11_.format.horizontalAlign = "center";
         _loc11_.format.verticalAlign = "center";
         _loc11_.format.size = 6 + text_fonts.FontSizeExtra;
         _loc11_.format.font = text_fonts.Common_name;
         _loc11_.format.color = 0;
         _loc11_.autoSize = TextFieldAutoSize.VERTICAL;
         _loc11_.x = screen.width / 2 - _loc11_.width / 2;
         _loc11_.y = screen.height - _loc11_.height - _loc2_ - Main._SHIFT_BOTTOM;
         _loc1_.addChild(_loc11_);
         this.ui_elements.push(_loc11_);
         return _loc1_;
      }
      
      private function OnNotificationAnswer(param1:Event, param2:NotificationAnswer) : *
      {
         if(param2._id == _notification_id_slot_delete.toString())
         {
            if(param2._answer == NotificationAnswer._type_ok)
            {
               Saver.DeleteSlot(this._loader_slot_selected);
               if(this._loader_slot_btns != null && this._loader_slot_btns.length > this._loader_slot_selected)
               {
                  this._loader_slot_btns[this._loader_slot_selected].ShowText(lang.menu[9] + " " + (this._loader_slot_selected + 1),8,4286287247);
               }
               this.SetSaveSlotInfo(null);
               this._loader_slot_selected = -1;
               this._loader_slot_selection.visible = false;
            }
         }
      }
      
      private function UpdateHero() : void
      {
         var _loc1_:Vector.<int> = this.character_control.ReturnValues();
         if(this.heroModel == null)
         {
            return;
         }
         var _loc2_:int = _loc1_[0];
         var _loc3_:int = _loc1_[1];
         var _loc4_:int = _loc1_[2];
         var _loc5_:int = _loc1_[3];
         if(_loc2_ == 0)
         {
         }
         this.heroModel.ChangeBodyByGender(_loc2_,_loc4_);
         this.heroModel.ChangeHeadByGender(_loc2_,_loc3_);
         this.heroModel.MakeLegs(_loc5_);
      }
      
      private function CheckHeroNotDemo() : Boolean
      {
         var _loc1_:Vector.<int> = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(Main.isDemo)
         {
            _loc1_ = this.character_control.ReturnValues();
            _loc2_ = _loc1_[0];
            _loc3_ = _loc1_[1];
            _loc4_ = _loc1_[2];
            _loc5_ = _loc1_[3];
            if(_loc2_ != 0 || _loc3_ != 0 || _loc4_ != 0 || _loc5_ != 0)
            {
               this._notifications.Add(new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_no_buttons,lang.menu[103],lang.menu[103]));
               this.character_control.ResetValues();
               this.UpdateHero();
               return false;
            }
            return true;
         }
         return true;
      }
      
      private function OnButtonEndTouch(param1:Event, param2:String) : *
      {
         var _loc4_:SaveSlot = null;
         var _loc5_:Vector.<int> = null;
         var _loc6_:Number = NaN;
         var _loc7_:String = null;
         var _loc8_:Date = null;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:String = null;
         var _loc16_:Vector.<int> = null;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:HeroSave = null;
         var _loc22_:Universe = null;
         var _loc23_:* = undefined;
         var _loc24_:* = undefined;
         Game.SoundManager.play_menuClick();
         var _loc3_:Array = param2.split("_");
         if(_loc3_.length > 0)
         {
            if(_loc3_[0] == "Slot")
            {
               this._loader_slot_selected = int(_loc3_[1]);
               this._loader_slot_selection.x = int(_loc3_[2]) - 2;
               this._loader_slot_selection.y = int(_loc3_[3]) - 2;
               this._loader_slot_selection.visible = true;
               _loc4_ = Saver.GetSlot(this._loader_slot_selected);
               this.SetSaveSlotInfo(_loc4_);
               if(_loc4_ == null)
               {
                  return;
               }
               this.SetSaveSlotInfo(_loc4_);
               return;
            }
            if(_loc3_[0] == "Settings")
            {
               if(int(_loc3_[1]) == this.character_control._id)
               {
                  this.UpdateHero();
               }
            }
         }
         switch(param2)
         {
            case this._btn_name_loader_next:
               if(this._loader_slot_selected == -1)
               {
                  return;
               }
               _loc4_ = Saver.GetSlot(this._loader_slot_selected);
               if(_loc4_ == null)
               {
                  this._m_currentDestinationX = -_m_character_x;
                  this._m_currentDestinationY = 0;
                  this.generator_name.text.text = lang.menu[26].toUpperCase() + " #" + (this._loader_slot_selected + 1).toString();
                  this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_load_mode_x,0);
               }
               else
               {
                  Universe.gameSaveVersion = _loc4_._version;
                  _loc22_ = new Universe(0,true,this._loader_slot_selected);
                  parent.addChild(_loc22_);
                  this.Destory();
               }
               break;
            case this._btn_name_loader_back:
               this._m_currentDestinationX = -_m_menu_x;
               this._m_currentDestinationY = 0;
               this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_load_mode_x,0);
               break;
            case this._btn_name_loader_delete:
               if(this._loader_slot_selected == -1)
               {
                  return;
               }
               _loc4_ = Saver.GetSlot(this._loader_slot_selected);
               if(_loc4_ == null)
               {
                  return;
               }
               this._notifications.Add(new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_ok_cancel_buttons,lang.menu[12] + " " + _loc4_._name + "?",lang.menu[13],null,99999,_notification_id_slot_delete.toString()));
               break;
            case this._btn_name_play:
               this._m_currentDestinationX = -_m_load_mode_x;
               this._m_currentDestinationY = 0;
               this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_menu_x,0);
               break;
            case this._btn_name_purchases:
               if(Main.isDemo)
               {
                  this._notifications.Add(new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_no_buttons,lang.menu[103],lang.menu[103]));
                  return;
               }
               this._m_currentDestinationX = -_m_store_x;
               this._m_currentDestinationY = -_m_store_y;
               this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_menu_x,0);
               break;
            case this._btn_name_store_buy:
               Purchases.Restore();
               break;
            case this._btn_name_store_back:
               this._m_currentDestinationX = -_m_menu_x;
               this._m_currentDestinationY = 0;
               this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_store_x,_m_store_y);
               break;
            case this._btn_name_settings:
               this._m_currentDestinationX = -_m_settings_x;
               this._m_currentDestinationY = 0;
               this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_menu_x,0);
               break;
            case this._btn_name_settings_back:
               this._m_currentDestinationX = -_m_menu_x;
               this._m_currentDestinationY = 0;
               this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_settings_x,0);
               break;
            case this._btn_name_settings_apply:
               _loc5_ = this.settings_control.ReturnValues();
               if(_loc5_[0] == 0)
               {
                  Settings._showObjectives = 0;
               }
               else
               {
                  Settings._showObjectives = 1;
               }
               if(_loc5_[1] == 0)
               {
                  Settings._tilesFade = 0;
                  Settings._weather = 0;
                  Settings._Particals = 0;
               }
               else
               {
                  Settings._tilesFade = 1;
                  Settings._weather = 1;
                  Settings._Particals = 1;
               }
               _loc6_ = Settings._musicVolume;
               if(_loc5_[2] == 0)
               {
                  Settings._musicVolume = 0;
               }
               else if(_loc5_[2] == 1)
               {
                  Settings._musicVolume = 0.2;
               }
               else if(_loc5_[2] == 2)
               {
                  Settings._musicVolume = 0.4;
               }
               else if(_loc5_[2] == 3)
               {
                  Settings._musicVolume = 0.6;
               }
               else if(_loc5_[2] == 4)
               {
                  Settings._musicVolume = 0.8;
               }
               else if(_loc5_[2] == 5)
               {
                  Settings._musicVolume = 1;
               }
               if(_loc5_[3] == 0)
               {
                  Settings._effectsVolume = 0;
               }
               else if(_loc5_[3] == 1)
               {
                  Settings._effectsVolume = 0.2;
               }
               else if(_loc5_[3] == 2)
               {
                  Settings._effectsVolume = 0.4;
               }
               else if(_loc5_[3] == 3)
               {
                  Settings._effectsVolume = 0.6;
               }
               else if(_loc5_[3] == 4)
               {
                  Settings._effectsVolume = 0.8;
               }
               else if(_loc5_[3] == 5)
               {
                  Settings._effectsVolume = 1;
               }
               if(_loc5_[4] == 0)
               {
                  Settings._game_speed = 0;
               }
               else
               {
                  Settings._game_speed = 1;
               }
               Game.SoundManager.effectsGroup.masterVolume = Settings._effectsVolume;
               Game.SoundManager.musicGroup.masterVolume = Settings._musicVolume;
               Game.SoundManager.volume_music = Settings._musicVolume;
               Game.SoundManager.volume_effects = Settings._effectsVolume;
               if(_loc6_ == 0 && Settings._musicVolume > 0)
               {
                  Game.SoundManager.playMusicMenu();
               }
               Settings.SaveSettings();
               break;
            case this._btn_name_character_back:
               this._m_currentDestinationX = -_m_load_mode_x;
               this._m_currentDestinationY = 0;
               this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_character_x,0);
               break;
            case this._btn_name_character_apply:
               if(this.CheckHeroNotDemo())
               {
                  this._m_currentDestinationX = -_m_generator_x;
                  this._m_currentDestinationY = 0;
                  this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_load_mode_x,0);
               }
               break;
            case this._btn_name_generator_back:
               this._m_currentDestinationX = -_m_character_x;
               this._m_currentDestinationY = 0;
               this.HideShowMenus(this._m_currentDestinationX,this._m_currentDestinationY,_m_generator_x,0);
               break;
            case this._input_name_generator_seed:
               this.generator_seed.text.text = InputPanel.getInstance()._input.text;
               if(this.generator_seed.text.text == "" || this.generator_seed.text.text == "0")
               {
                  this.SEED_PLAYER = 0;
                  this.generator_seed.text.text = "";
               }
               if(String(Number(this.generator_seed.text.text)) == String(this.generator_seed.text.text))
               {
                  this.SEED_PLAYER = uint(this.generator_seed.text.text);
               }
               else
               {
                  this.SEED_PLAYER = 0;
                  this.generator_seed.text.text = "";
               }
               break;
            case this._input_name_generator_name:
               this.generator_name.text.text = InputPanel.getInstance()._input.text;
               break;
            case this._btn_name_generator_seed:
               if(Main.isDemo)
               {
                  this._notifications.Add(new NotificationParams(screen.width / 2,0,screen.width / 2,Notification._type_no_buttons,lang.menu[103],lang.menu[103]));
                  return;
               }
               _loc7_ = this.seed.toString();
               if(_loc7_ == "0")
               {
                  _loc7_ = "";
               }
               if(this.SEED_PLAYER != 0)
               {
                  _loc7_ = this.SEED_PLAYER.toString();
               }
               InputPanel.getInstance().open(_loc7_,lang.menu[30],this._input_name_generator_seed);
               break;
            case this._btn_name_generator_name:
               InputPanel.getInstance().open(this.generator_name.text.text,lang.menu[29],this._input_name_generator_name);
               break;
            case this._btn_name_generator_process:
               this.GenerateMap();
               this.InitGeneration = true;
               break;
            case this._btn_name_generator_start:
               if(this.InitGeneration == false)
               {
                  this.GenerateMap();
                  this.InitGeneration = true;
                  return;
               }
               _loc8_ = new Date();
               _loc9_ = _loc8_.getMonth();
               _loc10_ = _loc8_.getDate();
               _loc11_ = _loc8_.getFullYear();
               _loc12_ = _loc8_.getHours();
               _loc13_ = _loc8_.getMinutes();
               _loc14_ = _loc8_.getSeconds();
               _loc15_ = _loc10_ + "/" + _loc9_ + "/" + _loc11_ + " " + _loc12_ + ":" + _loc13_ + ":" + _loc14_;
               Saver.Slots.push(new SaveSlot(this._loader_slot_selected,this.generator_name.text.text,_loc15_,this.seed.toString(),Main._version));
               _loc5_ = this.generator_control.ReturnValues();
               WorldSettings.creatures_mosters = 0;
               WorldSettings.creatures_nightmare = 0;
               WorldSettings.creatures_neutral = 0;
               if(_loc5_[2] == 0)
               {
                  WorldSettings.creatures_neutral = 1;
                  WorldSettings.creatures_mosters = 0;
                  WorldSettings.creatures_nightmare = 0;
               }
               else if(_loc5_[2] == 1)
               {
                  WorldSettings.creatures_neutral = 1;
                  WorldSettings.creatures_mosters = 1;
                  WorldSettings.creatures_nightmare = 0;
               }
               else if(_loc5_[2] == 2)
               {
                  WorldSettings.creatures_neutral = 1;
                  WorldSettings.creatures_mosters = 1;
                  WorldSettings.creatures_nightmare = 1;
               }
               if(_loc5_[3] == 1)
               {
                  WorldSettings.starving_enabled = 1;
               }
               else
               {
                  WorldSettings.starving_enabled = 0;
               }
               _loc16_ = this.character_control.ReturnValues();
               _loc17_ = _loc16_[0];
               _loc18_ = _loc16_[1];
               _loc19_ = _loc16_[2];
               _loc20_ = _loc16_[3];
               _loc21_ = new HeroSave();
               _loc21_._headType = _loc18_;
               _loc21_._gender = _loc17_;
               _loc21_._bodyType = _loc19_;
               _loc21_._legType = _loc20_;
               Universe.heroData = _loc21_;
               Universe.gameSaveVersion = Main._version;
               _loc22_ = new Universe(this.seed,false,this._loader_slot_selected);
               parent.addChild(_loc22_);
               Saver.SaveSlots();
               if(Universe.instance == null)
               {
                  return;
               }
               Universe.instance.SaveUniverse();
               this.Destory();
               break;
            case "Russian":
               this.DestroyLangSelection();
               lang.SetRussian();
               this.CreateMenu();
               break;
            case "English":
               this.DestroyLangSelection();
               lang.SetEnglish();
               this.CreateMenu();
               break;
            case "Chinese":
               this.DestroyLangSelection();
               lang.SetChina();
               this.CreateMenu();
               break;
            case "French":
               this.DestroyLangSelection();
               lang.SetFrench();
               this.CreateMenu();
               break;
            case this._btn_twitter:
               _loc23_ = "https://twitter.com/antonskv";
               _loc24_ = new URLRequest(_loc23_);
               navigateToURL(_loc24_);
               break;
            case this._btn_forum:
               _loc23_ = "http://forum.skvgames.com";
               _loc24_ = new URLRequest(_loc23_);
               navigateToURL(_loc24_);
               break;
            case this._btn_facebook:
               _loc23_ = "https://www.facebook.com/pixelterra/";
               _loc24_ = new URLRequest(_loc23_);
               navigateToURL(_loc24_);
               break;
            case this._btn_name_buyFull:
               _loc23_ = "https://play.google.com/store/apps/details?id=com.antonskv.PixelTerra";
               _loc24_ = new URLRequest(_loc23_);
               navigateToURL(_loc24_);
         }
      }
      
      public function Destory() : void
      {
         var _loc1_:int = 0;
         this.slot_name.parent.removeChild(this.slot_name,true);
         this.slot_name = null;
         this.slot_Time.parent.removeChild(this.slot_Time,true);
         this.slot_Time = null;
         this.slot_seed.parent.removeChild(this.slot_seed,true);
         this.slot_seed = null;
         this.slot_version.parent.removeChild(this.slot_version,true);
         this.slot_version = null;
         if(this.particals != null)
         {
            this.particals.Destroy();
         }
         if(this.background != null)
         {
            removeChild(this.background,true);
            this.background = null;
         }
         if(this._notifications != null)
         {
            this._notifications.Destroy();
         }
         this.generator_name.Destory();
         this.generator_name = null;
         this.generator_seed.Destory();
         this.generator_seed = null;
         this.generator_lock_screen.Destroy();
         this.generator_lock_screen = null;
         this.settings_control.Destroy();
         this.settings_control = null;
         this.character_control.Destroy();
         this.character_control = null;
         this.heroModel.Destroy();
         this.heroModel = null;
         this.generator_control.Destroy();
         this.generator_control = null;
         this.logo_livitation.Destroy();
         this.logo_livitation = null;
         if(this.ui_elements != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this.ui_elements.length)
            {
               if(this.ui_elements[_loc1_] != null)
               {
                  if(this.ui_elements[_loc1_].parent != null)
                  {
                     this.ui_elements[_loc1_].parent.removeChild(this.ui_elements[_loc1_],true);
                  }
                  if(this.ui_elements[_loc1_] is button)
                  {
                     (this.ui_elements[_loc1_] as button).Destroy();
                  }
                  this.ui_elements[_loc1_] = null;
               }
               _loc1_++;
            }
         }
         if(this.Layers != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this.Layers.length)
            {
               if(this.Layers[_loc1_].parent != null)
               {
                  this.Layers[_loc1_].parent.removeChild(this.Layers[_loc1_],true);
               }
               this.Layers[_loc1_] = null;
               _loc1_++;
            }
         }
         if(this._loader_slot_btns != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this._loader_slot_btns.length)
            {
               this._loader_slot_btns[_loc1_] = null;
               _loc1_++;
            }
         }
         this._loader_slot_btns = null;
         removeChild(this.mainLayer,true);
         this.mainLayer = null;
         removeEventListeners();
         Starling.current.stage.removeEventListener(Events.BUTTON_END_TOUCH,this.OnButtonEndTouch);
         Starling.current.stage.removeEventListener(Events.NOTIFICATION_ANSWER,this.OnNotificationAnswer);
         Starling.current.stage.removeEventListener(Events.STORE_ERROR,this.OnStoreError);
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      private function enterFrameHandler(param1:EnterFrameEvent) : void
      {
         this._deltaTime = (getTimer() - this._lastTick) / 1000;
         if(Settings._Particals == 1)
         {
            this.particals.Update(this._deltaTime,this._speedX,this._speedY);
         }
         this._lastTick = getTimer();
         if(this.mainLayer != null)
         {
            this.logo_livitation.Update(0.02);
            this._speedX = (this._m_currentDestinationX - this.mainLayer.x) / 10;
            this._speedY = (this._m_currentDestinationY - this.mainLayer.y) / 10;
            this.mainLayer.x += this._speedX;
            this.mainLayer.y += this._speedY;
         }
         if(this._notifications != null)
         {
            this._notifications.Update(this._deltaTime);
         }
         if(this.heroModel != null)
         {
            this.heroModel.Update(this._deltaTime);
            this.hero_time += this._deltaTime;
            if(this.heroModel.Running && this.hero_time > this.hero_runningTimeMax)
            {
               this.heroModel.Running = false;
               this.heroModel.StopRunAnimation();
               this.hero_time = 0;
            }
            if(this.heroModel.Running == false && this.hero_time > this.hero_idleTimeMax)
            {
               this.heroModel.Running = true;
               this.hero_time = 0;
            }
         }
      }
   }
}

