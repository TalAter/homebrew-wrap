class Wrap < Formula
  desc "Translate natural language into shell commands"
  homepage "https://github.com/talater/wrap"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/talater/wrap/releases/download/v0.0.6/wrap-aarch64-apple-darwin.tar.gz"
      sha256 "26fab190c841844a346b7b21f2b5600a5f2e7ed428dc062e43f3850b4298617d"
    end
    on_intel do
      url "https://github.com/talater/wrap/releases/download/v0.0.6/wrap-x86_64-apple-darwin.tar.gz"
      sha256 "3ca535f8f931b57dfae6148b0659e4a99a3151058c5939ebcf64c7ed9eb41f80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/talater/wrap/releases/download/v0.0.6/wrap-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92fc63fc1901874ded8cc5dd1e0e876af1114d55646b6ca68aa0c93f2a3ad4b5"
    end
    on_intel do
      url "https://github.com/talater/wrap/releases/download/v0.0.6/wrap-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73b4fb442acd629271238e267d219b9ffb61fd418eb3340323a9958a9f666ff8"
    end
  end

  deny_network_access! :test

  def install
    bin.install "wrap"
    generate_completions_from_executable(
      bin/"wrap", "--completion",
      shells: [:bash, :zsh, :fish]
    )
  end

  def caveats
    <<~EOS
      Run `wrap` to configure your LLM provider.

      Tip: add `alias w=wrap` to your shell rc for a shorter command.
    EOS
  end

  test do
    ENV["WRAP_HOME"] = testpath/".wrap"
    assert_match version.to_s, shell_output("#{bin}/wrap --version")
    assert_match "#compdef wrap", shell_output("#{bin}/wrap --completion zsh")
    assert_match "_wrap", shell_output("#{bin}/wrap --completion bash")
    assert_match "complete -c wrap", shell_output("#{bin}/wrap --completion fish")
  end
end
