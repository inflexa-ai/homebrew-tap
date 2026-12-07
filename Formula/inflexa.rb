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
  version "0.28.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.28.0/inflexa-darwin-arm64"
      sha256 "a15f8a4c99484b5a61437da6124d1e7269c8cd9fa1ab282872b843cbfd4b7300"
    end
    on_intel do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.28.0/inflexa-darwin-x64"
      sha256 "6315b38346463b68ccc244e5eed8cb7087540fc9ad83dc293f145222e5f529e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.28.0/inflexa-linux-arm64"
      sha256 "9c054b01d8baf5adeeb188d4e2ee56a8c777c4651e15f47d9cfe35c45049f461"
    end
    on_intel do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.28.0/inflexa-linux-x64"
      sha256 "1fa2b8d01b17e59032e958656f2a3918017076bc9245f5bf33327ccb37530fc9"
    end
  end

  # The binary compiles its dependencies in, which makes every install a
  # redistribution of them — their license/NOTICE texts must ship alongside
  # the executable (see the build script's third-party-notices rationale).
  resource "third-party-notices" do
    url "https://github.com/inflexa-ai/inflexa/releases/download/v0.28.0/THIRD-PARTY-NOTICES.txt"
    sha256 "9ffa5e11d08d59dcb52d6f9ed7d9055bfbc4d543ab82ceb42b26781868c922b8"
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
