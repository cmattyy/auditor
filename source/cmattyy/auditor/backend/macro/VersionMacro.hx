package cmattyy.auditor.backend.macro;

import haxe.macro.Context;

class VersionMacro
{

    public static function getVersionFileContents()
    {
        #if sys
        return File.getContent('.version')?.trim() ?? '0';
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
