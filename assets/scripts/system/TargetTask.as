package system
{
   import objects.resources.ResourceType;
   
   public class TargetTask
   {
      
      public var _discription:String;
      
      public var _id:int;
      
      public var _resource:ResourceType;
      
      public function TargetTask(param1:int, param2:String, param3:ResourceType)
      {
         super();
         this._discription = param2;
         this._id = param1;
         this._resource = param3;
      }
   }
}

