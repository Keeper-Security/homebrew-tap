class Ksm < Formula
  desc "Keeper Secrets Manager CLI"
  homepage "https://github.com/Keeper-Security/secrets-manager"
  license "MIT"
  version "0.0.0"

  on_macos do
    on_arm do
      url "https://github.com/Keeper-Security/secrets-manager/releases/download/ksm-cli-0.0.0/keeper-secrets-manager-cli-macos-arm64-0.0.0.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/Keeper-Security/secrets-manager/releases/download/ksm-cli-0.0.0/keeper-secrets-manager-cli-macos-x86_64-0.0.0.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Keeper-Security/secrets-manager/releases/download/ksm-cli-0.0.0/keeper-secrets-manager-cli-linux-amd64-0.0.0.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_arm do
      url "https://github.com/Keeper-Security/secrets-manager/releases/download/ksm-cli-0.0.0/keeper-secrets-manager-cli-linux-arm64-0.0.0.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    if OS.mac?
      # PyInstaller onedir bundle: _internal/ must stay adjacent to the ksm binary.
      libexec.install Dir["*"]
      bin.write_exec_script libexec/"ksm"
    else
      bin.install "ksm-full" => "ksm"
    end
  end

  test do
    system "#{bin}/ksm", "version"
  end
end
