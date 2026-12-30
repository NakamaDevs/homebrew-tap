class RexAgentSidebar < Formula
  desc "Sidebar for Rex with only the messages of Claude Code or Codex"
  homepage "https://github.com/NakamaDevs/rex-agent-sidebar"
  url "https://github.com/NakamaDevs/rex-agent-sidebar/releases/download/v0.2.3/rex-agent-sidebar-macos-arm64.tar.gz"
  sha256 "1c319a78fc7d9b293dd43df54369909f29be47b35b8c7415be33964895b6b715"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/agent-sidebar"
    (prefix/"init.lua").write <<~LUA
      return dofile("#{opt_libexec}/init.lua")
    LUA
  end

  def caveats
    <<~EOS
      Add this line to ~/.config/rex/init.lua, and run "rex config reload":
        dofile("#{opt_prefix}/init.lua").setup{}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-sidebar --version")
  end
end
