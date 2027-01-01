class Dotquad < Formula
  desc "IP lookup, DNS, WHOIS and domain checks from the terminal, using the Dotquad API."
  homepage "https://dotquad.app"
  version "0.37.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dotquad/cli/releases/download/v0.37.3/dotquad-aarch64-apple-darwin.tar.xz"
      sha256 "81f1280ec295ab7a013658481ef0eb7036c2d3d1dfc7a0883466ce4d140b59f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dotquad/cli/releases/download/v0.37.3/dotquad-x86_64-apple-darwin.tar.xz"
      sha256 "6c3797587eaf98bf2c306a00b1e37fecbed7e657944faf3dfd987f5f1a9ad3ee"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dotquad/cli/releases/download/v0.37.3/dotquad-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f3e372694b25105e7fa8bfb4fe7b07b1bc126e4283ecf1454db3c32e38692df2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dotquad/cli/releases/download/v0.37.3/dotquad-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3496d87df978efabd4c76c62bbbad62b77c034ecfa3a7c9f2d5cc5f441e127a5"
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
