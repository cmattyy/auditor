package cmattyy.auditor.backend;

import flixel.input.keyboard.FlxKey;

typedef NArray<A> = Null<Array<A>>;
typedef NStringArray = NArray<String>;
typedef NDynamic = Null<Dynamic>;
typedef NDynamicArray = NArray<Dynamic>;
typedef NBool = Null<Bool>;
typedef NBoolArray = NArray<NBool>;
typedef NInt = Null<Int>;
typedef NIntArray = NArray<NInt>;
typedef NFloat = Null<Float>;
typedef NFloatArray = NArray<NFloat>;
typedef NKey = FlxKey;
typedef NKeyArray = NArray<NKey>;
typedef NFunc = Null<Void->Void>;
typedef NAAFunc<A> = Null<A->A>;
typedef NABFunc<A, B> = Null<A->B>;
typedef NAFunc<A> = Null<A->Void>;
typedef NBFunc<B> = Null<B->Void>;
typedef N_AFunc<A> = Null<Void->A>;
typedef N_BFunc<B> = Null<Void->B>;
