class GeminiPatcher < Formula
  desc "Restore native Gemini and Antigravity API routes on macOS"
  homepage "https://github.com/jusseauunix/gemini-patcher"
  url "https://github.com/jusseauunix/gemini-patcher/archive/refs/tags/v1.1.0.tar.gz"
  version "1.1.0"
  sha256 "6a5bf673bd291aac75cd7b9edaf035f6488cbd61e10ded3dfd8c6b3cd04755ef"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on "python@3.14"

  def install
    # Build locally; no downloaded executable or privileged install action.
    system "/bin/bash", "build.sh"
    libexec.install "Gemini Patcher.app"
    (pkgshare/"checks").install "test_backend.py", "gemini-patcher.sh",
                              "recover-google-ai-macos.sh", "original-resolver.sh", "test_recovery.py"
    bin.mkpath
    (bin/"gemini-patcher").write <<~BASH
      #!/bin/bash
      set -euo pipefail
      app_bundle='#{opt_libexec}/Gemini Patcher.app'
      case "${1:-open}" in
        open) exec /usr/bin/open "$app_bundle" ;;
        status|apply|undo|--self-check)
          exec /bin/bash "$app_bundle/Contents/Resources/gemini-patcher.sh" "$@" ;;
        *) printf 'Commands: gemini-patcher [open | status [--json] | apply | undo]\\n' >&2; exit 1 ;;
      esac
    BASH
    chmod 0755, bin/"gemini-patcher"
  end

  def caveats
    <<~EOS
      Open the app: gemini-patcher
      Check settings: gemini-patcher status
      Apply routes: gemini-patcher apply
      Restore saved settings: gemini-patcher undo

      No local DNS relay or previous Antigravity patch is required.
      Installation does not change networking. Apply/undo request administrator
      authorization; app binaries, accounts, and TLS validation are unchanged.
      Restart Gemini and Antigravity after applying, then verify a model reply.
      Local status does not establish account access or every Google feature.

      Optional Finder shortcut (only if the destination does not already exist):
        ln -s "#{opt_libexec}/Gemini Patcher.app" ~/Applications/
    EOS
  end

  test do
    assert_match "Backend self-check OK", shell_output("#{bin}/gemini-patcher --self-check")
    app_binary = libexec/"Gemini Patcher.app/Contents/MacOS/GeminiPatcher"
    assert_match "self-check: OK", shell_output("#{app_binary.to_s.shellescape} --self-check")
    system Formula["python@3.14"].opt_bin/"python3.14", pkgshare/"checks/test_backend.py"
    system Formula["python@3.14"].opt_bin/"python3.14", pkgshare/"checks/test_recovery.py"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", libexec/"Gemini Patcher.app"
  end
end
