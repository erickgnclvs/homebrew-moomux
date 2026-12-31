# frozen_string_literal: true

# Generated from packaging/moomux.rb.tmpl in erickgnclvs/moomux.
class Moomux < Formula
  desc "Run coding agents in parallel git worktrees and tmux sessions"
  homepage "https://github.com/erickgnclvs/moomux"
  version "0.6.176"
  license "MIT"

  depends_on "afitzgerald/agent-usage/agent-usage"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_intel do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.176/moomux_darwin_amd64.tar.gz"
      sha256 "beb8525b046b7032e4b8c515657b28117fc1329043e0bef4f06e6b938aacdbf3"
    end
    on_arm do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.176/moomux_darwin_arm64.tar.gz"
      sha256 "fa263bbc09c55e5b3d426c22a08c23831fa1f23b29baaa7962d157db32149e43"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.176/moomux_linux_amd64.tar.gz"
      sha256 "051aa8ffcf3313b12841b57953fe7ab62cc2ccc1bbf9db0b10c18486d5c038a4"
    end
    on_arm do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.176/moomux_linux_arm64.tar.gz"
      sha256 "e73fe238d2e4ec047eb0caa47de7ef80784c8ddb96ca3a5d2389e51c5ee97463"
    end
  end

  def install
    if OS.mac?
      libexec.install "Moomux CLI.app"
      bin.install_symlink libexec/"Moomux CLI.app/Contents/MacOS/moomux"
    else
      bin.install "moomux"
    end
  end

  service do
    run [opt_bin/"moomux", "serve"]
    keep_alive true
    log_path var/"log/moomux.log"
    error_log_path var/"log/moomux.log"
    environment_variables PATH: std_service_path_env
  end

  test do
    system "#{bin}/moomux", "--version"
    if OS.mac?
      bundle = libexec/"Moomux CLI.app"
      assert_equal (bundle/"Contents/MacOS/moomux").realpath, (bin/"moomux").realpath
      system "/usr/bin/codesign", "--verify", "--strict", bundle
    end
  end
end
