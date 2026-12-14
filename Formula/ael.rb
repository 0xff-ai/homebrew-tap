class Ael < Formula
  desc "Verify repository specifications against source code"
  homepage "https://ael.sh/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/0xff-ai/ael/releases/download/v#{version}/ael-aarch64-apple-darwin.tar.gz"
      sha256 "28d989d91efd132404231f4a42ab43c63adb518c24e0c6c1836aa293d46005dc"
    end
    on_intel do
      url "https://github.com/0xff-ai/ael/releases/download/v#{version}/ael-x86_64-apple-darwin.tar.gz"
      sha256 "7f7fe89b790e0154b2f7775cb31b75db5568ca90a638e1d33c4d8f1fdd032f61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/0xff-ai/ael/releases/download/v#{version}/ael-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e2e7f23d0a0ff16755a0ab949905a6eddda102871b8597717a9d80d2d58e5f0"
    end
    on_intel do
      url "https://github.com/0xff-ai/ael/releases/download/v#{version}/ael-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "297e39eb608b076fefc2034f05e9b40861d70a663608e2b874427d4cd12f6d29"
    end
  end

  def install
    bin.install "ael"
  end

  test do
    assert_equal "ael #{version}", shell_output("#{bin}/ael --version").strip
  end
end
