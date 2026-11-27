class DevProxyBeta < Formula
  proxyVersion = "4.1.0-beta.1"
  if OS.linux?
    if Hardware::CPU.arm?
      proxyArch = "linux-arm64"
      proxySha = "a416597446a205a2ea4bdadb9dcdef65d959fb87be5b48ca3e71fbaa5143e0fd"
    else
      proxyArch = "linux-x64"
      proxySha = "d985759bf8f8a271a27647d88528daa0cf47e49421022fb5c602e236759f20ca"
    end
  else
    if Hardware::CPU.arm?
      proxyArch = "osx-arm64"
      proxySha = "973b5caae77ef005b014d375b81a4aba1aadc7487f84a08108c49440008903e0"
    else
      proxyArch = "osx-x64"
      proxySha = "6c82e640488f87f483a442fa40a02544894a65b5e3057757b1c2954b2904be47"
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