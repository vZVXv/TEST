package objects.resources
{
   public class CraftResult
   {
      
      public var _resource:ResourceType;
      
      public var _recipe:CraftReceipt;
      
      public var _count:int;
      
      public function CraftResult(param1:ResourceType, param2:int, param3:CraftReceipt)
      {
         super();
         this._resource = param1;
         this._count = param2;
         this._recipe = param3;
      }
   }
}

