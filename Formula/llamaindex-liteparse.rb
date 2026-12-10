require "language/node"

class LlamaindexLiteparse < Formula
  desc "Open-source PDF parsing with spatial text extraction and OCR processing"
  homepage "https://github.com/run-llama/liteparse#readme"
  url "https://registry.npmjs.org/@llamaindex/liteparse/-/liteparse-1.5.1.tgz"
  sha256 "f876106b00badc848bc7280c09b45ab2e57bb55be9cc9c79cef2c8cabfcd1570"
  license "Apache-2.0"

  livecheck do
    url :stable
  end

  deprecate! date: "2026-05-19",
             because: "is frozen at version 1.5.1 in this tap. " \
                      "For LiteParse 2 or later, uninstall this formula and run " \
                      "`npm install -g @llamaindex/liteparse`"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    raise "Test not implemented."
  end
end
