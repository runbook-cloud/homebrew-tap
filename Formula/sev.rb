# Rendered by hack/render-homebrew-formula.sh from release checksums.txt.
class Sev < Formula
  desc "Practice Linux and Kubernetes troubleshooting in broken sandboxes"
  homepage "https://github.com/thiha-min-thant/sevzero"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v1.0.0/sev_v1.0.0_darwin_arm64.tar.gz"
      sha256 "1761c16813c810444b3a21ceb979685fe6bccb4e21766c2368ad65b9af93ce4f"
    end

    on_intel do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v1.0.0/sev_v1.0.0_darwin_amd64.tar.gz"
      sha256 "0e4d17b68c18ecbd0f426575d1690ae6860230f469e3302d9762f3ad1b78d7ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v1.0.0/sev_v1.0.0_linux_arm64.tar.gz"
      sha256 "a872fed4f5de8979b898119fcb90c4d8a49118bcc77191081c7f2217599a7078"
    end

    on_intel do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v1.0.0/sev_v1.0.0_linux_amd64.tar.gz"
      sha256 "7892f04922e9fafa0f5b580147cf2da803877525639a0f17c71cf34482f39cbb"
    end
  end

  def install
    bin.install "sev"
  end

  def caveats
    <<~EOS
      Download scenarios and exam question banks into ~/.sevzero/repo:
        sev init

      Verify your local prerequisites (Docker, kind, kubectl):
        sev doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sev version")
  end
end
