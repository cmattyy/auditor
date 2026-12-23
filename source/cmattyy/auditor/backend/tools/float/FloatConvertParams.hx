package cmattyy.auditor.backend.tools.float;

typedef FloatConvertParams = {
    var ?float:NFloat;
    var ?conversion:NAAFunc<NFloat>;

    var ?decimalRound:NBool;
    
    var ?decimalRoundStart:NInt;
    var ?decimalRoundInc:NInt;
    var ?decimalRoundMax:NInt;
}