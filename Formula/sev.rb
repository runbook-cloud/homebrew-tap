# Rendered by hack/tools/renderformula from release checksums.txt.
class Sev < Formula
  desc "Practice Linux and Kubernetes troubleshooting in broken sandboxes"
  homepage "https://github.com/runbook-cloud/sevzero"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.3.0/sev_v1.3.0_darwin_arm64.tar.gz"
      sha256 "c39d2d5632fe93c209c985716f20abc50f1295466f31af659fd0e5ffbdc6b91f"
    end

    on_intel do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.3.0/sev_v1.3.0_darwin_amd64.tar.gz"
      sha256 "2f657a806b47005d30a7ec2ea8b24a1edc7a9d9274d77cb1ab933c0195bf88b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.3.0/sev_v1.3.0_linux_arm64.tar.gz"
      sha256 "f474eada0c5dba17b9ef411df06a704bc1921eb234261e3a6ca11aeb3fd99db6"
    end

    on_intel do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.3.0/sev_v1.3.0_linux_amd64.tar.gz"
      sha256 "3b36fa64f2fd622e427cf7746762ac36dcf4fb93fa6d264feb76296d2ccb8677"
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
