class Ccw < Formula
  desc "Launch Claude Code in an isolated git worktree"
  homepage "https://github.com/tqer39/ccw-cli"
  url "https://github.com/tqer39/ccw-cli/archive/refs/tags/v0.29.0.tar.gz"
  sha256 "e1dc1cc46e02e8a462b3b99d6c18c3bfbf69f93c94664356d59d467fbaf0fd98"
  license "MIT"
  head "https://github.com/tqer39/ccw-cli.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/tqer39/ccw-cli/internal/version.Version=#{version}
      -X github.com/tqer39/ccw-cli/internal/version.Commit=brew
      -X github.com/tqer39/ccw-cli/internal/version.Date=#{time.iso8601}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/ccw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccw -v")
    system bin/"ccw", "-h"
  end
end
