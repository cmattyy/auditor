package cmattyy.auditor.backend.tools.float;

class FloatConversions
{
	public static var BYTES_TO_KB = (bytes:Float) -> return bytes / 1000;
	public static var BYTES_TO_MB = (bytes:Float) -> return bytes / 1000 / 1000;
    
	public static var KB_TO_BYTES = (kilobytes:Float) -> return kilobytes * 1000;
	public static var KB_TO_MEGABYTES = (kilobytes:Float) -> return kilobytes / 1000;

	public static var MS_TO_SECONDS = (milliseconds:Float) -> return milliseconds / 1000;
	public static var MS_TO_MINUTES = (milliseconds:Float) -> return milliseconds / 1000 / 60;

	public static var SECONDS_TO_MS = (seconds:Float) -> return seconds * 1000;
	public static var SECONDS_TO_MINUTES = (seconds:Float) -> return seconds / 60;
}
