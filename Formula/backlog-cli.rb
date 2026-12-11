class BacklogCli < Formula
  desc "Command-line client for Backlog"
  homepage "https://github.com/takuji/backlog-cli-go"
  url "ssh://git@github.com/takuji/backlog-cli-go.git",
      tag: "v0.1.0",
      revision: "bea3d18a69cde05f7e770951ef5000d4a695e118"
  version "0.1.0"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/backlog-cli"
  end

  test do
    assert_match "Backlog command-line client", shell_output("#{bin}/backlog-cli --help")
  end
end
