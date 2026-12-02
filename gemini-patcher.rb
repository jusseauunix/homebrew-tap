class GeminiPatcher < Formula
  desc "Restore the native Gemini API DNS route"
  homepage "https://github.com/jusseauunix/gemini-patcher"
  url "https://github.com/jusseauunix/gemini-patcher/releases/download/v1.0.0/Gemini-Patcher-source.zip"
  version "1.0.0"
  sha256 "068e7926993a50988a4213556e47b1f60d511598b5b777638ebfaa97574ecfd4"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    # Build on this Mac; do not install a downloaded ad-hoc executable.
    system "/bin/bash", "build.sh"
    libexec.install "Gemini Patcher.app"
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
      Check the patch: gemini-patcher status
      Apply the patch: gemini-patcher apply

      Requires the existing Antigravity Bypass Russia DNS service.
      Installation does not change DNS. Applying/removing the patch asks for
      administrator authorization. Gemini itself is not modified.

      Optional Finder shortcut (run only if that path does not already exist):
        ln -s "#{opt_libexec}/Gemini Patcher.app" ~/Applications/
    EOS
  end

  test do
    assert_match "Backend self-check OK", shell_output("#{bin}/gemini-patcher --self-check")
    app_binary = libexec/"Gemini Patcher.app/Contents/MacOS/GeminiPatcher"
    assert_match "self-check: OK", shell_output("#{app_binary.to_s.shellescape} --self-check")
  end
end
