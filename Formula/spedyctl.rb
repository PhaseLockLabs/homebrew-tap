class Spedyctl < Formula
  desc "SPEdy device control interface"
  homepage "https://github.com/PhaseLockLabs/spedy-releases"
  version "0.1.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.7/spedyctl-aarch64-apple-darwin.tar.xz"
      sha256 "fdb886f1e9b5a263e8a0292488c45594ca29fed0b6f44a4f6a3f64a38df944d4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.7/spedyctl-x86_64-apple-darwin.tar.xz"
      sha256 "b8dab44f7830352f0a7fa0c95848827fac65ded4ff6ba744d70df0cd71e58980"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.7/spedyctl-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "efd82e128faaee930f019ca72c88dbe350e8fa579f0fc06c19fae13d6c150366"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.7/spedyctl-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ab0df945a687d0a4aaf33bb1942a281bf7da1cf15278420047bb1240870a8e6c"
    end
  end
  license "LicenseRef-Proprietary"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
