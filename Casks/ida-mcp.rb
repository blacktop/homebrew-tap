# This file is auto-generated. DO NOT EDIT.
cask "ida-mcp" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "Darwin", linux: "Linux"

  version "9.5.3"
  sha256 arm:          "b415ae8d33f66a34d85d460259348d1357555187508d6d63a4840e2b8283ea67",
         intel:        "225fc122c42ffddb111a136e53487ace285a002ef7b9f8a8ce55ca8e44831006",
         arm64_linux:  "bf7e5140b0457859a441b0e3b20ee196c40fa6d2bd9999e5b2e8be30d6269b6f",
         x86_64_linux: "7f9b32a67762d7e9f5e8f505fdafe74ae7d15684f81d9f8f5f26610c13567eef"

  url "https://github.com/blacktop/ida-mcp-rs/releases/download/v#{version}/ida-mcp_#{version}_#{os}_#{arch}.tar.gz"
  name "ida-mcp"
  desc "Headless IDA Pro MCP Server for AI-powered binary analysis (IDA 9.5)"
  homepage "https://github.com/blacktop/ida-mcp-rs"

  conflicts_with cask: "ida-mcp@beta"

  binary "ida-mcp"

  on_macos do
    postflight_steps do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{staged_path}}/ida-mcp"]
    end
  end

  caveats do
    <<~EOS
      ida-mcp requires IDA Pro 9.5 to be installed.
      For other IDA versions: brew install blacktop/tap/ida-mcp@<version>

      Standard IDA installations work automatically:
        claude mcp add ida -- ida-mcp

      If using a non-standard path:
        macOS: set DYLD_LIBRARY_PATH to your IDA path
        Linux: set IDADIR or LD_LIBRARY_PATH to your IDA path
    EOS
  end
end
