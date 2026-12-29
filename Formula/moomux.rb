# frozen_string_literal: true

# Generated from packaging/moomux.rb.tmpl in erickgnclvs/moomux.
class Moomux < Formula
  desc "Run coding agents in parallel git worktrees and tmux sessions"
  homepage "https://github.com/erickgnclvs/moomux"
  version "0.6.175"
  license "MIT"

  depends_on "afitzgerald/agent-usage/agent-usage"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_intel do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.175/moomux_darwin_amd64.tar.gz"
      sha256 "c718692000eebeedcb0a6471e20af463c37dd2d656154f8fa8d6564d4e227f51"
    end
    on_arm do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.175/moomux_darwin_arm64.tar.gz"
      sha256 "e3a61369964f29c0b717da655a4534b7acae987172e3a9561b979a8d19a8b1ef"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.175/moomux_linux_amd64.tar.gz"
      sha256 "d4304f06c1f8825957ce6bf43263d83f0c56e001a16ed5a1a4301bbbadc0e290"
    end
    on_arm do
      url "https://github.com/erickgnclvs/moomux/releases/download/v0.6.175/moomux_linux_arm64.tar.gz"
      sha256 "c05c69e32fad008a74995c68158715fe0d5e3694b00665caa2593d92e027fd3f"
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
