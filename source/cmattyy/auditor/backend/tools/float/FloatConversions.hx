package cmattyy.auditor.backend.tools.float;

class FloatConversions
{
	public static var BYTES_TO_KB = (bytes:NFloat) -> return bytes / 1000;
	public static var BYTES_TO_MB = (bytes:NFloat) -> return bytes / 1000 / 1000;

	public static var KB_TO_BYTES = (kilobytes:NFloat) -> return kilobytes * 1000;
	public static var KB_TO_MEGABYTES = (kilobytes:NFloat) -> return kilobytes / 1000;

	public static var MS_TO_SECONDS = (milliseconds:NFloat) -> return milliseconds / 1000;
	public static var MS_TO_MINUTES = (milliseconds:NFloat) -> return milliseconds / 1000 / 60;

	public static var SECONDS_TO_MS = (seconds:NFloat) -> return seconds * 1000;
	public static var SECONDS_TO_MINUTES = (seconds:NFloat) -> return seconds / 60;

	public static var MINUTES_TO_MS = (minutes:NFloat) -> return minutes / 60 / 1000;
	public static var MINUTES_TO_SECONDS = (minutes:NFloat) -> return minutes / 60;
}
