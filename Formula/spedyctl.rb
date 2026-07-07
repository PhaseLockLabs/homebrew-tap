class Spedyctl < Formula
  desc "SPEdy device control interface"
  homepage "https://github.com/PhaseLockLabs/spedy-releases"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.2/spedyctl-aarch64-apple-darwin.tar.xz"
      sha256 "5d8055253bbc13e1639ba22b49b1f8a4e47ebafb523d5a22d622e986b6ed8db4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PhaseLockLabs/spedy-releases/releases/download/v0.1.2/spedyctl-x86_64-apple-darwin.tar.xz"
      sha256 "2f9f3fa94781c901af967fee3df1f823843c89b1c651b7c30e597cb3ec81d7a5"
    end
  end
  license "LicenseRef-Proprietary"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin":  {},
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

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
