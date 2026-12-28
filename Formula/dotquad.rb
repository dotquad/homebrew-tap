class Dotquad < Formula
  desc "IP lookup, DNS, WHOIS and domain checks from the terminal, using the Dotquad API."
  homepage "https://dotquad.app"
  version "0.32.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dotquad/cli/releases/download/v0.32.0/dotquad-aarch64-apple-darwin.tar.xz"
      sha256 "45d57054ed9407ff65bd3f9861fbdabbf3b92095e22c0ef738ec5432ece88573"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dotquad/cli/releases/download/v0.32.0/dotquad-x86_64-apple-darwin.tar.xz"
      sha256 "81b7607b198c99a40dc150d463cf8b83011188321a7b33b4f56bbad815cf34e6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dotquad/cli/releases/download/v0.32.0/dotquad-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a38f89d6d56f0fba2b22e5f246d6501461d16efca5f130bb536cd659066d951f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dotquad/cli/releases/download/v0.32.0/dotquad-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b05de15472536c494685df460a4ec276c7ad61c2e0d45296e231c16f56181e5d"
    end
  end
  license "MIT"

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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "dotquad"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dotquad"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "dotquad"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "dotquad"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
