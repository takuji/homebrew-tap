class BacklogCli < Formula
  desc "Command-line client for Backlog"
  homepage "https://github.com/takuji/backlog-cli-go"
  url "https://github.com/takuji/backlog-cli-go/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "6de237fd3f3746ee5f04a8989802e8b46ce1ced95de239990036632d0f9a5987"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/backlog-cli"
  end

  test do
    assert_match "Backlog command-line client", shell_output("#{bin}/backlog-cli --help")
  end
end
