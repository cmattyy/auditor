package cmattyy.auditor.backend.tools.float;

typedef FloatConvertParams = {
    var ?float:Null<Float>;
    var ?conversion:Null<Float>->Null<Float>;

    var ?decimalRound:Bool;
    
    var ?decimalRoundStart:Int;
    var ?decimalRoundInc:Int;
    var ?decimalRoundMax:Int;
}