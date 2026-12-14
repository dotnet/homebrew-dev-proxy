class DevProxy < Formula
  proxyVersion = "4.1.0"
  if OS.linux?
    if Hardware::CPU.arm?
      proxyArch = "linux-arm64"
      proxySha = "5a537404b9bbbeb6faf6fc15a711b5ee13f44be400d2b9c9d6904c9951dbfaee"
    else
      proxyArch = "linux-x64"
      proxySha = "df60dc676c48618c41ff4db46630d68447816a7899c644a523f5194ec1b6dd2c"
    end
  else
    if Hardware::CPU.arm?
      proxyArch = "osx-arm64"
      proxySha = "4ea88793a1600c95e70c1df661a008a86ad74a09c7c59ceebfc128966316ed92"
    else
      proxyArch = "osx-x64"
      proxySha = "365e4eb5b6997e6b0f8e6894cb006f2aa8df95bf5a157e8a78294f0d8684350f"
    end
  end

  desc "Dev Proxy #{proxyVersion}"
  homepage "https://aka.ms/devproxy"
  url "https://github.com/dotnet/dev-proxy/releases/download/v#{proxyVersion}/dev-proxy-#{proxyArch}-v#{proxyVersion}.zip"
  sha256 proxySha
  version proxyVersion

  def install
    prefix.install Dir["*"]
    chmod 0555, prefix/"devproxy"
    if OS.mac?
      chmod 0555, prefix/"libe_sqlite3.dylib"
    else
      chmod 0555, prefix/"libe_sqlite3.so"
    end
    bin.install_symlink prefix/"devproxy"
  end

  test do
    assert_match proxyVersion.to_s, shell_output("#{bin}/devproxy --version")
  end

  livecheck do
    url :stable
    strategy :github_latest
  end
end