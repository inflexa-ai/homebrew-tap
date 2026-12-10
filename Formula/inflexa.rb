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
  version "0.29.4"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.4/inflexa-darwin-arm64"
      sha256 "85a3dd50ff9a12c6415eefd81bef71be1a403c616c643834a3105f72ffbe4407"
    end
    on_intel do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.4/inflexa-darwin-x64"
      sha256 "6858dc2673a0eaf69ffbc64e9bd272c727d14a290801072df0b1735bf989f640"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.4/inflexa-linux-arm64"
      sha256 "c6e9919e9fe150998442c6a35835699bae4296a6a8e9c6b2f02dee4e6112d7f6"
    end
    on_intel do
      url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.4/inflexa-linux-x64"
      sha256 "6e24d16aca33a8cb2f466bc85167b49e2e1f30e8b86fdad81ea13d9c2537ec4e"
    end
  end

  # The binary compiles its dependencies in, which makes every install a
  # redistribution of them — their license/NOTICE texts must ship alongside
  # the executable (see the build script's third-party-notices rationale).
  resource "third-party-notices" do
    url "https://github.com/inflexa-ai/inflexa/releases/download/v0.29.4/THIRD-PARTY-NOTICES.txt"
    sha256 "5d5ef294ed83f52f4460b7eb081c3c1901226636ecfffe87fac5580e1223fd51"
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
