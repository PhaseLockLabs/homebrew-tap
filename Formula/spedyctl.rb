class Spedyctl < Formula
  desc "SPEdy device control interface"
  homepage "https://github.com/PhaseLockLabs/spedy-releases"
  version "0.1.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.6/spedyctl-aarch64-apple-darwin.tar.xz"
      sha256 "b191f3980177d4a5213906f93d431723b346adc5ba9c7b8371d395b75812295f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.6/spedyctl-x86_64-apple-darwin.tar.xz"
      sha256 "b3af3b39c98be25e22ebacd8c77a8f247660ea46dd3afac9413364675bec21c1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.6/spedyctl-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9a6c9387a8bfb82370e2d79569514a2b3a81048fbbf7ff4cfa8c0f6f8728c1d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.6/spedyctl-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b1b2eb14bb0125fe9e1c452aebdaba00ed17939908f5eafb95e36e764c843ad5"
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
