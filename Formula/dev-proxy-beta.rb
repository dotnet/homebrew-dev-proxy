class DevProxyBeta < Formula
  proxyVersion = "4.1.0-beta.2"
  if OS.linux?
    if Hardware::CPU.arm?
      proxyArch = "linux-arm64"
      proxySha = "66d22ea5bb6fcac4b574c68209c2a212048899d5875c34ba61c344963788c65e"
    else
      proxyArch = "linux-x64"
      proxySha = "880b18005106f5382efb0dd84e8714b32c445dac1d1523fa1f46f0ae4ab1a47c"
    end
  else
    if Hardware::CPU.arm?
      proxyArch = "osx-arm64"
      proxySha = "84f9fd6f7d1133a3423d68121bae9f0ceae49567869fe3ed651df192a1ed1401"
    else
      proxyArch = "osx-x64"
      proxySha = "12a2f6667830f8cdb93cb26410070828753b5c3ef3f8e5cd312e6f1c79ea9d89"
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