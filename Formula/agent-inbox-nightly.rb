class AgentInboxNightly < Formula
  desc "Triage inbox for coding agents running in Rex, built from open pull requests"
  homepage "https://github.com/jordanbyron/agent-inbox"
  url "https://github.com/jordanbyron/agent-inbox/archive/f5f8861533e83ed00bfe7f17a286b247baae43f2.tar.gz"
  version "0.18.0-nightly.20261213.2136.f5f8861"
  sha256 "68dbb0a64739a5f6359fb9cdcd4e354c462b48a1b39ac11e39e134412791b56f"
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
