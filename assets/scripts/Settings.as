package
{
   import flash.net.SharedObject;
   import flash.net.registerClassAlias;
   import system.SaveGame.SettingsSave;
   
   public class Settings
   {
      
      public static var SettingShareObjectName:String = "PixelTerraSettings";
      
      public static var tile_size:int = 32;
      
      public static var sprite_fps:int = 7;
      
      public static var _tilesFade:int = 1;
      
      public static var _weather:uint = 1;
      
      public static var _Particals:int = 1;
      
      public static var _reserved1:int = 1;
      
      public static var _reserved2:int = 1;
      
      public static var _reserved3:int = 1;
      
      public static var _showObjectives:int = 1;
      
      public static var _game_speed:int = 1;
      
      public static var _reserved4:int = 1;
      
      public static var _reserved5:int = 1;
      
      public static var _musicVolume:Number = 1;
      
      public static var _effectsVolume:Number = 1;
      
      public function Settings()
      {
         super();
      }
      
      public static function LoadSettings() : void
      {
         var _loc1_:SharedObject = null;
         var _loc2_:SettingsSave = null;
         registerClassAlias("SettingsSave",SettingsSave);
         try
         {
            _loc1_ = SharedObject.getLocal(SettingShareObjectName);
            _loc2_ = _loc1_.data["Settings"];
            if(_loc2_ != null)
            {
               _effectsVolume = _loc2_._effectsVolume;
               _musicVolume = _loc2_._musicVolume;
               _tilesFade = _loc2_._tilesFade;
               _weather = _loc2_._weather;
               _Particals = _loc2_._Particals;
               _reserved1 = _loc2_._reserved1;
               _reserved2 = _loc2_._reserved2;
               _reserved3 = _loc2_._reserved3;
               _showObjectives = _loc2_._showObjectives;
               _game_speed = _loc2_._game_speed;
               _reserved4 = _loc2_._reserved4;
               _reserved5 = _loc2_._reserved5;
            }
         }
         catch(err:Error)
         {
         }
      }
      
      public static function SaveSettings() : void
      {
         registerClassAlias("SettingsSave",SettingsSave);
         var _loc1_:SharedObject = SharedObject.getLocal(SettingShareObjectName);
         var _loc2_:SettingsSave = new SettingsSave();
         _loc2_._effectsVolume = _effectsVolume;
         _loc2_._musicVolume = _musicVolume;
         _loc2_._tilesFade = _tilesFade;
         _loc2_._weather = _weather;
         _loc2_._Particals = _Particals;
         _loc2_._reserved1 = _reserved1;
         _loc2_._reserved2 = _reserved2;
         _loc2_._reserved3 = _reserved3;
         _loc2_._showObjectives = _showObjectives;
         _loc2_._game_speed = _game_speed;
         _loc2_._reserved4 = _reserved4;
         _loc2_._reserved5 = _reserved5;
         _loc1_.data["Settings"] = _loc2_;
      }
   }
}

