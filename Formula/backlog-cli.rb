class BacklogCli < Formula
  desc "Command-line client for Backlog"
  homepage "https://github.com/takuji/backlog-cli-go"
  url "https://github.com/takuji/backlog-cli-go/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "561d1b6545b22a22767ceb95dfcaa9910d7f355ee76cd8a2c0efeb35f3a9bbcc"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/backlog-cli"
  end

  test do
    assert_match "Backlog command-line client", shell_output("#{bin}/backlog-cli --help")
  end
end
