class Spedyctl < Formula
  desc "SPEdy device control interface"
  homepage "https://github.com/PhaseLockLabs/spedy-releases"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.3/spedyctl-aarch64-apple-darwin.tar.xz"
      sha256 "e8d391122affa3ee49845c9203234ea578cceb30395c420b7f61529781a9d54f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.3/spedyctl-x86_64-apple-darwin.tar.xz"
      sha256 "f6ff9e31cb629f7a03587b57834a6dc7f3e37cdc3654187cf0e8a51c3ca9e058"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.3/spedyctl-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1b83d60fe922ff5e1f9ced39d7f54c5a5a767e5d6d620cf2db3c7a865754f48e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.3/spedyctl-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "51c655c6263b9a43e26edaad4aa6f10e63da78a8cd50a7f920bf06ae698dcd4e"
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
