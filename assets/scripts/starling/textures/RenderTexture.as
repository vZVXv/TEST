package starling.textures
{
   import flash.display3D.textures.TextureBase;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.geom.Vector3D;
   import flash.utils.Dictionary;
   import starling.core.Starling;
   import starling.display.DisplayObject;
   import starling.display.Image;
   import starling.filters.FragmentFilter;
   import starling.rendering.Painter;
   import starling.rendering.RenderState;
   import starling.utils.execute;
   
   public class RenderTexture extends SubTexture
   {
      
      private static const USE_DOUBLE_BUFFERING_DATA_NAME:String = "starling.textures.RenderTexture.useDoubleBuffering";
      
      private static var sClipRect:flash.geom.Rectangle = new flash.geom.Rectangle();
      
      private var _activeTexture:Texture;
      
      private var _bufferTexture:Texture;
      
      private var _helperImage:Image;
      
      private var _drawing:Boolean;
      
      private var _bufferReady:Boolean;
      
      private var _isPersistent:Boolean;
      
      public function RenderTexture(param1:int, param2:int, param3:Boolean = true, param4:Number = -1, param5:String = "bgra")
      {
         _isPersistent = param3;
         _activeTexture = Texture.empty(param1,param2,true,false,true,param4,param5);
         _activeTexture.root.onRestore = _activeTexture.root.clear;
         super(_activeTexture,new flash.geom.Rectangle(0,0,param1,param2),true,null,false);
         if(param3 && useDoubleBuffering)
         {
            _bufferTexture = Texture.empty(param1,param2,true,false,true,param4,param5);
            _bufferTexture.root.onRestore = _bufferTexture.root.clear;
            _helperImage = new Image(_bufferTexture);
            _helperImage.textureSmoothing = "none";
         }
      }
      
      public static function get useDoubleBuffering() : Boolean
      {
         var _loc1_:Painter = null;
         var _loc2_:Dictionary = null;
         var _loc3_:String = null;
         var _loc4_:Boolean = false;
         if(Starling.current)
         {
            _loc1_ = Starling.painter;
            _loc2_ = _loc1_.sharedData;
            if("starling.textures.RenderTexture.useDoubleBuffering" in _loc2_)
            {
               return _loc2_["starling.textures.RenderTexture.useDoubleBuffering"];
            }
            _loc3_ = _loc1_.profile ? _loc1_.profile : "baseline";
            _loc4_ = _loc3_ == "baseline" || _loc3_ == "baselineConstrained";
            _loc2_["starling.textures.RenderTexture.useDoubleBuffering"] = _loc4_;
            return _loc4_;
         }
         return false;
      }
      
      public static function set useDoubleBuffering(param1:Boolean) : void
      {
         if(Starling.current == null)
         {
            throw new IllegalOperationError("Starling not yet initialized");
         }
         Starling.painter.sharedData["starling.textures.RenderTexture.useDoubleBuffering"] = param1;
      }
      
      override public function dispose() : void
      {
         _activeTexture.dispose();
         if(isDoubleBuffered)
         {
            _bufferTexture.dispose();
            _helperImage.dispose();
         }
         super.dispose();
      }
      
      public function draw(param1:DisplayObject, param2:Matrix = null, param3:Number = 1, param4:int = 0, param5:Vector3D = null) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(_drawing)
         {
            render(param1,param2,param3);
         }
         else
         {
            renderBundled(render,param1,param2,param3,param4,param5);
         }
      }
      
      public function drawBundled(param1:Function, param2:int = 0, param3:Vector3D = null) : void
      {
         renderBundled(param1,null,null,1,param2,param3);
      }
      
      private function render(param1:DisplayObject, param2:Matrix = null, param3:Number = 1) : void
      {
         var _loc4_:Painter = Starling.painter;
         var _loc7_:RenderState = _loc4_.state;
         var _loc6_:Boolean = _loc4_.cacheEnabled;
         var _loc5_:FragmentFilter = param1.filter;
         var _loc8_:DisplayObject = param1.mask;
         _loc4_.cacheEnabled = false;
         _loc4_.pushState();
         _loc7_.alpha = param1.alpha * param3;
         _loc7_.setModelviewMatricesToIdentity();
         _loc7_.blendMode = param1.blendMode == "auto" ? "normal" : param1.blendMode;
         if(param2)
         {
            _loc7_.transformModelviewMatrix(param2);
         }
         else
         {
            _loc7_.transformModelviewMatrix(param1.transformationMatrix);
         }
         if(_loc8_)
         {
            _loc4_.drawMask(_loc8_,param1);
         }
         if(_loc5_)
         {
            _loc5_.render(_loc4_);
         }
         else
         {
            param1.render(_loc4_);
         }
         if(_loc8_)
         {
            _loc4_.eraseMask(_loc8_,param1);
         }
         _loc4_.popState();
         _loc4_.cacheEnabled = _loc6_;
      }
      
      private function renderBundled(param1:Function, param2:DisplayObject = null, param3:Matrix = null, param4:Number = 1, param5:int = 0, param6:Vector3D = null) : void
      {
         var _loc8_:Texture = null;
         var _loc7_:Painter = Starling.painter;
         var _loc10_:RenderState = _loc7_.state;
         if(!Starling.current.contextValid)
         {
            return;
         }
         if(isDoubleBuffered)
         {
            _loc8_ = _activeTexture;
            _activeTexture = _bufferTexture;
            _bufferTexture = _loc8_;
            _helperImage.texture = _bufferTexture;
         }
         _loc7_.pushState();
         var _loc9_:Texture = _activeTexture.root;
         _loc10_.setProjectionMatrix(0,0,_loc9_.width,_loc9_.height,width,height,param6);
         sClipRect.setTo(0,0,_activeTexture.width,_activeTexture.height);
         _loc10_.clipRect = sClipRect;
         _loc10_.setRenderTarget(_activeTexture,true,param5);
         _loc7_.prepareToDraw();
         _loc7_.context.setStencilActions("frontAndBack","always");
         if(isDoubleBuffered || !isPersistent || !_bufferReady)
         {
            _loc7_.clear();
         }
         if(isDoubleBuffered && _bufferReady)
         {
            _helperImage.render(_loc7_);
         }
         else
         {
            _bufferReady = true;
         }
         try
         {
            _drawing = true;
            execute(param1,param2,param3,param4);
         }
         finally
         {
            _drawing = false;
            _loc7_.popState();
         }
      }
      
      public function clear(param1:uint = 0, param2:Number = 0) : void
      {
         _activeTexture.root.clear(param1,param2);
         _bufferReady = true;
      }
      
      private function get isDoubleBuffered() : Boolean
      {
         return _bufferTexture != null;
      }
      
      public function get isPersistent() : Boolean
      {
         return _isPersistent;
      }
      
      override public function get base() : TextureBase
      {
         return _activeTexture.base;
      }
      
      override public function get root() : ConcreteTexture
      {
         return _activeTexture.root;
      }
   }
}

