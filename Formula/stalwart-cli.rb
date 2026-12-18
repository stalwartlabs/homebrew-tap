class StalwartCli < Formula
  desc "Stalwart CLI"
  homepage "https://github.com/stalwartlabs/cli"
  version "2.0.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/stalwartlabs/cli/releases/download/v2.0.2/stalwart-cli-aarch64-apple-darwin.tar.xz"
      sha256 "5912ad1b9cef61b6dc06b89ac3e1209efa631e6a4ee3dd1175569df09b321f91"
    end
    if Hardware::CPU.intel?
      url "https://github.com/stalwartlabs/cli/releases/download/v2.0.2/stalwart-cli-x86_64-apple-darwin.tar.xz"
      sha256 "5c2e19f3961a59203070df7f81fa5af86b818d6e0dff1f3223eadc26d3bfe34a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/stalwartlabs/cli/releases/download/v2.0.2/stalwart-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "006d996a79e9a6f2c464a17e90cd71e4d8c2bffb1c7badcfd51c7d550692e8ce"
    end
    if Hardware::CPU.intel?
      url "https://github.com/stalwartlabs/cli/releases/download/v2.0.2/stalwart-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ec7ccb20e18d3ab734bcb385b5bb42e844da86910e2ed89b1f95ca7c08181f6f"
    end
  end
  license any_of: ["AGPL-3.0-only", "LicenseRef-SEL"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":                   {},
    "aarch64-unknown-linux-gnu":              {},
    "aarch64-unknown-linux-musl-dynamic":     {},
    "aarch64-unknown-linux-musl-static":      {},
    "arm-unknown-linux-gnueabihf":            {},
    "arm-unknown-linux-musl-dynamiceabihf":   {},
    "arm-unknown-linux-musl-staticeabihf":    {},
    "armv7-unknown-linux-gnueabihf":          {},
    "armv7-unknown-linux-musl-dynamiceabihf": {},
    "armv7-unknown-linux-musl-staticeabihf":  {},
    "x86_64-apple-darwin":                    {},
    "x86_64-pc-windows-gnu":                  {},
    "x86_64-unknown-linux-gnu":               {},
    "x86_64-unknown-linux-musl-dynamic":      {},
    "x86_64-unknown-linux-musl-static":       {},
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
      bin.install "stalwart-cli"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "stalwart-cli"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "stalwart-cli"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "stalwart-cli"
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
