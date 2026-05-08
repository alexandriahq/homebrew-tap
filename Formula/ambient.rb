class Ambient < Formula
  desc "Ambient local capture and process-mining runtime"
  homepage "https://github.com/raphaelmosaic/alexandria-vlm-mono"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raphaelmosaic/alexandria-vlm-mono/releases/download/v0.1.1/ambient-cli-aarch64-apple-darwin.tar.xz"
      sha256 "babb63540d7bebba76b9cb7146581ac23124fe5bf06637a2c7c9051b2630c5af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raphaelmosaic/alexandria-vlm-mono/releases/download/v0.1.1/ambient-cli-x86_64-apple-darwin.tar.xz"
      sha256 "5eb433b6c16fb3d32e22b785e810dc433a03db5d0e7651896cff976a9d0ab1f2"
    end
  end
  license "UNLICENSED"
  depends_on "ambient-daemon"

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
    bin.install "ambient" if OS.mac? && Hardware::CPU.arm?
    bin.install "ambient" if OS.mac? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
