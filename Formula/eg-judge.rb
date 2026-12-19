# Homebrew formula for engram-judge (binary `eg-judge`): https://github.com/dmoreq/engram-judge
# Install: brew trust dmoreq/tap && brew install dmoreq/tap/eg-judge
# Rendered from scripts/homebrew/eg-judge.rb.tmpl in dmoreq/engram-judge by its Release workflow.
class EgJudge < Formula
  desc "Offline semantic judge that flags duplicate code for engram"
  homepage "https://github.com/dmoreq/engram-judge"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/dmoreq/engram-judge/releases/download/v1.3.0/eg-judge-v1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "8a8374e5f9ca925abfc6dbc4f42c17b8dcc4a7222b866845b159566abd364ee4"
    end
    on_intel do
      url "https://github.com/dmoreq/engram-judge/releases/download/v1.3.0/eg-judge-v1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "a9b5d00200306b854634e3dc7f648373d13c4abbfde7d096a55bf970bd8a50ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dmoreq/engram-judge/releases/download/v1.3.0/eg-judge-v1.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86b1df9072a3a37b5d65dd854da16202905000836c90a8e3a96c9fe15da7541f"
    end
  end

  def install
    bin.install "eg-judge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eg-judge --version")
  end
end
