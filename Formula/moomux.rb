# frozen_string_literal: true

# Generated from packaging/moomux.rb.tmpl in erickgnclvs/moomux.
class Moomux < Formula
  desc "Run coding agents in parallel git worktrees and tmux sessions"
  homepage "https://github.com/erickgnclvs/moomux"
  version "0.6.174"
  license "MIT"

  depends_on "afitzgerald/agent-usage/agent-usage"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_intel do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.174/moomux_darwin_amd64.tar.gz"
      sha256 "e5715a1a94cf1d4ec0e535b97f178560a514023c0da7921c8aa9374514e4529a"
    end
    on_arm do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.174/moomux_darwin_arm64.tar.gz"
      sha256 "4d26e535af12e07464c3f04c689a13f23b555547da11fe5d3fe4d985d0505e2d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.174/moomux_linux_amd64.tar.gz"
      sha256 "7dba7dee74b7212b2d0d8bf1231ce3c1220399d488e3118e4f5eae8aac3cc30a"
    end
    on_arm do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.174/moomux_linux_arm64.tar.gz"
      sha256 "0f2b3413ecf6ffa2a3d35da10a1c6c33da1aacac074159493722dcf1c05d2b1a"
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
