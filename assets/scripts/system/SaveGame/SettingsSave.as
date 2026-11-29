package system.SaveGame
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class SettingsSave implements IExternalizable
   {
      
      public var _tilesFade:int = 1;
      
      public var _weather:uint = 1;
      
      public var _Particals:int = 1;
      
      public var _reserved1:int = 1;
      
      public var _reserved2:int = 1;
      
      public var _reserved3:int = 1;
      
      public var _showObjectives:int = 1;
      
      public var _game_speed:int = 1;
      
      public var _reserved4:int = 1;
      
      public var _reserved5:int = 1;
      
      public var _musicVolume:Number = 1;
      
      public var _effectsVolume:Number = 1;
      
      public function SettingsSave()
      {
         super();
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeInt(this._tilesFade);
         param1.writeInt(this._weather);
         param1.writeInt(this._Particals);
         param1.writeInt(this._reserved1);
         param1.writeInt(this._reserved2);
         param1.writeInt(this._reserved3);
         param1.writeInt(this._showObjectives);
         param1.writeInt(this._game_speed);
         param1.writeInt(this._reserved4);
         param1.writeInt(this._reserved5);
         param1.writeDouble(this._musicVolume);
         param1.writeDouble(this._effectsVolume);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         this._tilesFade = param1.readInt();
         this._weather = param1.readInt();
         this._Particals = param1.readInt();
         this._reserved1 = param1.readInt();
         this._reserved2 = param1.readInt();
         this._reserved3 = param1.readInt();
         this._showObjectives = param1.readInt();
         this._game_speed = param1.readInt();
         this._reserved4 = param1.readInt();
         this._reserved5 = param1.readInt();
         this._musicVolume = param1.readDouble();
         this._effectsVolume = param1.readDouble();
      }
      
      public function Print() : void
      {
      }
   }
}

