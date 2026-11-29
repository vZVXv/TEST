package
{
   import com.distriqt.extension.application.Application;
   import com.distriqt.extension.application.display.DisplayCutout;
   import com.distriqt.extension.application.display.DisplayMode;
   import com.distriqt.extension.application.display.LayoutMode;
   import flash.desktop.NativeApplication;
   import flash.desktop.SystemIdleMode;
   import flash.display.Screen;
   import flash.display.Sprite;
   import flash.display.StageAlign;
   import flash.display.StageOrientation;
   import flash.display.StageScaleMode;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Rectangle;
   import flash.net.URLVariables;
   import flash.system.Capabilities;
   import flash.ui.ContextMenu;
   import flash.ui.Keyboard;
   import flash.utils.getTimer;
   import ru.InputPanel;
   import ru.antkarlov.utils.Console;
   import ru.antkarlov.utils.ConsoleMethods;
   import starling.core.Starling;
   import starling.events.ResizeEvent;
   import sys.CallLater;
   import visual.Render;
   import visual.screen;
   import world.Universe;
   
   [SWF(width="320",height="240",backgroundColor="#1f2726",frameRate="60")]
   public class Main extends Sprite
   {
      
      public static var console:Console;
      
      public static var InputNative:InputPanel;
      
      public static var trace:Function;
      
      public static const _version:int = 10000213;
      
      public static const isIOS:Boolean = false;
      
      public static const isPC:Boolean = false;
      
      public static const isDemo:Boolean = false;
      
      public static const Console2:Class = Main_Console2;
      
      public static const Console2_name:String = "Bavaria Regular";
      
      public static var _SHIFT_TOP:Number = 4;
      
      public static var _SHIFT_BOTTOM:Number = 2;
      
      public static var _SHIFT_LEFT:Number = 2;
      
      public static var _SHIFT_RIGHT:Number = 2;
      
      public static var screenWidth:int = 320;
      
      public static var screenHeight:int = 240;
      
      public static var screenWidthDefault:int = 320;
      
      public static var screenHeightDefault:int = 240;
      
      internal static var callLater:CallLater = new CallLater();
      
      private var _starling:Starling;
      
      internal var _launcher_added_to_stage:Boolean = false;
      
      internal var _launcher_resized:Boolean = false;
      
      internal var _launcher_started:Boolean = false;
      
      internal var _launcher_max_time_wait:Number = 5;
      
      internal var _launcher_time_waited:Number = 0;
      
      internal var _launcher_deltaTime:Number = 0;
      
      internal var _launcher_lastTick:Number = 0;
      
      internal var wrongPhone:Boolean = false;
      
      public function Main()
      {
         super();
         var _loc1_:ContextMenu = new ContextMenu();
         _loc1_.hideBuiltInItems();
         if(isIOS == false)
         {
            if(Application.isSupported)
            {
               Application.service.setStage(stage);
               Application.service.display.namespace1::setDisplayMode(DisplayMode.IMMERSIVE,LayoutMode.CUTOUT_SHORT_EDGES);
               Application.service.setStatusBarHidden(true);
            }
         }
         addEventListener(Event.ENTER_FRAME,this.stage_enterFrame);
         this.StartLauncher();
      }
      
      private function StartLauncher() : void
      {
         if(stage == null)
         {
            addEventListener(Event.ADDED_TO_STAGE,this.addedToStage);
         }
         else
         {
            this._launcher_added_to_stage = true;
         }
         stage.addEventListener(ResizeEvent.RESIZE,this.resizeStage);
      }
      
      private function CheckCanLaunch() : void
      {
         if(this._launcher_started)
         {
            return;
         }
         if((this._launcher_time_waited > this._launcher_max_time_wait || this._launcher_resized) && this._launcher_added_to_stage)
         {
            if(isIOS)
            {
               if(Application.isSupported)
               {
                  Application.service.setStage(stage);
                  Application.service.display.namespace1::setDisplayMode(DisplayMode.IMMERSIVE,LayoutMode.CUTOUT_SHORT_EDGES);
                  Application.service.setStatusBarHidden(true);
               }
            }
            this._launcher_started = true;
            removeEventListener(Event.ADDED_TO_STAGE,this.addedToStage);
            stage.removeEventListener(ResizeEvent.RESIZE,this.resizeStage);
            removeEventListener(Event.ENTER_FRAME,this.stage_enterFrame);
            stage.scaleMode = StageScaleMode.SHOW_ALL;
            stage.align = StageAlign.TOP_LEFT;
            this.stage.addEventListener(Event.DEACTIVATE,this.stage_deactivateHandler,false,0,true);
            if(isIOS == false)
            {
               this.init(null);
               NativeApplication.nativeApplication.addEventListener(Event.ACTIVATE,function(param1:*):void
               {
                  _starling.start();
                  if(stage)
                  {
                     stage.quality = stage.quality;
                  }
               });
            }
            else
            {
               this.init(null);
            }
         }
      }
      
      private function addedToStage(param1:Event) : void
      {
         this._launcher_added_to_stage = true;
      }
      
      private function resizeStage(param1:Event) : void
      {
         this._launcher_resized = true;
      }
      
      private function stage_enterFrame(param1:Event) : void
      {
         this._launcher_deltaTime = (getTimer() - this._launcher_lastTick) / 1000;
         this._launcher_time_waited += this._launcher_deltaTime;
         this.CheckCanLaunch();
         this._launcher_lastTick = getTimer();
      }
      
      private function stage_deactivateHandler(param1:Event) : void
      {
         if(isPC)
         {
            return;
         }
         stage.frameRate = 0;
         Render._paused = true;
         if(Game.SoundManager != null)
         {
            Game.SoundManager.musicGroup.masterVolume = 0;
            Game.SoundManager.effectsGroup.masterVolume = 0;
         }
         this.stage.addEventListener(Event.ACTIVATE,this.stage_activateHandler,false,0,true);
      }
      
      private function stage_activateHandler(param1:Event) : void
      {
         if(isPC)
         {
            return;
         }
         stage.frameRate = 60;
         Render._paused = false;
         if(Game.SoundManager != null)
         {
            Game.SoundManager.musicGroup.masterVolume = Game.SoundManager.volume_music;
            Game.SoundManager.effectsGroup.masterVolume = Game.SoundManager.volume_effects;
         }
         this.stage.removeEventListener(Event.ACTIVATE,this.stage_activateHandler);
      }
      
      private function init(param1:Event) : void
      {
         if(param1 != null)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this.init);
         }
         this.Init();
      }
      
      private function Init() : void
      {
         var _loc3_:DisplayCutout = null;
         NativeApplication.nativeApplication.systemIdleMode = SystemIdleMode.KEEP_AWAKE;
         NativeApplication.nativeApplication.addEventListener(KeyboardEvent.KEY_DOWN,this.CheckKeypress);
         NativeApplication.nativeApplication.addEventListener(KeyboardEvent.KEY_UP,this.CheckKeyUnpress);
         var _loc1_:Number = 0;
         stage.quality = "low";
         if(isPC == false && isIOS == false)
         {
            screenWidth = Screen.mainScreen.visibleBounds.width;
            screenHeight = Screen.mainScreen.visibleBounds.height;
         }
         else
         {
            screenWidth = stage.fullScreenWidth;
            screenHeight = stage.fullScreenHeight;
         }
         if(screenWidth > 500)
         {
            _loc1_ = Math.min(Math.max(1,Math.floor(screenHeight / 212)),Math.max(1,Math.floor(screenWidth / 320)));
         }
         else
         {
            _loc1_ = Math.max(1,screenWidth / 320);
         }
         _loc1_ = Math.min(screenWidth / screenWidthDefault,screenHeight / screenHeightDefault);
         screen._graphics_scale = _loc1_;
         if(Application.isSupported)
         {
            if(Application.service.display.namespace1::willCutoutAffectView)
            {
               _loc3_ = Application.service.display.namespace1::getDisplayCutout();
               _SHIFT_TOP = Math.max(_SHIFT_TOP,_loc3_.safeInsetTop / _loc1_);
               _SHIFT_BOTTOM = Math.max(_SHIFT_BOTTOM,_loc3_.safeInsetBottom / _loc1_);
               _SHIFT_LEFT = Math.max(_SHIFT_LEFT,_loc3_.safeInsetLeft / _loc1_);
               _SHIFT_RIGHT = Math.max(_SHIFT_RIGHT,_loc3_.safeInsetRight / _loc1_);
               _SHIFT_TOP = Math.max(_SHIFT_TOP,_SHIFT_BOTTOM);
               _SHIFT_BOTTOM = Math.max(_SHIFT_TOP,_SHIFT_BOTTOM);
               _SHIFT_LEFT = Math.max(_SHIFT_LEFT,_SHIFT_RIGHT);
               _SHIFT_RIGHT = Math.max(_SHIFT_LEFT,_SHIFT_RIGHT);
            }
         }
         else if(isPC)
         {
            _SHIFT_LEFT = 20;
            _SHIFT_BOTTOM = 20;
            _SHIFT_TOP = Math.max(_SHIFT_TOP,_SHIFT_BOTTOM);
            _SHIFT_BOTTOM = Math.max(_SHIFT_TOP,_SHIFT_BOTTOM);
            _SHIFT_LEFT = Math.max(_SHIFT_LEFT,_SHIFT_RIGHT);
            _SHIFT_RIGHT = Math.max(_SHIFT_LEFT,_SHIFT_RIGHT);
         }
         var _loc2_:flash.geom.Rectangle = new flash.geom.Rectangle(0,0,screenWidth,screenHeight);
         screenWidth /= _loc1_;
         screenHeight /= _loc1_;
         screen.width = screenWidth;
         screen.height = screenHeight;
         this._starling = new Starling(Game,stage,_loc2_);
         this._starling.antiAliasing = 0;
         this._starling.stage.stageWidth = screenWidth;
         this._starling.stage.stageHeight = screenHeight;
         this._starling.start();
         if(isPC == true)
         {
            console = Console.getInstance();
            console.initialize(stage);
            console.register(ConsoleMethods.itemlist,"itemlist","- show all registred item types");
            console.register(ConsoleMethods.fademode,"fade","[1 or 0] - switch tiles fade mode");
            console.register(ConsoleMethods.GC,"gc","- runs garbage collection");
            console.register(ConsoleMethods.rain,"rain","[1 or 0] - start|stop rain");
            console.register(ConsoleMethods.addItem,"additem","[id,count] - add items to player\'s inventory");
            console.register(ConsoleMethods.Save,"save","- saves game");
            console.register(ConsoleMethods.Load,"load","- loads game");
            console.register(ConsoleMethods.New,"new","- creates new game");
            console.register(ConsoleMethods.Unload,"unload","- destroy current game");
            console.register(ConsoleMethods.Time,"time","[0 - 24] - set day time");
            console.register(ConsoleMethods.MobList,"mobs","- show all mob types");
            console.register(ConsoleMethods.SpawnMob,"addmob","[type_id,count] - place selected mob near player");
            console.register(ConsoleMethods.TaskComplete,"task","[last_id] - finish task till id");
         }
         InputNative = InputPanel.getInstance();
         InputNative.initialize(stage,this._starling,_loc1_);
      }
      
      private function GetScreenSize() : Number
      {
         var _loc1_:int = 0;
         var _loc2_:URLVariables = null;
         _loc2_ = new URLVariables();
         _loc2_.decode(Capabilities.serverString);
         _loc1_ = parseInt(_loc2_.DP,10);
         var _loc3_:Number = Math.sqrt(stage.fullScreenWidth * stage.fullScreenWidth + stage.fullScreenHeight * stage.fullScreenHeight);
         return _loc3_ / _loc1_;
      }
      
      private function checkForOrientationChange() : void
      {
         if(height > width)
         {
            if(stage)
            {
               stage.setOrientation(StageOrientation.ROTATED_RIGHT);
            }
            else
            {
               callLater.callLater(this.checkForOrientationChange,null,this);
            }
         }
      }
      
      internal function CheckKeyUnpress(param1:KeyboardEvent) : void
      {
         switch(param1.keyCode)
         {
            case Keyboard.SHIFT:
               Universe._BUILD_MODE = false;
         }
      }
      
      internal function CheckKeypress(param1:KeyboardEvent) : void
      {
         switch(param1.keyCode)
         {
            case Keyboard.BACK:
               param1.preventDefault();
               param1.stopImmediatePropagation();
               break;
            case Keyboard.MENU:
               if(isPC == false)
               {
                  return;
               }
               if(console == null)
               {
                  return;
               }
               if(console.enabled == true)
               {
                  console.close();
               }
               else
               {
                  console.open();
               }
               break;
            case Keyboard.SEARCH:
               break;
            case Keyboard.SHIFT:
               Universe._BUILD_MODE = true;
         }
      }
   }
}

namespace namespace1 = "com.distriqt.extension.application.display:Display";
