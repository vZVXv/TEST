package ui
{
   import objects.resources.ResourceType;
   import objects.resources.ResourceTypes;
   
   public class inventoryItem
   {
      
      public static var _global_id:int = 0;
      
      public static var _redraw_request_global:Boolean = false;
      
      public var _id:int = 0;
      
      public var _count:int = 0;
      
      public var _res_type:ResourceType;
      
      public var _seed:int = 0;
      
      private var _durabilityPriv:int = 1;
      
      public var _tag:Object;
      
      private var _redraw_request_var:Boolean = false;
      
      public function inventoryItem()
      {
         super();
      }
      
      public function set _durability(param1:int) : void
      {
         this._durabilityPriv = param1;
         this._redraw_request = true;
      }
      
      public function get _durability() : int
      {
         return this._durabilityPriv;
      }
      
      public function set _redraw_request(param1:Boolean) : void
      {
         this._redraw_request_var = param1;
         _redraw_request_global = param1;
      }
      
      public function get _redraw_request() : Boolean
      {
         return this._redraw_request_var;
      }
      
      public function Destroy() : void
      {
         this._res_type = null;
         this._tag = null;
      }
      
      public function Drop() : void
      {
         this._count = 0;
         this._durabilityPriv = 1;
         this._redraw_request = true;
      }
      
      public function New(param1:ResourceType, param2:int = 1, param3:Boolean = true) : void
      {
         this._res_type = param1;
         this._durability = this._res_type._tool_durability;
         this._count = param2;
         this._id = _global_id;
         var _loc5_:int = int(_global_id + 1);
         _global_id = _loc5_;
         if(param3)
         {
            this._redraw_request = true;
         }
      }
      
      public function Load(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         this._durability = param4;
         this._res_type = ResourceTypes.GetResourceType(param1);
         this._id = param3;
         this._count = param2;
         this._seed = param5;
      }
      
      public function Remove() : Boolean
      {
         if(this._count >= 1)
         {
            --this._count;
            this._redraw_request = true;
            return true;
         }
         return false;
      }
      
      public function Add(param1:int = 1) : Boolean
      {
         if(this._count < 9999)
         {
            this._count = Math.min(this._count + param1,9999);
            this._redraw_request = true;
            return true;
         }
         return false;
      }
   }
}

