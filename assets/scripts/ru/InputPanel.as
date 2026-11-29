package ru
{
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TouchEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.utils.*;
   import starling.core.Starling;
   import system.Events.Events;
   import visual.screen;
   
   public class InputPanel extends Sprite
   {
      
      private static var _instance:InputPanel = null;
      
      private static const FONT_NAME:String = "Bavaria Regular";
      
      private static const EMBED_FONT:Boolean = true;
      
      private static var FONT_SIZE:int = 9;
      
      private var _enabled:Boolean;
      
      private var _stage:Stage = null;
      
      private var _background:Sprite = new Sprite();
      
      private var _ok:Sprite = new Sprite();
      
      public var _input:TextField = new TextField();
      
      private var _caption:TextField = new TextField();
      
      private var _ok_text:TextField = new TextField();
      
      private var _formatInput:TextFormat = new TextFormat();
      
      private var _formatCaption:TextFormat = new TextFormat();
      
      private var _formatOk:TextFormat = new TextFormat();
      
      internal var widthSet:Number = 0;
      
      internal var heightSet:Number = 0;
      
      private var _starling:Starling;
      
      private var _scale:int = 1;
      
      internal var margin:int;
      
      internal var _btn_name:String;
      
      public function InputPanel()
      {
         super();
         if(InputPanel._instance)
         {
            throw new Error("Console already exists! Use Console.getInstance();");
         }
         this.widthSet = screen.width * screen._graphics_scale;
         this.heightSet = screen.height * screen._graphics_scale;
         _instance = this;
      }
      
      public static function getInstance() : InputPanel
      {
         return !_instance ? new InputPanel() : _instance;
      }
      
      public function initialize(param1:Stage, param2:Starling, param3:int) : void
      {
         this._scale = param3;
         this.margin = 10 * this._scale;
         FONT_SIZE *= this._scale;
         this._starling = param2;
         if(this._stage == null)
         {
            addChild(this._background);
            addChild(this._ok);
            this._stage = param1;
            this._stage.addChild(this);
            this.close();
            this._formatInput.font = FONT_NAME;
            this._formatInput.color = 16564224;
            this._formatInput.bold = false;
            this._formatInput.size = FONT_SIZE;
            this._input.embedFonts = EMBED_FONT;
            this._input.type = TextFieldType.INPUT;
            this._input.multiline = false;
            this._input.height = this.margin * 2;
            this._input.defaultTextFormat = this._formatInput;
            this._input.setTextFormat(this._formatInput);
            this._input.text = "GAME #1 NAME";
            this._formatCaption.font = FONT_NAME;
            this._formatCaption.color = 16777215;
            this._formatCaption.bold = false;
            this._formatCaption.size = FONT_SIZE;
            this._caption.embedFonts = EMBED_FONT;
            this._caption.type = TextFieldType.DYNAMIC;
            this._caption.selectable = false;
            this._caption.multiline = false;
            this._caption.defaultTextFormat = this._formatCaption;
            this._caption.setTextFormat(this._formatCaption);
            this._caption.text = "INPUT VALUE";
            this._formatOk.font = FONT_NAME;
            this._formatOk.color = 16777215;
            this._formatOk.align = "center";
            this._formatOk.bold = false;
            this._formatOk.size = FONT_SIZE;
            this._ok_text.embedFonts = EMBED_FONT;
            this._ok_text.type = TextFieldType.DYNAMIC;
            this._ok_text.selectable = false;
            this._ok_text.multiline = false;
            this._ok_text.defaultTextFormat = this._formatOk;
            this._ok_text.setTextFormat(this._formatOk);
            this._ok_text.text = "OK";
            this._ok_text.addEventListener(TouchEvent.TOUCH_END,this.onTouchBegin);
            this._ok_text.addEventListener(MouseEvent.CLICK,this.onClick);
            addChild(this._ok_text);
            addChild(this._caption);
            addChild(this._input);
            this.redraw();
         }
      }
      
      private function onTouchBegin(param1:Event) : void
      {
         this.close();
      }
      
      private function onClick(param1:Event) : void
      {
         this.close();
      }
      
      public function open(param1:String, param2:String, param3:String) : void
      {
         this._btn_name = param3;
         this._input.text = param1;
         this._caption.text = param2;
         this._starling.stop();
         this._stage.addChild(this);
         this._enabled = true;
      }
      
      public function close() : void
      {
         this._stage.focus = null;
         if(parent)
         {
            parent.removeChild(this);
         }
         this._enabled = false;
         this._starling.start();
         Starling.current.stage.dispatchEventWith(Events.BUTTON_END_TOUCH,true,this._btn_name);
      }
      
      private function redraw() : void
      {
         with(this._background.graphics)
         {
            clear();
            beginFill(791320,0.9);
            drawRect(0,0,widthSet,heightSet);
            endFill();
            beginFill(791320,1);
            drawRect(widthSet * 0.1,heightSet / 2 - margin,widthSet * 0.8,margin * 2);
            endFill();
         }
         with(this._ok.graphics)
         {
            clear();
            beginFill(3166566,1);
            drawRect(widthSet * 0.1,heightSet / 2 + margin + 20,widthSet * 0.8,margin * 2);
            endFill();
         }
         this._input.x = this.widthSet * 0.1 + 20;
         this._input.y = this.heightSet / 2 - this.margin;
         this._input.width = this.widthSet * 0.8 - 20;
         this._caption.x = this.widthSet * 0.1 + 20;
         this._caption.y = this._input.y - this.margin * 2;
         this._caption.width = this.widthSet * 0.8 - 20;
         this._ok_text.x = this.widthSet * 0.1 + 20;
         this._ok_text.y = this._input.y + this.margin * 2 + 20;
         this._ok_text.width = this.widthSet * 0.8 - 20;
      }
   }
}

