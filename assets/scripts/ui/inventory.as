package ui
{
   import objects.resources.Craft;
   import objects.resources.CraftResult;
   import objects.resources.EquipmentProperties;
   import objects.resources.EquipmentResultProprties;
   import objects.resources.EquipmentType;
   import objects.resources.ResourceEffect;
   import objects.resources.ResourceType;
   import objects.resources.ResourceTypes;
   import objects.resources.ToolType;
   import starling.core.Starling;
   import starling.display.Sprite;
   import system.Events.Events;
   import system.Events.NotificationRequest;
   import system.Rndm;
   
   public class inventory extends Sprite
   {
      
      public static var equipment_properties:EquipmentResultProprties;
      
      public var equipment_properties_updated:Boolean = false;
      
      public var items:Vector.<inventoryItem>;
      
      public var _items_count:int = 0;
      
      public var items_craft:Vector.<inventoryItem>;
      
      public var _items_craft_count:int = 0;
      
      public var items_quick:Vector.<inventoryItem>;
      
      public var _items_quick_count:int = 0;
      
      public var items_equip:Vector.<inventoryItem>;
      
      public var _items_equip_count:int = 0;
      
      public var selected_quick:int = -1;
      
      public var _craft:Craft;
      
      private var _craftMode_var:int = 0;
      
      private var _requestCounter:int = 0;
      
      private var _requestQuickUse:String = null;
      
      private var _slotQuickUse:int = -1;
      
      private var _requestInvUse:String = null;
      
      private var _slotInvUse:int = -1;
      
      public function inventory(param1:int = 20, param2:int = 10, param3:int = 5, param4:int = 4)
      {
         super();
         equipment_properties = new EquipmentResultProprties();
         var _loc5_:int = 0;
         this.items = new Vector.<inventoryItem>(param1,true);
         _loc5_ = 0;
         while(_loc5_ < param1)
         {
            this.items[int(_loc5_)] = new inventoryItem();
            this.items[int(_loc5_)].New(ResourceTypes.res_Wood,0);
            _loc5_++;
         }
         this.items_craft = new Vector.<inventoryItem>(param2,true);
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            this.items_craft[int(_loc5_)] = new inventoryItem();
            this.items_craft[int(_loc5_)].New(ResourceTypes.res_Wood,0);
            _loc5_++;
         }
         this.items_quick = new Vector.<inventoryItem>(param3,true);
         _loc5_ = 0;
         while(_loc5_ < param3)
         {
            this.items_quick[int(_loc5_)] = new inventoryItem();
            this.items_quick[int(_loc5_)].New(ResourceTypes.res_Wood,0);
            _loc5_++;
         }
         this.items_equip = new Vector.<inventoryItem>(param4,true);
         _loc5_ = 0;
         while(_loc5_ < param4)
         {
            this.items_equip[int(_loc5_)] = new inventoryItem();
            this.items_equip[int(_loc5_)].New(ResourceTypes.res_Wood,0);
            _loc5_++;
         }
         this._items_count = param1;
         this._items_craft_count = param2;
         this._items_quick_count = param3;
         this._items_equip_count = param4;
         this._craft = new Craft();
      }
      
      public function CalculateEquipmentProperties() : void
      {
         var _loc2_:EquipmentProperties = null;
         var _loc3_:* = undefined;
         equipment_properties.Clear();
         var _loc1_:int = 0;
         while(_loc1_ < this._items_equip_count)
         {
            if(this.items_equip[int(_loc1_)]._count > 0 && this.items_equip[int(_loc1_)]._res_type._equipmentType != EquipmentType.NOT_EQUIPMENT)
            {
               _loc2_ = this.items_equip[int(_loc1_)]._res_type._equipmentProperties;
               _loc3_ = _loc2_.getRandom(this.items_equip[int(_loc1_)]._seed);
               equipment_properties.AddProperties(_loc3_);
               _loc3_ = null;
               _loc2_ = null;
            }
            _loc1_++;
         }
         this.equipment_properties_updated = true;
      }
      
      public function get _selectedTool() : ToolType
      {
         if(this.selected_quick < 0 || this.selected_quick >= this.items_quick.length)
         {
            return ToolType.NOT_A_TOOL;
         }
         if(this.items_quick[this.selected_quick]._res_type._toolType == ToolType.NOT_A_TOOL)
         {
            return ToolType.NOT_A_TOOL;
         }
         if(this.items_quick[this.selected_quick]._count <= 0)
         {
            return ToolType.NOT_A_TOOL;
         }
         return this.items_quick[this.selected_quick]._res_type._toolType;
      }
      
      public function get _selectedToolDmg() : int
      {
         if(this.selected_quick < 0 || this.selected_quick >= this.items_quick.length)
         {
            return 1;
         }
         if(this.items_quick[this.selected_quick]._res_type._toolType == ToolType.NOT_A_TOOL)
         {
            return 1;
         }
         if(this.items_quick[this.selected_quick]._count <= 0)
         {
            return 1;
         }
         return this.items_quick[this.selected_quick]._res_type._damage;
      }
      
      public function get _craftMode() : int
      {
         return this._craftMode_var;
      }
      
      public function set _craftMode(param1:int) : void
      {
         if(this._craftMode_var != param1)
         {
            this.DropCraftCells();
         }
         this._craftMode_var = param1;
      }
      
      private function DropCraftCells() : void
      {
         var _loc1_:int = int(this.items_craft.length);
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_)
         {
            this.RemoveFromCraft(_loc2_);
            _loc2_++;
         }
      }
      
      public function Unload() : void
      {
         this._craft.Unload();
         this._craft = null;
         this.MassDestroyItems(this.items);
         this.items = null;
         this._items_count = 0;
         this.MassDestroyItems(this.items_quick);
         this.items_quick = null;
         this._items_quick_count = 0;
         this.MassDestroyItems(this.items_equip);
         this.items_equip = null;
         this._items_equip_count = 0;
         this.MassDestroyItems(this.items_craft);
         this.items_craft = null;
         this._items_craft_count = 0;
         equipment_properties.Clear();
         equipment_properties = null;
      }
      
      public function ReduseItemdurability() : void
      {
         if(this.selected_quick < 0 || this.selected_quick >= this.items_quick.length)
         {
            return;
         }
         if(this.items_quick[this.selected_quick]._res_type._toolType == ToolType.NOT_A_TOOL)
         {
            return;
         }
         if(this.items_quick[this.selected_quick]._count <= 0)
         {
            return;
         }
         --this.items_quick[this.selected_quick]._durability;
         if(this.items_quick[this.selected_quick]._durability <= 0 && this.items_quick[this.selected_quick]._res_type._unbreakble == false)
         {
            this.items_quick[this.selected_quick].Remove();
            this.items_quick[this.selected_quick]._durability = this.items_quick[this.selected_quick]._res_type._tool_durability;
         }
      }
      
      private function MassDestroyItems(param1:Vector.<inventoryItem>) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            param1[_loc2_].Destroy();
            param1[_loc2_] = null;
            _loc2_++;
         }
         param1 = null;
         if(parent != null)
         {
            removeFromParent(true);
         }
      }
      
      public function Save() : inventorySave
      {
         var _loc1_:inventorySave = new inventorySave();
         _loc1_.InsertItems(this.items,this.items_quick,this.items_equip);
         return _loc1_;
      }
      
      public function Load(param1:inventorySave) : void
      {
         this.items = param1.GetItems();
         this.items_equip = param1.GetEquipItems();
         var _loc2_:int = 0;
         var _loc3_:int = int(this.items.length);
         var _loc4_:int = 0;
         var _loc5_:int = Math.min(param1._quickItems_links.length,this.items_quick.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               if(this.items[int(_loc2_)]._id == param1._quickItems_links[int(_loc4_)])
               {
                  this.items_quick[int(_loc4_)] = this.items[int(_loc2_)];
                  break;
               }
               _loc2_++;
            }
            _loc4_++;
         }
         this.CalculateEquipmentProperties();
      }
      
      public function GetBullet(param1:Boolean) : ResourceType
      {
         var _loc2_:int = int(this.items.length);
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.items[int(_loc3_)]._res_type._isBullet && this.items[int(_loc3_)]._count > 0)
            {
               if(param1)
               {
                  this.items[int(_loc3_)].Remove();
               }
               return this.items[int(_loc3_)]._res_type;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function SetCrafted(param1:CraftResult, param2:Boolean) : void
      {
         if(param1 == null)
         {
            if(this.items_craft[this._items_craft_count - 1]._count < 1)
            {
               this.items_craft[this._items_craft_count - 1]._count = 0;
            }
         }
         else
         {
            if(this.items_craft[this._items_craft_count - 1]._count > 0)
            {
               if(this.items_craft[this._items_craft_count - 1]._res_type._id != param1._resource._id)
               {
                  return;
               }
            }
            this.items_craft[this._items_craft_count - 1]._res_type = param1._resource;
            if(param2)
            {
               if(this.items_craft[this._items_craft_count - 1]._count < 1)
               {
                  this.items_craft[this._items_craft_count - 1]._count = -1;
               }
            }
            else if(this.items_craft[this._items_craft_count - 1]._count < 1)
            {
               this.items_craft[this._items_craft_count - 1]._count = param1._count;
            }
            else
            {
               this.items_craft[this._items_craft_count - 1]._count += param1._count;
            }
         }
         this.items_craft[this._items_craft_count - 1]._redraw_request = true;
      }
      
      public function CheckCraftItems() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Vector.<inventoryItem> = new Vector.<inventoryItem>(this._items_craft_count - 1,true);
         _loc1_ = 0;
         while(_loc1_ < this._items_craft_count - 1)
         {
            if(this.items_craft[int(_loc1_)]._count > 0)
            {
               _loc2_ = 0;
               while(_loc2_ < this._items_craft_count - 1)
               {
                  if(_loc3_[int(_loc2_)] == null)
                  {
                     _loc3_[int(_loc2_)] = new inventoryItem();
                     _loc3_[int(_loc2_)].New(this.items_craft[int(_loc1_)]._res_type,this.items_craft[int(_loc1_)]._count);
                     _loc3_[int(_loc2_)]._id = this.items_craft[int(_loc1_)]._id;
                     _loc3_[int(_loc2_)]._tag = int(1);
                     break;
                  }
                  if(_loc3_[int(_loc2_)]._id == this.items_craft[int(_loc1_)]._id)
                  {
                     if((_loc3_[int(_loc2_)]._tag as int) + 1 > _loc3_[int(_loc2_)]._count)
                     {
                        this.items_craft[int(_loc1_)] = new inventoryItem();
                        this.items_craft[int(_loc1_)].New(ResourceTypes.res_Wood,0);
                     }
                     else
                     {
                        _loc3_[int(_loc2_)]._tag = _loc3_[int(_loc2_)]._tag + 1;
                     }
                     break;
                  }
                  _loc2_++;
               }
            }
            _loc1_++;
         }
      }
      
      public function TryCraft() : CraftResult
      {
         var _loc1_:Vector.<int> = new Vector.<int>(this._items_craft_count - 1);
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._items_craft_count - 1)
         {
            if(this.items_craft[int(_loc2_)]._count > 0)
            {
               _loc1_[int(_loc2_)] = this.items_craft[int(_loc2_)]._res_type._id;
            }
            else
            {
               _loc1_[int(_loc2_)] = -1;
            }
            _loc2_++;
         }
         this._craft._mode = this._craftMode;
         var _loc3_:CraftResult = this._craft.CheckResourceCombo(_loc1_);
         if(_loc3_ == null)
         {
            return null;
         }
         if(this.items_craft[this._items_craft_count - 1]._count > 0)
         {
            if(this.items_craft[this._items_craft_count - 1]._res_type._id != _loc3_._resource._id)
            {
               return null;
            }
         }
         return _loc3_;
      }
      
      public function RemoveForCraft() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this._items_craft_count - 1)
         {
            this.items_craft[int(_loc1_)].Remove();
            _loc1_++;
         }
      }
      
      public function CollectCrafted() : void
      {
         while(this.items_craft[this._items_craft_count - 1]._count > 0)
         {
            if(this.Add(this.items_craft[this._items_craft_count - 1]._res_type,1,0,this.items_craft[this._items_craft_count - 1]._res_type._tool_durability) == false)
            {
               break;
            }
            this.items_craft[this._items_craft_count - 1].Remove();
         }
      }
      
      public function UseQuickItem(param1:int = -1, param2:String = null) : void
      {
         var _loc3_:Vector.<ResourceEffect> = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param2 == null)
         {
            if(param1 == -1)
            {
               return;
            }
            if(this.items_quick[param1]._res_type._effects == null)
            {
               return;
            }
            this._slotQuickUse = param1;
            ++this._requestCounter;
            this._requestQuickUse = "UseQuickItemRequest_" + this._requestCounter;
            Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[0],lang.notifications[1],this.items_quick[param1]._res_type._texture,this._requestQuickUse));
         }
         else if(param2 == this._requestQuickUse && this._slotQuickUse != -1)
         {
            if(this.items_quick[this._slotQuickUse]._res_type._effects != null)
            {
               _loc3_ = this.items_quick[this._slotQuickUse]._res_type._effects;
               _loc4_ = int(_loc3_.length);
               while(_loc5_ < _loc4_)
               {
                  Starling.current.stage.dispatchEventWith(Events.RESOURCE_EFFECT_ADD_REQUEST,true,_loc3_[_loc5_]);
                  _loc5_++;
               }
               this.items_quick[this._slotQuickUse].Remove();
            }
         }
      }
      
      public function UseInvItem(param1:int = -1, param2:String = null) : void
      {
         var _loc3_:Vector.<ResourceEffect> = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param2 == null)
         {
            if(param1 == -1)
            {
               return;
            }
            if(this.items[param1]._res_type._effects == null)
            {
               return;
            }
            this._slotInvUse = param1;
            ++this._requestCounter;
            this._requestInvUse = "UseInvItemRequest_" + this._requestCounter;
            Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[0],lang.notifications[1],this.items[param1]._res_type._texture,this._requestInvUse));
         }
         else if(param2 == this._requestInvUse && this._slotInvUse != -1)
         {
            if(this.items[this._slotInvUse]._res_type._effects != null)
            {
               _loc3_ = this.items[this._slotInvUse]._res_type._effects;
               _loc4_ = int(_loc3_.length);
               while(_loc5_ < _loc4_)
               {
                  Starling.current.stage.dispatchEventWith(Events.RESOURCE_EFFECT_ADD_REQUEST,true,_loc3_[_loc5_]);
                  _loc5_++;
               }
               this.items[this._slotInvUse].Remove();
            }
         }
      }
      
      public function SetEquip(param1:int, param2:int) : Boolean
      {
         if(this.items[param1]._count < 1)
         {
            return false;
         }
         if(this.items_equip[param2]._count > 0)
         {
            return false;
         }
         this.items_equip[param2] = this.items[param1];
         this.items_equip[param2]._redraw_request = true;
         this.RemoveFromInventoryComplete(param1);
         this.CalculateEquipmentProperties();
         return true;
      }
      
      public function SetQuick(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this._items_quick_count)
         {
            if(this.items_quick[int(_loc3_)]._id == this.items[param1]._id)
            {
               return;
            }
            _loc3_++;
         }
         if(this.items[param1]._count < 1)
         {
            return;
         }
         this.items_quick[param2] = this.items[param1];
         this.items_quick[param2]._redraw_request = true;
      }
      
      public function SetCraft(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this._items_craft_count - 1)
         {
            if(this.items_craft[int(_loc3_)]._id == this.items[param1]._id && this.items_craft[int(_loc3_)]._count > 0)
            {
               _loc4_++;
            }
            _loc3_++;
         }
         if(_loc4_ >= this.items[param1]._count)
         {
            return;
         }
         if(this.items[param1]._count < 1)
         {
            return;
         }
         this.items_craft[param2] = this.items[param1];
         this.items_craft[param2]._redraw_request = true;
      }
      
      public function RemoveFromInventoryComplete(param1:int) : void
      {
         if(this.items[param1]._count < 1)
         {
            return;
         }
         this.items[param1] = new inventoryItem();
         this.items[param1].New(ResourceTypes.res_Wood,0);
      }
      
      public function RemoveFromEquip(param1:int) : void
      {
         if(this.items_equip[param1]._count < 1)
         {
            return;
         }
         this.items_equip[param1] = new inventoryItem();
         this.items_equip[param1].New(ResourceTypes.res_Wood,0);
         this.CalculateEquipmentProperties();
      }
      
      public function RemoveFromCraft(param1:int) : void
      {
         if(this.items_craft[param1]._count < 1)
         {
            return;
         }
         this.items_craft[param1] = new inventoryItem();
         this.items_craft[param1].New(ResourceTypes.res_Wood,0);
      }
      
      public function RemoveFromQuick(param1:int) : void
      {
         if(this.items_quick[param1]._count < 1)
         {
            return;
         }
         this.items_quick[param1] = new inventoryItem();
         this.items_quick[param1].New(ResourceTypes.res_Wood,0);
      }
      
      public function RemoveFromInventory(param1:int) : Boolean
      {
         return this.items[param1].Remove();
      }
      
      public function SwapInInventory(param1:int, param2:int) : void
      {
         if(param1 > this.items.length || param2 > this.items.length)
         {
            return;
         }
         var _loc3_:inventoryItem = this.items[param1];
         var _loc4_:inventoryItem = this.items[param2];
         this.items[param1] = _loc4_;
         this.items[param2] = _loc3_;
         _loc3_._redraw_request = true;
         _loc4_._redraw_request = true;
      }
      
      public function SwapInQuick(param1:int, param2:int) : void
      {
         if(param1 > this.items_quick.length || param2 > this.items_quick.length)
         {
            return;
         }
         var _loc3_:inventoryItem = this.items_quick[param1];
         var _loc4_:inventoryItem = this.items_quick[param2];
         this.items_quick[param1] = _loc4_;
         this.items_quick[param2] = _loc3_;
         _loc3_._redraw_request = true;
         _loc4_._redraw_request = true;
      }
      
      public function SwapInCraft(param1:int, param2:int) : void
      {
         if(param1 > this.items_craft.length || param2 > this.items_craft.length)
         {
            return;
         }
         var _loc3_:inventoryItem = this.items_craft[param1];
         var _loc4_:inventoryItem = this.items_craft[param2];
         this.items_craft[param1] = _loc4_;
         this.items_craft[param2] = _loc3_;
         _loc3_._redraw_request = true;
         _loc4_._redraw_request = true;
      }
      
      public function PutIn(param1:inventoryItem, param2:int = -1) : Boolean
      {
         var _loc4_:int = 0;
         if(param1._res_type._treasure && param1._res_type._treasure_founded == false)
         {
            param1._res_type._treasure_founded = true;
            Game.SoundManager.play_result_success();
            Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[24],lang.notifications[24],param1._res_type._texture,"NoID"));
         }
         if(param1._seed == 0)
         {
            if(param1._res_type._equipmentType != EquipmentType.NOT_EQUIPMENT)
            {
               if(param1._res_type._equipmentProperties != null)
               {
                  param1._seed = Rndm.integer(0,100000);
               }
            }
         }
         var _loc3_:int = -1;
         if(param1._seed == 0)
         {
            _loc4_ = 0;
            for(; _loc4_ < this.items.length; _loc4_++)
            {
               if(!(this.items[_loc4_] == null || this.items[_loc4_]._count < 1))
               {
                  if(this.items[_loc4_]._res_type._id == param1._res_type._id)
                  {
                     if(this.items[_loc4_]._res_type._toolType != ToolType.NOT_A_TOOL)
                     {
                        if(!(this.items[_loc4_]._durability == this.items[_loc4_]._res_type._tool_durability || param1._durability == param1._res_type._tool_durability))
                        {
                           continue;
                        }
                        _loc3_ = Math.min(this.items[_loc4_]._durability,param1._durability);
                     }
                     if(this.items[_loc4_].Add(param1._count))
                     {
                        if(_loc3_ > 0)
                        {
                           this.items[_loc4_]._durability = _loc3_;
                        }
                        return true;
                     }
                  }
               }
            }
         }
         if(param2 >= 0 && (this.items[param2]._count < 1 || this.items[param2] == null))
         {
            this.items[param2] = param1;
            this.items[param2]._redraw_request = true;
            return true;
         }
         _loc4_ = 0;
         while(_loc4_ < this.items.length)
         {
            if(this.items[_loc4_]._count < 1 || this.items[_loc4_] == null)
            {
               this.items[_loc4_] = param1;
               this.items[_loc4_]._redraw_request = true;
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function Add(param1:ResourceType, param2:int = 1, param3:int = 0, param4:int = 1) : Boolean
      {
         var _loc6_:int = 0;
         if(param1._treasure && param1._treasure_founded == false)
         {
            param1._treasure_founded = true;
            Game.SoundManager.play_result_success();
            Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[24],lang.notifications[24],param1._texture,"NoID"));
         }
         if(param3 == 0)
         {
            if(param1._equipmentType != EquipmentType.NOT_EQUIPMENT)
            {
               if(param1._equipmentProperties != null)
               {
                  param3 = Rndm.integer(0,100000);
               }
            }
         }
         var _loc5_:int = -1;
         if(param3 == 0)
         {
            _loc6_ = 0;
            for(; _loc6_ < this.items.length; _loc6_++)
            {
               if(this.items[int(_loc6_)]._count > 0)
               {
                  if(this.items[int(_loc6_)]._res_type._id == param1._id)
                  {
                     if(param1._toolType != ToolType.NOT_A_TOOL)
                     {
                        if(!(param4 == param1._tool_durability || this.items[int(_loc6_)]._durability == param1._tool_durability))
                        {
                           continue;
                        }
                        _loc5_ = Math.min(this.items[int(_loc6_)]._durability,param4);
                     }
                     if(this.items[int(_loc6_)].Add(param2))
                     {
                        if(_loc5_ > 0)
                        {
                           this.items[int(_loc6_)]._durability = _loc5_;
                        }
                        dispatchEventWith(Events.ITEM_SLOT_UPDATE,true,_loc6_);
                        return true;
                     }
                  }
               }
            }
         }
         _loc6_ = 0;
         while(_loc6_ < this.items.length)
         {
            if(this.items[int(_loc6_)]._count < 1)
            {
               this.items[int(_loc6_)] = new inventoryItem();
               this.items[int(_loc6_)].New(param1);
               this.items[int(_loc6_)]._count = param2;
               this.items[int(_loc6_)]._seed = param3;
               this.items[int(_loc6_)]._durability = param4;
               dispatchEventWith(Events.ITEM_SLOT_UPDATE,true,_loc6_);
               return true;
            }
            _loc6_++;
         }
         return false;
      }
   }
}

