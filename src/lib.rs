use zed_extension_api::{self as zed, Result};

struct ArgentExtension;

impl zed::Extension for ArgentExtension {
    fn new() -> Self {
        ArgentExtension
    }

    fn language_server_command(
        &mut self,
        _language_server_id: &zed::LanguageServerId,
        worktree: &zed::Worktree,
    ) -> Result<zed::Command> {
        // Look for the `ag` binary in PATH or the worktree
        let path = worktree
            .which("ag")
            .ok_or_else(|| "ag binary not found in PATH".to_string())?;

        Ok(zed::Command {
            command: path,
            args: vec!["lsp".to_string()],
            env: Default::default(),
        })
    }
}

zed::register_extension!(ArgentExtension);
