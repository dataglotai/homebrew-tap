# Homebrew formula template for Dataglot.
#
# Rendered by the release workflow with the tag's version + artifact
# sha256s and attached to the GitHub Release as `dataglot.rb`. To
# publish: copy the rendered file into `dataglotai/homebrew-tap` at
# `Formula/dataglot.rb` (manual today; becomes a push step when the
# tap repo exists — see docs/install.md).
#
# Install (after the tap exists and the repo is public):
#   brew install dataglotai/tap/dataglot
class Dataglot < Formula
  desc "Rust-native federated SQL engine with plan-time governance"
  homepage "https://github.com/dataglotai/dataglot"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dataglotai/dataglot/releases/download/v0.5.0/dataglot-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ab23d7180657c9fc46468edf0a993688b38e964c2dd3d4b010316a53e6ef2fe"
    end
    on_intel do
      url "https://github.com/dataglotai/dataglot/releases/download/v0.5.0/dataglot-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "d01da43739a2d69d81c76235688b9d8878b4b9069e155c98a5ba43d9b13f8869"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dataglotai/dataglot/releases/download/v0.5.0/dataglot-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b6a49ec9f81218dd2e5c919523a759a179cdeef9a298cd7a5d8881f1f0cb1405"
    end
    on_intel do
      url "https://github.com/dataglotai/dataglot/releases/download/v0.5.0/dataglot-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12832b806bc4cf587d0fbe8740bc206978833b13240a4fee2bc6a09502a484ec"
    end
  end

  def install
    bin.install "dataglot"
  end

  test do
    assert_match "dataglot", shell_output("#{bin}/dataglot --help")
  end
end
