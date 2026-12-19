# Homebrew formula for engram (binary `eg`): https://github.com/dmoreq/engram
# Install: brew trust dmoreq/tap && brew install dmoreq/tap/eg
# Rendered from scripts/homebrew/eg.rb.tmpl in dmoreq/engram by its Release workflow.
class Eg < Formula
  desc "Offline code graph, anti-reinvention checks, and memory for AI coding agents"
  homepage "https://github.com/dmoreq/engram"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/dmoreq/engram/releases/download/v1.6.0/eg-v1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "b6454fb36630a882a0073b2455dafac274c2bf3e783256f3e3bdb31ebff7cd6e"
    end
    on_intel do
      url "https://github.com/dmoreq/engram/releases/download/v1.6.0/eg-v1.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "6343ee501e6d45770fcd7313c171e1b0813f0cf6a0d8e38b633afe51138b7679"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dmoreq/engram/releases/download/v1.6.0/eg-v1.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "299d4ef5c168b8dac06f0fe382922719a0687f103f28a024a459db685ca31d55"
    end
  end

  def install
    bin.install "eg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eg --version")
  end
end
