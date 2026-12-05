class AgentInboxNightly < Formula
  desc "Triage inbox for coding agents running in Rex, built from open pull requests"
  homepage "https://github.com/jordanbyron/agent-inbox"
  url "https://github.com/jordanbyron/agent-inbox/archive/c9eb20e335bb15fd03e143e753e76306598c7284.tar.gz"
  version "0.15.0-nightly.20261205.1642.c9eb20e"
  sha256 "e2783fb4fbf213604f6427b9d246a1a8f26ff7d512fa869dc248c71581fb4490"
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
