package
{
   import assets.*;
   import flash.geom.*;
   import flash.net.SharedObject;
   import flash.utils.setTimeout;
   import starling.core.Starling;
   import starling.display.Sprite;
   import starling.events.ResizeEvent;
   import starling.text.BitmapFont;
   import starling.text.TextField;
   import starling.textures.Texture;
   import starling.utils.*;
   import ui.loadScreen;
   import ui.mainMenu;
   import world.Universe;
   
   public class Game extends Sprite
   {
      
      public static var SoundManager:SoundLite;
      
      public static var instance:Game;
      
      public static var AM:AssetManager = new AssetManager(1,false);
      
      public var loadSCR:loadScreen;
      
      private var licenseShareSlot:String = "PixelTerraLicense";
      
      public function Game()
      {
         super();
         lang.Init();
         instance = this;
         this.PreLoad();
      }
      
      private function onResize(param1:ResizeEvent, param2:Point) : void
      {
         RectangleUtil.fit(new flash.geom.Rectangle(0,0,stage.stageWidth,stage.stageHeight),new flash.geom.Rectangle(0,0,param2.x,param2.y),ScaleMode.SHOW_ALL,false,Starling.current.viewPort);
      }
      
      public function PreLoad() : void
      {
         AM.useMipMaps = false;
         AM.verbose = true;
         AM.enqueue(preload_asset);
         AM.loadQueue(function(param1:Number):void
         {
            if(param1 == 1)
            {
               Load();
            }
         });
      }
      
      public function Load() : void
      {
         var texture:Texture = Game.AM.getTextureAtlas("icons_buttons").getTexture("FontTexture");
         var xml:XML = XML(new preload_asset.font_atlas());
         var bmp_font:BitmapFont = new BitmapFont(texture,xml);
         TextField.registerBitmapFont(bmp_font);
         this.loadSCR = new loadScreen();
         addChild(this.loadSCR);
         AM.enqueue(world_asset);
         AM.enqueue(sound_asset);
         AM.loadQueue(function(param1:Number):void
         {
            loadSCR.SetPercent(Math.floor(param1 * 100));
            if(param1 == 1)
            {
               setTimeout(StartGame,50);
            }
         });
      }
      
      public function LoadGame() : void
      {
         if(Universe.instance != null)
         {
            Universe.instance.Unload();
         }
         var _loc1_:Universe = new Universe(3,true,900);
         addChild(_loc1_);
      }
      
      public function StartGame() : void
      {
         Settings.LoadSettings();
         this.CheckLicense();
      }
      
      private function CheckLicenseSave() : Boolean
      {
         var _loc1_:SharedObject = SharedObject.getLocal(this.licenseShareSlot);
         if(_loc1_ == null)
         {
            return false;
         }
         if(_loc1_.data["License"] == null)
         {
            return false;
         }
         if(_loc1_.data["License"] == 0)
         {
            return false;
         }
         return true;
      }
      
      private function SaveLicenseSave() : void
      {
         var _loc1_:SharedObject = SharedObject.getLocal(this.licenseShareSlot);
         _loc1_.data["License"] = 1;
      }
      
      private function CheckLicenseOK() : void
      {
         if(this.loadSCR != null)
         {
            removeChild(this.loadSCR,true);
            this.loadSCR.dispose();
            this.loadSCR = null;
         }
         SoundManager = new SoundLite();
         SoundManager.volume_music = Settings._musicVolume;
         SoundManager.volume_effects = Settings._effectsVolume;
         var _loc1_:mainMenu = new mainMenu(true);
         addChild(_loc1_);
      }
      
      private function CheckLicense() : void
      {
         this.CheckLicenseOK();
      }
   }
}

