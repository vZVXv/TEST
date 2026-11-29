package objects.resources
{
   public class ToolType
   {
      
      public static const NOT_A_TOOL:ToolType = new ToolType("not_a_tool");
      
      public static const PICKAXE:ToolType = new ToolType("pickaxe");
      
      public static const AXE:ToolType = new ToolType("axe");
      
      public static const SWORD:ToolType = new ToolType("sword");
      
      public static const SHOVEL:ToolType = new ToolType("shovel");
      
      public static const HAMMER:ToolType = new ToolType("hammer");
      
      public static const HOE:ToolType = new ToolType("hoe");
      
      public static const WATERCAN:ToolType = new ToolType("watercan");
      
      public static const BOW:ToolType = new ToolType("bow");
      
      private static var _enumCreated:Boolean = false;
      
      _enumCreated = true;
      
      private var _typeName:String;
      
      public function ToolType(param1:String)
      {
         super();
         if(_enumCreated)
         {
            throw new Error("The enum is already created.");
         }
         this._typeName = param1;
      }
      
      public function get Name() : String
      {
         return this._typeName;
      }
   }
}

