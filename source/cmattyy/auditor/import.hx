#if sys
import sys.FileSystem;
import sys.io.File;
import sys.thread.Thread;
#end
#if !macro
import flixel.*;
import cmattyy.auditor.backend.*;
import cmattyy.auditor.backend.audio.*;
import cmattyy.auditor.backend.cache.*;
import cmattyy.auditor.backend.controls.*;
import cmattyy.auditor.backend.game.*;
import cmattyy.auditor.backend.graphics.*;
import cmattyy.auditor.backend.macro.*;
import cmattyy.auditor.backend.save.*;
import cmattyy.auditor.backend.scripting.*;
import cmattyy.auditor.backend.scripting.events.*;
import cmattyy.auditor.backend.scripting.events.FlxGScriptEvents;
import cmattyy.auditor.backend.scripting.events.GeneralScriptEvents;
import cmattyy.auditor.backend.scripting.events.PlayScriptEvents;
import cmattyy.auditor.backend.states.*;
import cmattyy.auditor.backend.states.menu.*;
import cmattyy.auditor.backend.states.menu.imenu.*;
import cmattyy.auditor.backend.states.menu.objects.*;
import cmattyy.auditor.backend.states.menu.params.*;
import cmattyy.auditor.backend.tools.*;
import cmattyy.auditor.frontend.*;
import cmattyy.auditor.frontend.achievements.*;
import cmattyy.auditor.frontend.gameplay.*;
import cmattyy.auditor.frontend.gameplay.ending.*;
import cmattyy.auditor.frontend.gameplay.handlers.*;
import cmattyy.auditor.frontend.gameplay.pause.*;
import cmattyy.auditor.frontend.gameplay.sequence.*;
import cmattyy.auditor.frontend.gameplay.soundscape.*;
import cmattyy.auditor.frontend.mainmenu.*;
import cmattyy.auditor.frontend.options.*;
import cmattyy.auditor.frontend.transition.*;
#if web
import js.Browser;
#end

using cmattyy.auditor.backend.tools.LogTools;
using cmattyy.auditor.backend.tools.MapTools;
using cmattyy.auditor.backend.tools.PathTools;
using cmattyy.auditor.backend.tools.StringTools;
#end
using StringTools;
