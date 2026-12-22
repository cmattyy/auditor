package cmattyy.auditor.backend.macro;

#if sys
import sys.io.File;
#end
import haxe.macro.Context;

class VersionMacro
{

    public static function getVersionFileContents()
    {
        #if sys
        return File.getContent('.version') ?? '0';
        #else
        return '0';
        #end
    }

    public static macro function getVersion()
    {
        Context.info('${getVersionFileContents()}', Context.currentPos());
        return macro $v{getVersionFileContents()};
    }

}
