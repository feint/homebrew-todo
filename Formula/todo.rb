class Todo < Formula
  desc "Tiny project-local todo CLI"
  homepage "https://github.com/feint/todo"
  url "https://github.com/feint/todo/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "59b899cac3283483412d5e1931c49bd1112073bffb230e335aa876e97358c5ce"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/todo"
  end

  test do
    assert_match "todo #{version}", shell_output("#{bin}/todo --version")
  end
end
