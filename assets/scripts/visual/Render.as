package visual
{
   import flash.utils.getTimer;
   import objects.GameObject;
   import objects.blocks.BlockArray;
   import objects.blocks.BlockTypes;
   import objects.blocks.Tile;
   import objects.creatures.CreatureBase;
   import starling.core.Starling;
   import starling.display.DisplayObject;
   import starling.display.Sprite;
   import starling.events.EnterFrameEvent;
   import starling.events.TouchEvent;
   import starling.events.TouchPhase;
   import starling.filters.*;
   import sys.Tools;
   import system.Events.*;
   import system.Rect;
   import world.Managers.IVisualManager;
   
   public class Render extends Sprite
   {
      
      public static var camera:Camera;
      
      private static var blocks_data:BlockArray;
      
      private static var RenderLayer:Sprite;
      
      public static var Managers:Vector.<IVisualManager>;
      
      private static var started:Boolean = false;
      
      public static var _paused:Boolean = false;
      
      public static var _paused_menu:Boolean = false;
      
      public static var _gameSpeed:Number = 1;
      
      private var Tiles:Vector.<Tile>;
      
      private var _tintColor:uint = 7043473;
      
      private var tempTint:uint = 0;
      
      private var tempTintGlobal:uint = 0;
      
      private var extraTileClean:Boolean = false;
      
      private var _beginTouchTime:int = 0;
      
      public var _deltaTime:Number = 0;
      
      public var _lastTick:int = 0;
      
      private var zoom_normal:Number = 1;
      
      private var zoom_map:Number = 0.65;
      
      private var zoom_current:Number = 1;
      
      public function Render()
      {
         super();
         if(started)
         {
            this.Destroy();
         }
         camera = new Camera(5);
         RenderLayer = new Sprite();
         Managers = new Vector.<IVisualManager>();
         this.Tiles = new Vector.<Tile>();
         addChild(RenderLayer);
         addEventListener(TouchEvent.TOUCH,this.TouchF);
         addEventListener(EnterFrameEvent.ENTER_FRAME,this.enterFrameHandler);
         Starling.current.stage.addEventListener(Events.RENDER_ZOOM_MAP,this.ChangeZoom);
      }
      
      public static function AddBlocks(param1:BlockArray) : void
      {
         if(!started)
         {
            blocks_data = param1;
            if(param1.sprite_name.length < camera.X_max)
            {
               camera.X_max = param1.sprite_name.length - 1;
            }
            if(param1.sprite_name[0].length < camera.Y_max)
            {
               camera.Y_max = param1.sprite_name[0].length - 1;
            }
         }
      }
      
      public static function AddManager(param1:IVisualManager) : void
      {
         if(!started)
         {
            if(Managers != null)
            {
               Managers.push(param1);
            }
         }
      }
      
      public static function AddGameObject(param1:GameObject) : void
      {
         if(started)
         {
            param1.Depth = 1;
            RenderLayer.addChild(param1);
            param1._rendered = true;
         }
      }
      
      public static function RemoveGameObject(param1:GameObject) : void
      {
         if(started)
         {
            RenderLayer.removeChild(param1);
            param1._rendered = false;
         }
      }
      
      public function Unload() : void
      {
         var _loc1_:IVisualManager = null;
         var _loc2_:Tile = null;
         var _loc3_:GameObject = null;
         blocks_data = null;
         camera.Destroy();
         camera = null;
         BlockTypes.ClearChache();
         for each(_loc1_ in Managers)
         {
            for each(_loc3_ in _loc1_.VisualObjectsList)
            {
               if(_loc3_._rendered == true)
               {
                  RemoveGameObject(_loc3_);
               }
            }
            _loc1_ = null;
         }
         Managers = null;
         for each(_loc2_ in this.Tiles)
         {
            _loc2_._rendered = false;
            RenderLayer.removeChild(_loc2_,false);
            _loc2_ = null;
         }
         this.Tiles = null;
         removeChild(RenderLayer,true);
         RenderLayer = null;
         started = false;
         removeEventListeners();
         Starling.current.stage.removeEventListener(Events.RENDER_ZOOM_MAP,this.ChangeZoom);
      }
      
      public function Start() : void
      {
         if(!started)
         {
            this._lastTick = getTimer();
            started = true;
         }
      }
      
      public function SetView(param1:GameObject) : void
      {
         camera.Bind(param1);
      }
      
      public function UpdateTile(param1:int, param2:int) : void
      {
         var _loc3_:String = null;
         var _loc4_:DisplayObject = null;
         _loc3_ = param1 + ";" + param2;
         _loc4_ = RenderLayer.getChildByName(_loc3_);
         if(_loc4_ != null)
         {
            (_loc4_ as Tile).Destroy();
         }
         this.ReDraw();
      }
      
      public function getTile(param1:int, param2:int) : Tile
      {
         var _loc3_:DisplayObject = null;
         var _loc4_:String = null;
         _loc4_ = param1 + ";" + param2;
         _loc3_ = RenderLayer.getChildByName(_loc4_);
         return _loc3_ as Tile;
      }
      
      public function ReTintObjects(param1:uint) : void
      {
         this._tintColor = param1;
         this.UpdateLights();
      }
      
      public function UpdateLights() : void
      {
         this.TrueSight(camera.BINDED_OBJECT_x,camera.BINDED_OBJECT_y,camera.VIEW_DISTANCE);
         this.LightCalculation(camera.BINDED_OBJECT_x,camera.BINDED_OBJECT_y,camera.VIEW_DISTANCE);
         this.UpdateManagersObjects();
         this.ReTintTiles();
      }
      
      private function ReTintTiles() : *
      {
         var _loc1_:DisplayObject = null;
         var _loc2_:String = null;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:Boolean = false;
         _loc3_ = camera.WINDOW.X;
         while(_loc3_ <= camera.WINDOW.X2)
         {
            _loc4_ = camera.WINDOW.Y;
            while(_loc4_ <= camera.WINDOW.Y2)
            {
               if(blocks_data.sprite_name[int(_loc3_)][int(_loc4_)] != 999)
               {
                  _loc2_ = _loc3_ + ";" + _loc4_;
                  _loc1_ = RenderLayer.getChildByName(_loc2_);
                  if(_loc1_ != null)
                  {
                     _loc5_ = this.CheckDistance(_loc3_,_loc4_,camera.BINDED_OBJECT_x,camera.BINDED_OBJECT_y,camera.VIEW_DISTANCE - 1);
                     if(blocks_data._MapDiscover[int(_loc3_)][int(_loc4_)] > 0 && (_loc5_ || blocks_data.fov_map[int(_loc3_)][int(_loc4_)] > 0))
                     {
                        this.TintTile(_loc3_,_loc4_,_loc1_ as Tile);
                        (_loc1_ as Tile).Hide = false;
                     }
                     else
                     {
                        (_loc1_ as Tile).Hide = true;
                     }
                  }
               }
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      private function TintTile(param1:int, param2:int, param3:Tile) : void
      {
         if(blocks_data.fov_map[int(param1)][int(param2)] > 0)
         {
            (param3 as Tile).SetTint(blocks_data._MapDiscover[int(param1)][int(param2)]);
         }
         else
         {
            (param3 as Tile).SetTint(Tools.ReduseBrightness(blocks_data._MapDiscover[int(param1)][int(param2)],0.8));
         }
      }
      
      private function ReDraw() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:String = null;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:Number = getTimer();
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         this.TrueSight(camera.BINDED_OBJECT_x,camera.BINDED_OBJECT_y,camera.VIEW_DISTANCE);
         this.LightCalculation(camera.BINDED_OBJECT_x,camera.BINDED_OBJECT_y,camera.VIEW_DISTANCE);
         var _loc9_:int = 1;
         if(this.extraTileClean)
         {
            _loc9_ = 5 * this.zoom_map + 2;
         }
         _loc4_ = camera.WINDOW.X - _loc9_;
         while(_loc4_ <= camera.WINDOW.X2 + _loc9_)
         {
            _loc5_ = camera.WINDOW.Y - _loc9_;
            while(_loc5_ <= camera.WINDOW.Y2 + _loc9_)
            {
               if(_loc4_ >= 0 && _loc4_ < blocks_data.x_size && _loc5_ >= 0 && _loc5_ <= blocks_data.y_size)
               {
                  if(_loc4_ < camera.WINDOW.X || _loc4_ > camera.WINDOW.X2 || _loc5_ < camera.WINDOW.Y || _loc5_ > camera.WINDOW.Y2 || this.extraTileClean)
                  {
                     _loc3_ = _loc4_ + ";" + _loc5_;
                     _loc2_ = RenderLayer.getChildByName(_loc3_);
                     if(_loc2_ != null)
                     {
                        (_loc2_ as Tile).Hide = true;
                        _loc6_++;
                     }
                  }
               }
               _loc5_++;
            }
            _loc4_++;
         }
         var _loc10_:Boolean = false;
         _loc4_ = camera.WINDOW.X;
         while(_loc4_ <= camera.WINDOW.X2)
         {
            _loc5_ = camera.WINDOW.Y;
            while(_loc5_ <= camera.WINDOW.Y2)
            {
               if(blocks_data.sprite_name[int(_loc4_)][int(_loc5_)] != 999)
               {
                  _loc3_ = _loc4_ + ";" + _loc5_;
                  _loc2_ = RenderLayer.getChildByName(_loc3_);
                  _loc10_ = this.CheckDistance(_loc4_,_loc5_,camera.BINDED_OBJECT_x,camera.BINDED_OBJECT_y,camera.VIEW_DISTANCE - 1);
                  if(_loc2_ == null)
                  {
                     if(blocks_data._MapDiscover[int(_loc4_)][int(_loc5_)] > 0 && (_loc10_ || blocks_data.fov_map[int(_loc4_)][int(_loc5_)] > 0))
                     {
                        _loc2_ = Tile.getTile(blocks_data.sprite_name[int(_loc4_)][int(_loc5_)],blocks_data.sprite_name_rebuild[int(_loc4_)][int(_loc5_)],_loc4_,_loc5_);
                        _loc2_.name = _loc3_;
                        _loc2_.alpha = 0.1;
                        RenderLayer.addChild(_loc2_);
                        (_loc2_ as GameObject)._rendered = true;
                        this.Tiles.push(_loc2_);
                        _loc8_++;
                     }
                  }
                  else if((_loc2_ as Tile).block_type_id != blocks_data.block_numer[int(_loc4_)][int(_loc5_)])
                  {
                  }
                  if(_loc2_ != null)
                  {
                     if(blocks_data._MapDiscover[int(_loc4_)][int(_loc5_)] > 0 && (_loc10_ || blocks_data.fov_map[int(_loc4_)][int(_loc5_)] > 0))
                     {
                        this.TintTile(_loc4_,_loc5_,_loc2_ as Tile);
                        (_loc2_ as Tile).Hide = false;
                        if(blocks_data.highObject[int(_loc4_)][int(_loc5_)] > 0 && _loc4_ == camera.BINDED_OBJECT_x && _loc5_ == camera.BINDED_OBJECT_y + 1)
                        {
                           (_loc2_ as Tile).image.alpha = 0.5;
                        }
                        else
                        {
                           (_loc2_ as Tile).image.alpha = 1;
                        }
                     }
                     else
                     {
                        (_loc2_ as Tile).Hide = true;
                     }
                  }
               }
               _loc5_++;
            }
            _loc4_++;
         }
         var _loc11_:Number = (getTimer() - _loc1_) / 1000;
         dispatchEventWith(Events.RENDER_REDRAWED,true,new Rect(camera.WINDOW.X,camera.WINDOW.Y,camera.WINDOW.X2,camera.WINDOW.Y2));
         _loc2_ = null;
      }
      
      private function CheckDistance(param1:int, param2:int, param3:int, param4:int, param5:int) : Boolean
      {
         return param5 >= Math.sqrt(Math.pow(param1 - param3,2) + Math.pow(param2 - param4,2));
      }
      
      private function UpdateManagersObjects() : void
      {
         var _loc1_:GameObject = null;
         var _loc4_:IVisualManager = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in Managers)
         {
            _loc3_ = int(_loc4_.VisualObjectsList.length);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _loc1_ = _loc4_.VisualObjectsList[int(_loc2_)];
               if(_loc1_._rendered == false && _loc1_.KillMe == false)
               {
                  AddGameObject(_loc1_);
               }
               if(_loc1_._rendered == true && _loc1_.KillMe == true)
               {
                  RemoveGameObject(_loc1_);
               }
               if(!(_loc1_._rendered == false && _loc1_.KillMe == true))
               {
                  if(_loc1_.X >= camera.WINDOW.X && _loc1_.X <= camera.WINDOW.X2 && _loc1_.Y >= camera.WINDOW.Y && _loc1_.Y <= camera.WINDOW.Y2 && blocks_data.fov_map[int(_loc1_.X)][int(_loc1_.Y)] > 0)
                  {
                     _loc1_.Visible = true;
                     _loc1_.visible = true;
                     if(blocks_data.fov_map[int(_loc1_.X)][int(_loc1_.Y)] == 0)
                     {
                        _loc1_.visible = false;
                     }
                     else
                     {
                        _loc1_.SetTint(blocks_data._MapDiscover[int(_loc1_.X)][int(_loc1_.Y)]);
                     }
                  }
                  else
                  {
                     _loc1_.Visible = false;
                     _loc1_.visible = false;
                  }
               }
               _loc2_++;
            }
         }
      }
      
      public function Destroy() : void
      {
      }
      
      private function TouchF(param1:TouchEvent) : void
      {
         var _loc6_:BlockClickInfo = null;
         var _loc7_:uint = 0;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc2_:* = Math.floor((param1.touches[0].globalX - RenderLayer.x) / (screen.grid_size * this.zoom_current));
         var _loc3_:* = Math.floor((param1.touches[0].globalY - RenderLayer.y) / (screen.grid_size * this.zoom_current));
         if(_loc2_ < 0 || _loc2_ >= blocks_data.x_size)
         {
            return;
         }
         if(_loc3_ < 0 || _loc3_ >= blocks_data.y_size)
         {
            return;
         }
         var _loc4_:int = Math.max(Math.abs(camera.BINDED_OBJECT_x - _loc2_),Math.abs(camera.BINDED_OBJECT_y - _loc3_));
         var _loc5_:Boolean = blocks_data.walkable[int(_loc2_)][int(_loc3_)];
         if(param1.touches[0].phase == TouchPhase.BEGAN)
         {
            this._beginTouchTime = getTimer();
            _loc6_ = new BlockClickInfo(_loc2_,_loc3_,this._beginTouchTime,_loc5_);
            _loc6_.DISTANCE = _loc4_;
            dispatchEventWith(Events.BLOCK_BEGIN_CLICK,true,_loc6_);
            _loc7_ = Tools.CalcBrightness(blocks_data._MapDiscover[_loc2_][_loc3_]);
         }
         else if(param1.touches[0].phase == TouchPhase.ENDED)
         {
            if(this.zoom_current == this.zoom_map)
            {
               this.ChangeZoom();
               return;
            }
            _loc8_ = getTimer();
            _loc9_ = _loc8_ - this._beginTouchTime;
            _loc6_ = new BlockClickInfo(_loc2_,_loc3_,_loc9_,_loc5_);
            _loc6_.DISTANCE = _loc4_;
            dispatchEventWith(Events.BLOCK_CLICK,true,_loc6_);
         }
      }
      
      private function enterFrameHandler(param1:EnterFrameEvent) : void
      {
         var _loc3_:Tile = null;
         if(_paused)
         {
            this._lastTick = getTimer();
            return;
         }
         this._deltaTime = (getTimer() - this._lastTick) / 1000;
         dispatchEventWith(Events.RENDER_UPDATE,true,this._deltaTime * _gameSpeed);
         if(_paused_menu == false)
         {
            this.UpdateManagersObjects();
         }
         var _loc2_:int = 0;
         for each(_loc3_ in this.Tiles)
         {
            _loc3_.Update(this._deltaTime);
            if(_loc3_.KillMe == true)
            {
               this.Tiles.splice(_loc2_,1);
               _loc3_._rendered = false;
               RenderLayer.removeChild(_loc3_,false);
            }
            _loc2_++;
         }
         if(GameObject.DepthInvalidate)
         {
            RenderLayer.sortChildren(this.zort);
            GameObject.DepthInvalidate = false;
         }
         camera.Update();
         if(camera.BINDED_OBJECT_real_xy_changed)
         {
            RenderLayer.x = (-camera.BINDED_OBJECT.x - camera.BINDED_OBJECT._XSize * Settings.tile_size / 2) * this.zoom_current + screen.width / 2;
            RenderLayer.y = (-camera.BINDED_OBJECT.y - camera.BINDED_OBJECT._YSize * Settings.tile_size / 2) * this.zoom_current + screen.height / 2;
         }
         if(camera.BINDED_OBJECT_xy_changed)
         {
            this.ReDraw();
         }
         camera.ResetChangesFlags();
         this._lastTick = getTimer();
      }
      
      public function ChangeZoom() : void
      {
         if(this.zoom_current == this.zoom_normal)
         {
            this.zoom_current = this.zoom_map;
         }
         else
         {
            this.zoom_current = this.zoom_normal;
         }
         RenderLayer.scaleX = this.zoom_current;
         RenderLayer.scaleY = this.zoom_current;
         this.extraTileClean = true;
         camera.BINDED_OBJECT_real_xy_changed = true;
         camera.BINDED_OBJECT_xy_changed = true;
         camera.VIEW_DISTANCE = 15 - 10 * this.zoom_current;
         camera.Update();
      }
      
      private function zort(param1:GameObject, param2:GameObject) : int
      {
         if(param1.Y > param2.Y)
         {
            return 1;
         }
         if(param1.Y < param2.Y)
         {
            return -1;
         }
         if(param1.Y == param2.Y)
         {
            if(param1.Depth > param2.Depth)
            {
               return 1;
            }
            if(param1.Depth < param2.Depth)
            {
               return -1;
            }
         }
         return 0;
      }
      
      private function TrueSight(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc10_:int = 0;
         var _loc4_:Boolean = false;
         if(blocks_data.see_through[param1][param2] == false)
         {
            param3 = 3;
            _loc4_ = true;
         }
         var _loc5_:uint = Math.max(0,param1 - param3 - 1);
         var _loc6_:uint = Math.min(blocks_data.x_size - 1,param1 + param3 + 1);
         var _loc7_:uint = Math.max(0,param2 - param3 - 1);
         var _loc8_:uint = Math.min(blocks_data.y_size - 1,param2 + param3 + 1);
         var _loc9_:int = int(_loc5_);
         while(_loc9_ <= _loc6_)
         {
            _loc10_ = int(_loc7_);
            while(_loc10_ <= _loc8_)
            {
               blocks_data.fov_map[_loc9_][_loc10_] = 0;
               if(blocks_data._MapDiscover[_loc9_][_loc10_] > 0)
               {
                  blocks_data._MapDiscover[_loc9_][_loc10_] = this._tintColor;
               }
               _loc10_++;
            }
            _loc9_++;
         }
         _loc9_ = int(_loc5_);
         while(_loc9_ < _loc6_)
         {
            _loc10_ = int(_loc7_);
            while(_loc10_ < _loc8_)
            {
               this.SightLine(param1,param2,_loc9_,_loc10_,param3,_loc4_);
               if(blocks_data.fov_map[_loc9_][_loc10_] > 0 && blocks_data._MapDiscover[_loc9_][_loc10_] == 0)
               {
                  blocks_data._MapDiscover[_loc9_][_loc10_] = this._tintColor;
               }
               _loc10_++;
            }
            _loc9_++;
         }
      }
      
      private function LightCalculation(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc10_:GameObject = null;
         var _loc13_:IVisualManager = null;
         var _loc4_:uint = Math.max(0,param1 - param3);
         var _loc5_:uint = Math.min(blocks_data.x_size - 1,param1 + param3);
         var _loc6_:uint = Math.max(0,param2 - param3);
         var _loc7_:uint = Math.min(blocks_data.y_size - 1,param2 + param3);
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         for each(_loc13_ in Managers)
         {
            _loc12_ = int(_loc13_.VisualObjectsList.length);
            _loc11_ = 0;
            while(_loc11_ < _loc12_)
            {
               _loc10_ = _loc13_.VisualObjectsList[int(_loc11_)];
               if(_loc10_ != null)
               {
                  if(Boolean(_loc10_.Light) && Boolean(_loc10_.Visible) && _loc10_._rendered)
                  {
                     if(_loc10_ is CreatureBase)
                     {
                        this.LightForXY((_loc10_ as CreatureBase).X_dest,(_loc10_ as CreatureBase).Y_dest,_loc10_.LightRadius,_loc10_.Light);
                     }
                     else
                     {
                        this.LightForXY(_loc10_.X,_loc10_.Y,_loc10_.LightRadius);
                     }
                  }
               }
               _loc11_++;
            }
         }
         _loc8_ = int(_loc4_);
         while(_loc8_ <= _loc5_)
         {
            _loc9_ = int(_loc6_);
            while(_loc9_ <= _loc7_)
            {
               if(_loc8_ > 0 && _loc9_ > 0 && _loc8_ < _loc5_ && _loc9_ < _loc7_)
               {
                  if(blocks_data.light[int(_loc8_)][int(_loc9_)] > 0)
                  {
                     this.LightForXY(_loc8_,_loc9_,BlockTypes.GetBlockType(blocks_data.block_numer[int(_loc8_)][int(_loc9_)]).light_radius,blocks_data.light[int(_loc8_)][int(_loc9_)]);
                  }
               }
               _loc9_++;
            }
            _loc8_++;
         }
      }
      
      private function LightForXY(param1:uint, param2:uint, param3:uint, param4:uint = 4294967295) : void
      {
         var _loc23_:Number = NaN;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:uint = 0;
         var _loc11_:uint = 0;
         var _loc12_:uint = 0;
         var _loc13_:uint = uint(param4 >> 16 & 0xFF);
         var _loc14_:uint = uint(param4 >> 8 & 0xFF);
         var _loc15_:uint = uint(param4 & 0xFF);
         var _loc16_:uint = 0;
         var _loc17_:uint = 0;
         var _loc18_:uint = 0;
         var _loc19_:uint = Math.max(0,param1 - param3 - 1);
         var _loc20_:uint = Math.min(blocks_data.x_size - 1,param1 + param3 + 1);
         var _loc21_:uint = Math.max(0,param2 - param3 - 1);
         var _loc22_:uint = Math.min(blocks_data.y_size - 1,param2 + param3 + 1);
         _loc8_ = int(_loc19_);
         while(_loc8_ <= _loc20_)
         {
            _loc9_ = int(_loc21_);
            while(_loc9_ <= _loc22_)
            {
               if(_loc8_ > 0 && _loc9_ > 0 && _loc8_ < _loc20_ && _loc9_ < _loc22_)
               {
                  if(blocks_data._MapDiscover[int(_loc8_)][int(_loc9_)] > 0)
                  {
                     _loc10_ = uint(blocks_data._MapDiscover[int(_loc8_)][int(_loc9_)] >> 16 & 0xFF);
                     _loc11_ = uint(blocks_data._MapDiscover[int(_loc8_)][int(_loc9_)] >> 8 & 0xFF);
                     _loc12_ = uint(blocks_data._MapDiscover[int(_loc8_)][int(_loc9_)] & 0xFF);
                     _loc23_ = Math.sqrt(Math.pow(_loc8_ - param1,2) + Math.pow(_loc9_ - param2,2)) / Math.sqrt(2 * param3 * param3);
                     _loc5_ = _loc13_ * _loc23_;
                     _loc5_ = 255 - Math.min(255,_loc5_);
                     _loc6_ = _loc14_ * _loc23_;
                     _loc6_ = 255 - Math.min(255,_loc6_);
                     _loc7_ = _loc15_ * _loc23_;
                     _loc7_ = 255 - Math.min(255,_loc7_);
                     _loc16_ = uint(Math.max(Math.min(_loc13_ * (1 - _loc23_),255),_loc10_) << 16);
                     _loc17_ = uint(Math.max(Math.min(_loc14_ * (1 - _loc23_),255),_loc11_) << 8);
                     _loc18_ = Math.max(Math.min(_loc15_ * (1 - _loc23_),255),_loc12_);
                     blocks_data._MapDiscover[int(_loc8_)][int(_loc9_)] = _loc16_ + _loc17_ + _loc18_;
                  }
               }
               _loc9_++;
            }
            _loc8_++;
         }
      }
      
      private function SightLine(param1:uint, param2:uint, param3:uint, param4:uint, param5:uint, param6:Boolean = false) : void
      {
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc16_:int = 0;
         var _loc19_:* = undefined;
         var _loc20_:* = undefined;
         var _loc7_:int = int(param1);
         var _loc8_:int = int(param2);
         var _loc9_:int = Math.abs(param3 - param1);
         var _loc10_:int = Math.abs(param4 - param2);
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         if(param1 < param3)
         {
            _loc13_ = 1;
         }
         else
         {
            _loc13_ = -1;
         }
         if(param2 < param4)
         {
            _loc14_ = 1;
         }
         else
         {
            _loc14_ = -1;
         }
         var _loc15_:int = _loc9_ - _loc10_;
         var _loc17_:uint = 1;
         var _loc18_:uint = 0;
         while(_loc17_ < 100)
         {
            if(_loc18_ >= param5)
            {
               blocks_data.fov_map[param1][param2] = 1;
               break;
            }
            blocks_data.fov_map[param1][param2] = 1;
            _loc19_ = -1;
            while(_loc19_ < 1)
            {
               _loc20_ = -1;
               for(; _loc20_ < 1; _loc20_++)
               {
                  if(!(param1 + _loc19_ < 0 || param1 + _loc19_ >= blocks_data.fov_map.length || param2 + _loc20_ < 0 || param2 + _loc20_ >= blocks_data.fov_map.length))
                  {
                     _loc11_ = Math.abs(_loc7_ - param1 + _loc19_);
                     _loc12_ = Math.abs(_loc8_ - param2 + _loc20_);
                     if(!(_loc11_ != 1 || _loc12_ != 1))
                     {
                        if(_loc11_ == 1)
                        {
                           if(blocks_data.fov_map[_loc7_][param2 + _loc20_] == 0)
                           {
                              continue;
                           }
                        }
                        if(_loc12_ == 1)
                        {
                           if(blocks_data.fov_map[param1 + _loc19_][_loc8_] == 0)
                           {
                              continue;
                           }
                        }
                        blocks_data.fov_map[param1 + _loc19_][param2 + _loc20_] = 1;
                     }
                  }
               }
               _loc19_++;
            }
            if((blocks_data.see_through[param1][param2] == false && !param6 || blocks_data.walkable[param1][param2] == false && param6) && _loc17_ > 1)
            {
               break;
            }
            if(param1 == param3 && param2 == param4)
            {
               break;
            }
            _loc16_ = 2 * _loc15_;
            if(_loc16_ > -1 * _loc10_)
            {
               _loc15_ -= _loc10_;
               param1 += _loc13_;
               _loc18_++;
            }
            if(param1 == param3 && param2 == param4)
            {
               blocks_data.fov_map[param1][param2] = 1;
               break;
            }
            if(_loc16_ < _loc9_)
            {
               _loc15_ += _loc9_;
               param2 += _loc14_;
               _loc18_++;
            }
            _loc17_++;
         }
      }
   }
}

