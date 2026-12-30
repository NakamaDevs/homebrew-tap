class RexAgentSidebar < Formula
  desc "Sidebar for Rex with only the messages of Claude Code or Codex"
  homepage "https://github.com/NakamaDevs/rex-agent-sidebar"
  url "https://github.com/NakamaDevs/rex-agent-sidebar/releases/download/v0.3.1/rex-agent-sidebar-macos-arm64.tar.gz"
  sha256 "41eb023fc076131dd20919ea62346125a3941e3e4f583352d6f2906587585907"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/agent-sidebar"
    bin.install_symlink libexec/"plugin.sh" => "rex-agent-sidebar"
    (prefix/"init.lua").write <<~LUA
      return dofile("#{opt_libexec}/init.lua")
    LUA
  end

  def caveats
    <<~EOS
      Add the plugin to your Rex config. This shows each step and asks first:
        rex-agent-sidebar setup

      Or add this line to ~/.config/rex/init.lua, and run "rex config reload":
        dofile("#{opt_prefix}/init.lua").setup{}

      To check the signature of what you installed:
        rex-agent-sidebar verify
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-sidebar --version")
    assert_match version.to_s, shell_output("#{bin}/rex-agent-sidebar --version")
  end
end
