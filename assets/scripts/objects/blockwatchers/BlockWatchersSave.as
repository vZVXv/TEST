package objects.blockwatchers
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class BlockWatchersSave implements IExternalizable
   {
      
      public var _durationNow:Vector.<int>;
      
      public var _typeIDs:Vector.<int>;
      
      public var _x:Vector.<int>;
      
      public var _y:Vector.<int>;
      
      public function BlockWatchersSave()
      {
         super();
      }
      
      public function InsertWatchers(param1:Vector.<BlockWatcher>) : void
      {
         this._durationNow = new Vector.<int>();
         this._typeIDs = new Vector.<int>();
         this._x = new Vector.<int>();
         this._y = new Vector.<int>();
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this._x.push(param1[int(_loc2_)]._X);
            this._y.push(param1[int(_loc2_)]._Y);
            this._typeIDs.push(param1[int(_loc2_)]._type._id);
            this._durationNow.push(param1[int(_loc2_)]._durationNow);
            _loc2_++;
         }
      }
      
      public function GetWatchers() : Vector.<BlockWatcher>
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:BlockWatcherType = null;
         var _loc5_:BlockWatcher = null;
         var _loc1_:Vector.<BlockWatcher> = new Vector.<BlockWatcher>();
         if(this._durationNow != null)
         {
            _loc2_ = 0;
            _loc3_ = int(this._durationNow.length);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _loc4_ = BlockWatcherTypes.GetTypeByID(this._typeIDs[int(_loc2_)]);
               if(_loc4_ != null)
               {
                  _loc5_ = new BlockWatcher(this._x[int(_loc2_)],this._y[int(_loc2_)],_loc4_,this._durationNow[int(_loc2_)]);
                  _loc1_.push(_loc5_);
               }
               _loc2_++;
            }
         }
         return _loc1_;
      }
      
      public function Print() : void
      {
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeObject(this._durationNow);
         param1.writeObject(this._typeIDs);
         param1.writeObject(this._x);
         param1.writeObject(this._y);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         this._durationNow = param1.readObject();
         this._typeIDs = param1.readObject();
         this._x = param1.readObject();
         this._y = param1.readObject();
      }
   }
}

