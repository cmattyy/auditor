package cmattyy.auditor.backend.tools;

class ArrayTools
{
    public static function valid<A>(array:NArray<Null<A>>):Bool
        return array != null && array.length > 0;
}