class WhatsappMcp < Formula
  desc "Link your own WhatsApp and serve it to AI apps on this computer"
  homepage "https://github.com/habibium/whatsapp-mcp"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/habibium/whatsapp-mcp/releases/download/v0.1.0/whatsapp-mcp-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6a8d5acabdcf13943143fb51fe6a7243d6ee0cb8a1b3c21c05f1b92ae0e47236"
    end
    on_intel do
      url "https://github.com/habibium/whatsapp-mcp/releases/download/v0.1.0/whatsapp-mcp-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "df1047fd3692624379927ea7782503a8affc3b4063f9ae22678090a9dbc5e77c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/habibium/whatsapp-mcp/releases/download/v0.1.0/whatsapp-mcp-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac8915a1d8f494cb4c8df63d15115dad04dc8017f2750d6f06ad669503c03770"
    end
    on_intel do
      url "https://github.com/habibium/whatsapp-mcp/releases/download/v0.1.0/whatsapp-mcp-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "218b4836f6ed1b5c2bc340527c3f16c651317ef79a78621bc741e36cb24e086f"
    end
  end

  def install
    bin.install "whatsapp-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whatsapp-mcp --version")
  end
end
