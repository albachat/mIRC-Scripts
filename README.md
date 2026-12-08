# mIRC Scripts – AlbaChat

A collection of small mIRC addons for channel moderation and connection automation on IRC networks, including AlbaChat.

> **Safety notice:** These scripts contain moderation actions and connection credentials. Review every file, replace placeholders, and test it in a private channel before production use. Do not commit real passwords.

## Script index

| Script | Description | Main behavior |
| --- | --- | --- |
| [`auto.mrc`](auto.mrc) | Automatic login and operator authentication after connecting. | Identifies with NickServ and sends an OPER command after a delay for the configured network. |
| [`ban1word.mrc`](ban1word.mrc) | Protects channels against repeated one-word or one-character messages. | Tracks users by nickname in a hash table and kicks them after the configured threshold. |
| [`msgfloodban.mrc`](msgfloodban.mrc) | Restricts misuse of a public `!msg` command in `#albachat`. | Checks whether the requested nickname is already in the channel and temporarily bans the caller who used the command incorrectly. |

## `auto.mrc`

Runs on the mIRC `CONNECT` event. When the active network matches `YourNetworkName`, it:

- attempts NickServ identification with a placeholder password;
- schedules an IRC `OPER` command containing placeholder operator credentials.

Before loading it, replace:

- `YourNetworkName`;
- `your_nickserv_password`;
- `your_oper_username`;
- `your_oper_password`.

Use a network-supported identification command and only enable operator authentication if the account and server permit it.

## `ban1word.mrc`

This addon monitors text in every joined channel and counts messages that contain exactly one token or one character. After a nickname reaches `%maxSingleMessages`, currently set to `3`, it kicks the user and clears that nickname's counter.

Counters are stored in the `singleword` hash table and reset when:

- the threshold is reached;
- the nickname leaves a channel;
- the nickname quits IRC.

The script currently applies to every channel event, not only `#albachat`. Adjust the `on *:TEXT:*:#:` event or add an explicit channel check before deploying it to networks with channels where short messages are normal.

## `msgfloodban.mrc`

This addon handles `!msg <target>` in `#albachat`. It interprets the command as misuse when the target is already present in the channel and responds by:

- applying a temporary ban for the caller;
- telling the caller to use `/msg` for an offline or unavailable target;
- sending a one-minute ban notice.

The ban mechanism uses `~t:1:` syntax, so the module should only be loaded on an IRC server and UnrealIRCd/mIRC setup that supports timed host masks.

## Installation

1. Open mIRC and press **Alt+R** to open the script editor.
2. Open or paste the contents of the selected `.mrc` file.
3. Click **File → Save** or **OK** according to the mIRC editor dialog.
4. Restart mIRC or execute `/load -rs C:\path\to\script.mrc` with the correct local path.

Alternatively, keep scripts in a dedicated folder and load them from `remotes.ini` or from a test network configuration.

## Configuration and testing

- Change `#albachat` or `#AlbaChat` references if your channel name differs.
- Change `%maxSingleMessages` in `ban1word.mrc` to tune the kick threshold.
- Add network or channel checks to scripts that should not operate globally.
- Test with a second nickname or test account before enabling bans or kicks.
- Keep operator and NickServ credentials outside public repositories.

Because the scripts use nickname matching, hostmask/time-mask, kick, and ban features, channel operator privileges are required for most moderation actions.

## Compatibility

These files use mIRC scripting syntax and mIRC's remote/event system. Some IRC server features, especially timed masks or the exact `/mode ~t:1:` behavior, depend on server support. Verify behavior on your IRC network and mIRC version.

## Security

- Never publish real passwords or operator credentials.
- Avoid broad channel-wide deployment until all threshold and channel checks have been reviewed.
- Confirm that temporary bans expire as intended on the target IRC server.
- Be cautious when using kick and ban scripts on busy channels, because ordinary short messages may trigger false positives.

## Contributing

Include the script name, mIRC version, IRC network/server version, relevant config values, and a sanitized reproduction case when reporting issues.

## License

No license file is currently listed in this repository. Obtain permission from the maintainers before redistributing or deploying these scripts.

## Repository

[albachat/mIRC-Scripts](https://github.com/albachat/mIRC-Scripts) · mIRC channel protection addons maintained by AlbaChat.
