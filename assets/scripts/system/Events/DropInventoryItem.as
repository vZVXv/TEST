package system.Events
{
   import objects.resources.ResourceType;
   
   public class DropInventoryItem
   {
      
      public var _res_type:ResourceType;
      
      public var _count:int;
      
      public var _throw:Boolean;
      
      public var _seed:int;
      
      public var _durability:int;
      
      public function DropInventoryItem(param1:ResourceType, param2:int, param3:int, param4:Boolean = true, param5:int = 0)
      {
         super();
         this._res_type = param1;
         this._count = param2;
         this._throw = param4;
         this._seed = param5;
         this._durability = param3;
      }
   }
}

