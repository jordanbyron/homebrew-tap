class AgentInboxNightly < Formula
  desc "Triage inbox for coding agents running in Rex, built from open pull requests"
  homepage "https://github.com/jordanbyron/agent-inbox"
  url "https://github.com/jordanbyron/agent-inbox/archive/a8a2f53fc503fb82c8806695496c6f701d1ef10d.tar.gz"
  version "0.14.0-nightly.20261204.2250.a8a2f53"
  sha256 "58f84f30d633a42e594912cccab9bfb0334cff8a2d6104bce4cc56116b8961bc"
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
