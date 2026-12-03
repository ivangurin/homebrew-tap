class Ccx < Formula
  desc "Switch Claude Code LLM providers"
  homepage "https://github.com/ivangurin/ccx"
  version "0.15.0"
  on_arm do
    url "https://github.com/ivangurin/ccx/releases/download/v#{version}/ccx-mac-arm64-v#{version}.zip"
    sha256 "677cb4c031dd7ea7f948bff0258df50dfd05d63964383f2b7e08d50799cfabb3"
  end
  on_intel do
    url "https://github.com/ivangurin/ccx/releases/download/v#{version}/ccx-mac-amd64-v#{version}.zip"
    sha256 "e2e770022b701f6290582c2d63aba32f43515fe68f5395890d800c4931bebacc"
  end
  def install
    bin.install "ccx"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/ccx version")
  end
end
