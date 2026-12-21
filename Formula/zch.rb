class Zch < Formula
  desc "Competitive programming TUI for Zed: Codeforces tests and submission"
  homepage "https://github.com/prsweet/zch"
  version "3.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/prsweet/zch/releases/download/v3.1.1/zch-aarch64-apple-darwin.tar.xz"
      sha256 "7f6ee671ac94e92dd605501479f25f30d74fb13c783923cd1d686f6d8ab3bf88"
    end
    if Hardware::CPU.intel?
      url "https://github.com/prsweet/zch/releases/download/v3.1.1/zch-x86_64-apple-darwin.tar.xz"
      sha256 "671ccd21b125083c681b3784066ef0e978ce56360c021efa01461f2bfbcf3839"
    end
  end
  license "MIT"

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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "zch"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "zch"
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
