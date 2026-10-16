class Ksm < Formula
  desc "Keeper Secrets Manager CLI"
  homepage "https://github.com/Keeper-Security/secrets-manager"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Keeper-Security/secrets-manager/releases/download/ksm-cli-v1.5.0/keeper-secrets-manager-cli-macos-arm64-1.5.0.tar.gz"
      sha256 "0d1b3405caf1841179d6e85ba22ed1aad5b4f76a2ff26cfc8efb287461f4cf1b"
    end
    on_intel do
      url "https://github.com/Keeper-Security/secrets-manager/releases/download/ksm-cli-v1.5.0/keeper-secrets-manager-cli-macos-x86_64-1.5.0.tar.gz"
      sha256 "5b24c28a5e772c15d9d1d98d40daf5fd2399cf4ed70ce5994f2dd11656eb8c5c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Keeper-Security/secrets-manager/releases/download/ksm-cli-v1.5.0/keeper-secrets-manager-cli-linux-amd64-1.5.0.tar.gz"
      sha256 "be4c92756aa6e0e9dca30a525b54d1a8429aef51a431d74d88f9fea2bae9a45d"
    end
    on_arm do
      url "https://github.com/Keeper-Security/secrets-manager/releases/download/ksm-cli-v1.5.0/keeper-secrets-manager-cli-linux-arm64-1.5.0.tar.gz"
      sha256 "2ab6fc8bebd66b4a64b48a74ecccf29371542352375aec8c653cc72c74e4ab6a"
    end
  end

  # Without this, brew rewrites the @rpath install names of 5 bundled dylibs and
  # re-signs them ad hoc, so the keg no longer matches Keeper's notarized files
  # and only the disable-library-validation entitlement keeps it loading.
  preserve_rpath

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
