# smart-file-type-filter.yazi

A Yazi plugin that that extends yazi-rs/smart-filter and allows the user to filter files by type //makes filters smarter: continuous filtering, automatically enter unique directory, open file on submitting.


## Installation

```sh
ya pkg add ibdul/smart-file-type-filter
```

## Usage

Add this to your `~/.config/yazi/keymap.toml`:

```toml
[[mgr.prepend_keymap]]
on   = "F"
run  = "plugin smart-file-type-filter"
desc = "Smart File Type filter"
```

[Note] : 
_Make sure the <kbd>F</kbd> key is not used elsewhere._

Then type, `--type <file-type>`
(_replace \<file-type\> with the type you want to see, e.g; audio, video, text, or other file types._)

## License

This plugin is MIT-licensed. For more information check the [LICENSE](LICENSE) file.


## Credits
[yazi-rs](https://github.com/yazi-rs/plugins/)
