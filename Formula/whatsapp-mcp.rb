class WhatsappMcp < Formula
  desc "Link your own WhatsApp and serve it to AI apps on this computer"
  homepage "https://github.com/habibium/whatsapp-mcp"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/habibium/whatsapp-mcp/releases/download/v0.2.0/whatsapp-mcp-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "8ed10ce1c34c7b15d3f4ad57593a188c860274c03583037c4327970f12ee63a3"
    end
    on_intel do
      url "https://github.com/habibium/whatsapp-mcp/releases/download/v0.2.0/whatsapp-mcp-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "965cc678e453ef03bb6a71078b0a0dc6a374571389ebbc9ded8d7b8508510903"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/habibium/whatsapp-mcp/releases/download/v0.2.0/whatsapp-mcp-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c10f9260aec568de35601e328a68ffc8754ce5d9391fbcebb6f131317157e611"
    end
    on_intel do
      url "https://github.com/habibium/whatsapp-mcp/releases/download/v0.2.0/whatsapp-mcp-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82c75f82dcfdaacbee83ef0d022320b687e9806df38ef001c468783ef6f84987"
    end
  end

  def install
    bin.install "whatsapp-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whatsapp-mcp --version")
  end
end
