class Dotquad < Formula
  desc "IP lookup, DNS, WHOIS and domain checks from the terminal, using the Dotquad API."
  homepage "https://dotquad.app"
  version "0.37.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dotquad/cli/releases/download/v0.37.4/dotquad-aarch64-apple-darwin.tar.xz"
      sha256 "e5dbd61f2cab6c651b4daf82f3759b5eacd22d3559d7f04d8ba6d3a61e1dff93"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dotquad/cli/releases/download/v0.37.4/dotquad-x86_64-apple-darwin.tar.xz"
      sha256 "6ce8c0106d3b8f4d390efa12bc565fda80529ea0ed4413139c2dc35babeca256"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dotquad/cli/releases/download/v0.37.4/dotquad-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2ce252812cd2086a2adab8788ae9d053226b15945e1813a395083d697a629419"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dotquad/cli/releases/download/v0.37.4/dotquad-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "196cf00e8b8a61e9ffb7129c704100bd32a3df85f3ef58cbe1efd7eb1c443157"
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
