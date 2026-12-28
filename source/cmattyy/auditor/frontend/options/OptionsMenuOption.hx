package cmattyy.auditor.frontend.options;

class OptionsMenuOption
{
	public static final SCENES = new OptionsMenuOption(
		{
			option: 'SCENES',
			description: () ->
			{
				return 'Current Value: ${Save.instance.data.options.scenes}\n\n'
					+ 'If disabled, gameplay scenes / backgrounds will be disabled\n\n'
					+ 'If a background / scene doesn\'t disappear, it may have been created via scripting and a check wasn\'t added for it';
			},
			onSelect: () ->
			{
				if (Save.instance == null || Save.instance.data == null || Save.instance.data.options == null) return;
				Save.instance.data.options.scenes = !Save.instance.data.options.scenes ?? false;
			}
		});

	public static final CACHING = new OptionsMenuOption(
		{
			option: 'CACHING',
			description: () ->
			{
				return 'Current Value: ${Save.instance.data.options.caching}\n\n'
					+ 'If disabled, assets for the next state will not be cached before switching to it';
			},
			onSelect: () ->
			{
				if (Save.instance == null || Save.instance.data == null || Save.instance.data.options == null) return;
				Save.instance.data.options.caching = !Save.instance.data.options.caching ?? false;
			}
		});

	public var option:String;
	public var description:N_BFunc<String>;
	public var onSelect:NFunc;

	public function new(params:OptionsMenuOptionParams)
	{
		this.option = params.option;
		this.description = params.description;
		this.onSelect = params.onSelect;
	}

	public function toggle() {}
}
