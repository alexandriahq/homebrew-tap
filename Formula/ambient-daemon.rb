class AmbientDaemon < Formula
  desc "Ambient local capture and process-mining runtime"
  homepage "https://github.com/raphaelmosaic/alexandria-vlm-mono"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raphaelmosaic/alexandria-vlm-mono/releases/download/v0.1.1/ambient-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "4ebb36d3cdeae1707d2fc7e8c9e2c933c1addd451f62c3988ad819e5ded4bcee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raphaelmosaic/alexandria-vlm-mono/releases/download/v0.1.1/ambient-daemon-x86_64-apple-darwin.tar.xz"
      sha256 "349548b368491b22d2762a4de4516998a8250353ebff1292de756dc64fdc937f"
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
