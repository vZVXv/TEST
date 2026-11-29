package objects.blocks
{
   import objects.resources.ResourceType;
   
   public class DoorType
   {
      
      public var resource:ResourceType;
      
      public var Horizontal:Block;
      
      public var HorizontalOpen:Block;
      
      public var Vertical:Block;
      
      public var VerticalOpen:Block;
      
      private var allBlocks:Vector.<Block>;
      
      public function DoorType(param1:ResourceType, param2:Block, param3:Block, param4:Block, param5:Block)
      {
         super();
         this.resource = param1;
         this.Horizontal = param2;
         this.HorizontalOpen = param3;
         this.Vertical = param4;
         this.VerticalOpen = param5;
         this.allBlocks = new Vector.<Block>(4,true);
         this.allBlocks[0] = this.Horizontal;
         this.allBlocks[1] = this.HorizontalOpen;
         this.allBlocks[2] = this.Vertical;
         this.allBlocks[3] = this.VerticalOpen;
      }
      
      public function Destory() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < 4)
         {
            this.allBlocks[_loc1_] = null;
            _loc1_++;
         }
         this.resource = null;
         this.Horizontal = null;
         this.HorizontalOpen = null;
         this.Vertical = null;
         this.VerticalOpen = null;
      }
      
      public function GetChangeBlock(param1:Block) : Block
      {
         if(this.Horizontal.block_numer == param1.block_numer)
         {
            return this.HorizontalOpen;
         }
         if(this.HorizontalOpen.block_numer == param1.block_numer)
         {
            return this.Horizontal;
         }
         if(this.Vertical.block_numer == param1.block_numer)
         {
            return this.VerticalOpen;
         }
         if(this.VerticalOpen.block_numer == param1.block_numer)
         {
            return this.Vertical;
         }
         return null;
      }
   }
}

