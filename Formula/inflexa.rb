# Source template for Formula/inflexa.rb in inflexa-ai/homebrew-tap — the tap
# copy is generated per release (rendered by render.sh, pushed by the
# homebrew.yml workflow) and must never be edited there by hand.
#
# The formula installs the pre-built release binary rather than building from
# source: a Bun-compiled binary cannot meet homebrew-core's from-source rule
# (Bun itself is tap-only for the same reason), so a self-owned tap with a
# binary-download formula is the standard channel — same model as oven-sh/bun.
class Inflexa < Formula
  desc "Local-first AI agent for reproducible biological data analysis"
  homepage "https://inflexa.ai"
  # Explicit rather than scanned from the URL: the asset basenames end in
  # arch tokens (arm64, x64) that Homebrew's version detection could latch
  # onto, and the pinned value keeps livecheck comparisons exact.
  version "0.29.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.1/inflexa-darwin-arm64"
      sha256 "7de50f0fc94f693324bfec0f46df9da165be78c6f8857ff46eb60845c6b60bf4"
    end
    on_intel do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.1/inflexa-darwin-x64"
      sha256 "60f5ef8033d32e1621df2d981c088021811db1ba7cdcd7158994a84764038eaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.1/inflexa-linux-arm64"
      sha256 "4ddac724daed8b74005750e172d8079a38f5ec37163bbb7d10fc9864fe580b27"
    end
    on_intel do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.1/inflexa-linux-x64"
      sha256 "95f2b0947a0a27e2cd9c9da5f395d545ec980f7bed0e46dbee8a815a8b3fbd13"
    end
  end

  # The binary compiles its dependencies in, which makes every install a
  # redistribution of them — their license/NOTICE texts must ship alongside
  # the executable (see the build script's third-party-notices rationale).
  resource "third-party-notices" do
    url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.1/THIRD-PARTY-NOTICES.txt"
    sha256 "284c72228a53a0b888688e2bf8421f7fa3d32f986c38e6521c2563365a86b104"
  end

  def install
    # The staged download is the bare per-platform asset (inflexa-darwin-arm64,
    # …); the glob resolves whichever platform's name this install staged.
    bin.install Dir["inflexa-*"].first => "inflexa"
    resource("third-party-notices").stage do
      doc.install "THIRD-PARTY-NOTICES.txt"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inflexa --version")
  end
end
