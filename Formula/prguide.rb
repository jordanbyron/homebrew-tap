class Prguide < Formula
  desc "Walk through a pull request in Rex with Hunk and an agent"
  homepage "https://github.com/jordanbyron/prguide"
  url "https://github.com/jordanbyron/prguide/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "001fe17ddeaf1d2309607bfbfb724881bea4eff4214d56983f04bc6390f6b480"
  license "MIT"

  depends_on "go" => :build
  depends_on "gh"
  depends_on :macos

  def install
    ldflags = "-s -w -X github.com/jordanbyron/prguide/internal/cli.stampedVersion=v#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/prguide"
  end

  def caveats
    <<~EOS
      prguide runs inside Rex (https://www.superlogical.com/rex/) with Hunk 0.25 or newer:
        brew install hunk
      You also need an agent CLI such as claude or codex.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/prguide version")
  end
end
