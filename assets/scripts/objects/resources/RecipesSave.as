package objects.resources
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class RecipesSave implements IExternalizable
   {
      
      public var _visible:Vector.<int>;
      
      public var _ids:Vector.<int>;
      
      public function RecipesSave()
      {
         super();
      }
      
      public function InsertRecipes(param1:Vector.<CraftReceipt>) : void
      {
         this._visible = new Vector.<int>();
         this._ids = new Vector.<int>();
         if(param1 == null)
         {
            return;
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1[_loc3_]._visible)
            {
               this._visible.push(1);
            }
            else
            {
               this._visible.push(0);
            }
            this._ids.push(param1[_loc3_]._id);
            _loc3_++;
         }
      }
      
      public function Print() : void
      {
      }
      
      public function LoadRecipes(param1:Vector.<CraftReceipt>) : void
      {
         if(param1 == null || this._visible == null || this._ids == null)
         {
            return;
         }
         var _loc2_:Boolean = true;
         var _loc3_:int = Math.min(param1.length,this._visible.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param1[_loc4_]._id == this._ids[_loc4_])
            {
               if(this._visible[_loc4_] == 0)
               {
                  _loc2_ = false;
               }
               else
               {
                  _loc2_ = true;
               }
               param1[_loc4_]._visible = _loc2_;
            }
            _loc4_++;
         }
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeObject(this._visible);
         param1.writeObject(this._ids);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         this._visible = param1.readObject();
         this._ids = param1.readObject();
      }
   }
}

