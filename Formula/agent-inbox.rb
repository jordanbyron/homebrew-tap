class AgentInbox < Formula
  desc "Triage inbox for coding agents running in Rex"
  homepage "https://github.com/jordanbyron/agent-inbox"
  url "https://github.com/jordanbyron/agent-inbox/archive/refs/tags/v0.16.0.tar.gz"
  sha256 "0c8f54796b0475644a1b2217527b902320040a11dd6d5b8417e8b4f8b0361b7b"
  license "MIT"

  depends_on "go" => :build
  depends_on "gh"
  depends_on :macos

  conflicts_with "agent-inbox-nightly", because: "both install the agent-inbox binary"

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
