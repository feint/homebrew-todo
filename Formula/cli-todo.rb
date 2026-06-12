class CliTodo < Formula
  desc "Tiny project-local todo CLI"
  homepage "https://github.com/feint/cli-todo"
  url "https://github.com/feint/cli-todo/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "3f9d0647f7295a48a6bac4a581a07528224d7c82cb906bf87e3b9c95304eda87"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/cli-todo"
    bin.install_symlink "cli-todo" => "todo"
  end

  test do
    assert_match "cli-todo #{version}", shell_output("#{bin}/cli-todo --version")
    assert_match "cli-todo #{version}", shell_output("#{bin}/todo --version")
  end
end
