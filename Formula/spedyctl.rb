class Spedyctl < Formula
  desc "SPEdy device control interface"
  homepage "https://github.com/PhaseLockLabs/spedy-releases"
  version "0.1.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.5/spedyctl-aarch64-apple-darwin.tar.xz"
      sha256 "442a3749df236eeb8812b59e7e9730d0938c0eeec4f92ddd7489022fc1e0dcde"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.5/spedyctl-x86_64-apple-darwin.tar.xz"
      sha256 "f242a4670bbc7c307d3e67036189a80152c0c9dd001272ec74a638f371eafbab"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.5/spedyctl-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "97209b691e49e5b99197ad287fdf2188695c72e3cb3deb58e286dfeead09f7eb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.5/spedyctl-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b3f55260a880a65bab1652a037e2c06a11fda2838fbd1598874caa6a6ebdee32"
    end
  end
  license "LicenseRef-Proprietary"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    bin.install "spedyctl" if OS.mac? && Hardware::CPU.arm?
    bin.install "spedyctl" if OS.mac? && Hardware::CPU.intel?
    bin.install "spedyctl" if OS.linux? && Hardware::CPU.arm?
    bin.install "spedyctl" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
