package world.Managers
{
   import objects.creatures.CreatureType;
   import objects.creatures.CreatureTypes;
   import objects.resources.ResourceType;
   import objects.resources.ResourceTypes;
   import starling.core.Starling;
   import starling.events.Event;
   import system.Events.Events;
   import system.Events.NotificationRequest;
   import system.TargetTask;
   
   public class TaskManager
   {
      
      private static var _instance:TaskManager;
      
      public static var isEnabled:Boolean = true;
      
      private static var _taskCounter:int = 0;
      
      public static var _task_CutTheTree:int = _taskCounter++;
      
      public static var _task_CraftPickAxe:int = _taskCounter++;
      
      public static var _task_CraftSword:int = _taskCounter++;
      
      public static var _task_FindSomeCoil:int = _taskCounter++;
      
      public static var _task_CraftCampFire:int = _taskCounter++;
      
      public static var _task_CookSomething:int = _taskCounter++;
      
      public static var _task_CraftWorkbench:int = _taskCounter++;
      
      public static var _task_FindSomeIron:int = _taskCounter++;
      
      public static var _task_CraftStove:int = _taskCounter++;
      
      public static var _task_CraftAnvil:int = _taskCounter++;
      
      public static var _task_CraftIronPickAxe:int = _taskCounter++;
      
      public static var _task_UseFinshingRod:int = _taskCounter++;
      
      public static var _task_Wheat:int = _taskCounter++;
      
      public static var _task_GrowCattle:int = _taskCounter++;
      
      public static var _task_LichContract:int = _taskCounter++;
      
      public static var _task_YetiContract:int = _taskCounter++;
      
      public static var _task_SpiderQueenContract:int = _taskCounter++;
      
      public static var _task_GoblinContract:int = _taskCounter++;
      
      public static var _task_LastTask:int = _taskCounter++;
      
      public var Tasks:Vector.<TargetTask>;
      
      public var TasksUncompleted:Vector.<TargetTask>;
      
      public function TaskManager()
      {
         super();
         this.Tasks = new Vector.<TargetTask>();
         this.Tasks.push(new TargetTask(_task_CutTheTree,lang.tasks[0],ResourceTypes.res_Wood));
         this.Tasks.push(new TargetTask(_task_CraftPickAxe,lang.tasks[1],ResourceTypes.tool_Pickaxe_wood));
         this.Tasks.push(new TargetTask(_task_CraftSword,lang.tasks[2],ResourceTypes.tool_Sword_wood));
         this.Tasks.push(new TargetTask(_task_FindSomeCoil,lang.tasks[3],ResourceTypes.res_Coal));
         this.Tasks.push(new TargetTask(_task_CraftCampFire,lang.tasks[4],ResourceTypes.res_CampfireStones));
         this.Tasks.push(new TargetTask(_task_CookSomething,lang.tasks[5],ResourceTypes.res_Meat_cooked));
         this.Tasks.push(new TargetTask(_task_CraftWorkbench,lang.tasks[6],ResourceTypes.res_Workbench));
         this.Tasks.push(new TargetTask(_task_FindSomeIron,lang.tasks[7],ResourceTypes.res_Iron));
         this.Tasks.push(new TargetTask(_task_CraftStove,lang.tasks[8],ResourceTypes.res_Stove));
         this.Tasks.push(new TargetTask(_task_CraftAnvil,lang.tasks[9],ResourceTypes.res_Anvil));
         this.Tasks.push(new TargetTask(_task_CraftIronPickAxe,lang.tasks[10],ResourceTypes.tool_Pickaxe_iron));
         this.Tasks.push(new TargetTask(_task_UseFinshingRod,lang.tasks[11],ResourceTypes.res_Fishingrod));
         this.Tasks.push(new TargetTask(_task_Wheat,lang.tasks[12],ResourceTypes.res_Wheat));
         this.Tasks.push(new TargetTask(_task_GrowCattle,lang.tasks[13],ResourceTypes.res_Cratch));
         this.Tasks.push(new TargetTask(_task_LichContract,lang.tasks[14],ResourceTypes.equip_hat_lich));
         this.Tasks.push(new TargetTask(_task_YetiContract,lang.tasks[15],ResourceTypes.resource_eti_claw));
         this.Tasks.push(new TargetTask(_task_SpiderQueenContract,lang.tasks[16],ResourceTypes.resource_spider_web));
         this.Tasks.push(new TargetTask(_task_GoblinContract,lang.tasks[17],ResourceTypes.resource_heml_goblin_wood));
         this.Tasks.push(new TargetTask(_task_LastTask,lang.tasks[18],ResourceTypes.equip_hat_lich));
         Starling.current.stage.addEventListener(Events.CREATURE_SPAWNED,this.onCheckMobSpawned);
         Starling.current.stage.addEventListener(Events.CREATURE_KILLED,this.onCheckCreatureKilled);
         _instance = this;
      }
      
      public static function SetTaskCompletedGlobal(param1:int) : void
      {
         if(_instance != null)
         {
            _instance.SetTaskCompleted(param1);
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         _loc1_ = int(this.Tasks.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.Tasks[int(_loc2_)] = null;
            _loc2_++;
         }
         this.Tasks = null;
         _loc1_ = int(this.TasksUncompleted.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this.TasksUncompleted[int(_loc2_)] = null;
            _loc2_++;
         }
         this.TasksUncompleted = null;
         Starling.current.stage.removeEventListener(Events.CREATURE_SPAWNED,this.onCheckMobSpawned);
         Starling.current.stage.removeEventListener(Events.CREATURE_KILLED,this.onCheckCreatureKilled);
      }
      
      public function MakeNewTaskList() : void
      {
         this.TasksUncompleted = new Vector.<TargetTask>();
         var _loc1_:int = int(this.Tasks.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.TasksUncompleted.push(this.Tasks[int(_loc2_)]);
            _loc2_++;
         }
         this.NotificateTaskChange(0);
      }
      
      public function LoadTaskList(param1:Vector.<int>) : void
      {
         var _loc5_:int = 0;
         this.TasksUncompleted = new Vector.<TargetTask>();
         var _loc2_:int = int(this.Tasks.length);
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               if(this.Tasks[int(_loc4_)]._id == param1[int(_loc5_)])
               {
                  this.TasksUncompleted.push(this.Tasks[int(_loc4_)]);
               }
               _loc5_++;
            }
            _loc4_++;
         }
         this.NotificateTaskChange(0);
      }
      
      public function NotificateTaskChange(param1:int) : void
      {
         if(this.TasksUncompleted == null)
         {
            return;
         }
         if(this.TasksUncompleted.length <= param1)
         {
            return;
         }
         Starling.current.stage.dispatchEventWith(Events.OBJECTIVE_CHANGED,true,this.TasksUncompleted[param1]);
      }
      
      public function SaveTaskList() : Vector.<int>
      {
         var _loc1_:Vector.<int> = new Vector.<int>();
         var _loc2_:int = int(this.TasksUncompleted.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_.push(this.TasksUncompleted[int(_loc3_)]._id);
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function onCheckMobSpawned(param1:Event, param2:CreatureType) : void
      {
         switch(param2.typeId)
         {
            case CreatureTypes.RabbitCreature.typeId:
               this.SetTaskCompleted(_task_GrowCattle);
               break;
            case CreatureTypes.SwineCreature.typeId:
               this.SetTaskCompleted(_task_GrowCattle);
         }
      }
      
      public function onCheckCreatureKilled(param1:Event, param2:CreatureType) : void
      {
         switch(param2.typeId)
         {
            case CreatureTypes.LichCreature.typeId:
               this.SetTaskCompleted(_task_LichContract);
               break;
            case CreatureTypes.QueenSpiderCreature.typeId:
               this.SetTaskCompleted(_task_SpiderQueenContract);
               break;
            case CreatureTypes.YetiCreature.typeId:
               this.SetTaskCompleted(_task_YetiContract);
               break;
            case CreatureTypes.WoodGoblin.typeId:
               this.SetTaskCompleted(_task_GoblinContract);
         }
      }
      
      public function CheckCraftItem(param1:ResourceType) : void
      {
         switch(param1._id)
         {
            case ResourceTypes.tool_Pickaxe_wood._id:
               this.SetTaskCompleted(_task_CraftPickAxe);
               break;
            case ResourceTypes.tool_Sword_wood._id:
               this.SetTaskCompleted(_task_CraftSword);
               break;
            case ResourceTypes.res_Campfire._id:
               this.SetTaskCompleted(_task_CraftCampFire);
               break;
            case ResourceTypes.res_CampfireStones._id:
               this.SetTaskCompleted(_task_CraftCampFire);
               break;
            case ResourceTypes.res_Meat_cooked._id:
               this.SetTaskCompleted(_task_CookSomething);
               break;
            case ResourceTypes.res_rabbitCookedMeat._id:
               this.SetTaskCompleted(_task_CookSomething);
               break;
            case ResourceTypes.res_FishCooked._id:
               this.SetTaskCompleted(_task_CookSomething);
               break;
            case ResourceTypes.res_FishCooked2._id:
               this.SetTaskCompleted(_task_CookSomething);
               break;
            case ResourceTypes.res_Mushroom_cooked._id:
               this.SetTaskCompleted(_task_CookSomething);
               break;
            case ResourceTypes.res_Workbench._id:
               this.SetTaskCompleted(_task_CraftWorkbench);
               break;
            case ResourceTypes.res_Anvil._id:
               this.SetTaskCompleted(_task_CraftAnvil);
               break;
            case ResourceTypes.res_Stove._id:
               this.SetTaskCompleted(_task_CraftStove);
               break;
            case ResourceTypes.tool_Pickaxe_iron._id:
               this.SetTaskCompleted(_task_CraftIronPickAxe);
         }
      }
      
      public function CheckPlaceResourceBlock(param1:ResourceType) : void
      {
         switch(param1._id)
         {
            case ResourceTypes.res_GrainsWheat._id:
               this.SetTaskCompleted(_task_Wheat);
         }
      }
      
      public function CheckItemCollect(param1:ResourceType) : void
      {
         switch(param1._id)
         {
            case ResourceTypes.res_Wood._id:
               this.SetTaskCompleted(_task_CutTheTree);
               break;
            case ResourceTypes.res_FishGreen._id:
               this.SetTaskCompleted(_task_UseFinshingRod);
               break;
            case ResourceTypes.res_FishSilver._id:
               this.SetTaskCompleted(_task_UseFinshingRod);
               break;
            case ResourceTypes.res_Coal._id:
               this.SetTaskCompleted(_task_FindSomeCoil);
               break;
            case ResourceTypes.res_Coal._id:
               this.SetTaskCompleted(_task_FindSomeCoil);
               break;
            case ResourceTypes.res_Iron._id:
               this.SetTaskCompleted(_task_FindSomeIron);
         }
      }
      
      public function SetTaskCompleted(param1:int) : void
      {
         var _loc5_:TargetTask = null;
         var _loc2_:int = int(this.Tasks.length);
         var _loc3_:int = int(this.TasksUncompleted.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(this.TasksUncompleted[int(_loc4_)]._id == param1)
            {
               _loc5_ = this.TasksUncompleted[int(_loc4_)];
               if(Settings._showObjectives == 1)
               {
                  Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[12],lang.notifications[12] + " (" + (_loc2_ - _loc3_ + 1) + "/" + _loc2_ + ")",_loc5_._resource._texture,"NoID"));
               }
               this.TasksUncompleted.splice(_loc4_,1);
               this.NotificateTaskChange(0);
               Game.SoundManager.play_result_success();
               break;
            }
            _loc4_++;
         }
      }
   }
}

