package system.SaveGame
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class HeroSave implements IExternalizable
   {
      
      public var _gender:int = 0;
      
      public var _headType:int = 0;
      
      public var _bodyType:int = 0;
      
      public var _legType:int = 0;
      
      public var _level:int = 0;
      
      public var _exp:int = 0;
      
      public var _reserved1:int = 0;
      
      public var _reserved2:int = 0;
      
      public var _reserved3:int = 0;
      
      public var _reserved4:int = 0;
      
      public var _reserved5:int = 0;
      
      public var _reserved6:int = 0;
      
      public var _reserved7:int = 0;
      
      public var _reserved8:int = 0;
      
      public var _reserved9:int = 0;
      
      public function HeroSave()
      {
         super();
      }
      
      public function Print() : void
      {
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeInt(this._gender);
         param1.writeInt(this._headType);
         param1.writeInt(this._bodyType);
         param1.writeInt(this._legType);
         param1.writeInt(this._level);
         param1.writeInt(this._exp);
         param1.writeInt(this._reserved1);
         param1.writeInt(this._reserved2);
         param1.writeInt(this._reserved3);
         param1.writeInt(this._reserved4);
         param1.writeInt(this._reserved5);
         param1.writeInt(this._reserved6);
         param1.writeInt(this._reserved7);
         param1.writeInt(this._reserved8);
         param1.writeInt(this._reserved9);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         this._gender = param1.readInt();
         this._headType = param1.readInt();
         this._bodyType = param1.readInt();
         this._legType = param1.readInt();
         this._level = param1.readInt();
         this._exp = param1.readInt();
         this._reserved1 = param1.readInt();
         this._reserved2 = param1.readInt();
         this._reserved3 = param1.readInt();
         this._reserved4 = param1.readInt();
         this._reserved5 = param1.readInt();
         this._reserved6 = param1.readInt();
         this._reserved7 = param1.readInt();
         this._reserved8 = param1.readInt();
         this._reserved9 = param1.readInt();
      }
   }
}

