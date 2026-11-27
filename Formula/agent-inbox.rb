class AgentInbox < Formula
  desc "Triage inbox for coding agents running in Rex"
  homepage "https://github.com/jordanbyron/agent-inbox"
  url "https://github.com/jordanbyron/agent-inbox/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "78a56f9b133df50cad02b3dfe11d2d60cc85bf29b2cb81e7192ce33438ed83ae"
  license "MIT"

  depends_on "go" => :build
  depends_on "gh"
  depends_on :macos

  def install
    ldflags = "-s -w -X github.com/jordanbyron/agent-inbox/internal/cli.stampedVersion=v#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/agent-inbox"
  end

  def caveats
    <<~EOS
      agent-inbox runs inside Rex: https://www.superlogical.com/rex/
      Print the Rex actions to paste into init.lua with:
        agent-inbox lua
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/agent-inbox version")
  end
end
