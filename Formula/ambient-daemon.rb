class AmbientDaemon < Formula
  desc "Ambient local capture and process-mining runtime"
  homepage "https://github.com/alexandriahq/ambient"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alexandriahq/ambient/releases/download/v0.1.2/ambient-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "619ab1d5f505384aacd2f3ddbd177c707ddce93d6d3af780c0f3c71a69a77bd8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexandriahq/ambient/releases/download/v0.1.2/ambient-daemon-x86_64-apple-darwin.tar.xz"
      sha256 "1aa7ffea2fc1dbb709d5832cff25444ef9c992ce8ee33f9564a9669997b488c6"
    end
  end
  license "UNLICENSED"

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
    bin.install "ambientd" if OS.mac? && Hardware::CPU.arm?
    bin.install "ambientd" if OS.mac? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
