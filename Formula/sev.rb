# Rendered by hack/tools/renderformula from release checksums.txt.
class Sev < Formula
  desc "Practice Linux and Kubernetes troubleshooting in broken sandboxes"
  homepage "https://github.com/runbook-cloud/sevzero"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.1.0/sev_v1.1.0_darwin_arm64.tar.gz"
      sha256 "e59eaaffaa3fdf038b1c01019643daa08a4339d2e2befdb48685193e74d3dbc7"
    end

    on_intel do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.1.0/sev_v1.1.0_darwin_amd64.tar.gz"
      sha256 "2be4fd9d186572811066409f40273eea53943d5b655bb014783b4e705050c650"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.1.0/sev_v1.1.0_linux_arm64.tar.gz"
      sha256 "918057a7f7c8673fc673884deea4162433dbc330f4e8ada091f9b74cb65d01fd"
    end

    on_intel do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.1.0/sev_v1.1.0_linux_amd64.tar.gz"
      sha256 "837be41036d6389a5a15ac54cf51f5bebea8aed68dbe134004e8c787396a9cc4"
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
