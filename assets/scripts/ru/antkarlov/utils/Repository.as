package ru.antkarlov.utils
{
   import flash.utils.Dictionary;
   
   public dynamic class Repository extends Dictionary
   {
      
      public function Repository(param1:Boolean = true)
      {
         super(param1);
      }
      
      public function setValue(param1:String, param2:*) : void
      {
         this[param1] = param2;
      }
      
      public function getValue(param1:String) : *
      {
         if(this[param1] != null)
         {
            return this[param1];
         }
         return null;
      }
      
      public function getKey(param1:*) : String
      {
         var _loc2_:String = null;
         for(_loc2_ in this)
         {
            if(this[_loc2_] == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function remove(param1:String) : void
      {
         this[param1] = null;
      }
      
      public function containsKey(param1:String) : Boolean
      {
         return this[param1] != null;
      }
      
      public function containsValue(param1:*) : Boolean
      {
         var _loc2_:String = null;
         for(_loc2_ in this)
         {
            if(this[_loc2_] == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function clear() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this)
         {
            this[_loc1_] = null;
         }
      }
      
      public function get size() : int
      {
         var _loc2_:String = null;
         var _loc1_:int = 0;
         for(_loc2_ in this)
         {
            if(this[_loc2_] != null)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public function get isEmpty() : Boolean
      {
         var _loc2_:String = null;
         var _loc1_:int = 0;
         for(_loc2_ in this)
         {
            if(this[_loc2_] != null)
            {
               _loc1_++;
            }
         }
         return _loc1_ <= 0;
      }
   }
}

