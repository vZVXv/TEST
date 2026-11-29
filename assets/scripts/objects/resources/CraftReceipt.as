package objects.resources
{
   public class CraftReceipt
   {
      
      public static var _global_id:int = 0;
      
      public var _name:String;
      
      public var _mode:uint;
      
      public var _resource_ids:Vector.<int>;
      
      public var _result_res:ResourceType;
      
      public var _result_count:int;
      
      public var _resource_ids_str:Vector.<String>;
      
      public var _resource_ids_str_l:int = 0;
      
      public var _id:int = 0;
      
      public var _visible:Boolean = false;
      
      public var _discription:String;
      
      public var _CraftTime:int = 0;
      
      public var _positionMean:Boolean;
      
      public var _only_in_full_version:Boolean = false;
      
      public function CraftReceipt(param1:String, param2:uint, param3:*, param4:ResourceType, param5:String = "", param6:int = 1, param7:Boolean = true)
      {
         super();
         this._id = _global_id;
         var _loc9_:int = int(_global_id + 1);
         _global_id = _loc9_;
         this._name = param1;
         this._mode = param2;
         this._resource_ids = param3 as Vector.<int>;
         this._result_res = param4;
         this._discription = param5;
         this._result_count = param6;
         this._positionMean = param7;
         this._resource_ids_str = new Vector.<String>();
         this._resource_ids_str.push(CraftReceiptStr(param3));
         this._resource_ids_str_l = 1;
      }
      
      public static function CraftReceiptStr(param1:*) : String
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = "";
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(param1[_loc2_] > -1)
            {
               _loc5_ = int(param1[_loc2_]);
               _loc4_++;
            }
            _loc6_ += param1[_loc2_].toString() + ";";
            _loc2_++;
         }
         if(_loc4_ == 1)
         {
            _loc6_ = _loc5_.toString();
         }
         return _loc6_;
      }
      
      public function AddAltCombo(param1:*) : void
      {
         this._resource_ids_str.push(CraftReceiptStr(param1));
         ++this._resource_ids_str_l;
      }
      
      public function Destroy() : void
      {
         this._resource_ids = null;
         this._result_res = null;
         this._resource_ids_str = null;
      }
   }
}

