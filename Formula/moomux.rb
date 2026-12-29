# frozen_string_literal: true

# Generated from packaging/moomux.rb.tmpl in erickgnclvs/moomux.
class Moomux < Formula
  desc "Run coding agents in parallel git worktrees and tmux sessions"
  homepage "https://github.com/erickgnclvs/moomux"
  version "0.6.173"
  license "MIT"

  depends_on "afitzgerald/agent-usage/agent-usage"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_intel do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.173/moomux_darwin_amd64.tar.gz"
      sha256 "0911af21b36e8dfb7072b086cb0b31d2c3fb51f6688a08dbaa3ba0af98146924"
    end
    on_arm do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.173/moomux_darwin_arm64.tar.gz"
      sha256 "358ccccb556ec2bec61da28e5783afd49914a23dd4b1707978a80bae014fcbdf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.173/moomux_linux_amd64.tar.gz"
      sha256 "1aafdaee49a8eb6c3fd2373d42505da44c9a8feabf3e74eacc534ba5e28272cd"
    end
    on_arm do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.173/moomux_linux_arm64.tar.gz"
      sha256 "51178341472872126627d42767b8d6f45c7f5f7566a097c34b8a5387425ede07"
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
