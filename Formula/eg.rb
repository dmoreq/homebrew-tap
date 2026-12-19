# Homebrew formula for engram (binary `eg`): https://github.com/dmoreq/engram
# Install: brew trust dmoreq/tap && brew install dmoreq/tap/eg
# Rendered from scripts/homebrew/eg.rb.tmpl in dmoreq/engram by its Release workflow.
class Eg < Formula
  desc "Offline code graph, anti-reinvention checks, and memory for AI coding agents"
  homepage "https://github.com/dmoreq/engram"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/dmoreq/engram/releases/download/v1.6.1/eg-v1.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "b27b15fbca6af58953b7c6babc53b7ef75d1ccf2b27af7d43aa4ea71d2dfb748"
    end
    on_intel do
      url "https://github.com/dmoreq/engram/releases/download/v1.6.1/eg-v1.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "8ee069c40d74d9e26a882f86885ac86de4f3003693d3dfe05c07cdf237d7cd9f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dmoreq/engram/releases/download/v1.6.1/eg-v1.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0818dd6484c36f05205d4ec5abdf8664f978568a697cb5f5fd1c1d014457152"
    end
  end

  def install
    bin.install "eg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eg --version")
  end
end
