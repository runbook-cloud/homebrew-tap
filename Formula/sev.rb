# Rendered by hack/tools/renderformula from release checksums.txt.
class Sev < Formula
  desc "Practice Linux and Kubernetes troubleshooting in broken sandboxes"
  homepage "https://github.com/runbook-cloud/sevzero"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.2.0/sev_v1.2.0_darwin_arm64.tar.gz"
      sha256 "9330f4285076dfc3746382fd7897fa234c23cc3229a03ad783551fa7d28732d3"
    end

    on_intel do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.2.0/sev_v1.2.0_darwin_amd64.tar.gz"
      sha256 "f4ad01acff1922310158272c9ae4a4870668e81eeeb79163ebccb1758ca31683"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.2.0/sev_v1.2.0_linux_arm64.tar.gz"
      sha256 "eb0a65fe4cd3a24ed6adcc8b977b20b06973a8c928d48777153ef6575b5670c0"
    end

    on_intel do
      url "https://github.com/runbook-cloud/sevzero/releases/download/v1.2.0/sev_v1.2.0_linux_amd64.tar.gz"
      sha256 "eac5ae0bc785769a17748029eefa84acad4c6ca2c93c981a0e926b9fe43a24a9"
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
