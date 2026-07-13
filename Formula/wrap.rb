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
      url "https://github.com/talater/wrap/releases/download/v0.0.7/wrap-aarch64-apple-darwin.tar.gz"
      sha256 "94efbd257b116bf2edf20ab986f15380578c9b24c4b3903a30964c4c87c034f4"
    end
    on_intel do
      url "https://github.com/talater/wrap/releases/download/v0.0.7/wrap-x86_64-apple-darwin.tar.gz"
      sha256 "db53782cfe192b6cfe121602ad1fd2086905b65dc656c0f8a98c2b2f711ccc05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/talater/wrap/releases/download/v0.0.7/wrap-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "86149218d1345fd73e1aed970d73ab49279cb824d8454f4019879aafe460ef93"
    end
    on_intel do
      url "https://github.com/talater/wrap/releases/download/v0.0.7/wrap-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f0e21dae4792af071a663333035f38ac671e1fb6874c3cb1d15b24be943fa28"
    end
  end

  deny_network_access! :test

  def install
    bin.install "wrap"
    generate_completions_from_executable(bin/"wrap", "--completion")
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
