package ru.antkarlov.utils
{
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.system.Capabilities;
   import flash.system.System;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.*;
   
   public class Console extends Sprite
   {
      
      public static const DEFAULT:int = 0;
      
      public static const ERROR:int = 1;
      
      public static const DATA:int = 2;
      
      public static const RESULT:int = 3;
      
      private static const FONT_NAME:String = "Bavaria Regular";
      
      private static const EMBED_FONT:Boolean = true;
      
      private static const FONT_SIZE:int = 8;
      
      private static var _instance:Console = null;
      
      private var _background:Sprite = new Sprite();
      
      private var _mask:Sprite = new Sprite();
      
      private var _masked:Sprite = new Sprite();
      
      private var _console:TextField = new TextField();
      
      private var _input:TextField = new TextField();
      
      private var _numbering:TextField = new TextField();
      
      private var _formatInput:TextFormat = new TextFormat();
      
      private var _formatCommand:TextFormat = new TextFormat();
      
      private var _formatNum:TextFormat = new TextFormat();
      
      private var _formatError:TextFormat = new TextFormat();
      
      private var _formatDefault:TextFormat = new TextFormat();
      
      private var _formatData:TextFormat = new TextFormat();
      
      private var _formatResult:TextFormat = new TextFormat();
      
      private var _functionsList:Repository = new Repository();
      
      private var _hints:Array = [];
      
      private var _linecount:int = 0;
      
      public var _enabled:Boolean;
      
      private var _stage:Stage = null;
      
      public function Console()
      {
         super();
         if(Console._instance)
         {
            throw new Error("Console already exists! Use Console.getInstance();");
         }
         _instance = this;
      }
      
      public static function getInstance() : Console
      {
         return !_instance ? new Console() : _instance;
      }
      
      public function initialize(param1:Stage) : void
      {
         if(this._stage == null)
         {
            this._stage = param1;
            this._stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler);
            this._stage.addEventListener(Event.RESIZE,this.resizeHandler);
            this._stage.addChild(this);
            this.close();
            addChild(this._background);
            addChild(this._input);
            addChild(this._masked);
            this._masked.addChild(this._console);
            this._masked.addChild(this._numbering);
            this.initializeConsole();
            this.redraw();
            this.trace("Type \"-help\" to view list of defaults commands.");
         }
      }
      
      public function register(param1:Function, param2:String, param3:String = "- no description") : void
      {
         this._functionsList.setValue(param2,param1);
         this.addHint(param2,param3);
      }
      
      public function unregister(param1:*) : void
      {
         var _loc2_:String = "";
         if(getQualifiedSuperclassName(param1) == "Function")
         {
            _loc2_ = this._functionsList.getKey(param1);
            this._functionsList.remove(_loc2_);
         }
         else
         {
            _loc2_ = param1.toString();
            this._functionsList.remove(param1);
         }
         this.removeHint(_loc2_);
      }
      
      public function open() : void
      {
         this._stage.addChild(this);
         this._enabled = true;
      }
      
      public function close() : void
      {
         if(parent)
         {
            parent.removeChild(this);
         }
         this._enabled = false;
         this._stage.focus = null;
      }
      
      public function trace(param1:*, param2:int = 0) : void
      {
         ++this._linecount;
         this._numbering.appendText(this._linecount + "\n");
         var _loc3_:String = ": " + param1.toString() + "\n";
         var _loc4_:int = this._console.length;
         var _loc5_:int = _loc4_ + _loc3_.length;
         this._console.appendText(_loc3_);
         switch(param2)
         {
            case ERROR:
               this._console.setTextFormat(this._formatError,_loc4_,_loc5_);
               break;
            case DATA:
               this._console.setTextFormat(this._formatData,_loc4_,_loc5_);
               break;
            case RESULT:
               this._console.setTextFormat(this._formatResult,_loc4_,_loc5_);
               break;
            default:
               this._console.setTextFormat(this._formatDefault,_loc4_,_loc5_);
         }
         this.update();
      }
      
      private function initializeConsole() : void
      {
         this._formatInput.font = FONT_NAME;
         this._formatInput.color = 16564224;
         this._formatInput.bold = false;
         this._formatInput.size = FONT_SIZE;
         this._input.embedFonts = EMBED_FONT;
         this._input.type = "dynamic";
         this._input.multiline = false;
         this._input.defaultTextFormat = this._formatInput;
         this._console.setTextFormat(this._formatInput);
         this._input.text = "> ";
         this._formatCommand.font = FONT_NAME;
         this._formatCommand.color = 8439036;
         this._formatCommand.bold = false;
         this._formatCommand.size = FONT_SIZE;
         this._console.embedFonts = EMBED_FONT;
         this._console.type = "dynamic";
         this._console.multiline = true;
         this._console.autoSize = TextFieldAutoSize.LEFT;
         this._console.defaultTextFormat = this._formatCommand;
         this._console.setTextFormat(this._formatCommand);
         this._formatNum.font = FONT_NAME;
         this._formatNum.color = 5592405;
         this._formatNum.size = FONT_SIZE;
         this._formatNum.bold = false;
         this._formatNum.align = "right";
         this._numbering.embedFonts = EMBED_FONT;
         this._numbering.type = "dynamic";
         this._numbering.selectable = false;
         this._numbering.multiline = true;
         this._numbering.autoSize = TextFieldAutoSize.RIGHT;
         this._numbering.defaultTextFormat = this._formatNum;
         this._numbering.x = 36;
         this._formatError.font = FONT_NAME;
         this._formatError.color = 14046552;
         this._formatError.size = FONT_SIZE;
         this._formatError.bold = false;
         this._formatError.align = "left";
         this._formatData.font = FONT_NAME;
         this._formatData.color = 8299616;
         this._formatData.size = FONT_SIZE;
         this._formatData.bold = false;
         this._formatData.align = "left";
         this._formatResult.font = FONT_NAME;
         this._formatResult.color = 15852944;
         this._formatResult.size = FONT_SIZE;
         this._formatResult.bold = false;
         this._formatResult.align = "left";
         this._formatDefault.font = FONT_NAME;
         this._formatDefault.color = 13421772;
         this._formatDefault.size = FONT_SIZE;
         this._formatDefault.bold = false;
      }
      
      private function scrollUp() : void
      {
         if(this._console.y + this._background.height <= this._background.height)
         {
            this._console.y += 44;
            this._numbering.y += 44;
         }
      }
      
      private function scrollDown() : void
      {
         if(this._console.y + this._console.height > this._background.height)
         {
            this._console.y -= 44;
            this._numbering.y -= 44;
         }
      }
      
      private function write() : void
      {
         ++this._linecount;
         this._numbering.appendText(this._linecount + "\n");
         var _loc1_:String = this._input.text + "\n";
         var _loc2_:int = this._console.length;
         var _loc3_:int = _loc2_ + _loc1_.length;
         this._console.appendText(_loc1_);
         this._console.setTextFormat(this._formatCommand,_loc2_,_loc3_);
         this.update();
      }
      
      private function execute() : void
      {
         var _loc6_:* = undefined;
         var _loc1_:Array = this._input.text.substr(2,this._input.text.length).split(" ");
         var _loc2_:String = _loc1_[0];
         var _loc3_:String = _loc1_[1];
         var _loc4_:String = _loc1_[2];
         var _loc5_:String = _loc1_[3];
         switch(_loc2_)
         {
            case "-clear":
               this._console.text = "";
               this._numbering.text = "";
               this._linecount = 0;
               this.trace("Type \"-help\" to view list of available commands");
               break;
            case "-help":
               this.write();
               this.trace("  Default commands",DATA);
               this.trace("-------------------------------------------------------",DATA);
               this.trace("  -help - displays this information;",DATA);
               this.trace("  -clear - clear console;",DATA);
               this.trace("  -regs - shows list of registered commands;",DATA);
               this.trace("  -sys - shows system information",DATA);
               this.trace("",DATA);
               this.trace("  Use \"PageUp\" & \"PageDown\" to scroll console",DATA);
               this.trace("",DATA);
               break;
            case "-regs":
               this.write();
               this.trace("  Registered commands",DATA);
               this.trace("-------------------------------------------------------",DATA);
               for(_loc6_ in this._functionsList)
               {
                  this.trace("  " + _loc6_ + " " + this.getHint(_loc6_),DATA);
               }
               this.trace("",DATA);
               break;
            case "-sys":
               this.write();
               this.trace("  System Information",DATA);
               this.trace("-------------------------------------------------------",DATA);
               this.trace("  Language: " + Capabilities.language,DATA);
               this.trace("  OS: " + Capabilities.os,DATA);
               this.trace("  Pixel aspect ratio: " + Capabilities.pixelAspectRatio,DATA);
               this.trace("  Player type: " + Capabilities.playerType,DATA);
               this.trace("  Screen DPI: " + Capabilities.screenDPI,DATA);
               this.trace("  Screen resolution: " + Capabilities.screenResolutionX + " x " + Capabilities.screenResolutionY,DATA);
               this.trace("  Version: " + Capabilities.version,DATA);
               this.trace("  Debugger: " + Capabilities.isDebugger,DATA);
               this.trace("",DATA);
               this.trace("  Memory usage: " + System.totalMemory / 1024 + " Kb",DATA);
               this.trace("",DATA);
               break;
            default:
               this.write();
               if(_loc2_ != "")
               {
                  if(this._functionsList.containsKey(_loc2_))
                  {
                     if(!_loc3_)
                     {
                        this._functionsList[_loc2_]();
                     }
                     else
                     {
                        this._functionsList[_loc2_](_loc3_.split(","));
                     }
                  }
                  else
                  {
                     this.trace("Unknown command.",ERROR);
                  }
               }
         }
         this._input.text = "> ";
         this.update();
      }
      
      private function redraw() : void
      {
         with(this._background.graphics)
         {
            clear();
            beginFill(791320,0.9);
            drawRect(0,0,_stage.stageWidth,Math.floor(_stage.stageHeight / 2));
            endFill();
            beginFill(791320,1);
            drawRect(0,0,40,Math.floor(_stage.stageHeight / 2));
            endFill();
         }
         with(this._mask.graphics)
         {
            clear();
            beginFill(791320,0.9);
            drawRect(0,4,_stage.stageWidth,Math.floor(_stage.stageHeight / 2) - 22);
            endFill();
         }
         this._input.width = this._stage.stageWidth - 52;
         this._input.height = 19;
         this._input.x = 46;
         this._input.y = this._background.height - 20;
         this._console.width = this._stage.stageWidth - 52;
         this._console.x = 46;
         this._console.y = 0;
         this._console.cacheAsBitmap = false;
         this._numbering.y = 0;
         this._numbering.cacheAsBitmap = false;
         this._mask.cacheAsBitmap = false;
         this._masked.mask = this._mask;
         this.update();
      }
      
      private function update() : void
      {
         var _loc1_:RegExp = null;
         var _loc2_:RegExp = null;
         if(this._console.numLines >= 1000)
         {
            _loc1_ = /(^]\s.*\s*)/g;
            this._console.text = this._console.text.replace(_loc1_,"");
            _loc2_ = /(^.*\s*)/g;
            this._numbering.text = this._numbering.text.replace(_loc2_,"");
         }
         this._console.y = this._background.height - this._console.textHeight - 20;
         this._numbering.y = this._background.height - this._numbering.textHeight - 20;
      }
      
      private function addHint(param1:String, param2:String) : void
      {
         this._hints[this._hints.length] = {
            "command":param1,
            "hint":param2
         };
      }
      
      private function getHint(param1:String) : String
      {
         var _loc2_:int = int(this._hints.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._hints[_loc3_].command == param1)
            {
               return this._hints[_loc3_].hint;
            }
            _loc3_++;
         }
         return "- no description";
      }
      
      private function removeHint(param1:String) : void
      {
         var _loc2_:int = int(this._hints.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._hints[_loc3_].command == param1)
            {
               this._hints[_loc3_] = null;
               this._hints.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      private function keyDownHandler(param1:KeyboardEvent) : void
      {
         var _loc2_:String = "";
         if(param1.charCode != 0)
         {
            if(param1.ctrlKey)
            {
               _loc2_ += "CTRL + ";
            }
            if(param1.altKey)
            {
               _loc2_ += "ALT + ";
            }
            if(param1.shiftKey)
            {
               _loc2_ += "SHIFT + ";
            }
            _loc2_ += param1.charCode.toString();
         }
         switch(_loc2_)
         {
            case "CTRL + SHIFT + 126":
            case "96":
               if(this._enabled)
               {
                  this.close();
               }
               else
               {
                  this.open();
               }
               break;
            case "13":
               if(this._enabled)
               {
                  this.execute();
               }
               break;
            case "8":
               if(this._enabled && this._input.text.length > 2)
               {
                  this._input.text = this._input.text.substr(0,this._input.text.length - 1);
               }
               break;
            case "27":
               if(this._enabled)
               {
                  this.close();
               }
               break;
            default:
               if(this._enabled)
               {
                  if(param1.keyCode == 38)
                  {
                     this.scrollUp();
                  }
                  else if(param1.keyCode == 40)
                  {
                     this.scrollDown();
                  }
                  this._input.appendText(String.fromCharCode(param1.charCode));
               }
         }
      }
      
      private function resizeHandler(param1:Event) : void
      {
         this.redraw();
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
   }
}

