class AgentInboxNightly < Formula
  desc "Triage inbox for coding agents running in Rex, built from open pull requests"
  homepage "https://github.com/jordanbyron/agent-inbox"
  url "https://github.com/jordanbyron/agent-inbox/archive/feed2921f19209ad055b885015888d83b1570a57.tar.gz"
  version "0.17.0-nightly.20261210.1656.feed292"
  sha256 "cc9b3c5d741a0c2fcb46ecc747ad03947da92e6d6374c0e1a6dba925183230dc"
  license "MIT"

  depends_on "go" => :build
  depends_on "gh"
  depends_on :macos

  conflicts_with "agent-inbox", because: "both install the agent-inbox binary"

  def install
    ldflags = "-s -w -X github.com/jordanbyron/agent-inbox/internal/cli.stampedVersion=v#{version}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"agent-inbox"), "./cmd/agent-inbox"
  end

  def caveats
    <<~EOS
      This is the nightly channel: main plus the open pull requests labeled nightly.
      Back to stable with:
        brew unlink agent-inbox-nightly && brew link agent-inbox
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/agent-inbox version")
  end
end
