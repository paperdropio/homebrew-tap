class Pqscan < Formula
  desc "Check servers, networks, cloud accounts and code for post-quantum readiness"
  homepage "https://github.com/paperdropio/pqscan"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paperdropio/pqscan/releases/download/v0.1.0/pqscan_0.1.0_darwin_arm64.tar.gz"
      sha256 "59005912dc20d5ea582ef69ef732438e14cde3463a2a977150896fcd7a7158a1"
    end
    on_intel do
      url "https://github.com/paperdropio/pqscan/releases/download/v0.1.0/pqscan_0.1.0_darwin_amd64.tar.gz"
      sha256 "ecfe3daebc542212f0ad1b567ec9d280e0d53da105de0c455c0c4be523a66c00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paperdropio/pqscan/releases/download/v0.1.0/pqscan_0.1.0_linux_arm64.tar.gz"
      sha256 "8b11dc40874d5a238583dba7fea77d68d6dfba11d0405fa4bf0456741f06fd31"
    end
    on_intel do
      url "https://github.com/paperdropio/pqscan/releases/download/v0.1.0/pqscan_0.1.0_linux_amd64.tar.gz"
      sha256 "21a121d39ce0362c629f695af65c15fa63597390842b632e083d591810702c25"
    end
  end

  def install
    bin.install "pqscan"
  end

  test do
    assert_match "pqscan v#{version}", shell_output("#{bin}/pqscan -version")
  end
end
