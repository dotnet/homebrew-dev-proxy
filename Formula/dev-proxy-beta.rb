class DevProxyBeta < Formula
  proxyVersion = "4.1.0-beta.3"
  if OS.linux?
    if Hardware::CPU.arm?
      proxyArch = "linux-arm64"
      proxySha = "a8b5b1ab7baee3a4073cbb0865d2d670201ee89d2da1040e28a41288034cc2c8"
    else
      proxyArch = "linux-x64"
      proxySha = "4fa7a7f43884d35bcedf8c41859c64e79c1e416998a399d69d4bb4a4b018a630"
    end
  else
    if Hardware::CPU.arm?
      proxyArch = "osx-arm64"
      proxySha = "d604c2fb455e59fc1fc6ab6dc46bad0918625cd230e58b876abb77fb347802b2"
    else
      proxyArch = "osx-x64"
      proxySha = "931672fe9e868bb5eeda7e0a7fe88f0badec7fae68d580ed613548ce37e0b5f2"
    end
  end

  desc "Dev Proxy #{proxyVersion}"
  homepage "https://aka.ms/devproxy"
  url "https://github.com/dotnet/dev-proxy/releases/download/v#{proxyVersion}/dev-proxy-#{proxyArch}-v#{proxyVersion}.zip"
  sha256 proxySha
  version proxyVersion

  def install
    prefix.install Dir["*"]
    chmod 0555, prefix/"devproxy-beta"
    if OS.mac?
      chmod 0555, prefix/"libe_sqlite3.dylib"
    else
      chmod 0555, prefix/"libe_sqlite3.so"
    end
    bin.install_symlink prefix/"devproxy-beta"
  end

  test do
    assert_match proxyVersion.to_s, shell_output("#{bin}/devproxy-beta --version")
  end

  livecheck do
    url :head
    regex(/^v(.*)$/i)
  end
end