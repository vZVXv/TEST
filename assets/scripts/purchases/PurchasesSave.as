package purchases
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class PurchasesSave implements IExternalizable
   {
      
      public var _data:Vector.<int>;
      
      public var _offered:Vector.<int>;
      
      public function PurchasesSave()
      {
         super();
      }
      
      public function Print() : void
      {
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeObject(this._data);
         param1.writeObject(this._offered);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         this._data = param1.readObject();
         this._offered = param1.readObject();
      }
   }
}

